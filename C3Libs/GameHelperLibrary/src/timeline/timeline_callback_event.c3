// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_callback_event;
import basis;
import ghl::timeline_event;

// An event type which executes a callback without any parameters.
struct TimelineCallbackEvent
{
	Allocator allocator;
	TimelineEventData eventData;
	VoidDelegate0 callback;
}

// An event type which executes a callback with a data parameter.
struct TimelineCallbackWithDataEvent <Data>
{
	Allocator allocator;
	TimelineEventData eventData;
	VoidDelegate1{Data*} callback;
	Data data;
}

//----------------------------------------------------

fn TimelineEventInterface init(Allocator allocator, float time, bool onClient, VoidDelegate0 callback)
{
	TimelineCallbackEvent* evt = alloc::new(allocator, TimelineCallbackEvent, {
		.allocator = allocator,
		.eventData = { time, -1.0f, onClient },
		.callback = callback,
	});
	return timeline_event::make{TimelineCallbackEvent}(evt);
}

fn void TimelineCallbackEvent.destroy(&self)
{
	alloc::free(self.allocator, self);
}

fn void TimelineCallbackEvent.enter(&self, bool skippingTimeline)
{
	if (self.callback.isBound())
	{
		self.callback.call();
	}
}

//----------------------------------------------------

fn TimelineEventInterface initWithData(Allocator allocator, float time, bool onClient, VoidDelegate1{Data*} callback, Data data) <Data>
{
	TimelineCallbackWithDataEvent{Data}* evt = alloc::new(allocator, TimelineCallbackWithDataEvent{Data}, {
		.allocator = allocator,
		.eventData = { time, -1.0f, onClient },
		.callback = callback,
		.data = data,
	});
	return timeline_event::make{TimelineCallbackWithDataEvent{Data}}(evt);
}

fn void TimelineCallbackWithDataEvent.destroy(&self)
{
	alloc::free(self.allocator, self);
}

fn void TimelineCallbackWithDataEvent.enter(&self, bool skippingTimeline)
{
	if (self.callback.isBound())
	{
		self.callback.call(&self.data);
	}
}
