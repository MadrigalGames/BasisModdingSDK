// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_test_event;
import basis;
import ghl::timeline_event;

struct TimelineTestEvent
{
	Allocator allocator;
	TimelineEventData eventData;
}

//----------------------------------------------------

fn TimelineEventInterface init(Allocator allocator, float startTime, float duration, bool onClient)
{
	TimelineTestEvent* evt = alloc::new(allocator, TimelineTestEvent, {
		.allocator = allocator,
		.eventData = { startTime, duration, onClient },
	});
	return timeline_event::make{TimelineTestEvent}(evt);
}

fn void TimelineTestEvent.destroy(&self)
{
	basis::printf("Destroying test event\n");
	alloc::free(self.allocator, self);
}

//----------------------------------------------------

fn void TimelineTestEvent.enter(&self, bool skippingTimeline)
{
	basis::printf("Entering test event, start time: %.2f\n", self.eventData.startTime);
}

fn void TimelineTestEvent.exit(&self, bool skippingTimeline)
{
	basis::printf("Exiting test event, duration: %.2f\n", self.eventData.duration);
}

fn void TimelineTestEvent.tick(&self, float tickDeltaTime)
{
	basis::printf("Ticking test event\n");
}

//----------------------------------------------------

// The event has no effect to pick up again.
fn void? TimelineTestEvent.restoreState(&self, float timeIntoEvent)
{
}
