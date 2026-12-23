// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_component_base;
import basis;
import byprod;
import ghl::input;
import ghl::timeline;
import std::collections::list;

struct TimelineComponentBase
{
	GameObjectComponent context;
	Timeline timeline;

	// Here we use PVs as propagated function calls with a single parameter.
	PropagatedValue{uint} eventEnteredValue;
	PropagatedValue{uint} eventExitedValue;

	PropagatedAction playAction;
	PropagatedAction stopAction;
	PropagatedAction timelineFinishedAction;

	bool enableCinematicInput;

	// The client never drives playback, it follows the play, stop and finished actions, so this
	// is the only playing state it has.
	bool clientPlaying;

	AngelScriptFunctionPtr onTimelineFinishedScriptFunction;

	// Managed sounds are "owned" by the timeline component. The idea is that these sounds can exist outside
	// the events that create them, and even keep playing after the TL has ended. If the sounds are to continue
	// after the TL has ended, or be released in some specifc way (eg. by fading) then some sort of cleanup node
	// needs to be added to the TL. That node needs to release the sounds in some specific way, and clear the
	// managedSounds list. If the are still sound in the list, when the TL ends, it releases the sounds itself.
	List{EventInstancePtr} managedSounds;
}

//----------------------------------------------------

// Initialized in place, the propagated values register their own address.
fn void TimelineComponentBase.init(&self, GameObjectComponent context)
{
	*self = {};
	self.context = context;
	self.timeline.init(context.allocator);

	self.eventEnteredValue.init(&self.context, "EventEnteredValue", true, true, 0);
	self.eventExitedValue.init(&self.context, "EventExitedValue", true, true, 0);

	self.playAction.init(&self.context, "PlayAction", true, true);
	self.stopAction.init(&self.context, "StopAction", true, true);
	self.timelineFinishedAction.init(&self.context, "TimelineFinishedAction", true, true);

	self.managedSounds.init(context.allocator);
}

fn void TimelineComponentBase.deinit(&self)
{
	self.tearDownCallbacks();

	self.releaseManagedSounds();
	self.managedSounds.free();

	self.timeline.deinit();

	self.eventEnteredValue.deinit();
	self.eventExitedValue.deinit();
	self.playAction.deinit();
	self.stopAction.deinit();
	self.timelineFinishedAction.deinit();
}

fn void TimelineComponentBase.finalizeTimelineSetup(&self, bool enableCinematicInput)
{
	self.enableCinematicInput = enableCinematicInput;

	if (!self.context.inEditor())
	{
		self.timeline.finalizeSetup();
	}

	self.setupCallbacks();
}

//----------------------------------------------------

fn void TimelineComponentBase.tick(&self, float tickDeltaTime)
{
	if (!self.context.inEditor())
	{
		bool drivePlayback = self.context.onServer();
		self.timeline.tick(tickDeltaTime, drivePlayback);
	}
}

//----------------------------------------------------

// Playback:

fn void TimelineComponentBase.play(&self)
{
	if (self.context.onServer())
	{
		self.playAction.fire();
	}
}

fn void TimelineComponentBase.stop(&self)
{
	if (self.context.onServer())
	{
		self.stopAction.fire();
	}
}

fn void TimelineComponentBase.skip(&self)
{
	if (self.context.onServer())
	{
		self.timeline.skip();
	}
}

//----------------------------------------------------

fn void TimelineComponentBase.beforeHotReload(&self)
{
	self.tearDownCallbacks();
}

fn void TimelineComponentBase.afterHotReload(&self, TimelineEventVTableFixupFn fixupEventVTables)
{
	self.timeline.afterHotReload(fixupEventVTables);
	self.setupCallbacks();
}

//----------------------------------------------------

fn void TimelineComponentBase.setupCallbacks(&self)
{
	self.eventEnteredValue.setValueChangedCallback(self, &TimelineComponentBase.onEventEnteredValue);
	self.eventExitedValue.setValueChangedCallback(self, &TimelineComponentBase.onEventExitedValue);

	self.playAction.setActionFiredCallback(self, &TimelineComponentBase.onPlayActionFired);
	self.stopAction.setActionFiredCallback(self, &TimelineComponentBase.onStopActionFired);
	self.timelineFinishedAction.setActionFiredCallback(self, &TimelineComponentBase.onTimelineFinishedActionFired);

	if (self.context.onServer())
	{
		self.timeline.playbackFinishedCallback = delegate::method(TimelinePlaybackFinishedCallback, self,
			&TimelineComponentBase.onTimelinePlaybackFinished);

		// On the server we hook up the network interface CBs, so that entering/exiting
		// events etc. get picked up and sent to all the clients.
		self.timeline.networkHelper.enterEventCB = delegate::method(TimelineEventCallback, self,
			&TimelineComponentBase.onEventEnteredOnServer);
		self.timeline.networkHelper.exitEventCB = delegate::method(TimelineEventCallback, self,
			&TimelineComponentBase.onEventExitedOnServer);
	}
}

fn void TimelineComponentBase.tearDownCallbacks(&self)
{
	self.eventEnteredValue.clearValueChangedCallback();
	self.eventExitedValue.clearValueChangedCallback();

	self.playAction.clearActionFiredCallback();
	self.stopAction.clearActionFiredCallback();
	self.timelineFinishedAction.clearActionFiredCallback();

	if (self.context.onServer())
	{
		self.timeline.playbackFinishedCallback = {};
		self.timeline.networkHelper.enterEventCB = {};
		self.timeline.networkHelper.exitEventCB = {};
	}
}

fn void TimelineComponentBase.onTimelinePlaybackFinished(&self, bool skippedToEnd)
{
	basis::@assert(self.context.onServer());

	self.timelineFinishedAction.fire();

	if (!self.onTimelineFinishedScriptFunction.isNull())
	{
		self.onTimelineFinishedScriptFunction.prepareCall();
		self.onTimelineFinishedScriptFunction.setBoolParam(0, skippedToEnd);
		self.onTimelineFinishedScriptFunction.executeCall();
	}
}

fn void TimelineComponentBase.onEventEnteredOnServer(&self, uint eventIndex, bool skippedToEnd)
{
	basis::@assert(self.context.onServer());
	self.eventEnteredValue.set(packEventNetworkData(eventIndex, skippedToEnd));
}

fn void TimelineComponentBase.onEventExitedOnServer(&self, uint eventIndex, bool skippedToEnd)
{
	basis::@assert(self.context.onServer());
	self.eventExitedValue.set(packEventNetworkData(eventIndex, skippedToEnd));
}

fn void TimelineComponentBase.onEventEnteredValue(&self, uint netData, bool localChange, double valueTime)
{
	uint eventIndex;
	bool skippingTimeline;
	unpackEventNetworkData(netData, &eventIndex, &skippingTimeline);

	if (self.context.onClient())
	{
		self.timeline.enterEvent(eventIndex, skippingTimeline);
	}
}

fn void TimelineComponentBase.onEventExitedValue(&self, uint netData, bool localChange, double valueTime)
{
	uint eventIndex;
	bool skippingTimeline;
	unpackEventNetworkData(netData, &eventIndex, &skippingTimeline);

	if (self.context.onClient())
	{
		self.timeline.exitEvent(eventIndex, skippingTimeline);
	}
}

fn void TimelineComponentBase.onPlayActionFired(&self, bool localChange, double valueTime)
{
	if (self.context.onClient())
	{
		self.clientPlaying = true;

		if (self.enableCinematicInput)
		{
			basis::input::addGameInputContextToFront(ghl::input::InputContextID.CINEMATIC_CONTROLS);
		}
	}
	else
	{
		self.timeline.play();
	}
}

fn void TimelineComponentBase.onStopActionFired(&self, bool localChange, double valueTime)
{
	if (self.context.onClient())
	{
		self.clientPlaying = false;

		if (self.enableCinematicInput)
		{
			basis::input::removeGameInputContext(ghl::input::InputContextID.CINEMATIC_CONTROLS);
		}

		self.releaseManagedSounds();
	}
	else
	{
		self.timeline.stop();
	}
}

fn void TimelineComponentBase.onTimelineFinishedActionFired(&self, bool localChange, double valueTime)
{
	if (self.context.onClient())
	{
		self.clientPlaying = false;

		if (self.enableCinematicInput)
		{
			basis::input::removeGameInputContext(ghl::input::InputContextID.CINEMATIC_CONTROLS);
		}

		self.releaseManagedSounds();
	}
}

fn void TimelineComponentBase.releaseManagedSounds(&self)
{
	foreach (&sound : self.managedSounds)
	{
		sound.release();
	}
	self.managedSounds.clear();
}

//----------------------------------------------------

// The event index goes in the low 16 bits, the skip flag in bit 16.
fn uint packEventNetworkData(uint eventIndex, bool skippedToEnd) @local
{
	return (eventIndex & 0xFFFF) | (skippedToEnd ? 1u << 16 : 0u);
}

fn void unpackEventNetworkData(uint netData, uint* eventIndex, bool* skippedToEnd) @local
{
	*eventIndex = netData & 0xFFFF;
	*skippedToEnd = ((netData >> 16) & 1) == 1;
}
