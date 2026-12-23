// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_set_screen_color_event;
import basis;
import basis::renderer::screen_fade;
import ghl::timeline_event;

struct TimelineSetScreenColorEvent
{
	Allocator allocator;
	TimelineEventData eventData;
	Color color;
	bool clearOnExit;
}

//----------------------------------------------------

fn TimelineEventInterface init(Allocator allocator, float startTime, float duration, bool onClient, Color color, bool clearOnExit)
{
	TimelineSetScreenColorEvent* evt = alloc::new(allocator, TimelineSetScreenColorEvent, {
		.allocator = allocator,
		.eventData = { startTime, duration, onClient },
		.color = color,
		.clearOnExit = clearOnExit,
	});
	return timeline_event::make{TimelineSetScreenColorEvent}(evt);
}

fn void TimelineSetScreenColorEvent.destroy(&self)
{
	alloc::free(self.allocator, self);
}

//----------------------------------------------------

fn void TimelineSetScreenColorEvent.enter(&self, bool skippingTimeline)
{
	if (self.eventData.onClient)
	{
		screen_fade::setColor(self.color);
	}
}

fn void TimelineSetScreenColorEvent.exit(&self, bool skippingTimeline)
{
	if (self.eventData.onClient && self.clearOnExit)
	{
		screen_fade::clear();
	}
}

//----------------------------------------------------

fn void? TimelineSetScreenColorEvent.restoreState(&self, float timeIntoEvent)
{
	if (self.eventData.onClient)
	{
		screen_fade::setColor(self.color);
	}
}
