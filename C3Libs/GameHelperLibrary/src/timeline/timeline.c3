// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline;
import basis;
import basis::json_helper;
import ghl::timeline_event;
import std::collections::list;
import std::sort;

const bool TIMELINE_DEBUG_OUTPUT @local = false;

// Param: skipped to end.
alias TimelinePlaybackFinishedCallback = VoidDelegate1{bool};

// Params: event index, skipping the timeline.
alias TimelineEventCallback = VoidDelegate2{uint, bool};

// Re-points the event vtables of a timeline after a hot reload, see ghl::fixupEventVTables().
alias TimelineEventVTableFixupFn = fn void(Timeline* timeline);

enum TimelineState : uint
{
	SETUP,
	STOPPED,
	PAUSED,
	PLAYING,
	PLAYED_TO_THE_END,
}

enum TimelineEventState : uint
{
	NOT_YET_PROCESSED,
	ACTIVE,
	PROCESSED,
}

// An instantaneous event is never active when a game is saved, so it needs no save support.
enum EventSaveSupport
{
	YES,
	NO,
	INSTANTANEOUS,
}

struct TimelineEventEntry
{
	float startTime;
	float endTime; // -1 if the event is instantaneous.
	TimelineEventState state;
	TimelineEventInterface iface;
}

// Stuff to make it easier to create networked timelines.
struct TimelineNetworkHelper
{
	TimelineEventCallback enterEventCB;
	TimelineEventCallback exitEventCB;
}

struct Timeline
{
	Allocator allocator;
	TimelineState state;
	List{TimelineEventEntry} events;
	float currentTime;
	float totalTime;
	TimelinePlaybackFinishedCallback playbackFinishedCallback;
	TimelineNetworkHelper networkHelper;
}

//----------------------------------------------------

fn void Timeline.init(&self, Allocator allocator)
{
	*self = { .allocator = allocator };
	self.events.init(allocator);
}

fn void Timeline.deinit(&self)
{
	self.clearEvents();
	self.events.free();
}

//----------------------------------------------------
// Playback:

fn void Timeline.play(&self)
{
	basis::@assertd(self.state != TimelineState.SETUP, "Cannot play timeline. finalizeSetup() has not been called.");

	if (self.state == TimelineState.STOPPED || self.state == TimelineState.PLAYED_TO_THE_END)
	{
		self.currentTime = 0.0f;

		if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Playing\n");
	}

	self.state = TimelineState.PLAYING;
}

fn void Timeline.pause(&self)
{
	basis::@assertd(self.state != TimelineState.SETUP, "Cannot pause timeline. finalizeSetup() has not been called.");

	self.state = TimelineState.PAUSED;
}

fn void Timeline.stop(&self)
{
	basis::@assertd(self.state != TimelineState.SETUP, "Cannot stop timeline. finalizeSetup() has not been called.");

	if (self.state != TimelineState.STOPPED)
	{
		self.currentTime = 0.0f;

		foreach (i, &e : self.events)
		{
			if (e.state == TimelineEventState.ACTIVE)
			{
				self.exitEvent((uint)i, false);
			}

			e.state = TimelineEventState.NOT_YET_PROCESSED;
		}

		if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Stopped\n");
	}

	self.state = TimelineState.STOPPED;
}

fn void Timeline.skip(&self)
{
	basis::@assertd(self.state != TimelineState.SETUP, "Cannot skip timeline. finalizeSetup() has not been called.");

	if (self.state == TimelineState.PLAYING)
	{
		float fromTime = self.currentTime;
		bool playingToTheEnd = true;

		self.advanceTime(fromTime, self.totalTime, playingToTheEnd, true);

		self.state = TimelineState.PLAYED_TO_THE_END;

		if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Skipped\n");

		if (self.playbackFinishedCallback.isBound())
		{
			self.playbackFinishedCallback.call(true);
		}
	}
}

//----------------------------------------------------
// Setup and teardown:

// Call this to add an event. Returns the total time (length) of the timeline with all events added so far.
fn float Timeline.addEvent(&self, TimelineEventInterface evt)
{
	basis::@assertd(self.state == TimelineState.SETUP,
		"Cannot add event since finalizeSetup() has been called for this timeline. Add all events before calling finalizeSetup().");

	TimelineEventEntry entry = {
		.startTime = evt.getStartTime(),
		.endTime = evt.isInstantaneous() ? -1.0f : evt.getStartTime() + evt.getDuration(),
		.state = TimelineEventState.NOT_YET_PROCESSED,
		.iface = evt,
	};

	self.events.push(entry);

	return self.getTotalTimeSoFar();
}

// Call this when all events have been added.
fn void Timeline.finalizeSetup(&self)
{
	basis::@assert(self.state == TimelineState.SETUP);

	// Sort the events based on their start and end time on the timeline. The sort is stable,
	// since saves identify an event by its index.
	sort::insertionsort(self.events.array_view(), &compareEntriesForSorting);

	self.totalTime = 0.0f;
	foreach (&e : self.events)
	{
		float endTime = e.endTime < 0.0f ? e.startTime : e.endTime;
		self.totalTime = math::max(endTime, self.totalTime);
	}

	self.state = TimelineState.STOPPED;
}

fn void Timeline.clearEvents(&self)
{
	foreach (&e : self.events)
	{
		e.iface.destroy();
	}
	self.events.free();
	self.totalTime = 0.0f;
	self.state = TimelineState.SETUP;
}

//----------------------------------------------------

// Call this to update the timeline. Set drivePlayback to true if you want to update the
// playhead position of the timeline. With drivePlayback set to false, the timeline playback
// isn't updated but the active events are ticked. This is useful, eg., with networked
// timelines where the server is driving the playback (drivePlayback = true), but the client
// should still tick the currently active events (drivePlayback = false).
fn void Timeline.tick(&self, float tickDeltaTime, bool drivePlayback)
{
	if (self.state == TimelineState.SETUP) return;

	if (drivePlayback && self.state == TimelineState.PLAYING)
	{
		float fromTime = self.currentTime;
		bool playingToTheEnd = false;

		self.currentTime += tickDeltaTime;

		if (self.currentTime >= self.totalTime)
		{
			self.currentTime = self.totalTime;
			playingToTheEnd = true;
		}

		self.advanceTime(fromTime, self.currentTime, playingToTheEnd, false);

		if (playingToTheEnd)
		{
			self.state = TimelineState.PLAYED_TO_THE_END;

			foreach (&e : self.events)
			{
				e.state = TimelineEventState.NOT_YET_PROCESSED;
			}

			if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Finished\n");

			if (self.playbackFinishedCallback.isBound())
			{
				self.playbackFinishedCallback.call(false);
			}
		}
	}

	self.tickActiveEvents(tickDeltaTime);
}

fn void Timeline.beforeHotReload(&self)
{
	// TODO: Add beforeHotReload() to the event interface type and call it here on all event interfaces.
}

fn void Timeline.afterHotReload(&self, TimelineEventVTableFixupFn fixupEventVTables)
{
	fixupEventVTables(self);

	// TODO: Add afterHotReload() to the event interface type and call it here on all event interfaces.
}

//----------------------------------------------------

fn void Timeline.enterEvent(&self, uint eventIndex, bool skippingTimeline)
{
	TimelineEventEntry* evt = &self.events[(sz)eventIndex];

	if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Event %d entered\n", eventIndex);

	evt.state = TimelineEventState.ACTIVE;
	evt.iface.enter(skippingTimeline);

	if (self.networkHelper.enterEventCB.isBound())
	{
		self.networkHelper.enterEventCB.call(eventIndex, skippingTimeline);
	}
}

fn void Timeline.exitEvent(&self, uint eventIndex, bool skippingTimeline)
{
	TimelineEventEntry* evt = &self.events[(sz)eventIndex];

	if (TIMELINE_DEBUG_OUTPUT) basis::printf("TIMELINE: Event %d exited\n", eventIndex);

	evt.state = TimelineEventState.PROCESSED;
	evt.iface.exit(skippingTimeline);

	if (self.networkHelper.exitEventCB.isBound())
	{
		self.networkHelper.exitEventCB.call(eventIndex, skippingTimeline);
	}
}

fn EventSaveSupport Timeline.getEventSaveSupport(&self, sz index)
{
	TimelineEventEntry* e = &self.events[index];
	if (e.endTime < 0.0f) return EventSaveSupport.INSTANTANEOUS;
	return e.iface.supportsSaving() ? EventSaveSupport.YES : EventSaveSupport.NO;
}

//----------------------------------------------------

fn void Timeline.advanceTime(&self, float fromTime, float toTime, bool playingToTheEnd, bool skippingTimeline)
{
	foreach (i, &e : self.events)
	{
		if (e.state == TimelineEventState.PROCESSED) continue;

		bool instantaneous = e.endTime < 0.0f;
		float endTime = instantaneous ? e.startTime : e.endTime;

		if (toTime >= e.startTime && e.state == TimelineEventState.NOT_YET_PROCESSED)
		{
			self.enterEvent((uint)i, skippingTimeline);
		}

		if (e.state == TimelineEventState.ACTIVE && (instantaneous || toTime >= endTime || playingToTheEnd))
		{
			self.exitEvent((uint)i, skippingTimeline);
		}
	}
}

fn void Timeline.tickActiveEvents(&self, float tickDeltaTime)
{
	foreach (&e : self.events)
	{
		if (e.state == TimelineEventState.ACTIVE)
		{
			e.iface.tick(tickDeltaTime);
		}
	}
}

// Can be called during setup to get the total time of the timeline with all the events added so far.
fn float Timeline.getTotalTimeSoFar(&self)
{
	float totalTime = 0.0f;
	foreach (&e : self.events)
	{
		float endTime = e.endTime < 0.0f ? e.startTime : e.endTime;
		totalTime = math::max(endTime, totalTime);
	}
	return totalTime;
}

// Sorts on start time, then on end time.
fn int compareEntriesForSorting(TimelineEventEntry* a, TimelineEventEntry* b) @local
{
	if (a.startTime != b.startTime) return a.startTime < b.startTime ? -1 : 1;

	float endTimeA = a.endTime < 0.0f ? a.startTime : a.endTime;
	float endTimeB = b.endTime < 0.0f ? b.startTime : b.endTime;

	if (endTimeA != endTimeB) return endTimeA < endTimeB ? -1 : 1;
	return 0;
}

//----------------------------------------------------
// Save game state:

// One entry per event, in the sorted order finalizeSetup() gives. A script builds the same
// timeline again after a load, so the index is the event's identity.
struct SavedEvent
{
	TimelineEventState state;
	RawJson data; // The event's own SaveState, only for an active event.
}

struct SaveState
{
	TimelineState state;
	float currentTime;
	SavedEvent[] events;
}

fn void SaveState.setDefaults(&self)
{
	*self = { .state = TimelineState.STOPPED };
}

// Everything the returned state points to is in temp memory.
fn SaveState? Timeline.captureState(&self)
{
	SavedEvent[] savedEvents = alloc::new_array(tmem, SavedEvent, self.events.len());

	foreach (i, &e : self.events)
	{
		savedEvents[i] = { .state = e.state };

		if (e.state == TimelineEventState.ACTIVE && e.iface.supportsSaving())
		{
			savedEvents[i].data = { .text = e.iface.captureState()! };
		}
	}

	return { .state = self.state, .currentTime = self.currentTime, .events = savedEvents };
}

// Call after the timeline is set up again, with the same events. An active event that supports
// saving picks up where it was, the others only take their state back.
fn void? Timeline.restoreState(&self, SaveState state)
{
	if (self.state == TimelineState.SETUP || state.state == TimelineState.SETUP) return;

	if (state.events.len != self.events.len())
	{
		basis::printf("Timeline: the save has %d events, the timeline %d. Not restored.\n", state.events.len, self.events.len());
		return;
	}

	self.state = state.state;
	self.currentTime = state.currentTime;

	foreach (i, &e : self.events)
	{
		SavedEvent* saved = &state.events[i];
		e.state = saved.state;

		if (saved.state == TimelineEventState.ACTIVE && e.iface.supportsSaving())
		{
			e.iface.restoreState(saved.data.text, self.currentTime - e.startTime)!;
		}
	}
}
