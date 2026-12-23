// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_noop_event;
import basis;
import ghl::timeline_event;

// A "no-op" event for timelines. Can be used, eg. to artificially extend the duration of a
// timeline instance.
struct TimelineNoopEvent
{
	Allocator allocator;
	TimelineEventData eventData;
}

//----------------------------------------------------

fn TimelineEventInterface init(Allocator allocator, float startTime, float duration, bool onClient)
{
	TimelineNoopEvent* evt = alloc::new(allocator, TimelineNoopEvent, {
		.allocator = allocator,
		.eventData = { startTime, duration, onClient },
	});
	return timeline_event::make{TimelineNoopEvent}(evt);
}

fn void TimelineNoopEvent.destroy(&self)
{
	alloc::free(self.allocator, self);
}

//----------------------------------------------------

// The event has no effect to pick up again.
fn void? TimelineNoopEvent.restoreState(&self, float timeIntoEvent)
{
}
