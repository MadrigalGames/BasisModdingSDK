// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl;
import basis;
import ghl::timeline;
import ghl::timeline_callback_event;
import ghl::timeline_event;
import ghl::timeline_noop_event;
import ghl::timeline_screen_fade_event;
import ghl::timeline_set_screen_color_event;
import ghl::timeline_test_event;

alias TimelineCallbackWithUszEvent @local = TimelineCallbackWithDataEvent{usz}; // Add more data types if needed...

// Re-points the event vtables of the GHL timeline event types after a hot reload. A game with
// its own event types fixes those up as well, and calls this for the GHL ones.
fn void fixupEventVTables(Timeline* timeline)
{
	foreach (&e : timeline.events)
	{
		timeline_event::fixupVTable{TimelineTestEvent}(&e.iface);
		timeline_event::fixupVTable{TimelineCallbackEvent}(&e.iface);
		timeline_event::fixupVTable{TimelineCallbackWithUszEvent}(&e.iface);
		timeline_event::fixupVTable{TimelineNoopEvent}(&e.iface);
		timeline_event::fixupVTable{TimelineSetScreenColorEvent}(&e.iface);
		timeline_event::fixupVTable{TimelineFadeScreenColorEvent}(&e.iface);
	}
}
