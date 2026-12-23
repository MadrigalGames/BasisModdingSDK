// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::components::attached_effect_component;
import basis;
import merlin;
import std::collections::object;
import std::encoding::json;

struct AttachedEffectComponent @Component("merlin.AttachedEffectComponent")
{
	GameObjectComponent context;
	BPProps* blueprintProperties;

	EffectDescriptionPtr effectDesc;
	EffectInstancePtr effectInstance;
}

struct BPProps @private
{
	AllocString effectPath;
	bool autoStart;
	bool letFinish;
}

fn void BPProps.init(&self, Allocator allocator)
{
	self.effectPath.init(allocator);
}

fn void BPProps.deinit(&self)
{
	self.effectPath.deinit();
}

fn void? BPProps.loadJSON(&self, String json)
{
	@pool()
	{
		Object* props = json::tparse(json)!;

		self.effectPath.set(json_helper::getStringMember(props, "effectPath"));
		self.autoStart = json_helper::getBoolMember(props, "autoStart");
		self.letFinish = json_helper::getBoolMember(props, "letFinish");
	};
}

//----------------------------------------------------

fn void AttachedEffectComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
}

//----------------------------------------------------

fn void AttachedEffectComponent.destroy(&self)
{
	if (!self.effectInstance.isNull())
	{
		if (self.blueprintProperties.letFinish)
		{
			self.effectInstance.stopEmitting();
			self.effectInstance.releaseWhenFinishedAndZero();
		}
		else
		{
			self.effectInstance.stop();
			self.effectInstance.releaseAndZero();
		}
	}
}

fn void AttachedEffectComponent.onObjectCreated(&self)
{
	basis::@assert(self.blueprintProperties != null);
	BPProps* bpProps = self.blueprintProperties;

	if (bpProps.effectPath.isEmpty()) return;

	self.effectDesc = merlin::loadEffect(bpProps.effectPath.str());

	if (self.effectDesc.isNull()) return;

	Mat43 worldMatrix = self.context.transform.getWorldMatrix();
	self.effectInstance = self.effectDesc.createInstance(worldMatrix, bpProps.autoStart);
}

fn void AttachedEffectComponent.update(&self, float deltaTime)
{
	if (!self.effectInstance.isNull())
	{
		SceneNodePtr sceneNode = self.context.transform.getRenderSceneNode();
		Mat43 worldMatrix = mat43::fromOrientationPosition(sceneNode.getOrientation(), sceneNode.getPosition());
		self.effectInstance.setTransform(worldMatrix);
	}
}
