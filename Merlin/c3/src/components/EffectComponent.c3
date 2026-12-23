// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::components::effect_component;
import basis;
import basis::alloc_string;
import basis::exposed_properties;
import merlin;

struct EffectComponent @Component("merlin.EffectComponent")
{
	GameObjectComponent context;

	EffectDescriptionPtr effectDesc;
	EffectInstancePtr effectInstance;

	AllocString effectPath @ExposedResourceRef(ResourceTypeID.RAW_DATA_FILE, "", "");
	bool autoStart @Exposed(true, "");
	bool letFinishOnParentDeath @Exposed(false, "");
	bool tickInPartialSimulation @Exposed(false, "");
	ExposedLayoutItem start @ExposedButton("Start", "Start", "");
	ExposedLayoutItem stop @ExposedButton("Stop", "Stop", "");
	ExposedLayoutItem stopAndLetFinish @ExposedButton("Stop and let finish", "Stop", "");
}

//----------------------------------------------------

fn void EffectComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
	self.effectPath.init(context.allocator);
	self.autoStart = true;
}

//----------------------------------------------------

fn void EffectComponent.destroy(&self)
{
	if (self.letFinishOnParentDeath)
	{
		self.stopEffectAndLetFinish();
	}
	else
	{
		self.stopEffect();
	}

	self.effectPath.deinit();
}

fn void EffectComponent.onObjectCreated(&self)
{
	if (!self.context.inEditor() && self.autoStart)
	{
		self.startEffect();
	}
}

fn void EffectComponent.update(&self, float deltaTime)
{
	if (!self.effectInstance.isNull())
	{
		SceneNodePtr sceneNode = self.context.transform.getRenderSceneNode();
		Mat43 worldMatrix = mat43::fromOrientationPosition(sceneNode.getOrientation(), sceneNode.getPosition());
		self.effectInstance.setTransform(worldMatrix);
	}
}

fn void EffectComponent.editorButtonActionExecuted(&self, String buttonActionID)
{
	switch (buttonActionID)
	{
		case "start":
			self.startEffect();
		case "stop":
			self.stopEffect();
		case "stopAndLetFinish":
			self.stopEffectAndLetFinish();
	}
}

//----------------------------------------------------

fn void EffectComponent.startEffect(&self)
{
	if (!self.effectInstance.isNull())
	{
		self.effectInstance.stop();
		self.effectInstance.releaseAndZero();
	}

	self.effectDesc = merlin::loadEffect(self.effectPath.str());

	if (self.effectDesc.isNull()) return;

	Mat43 worldMatrix = self.context.transform.getWorldMatrix();
	self.effectInstance = self.effectDesc.createInstance(worldMatrix, true);

	self.effectInstance.setTickInPartialSimulation(self.tickInPartialSimulation);
}

fn void EffectComponent.stopEffect(&self)
{
	if (!self.effectInstance.isNull())
	{
		self.effectInstance.stop();
		self.effectInstance.releaseAndZero();
	}
}

fn void EffectComponent.stopEffectAndLetFinish(&self)
{
	if (!self.effectInstance.isNull())
	{
		self.effectInstance.stopEmitting();
		self.effectInstance.releaseWhenFinishedAndZero();
	}
}
