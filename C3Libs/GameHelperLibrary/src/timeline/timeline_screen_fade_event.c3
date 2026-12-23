// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_screen_fade_event;
import basis;
import basis::renderer::screen_fade;
import ghl::timeline_event;

struct TimelineFadeScreenColorEvent
{
	Allocator allocator;
	TimelineEventData eventData;
	Color fromColor;
	Color toColor;
	bool clearOnExit;

	float fadeTimeElapsed;
}

//----------------------------------------------------

fn TimelineEventInterface init(
	Allocator allocator,
	float startTime,
	float duration,
	bool onClient,
	Color fromColor,
	Color toColor,
	bool clearOnExit)
{
	TimelineFadeScreenColorEvent* evt = alloc::new(allocator, TimelineFadeScreenColorEvent, {
		.allocator = allocator,
		.eventData = { startTime, duration, onClient },
		.fromColor = fromColor,
		.toColor = toColor,
		.clearOnExit = clearOnExit,
	});
	return timeline_event::make{TimelineFadeScreenColorEvent}(evt);
}

fn void TimelineFadeScreenColorEvent.destroy(&self)
{
	alloc::free(self.allocator, self);
}

//----------------------------------------------------

// We don't use screen_fade::fade() here since that system doesn't care about the timeline's
// play, pause etc. states.

fn void TimelineFadeScreenColorEvent.enter(&self, bool skippingTimeline)
{
	if (self.eventData.onClient)
	{
		self.fadeTimeElapsed = 0.0f;
	}
}

fn void TimelineFadeScreenColorEvent.exit(&self, bool skippingTimeline)
{
	if (self.eventData.onClient)
	{
		if (self.clearOnExit)
		{
			screen_fade::clear();
		}

		if (skippingTimeline && !self.clearOnExit)
		{
			screen_fade::setColor(self.toColor);
		}
	}
}

fn void TimelineFadeScreenColorEvent.tick(&self, float tickDeltaTime)
{
	if (self.eventData.onClient)
	{
		self.fadeTimeElapsed += tickDeltaTime;
		self.setFadedColor();
	}
}

fn void TimelineFadeScreenColorEvent.setFadedColor(&self)
{
	float duration = self.eventData.duration;
	float r = math::remapFloat(self.fadeTimeElapsed, 0.0f, duration, self.fromColor.r, self.toColor.r);
	float g = math::remapFloat(self.fadeTimeElapsed, 0.0f, duration, self.fromColor.g, self.toColor.g);
	float b = math::remapFloat(self.fadeTimeElapsed, 0.0f, duration, self.fromColor.b, self.toColor.b);
	float a = math::remapFloat(self.fadeTimeElapsed, 0.0f, duration, self.fromColor.a, self.toColor.a);

	screen_fade::setColor({ (char)r, (char)g, (char)b, (char)a });
}

//----------------------------------------------------

// The fade's progress is the time into the event, so nothing else is kept.
fn void? TimelineFadeScreenColorEvent.restoreState(&self, float timeIntoEvent)
{
	if (self.eventData.onClient)
	{
		self.fadeTimeElapsed = timeIntoEvent;
		self.setFadedColor();
	}
}
