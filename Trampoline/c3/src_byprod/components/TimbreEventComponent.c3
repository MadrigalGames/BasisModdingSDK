// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::components::timbre_event_component;
import basis;
import basis::alloc_string;
import basis::debug_overlay;
import basis::exposed_properties;
import byprod;

struct TimbreEventComponent @Component("timbre.TimbreEventComponent")
{
	GameObjectComponent context;

	EventDescriptionPtr eventDesc;
	EventInstancePtr eventInstance;

	AllocString eventPath @Exposed("", "");
	ExposedLayoutItem play @ExposedButton("Play", "Play", "");
	ExposedLayoutItem stop @ExposedButton("Stop", "Stop", "");
	bool autoPlay @Exposed(false, "");
	bool autoPause @Exposed(true, "");
	TickLevel autoPauseTickLevel @Exposed(TickLevel.PARTIAL, "");
}

//----------------------------------------------------

fn void TimbreEventComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
	self.eventPath.init(context.allocator);
}

fn void TimbreEventComponent.destroy(&self)
{
	if (!self.eventInstance.isNull())
	{
		self.eventInstance.stop();
		self.eventInstance.releaseAndZero();
	}

	self.eventPath.deinit();
}

fn void TimbreEventComponent.onObjectCreated(&self)
{
	if (!self.context.inEditor() && self.autoPlay)
	{
		self.playEvent();
	}
}

fn void TimbreEventComponent.update(&self, float deltaTime)
{
	if (!self.eventInstance.isNull() && self.eventInstance.getState() == PlaybackState.PLAYING)
	{
		self.eventInstance.set3DParameters(self.context.transform.getPosition(), vec3::ZERO);
	}
}

fn void TimbreEventComponent.editorButtonActionExecuted(&self, String buttonActionID)
{
	switch (buttonActionID)
	{
		case "play":
			self.playEvent();
		case "stop":
			self.stopEvent();
	}
}

fn bool TimbreEventComponent.isExposedPropertyVisible(&self, String propertyName)
{
	if (propertyName == "autoPauseTickLevel") return self.autoPause;

	return true;
}

//----------------------------------------------------

fn void TimbreEventComponent.playEvent(&self)
{
	if (!self.eventInstance.isNull())
	{
		self.eventInstance.stop();
		self.eventInstance.releaseAndZero();
	}

	self.eventDesc = sound_manager::getEventDesc(self.eventPath.str());

	if (self.eventDesc.isNull())
	{
		debug_overlay::debugWarning("Cannot play. No byProd event with path \"%s\".", self.eventPath.str());
		return;
	}

	self.eventInstance = self.autoPause
		? self.eventDesc.createInstanceWithAutoPauseTickLevel(self.autoPauseTickLevel)
		: self.eventDesc.createInstance(false);

	self.eventInstance.set3DParameters(self.context.transform.getPosition(), vec3::ZERO);
	self.eventInstance.start();
}

fn void TimbreEventComponent.stopEvent(&self)
{
	if (!self.eventInstance.isNull() && self.eventInstance.getState() == PlaybackState.PLAYING)
	{
		self.eventInstance.stop();
	}
}

fn void TimbreEventComponent.stopEventViaSignal(&self)
{
	// We are assuming that the event follows the standard of having a "Stop" signal that
	// stops it (perhaps after playing some sort of outro).
	if (!self.eventInstance.isNull() && self.eventInstance.getState() == PlaybackState.PLAYING)
	{
		self.eventInstance.sendSignal("Stop");
	}
}
