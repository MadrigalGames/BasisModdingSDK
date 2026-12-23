// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::components::wheel_renderer_component;
import basis;
import basis::alloc_string;
import basis::resources::resource_manager;
import vhl::components::vehicle_controller_component;
import std::collections::fixedlist;

const sz MAX_WHEEL_COUNT @local = (sz)bindings::MAX_WHEEL_COUNT;

struct WheelVisuals
{
	MeshPtr mesh;
	MaterialPtr material;
	MeshInstancePtr meshInstance;
	SceneNodePtr sceneNode;
}

struct VehicleWheelRendererComponent @Component("vhl.VehicleWheelRendererComponent")
{
	GameObjectComponent context;

	VehicleControllerComponent* vehicleControllerComponent;
	VehicleControllerPtr vehicleController;
	FixedList{WheelVisuals, MAX_WHEEL_COUNT} wheelVisuals;
	bool wheelVisualsCreated;
}

//----------------------------------------------------

fn void VehicleWheelRendererComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
}

fn void VehicleWheelRendererComponent.destroy(&self)
{
	if (self.wheelVisualsCreated)
	{
		self.destroyWheelVisuals();
	}
}

//----------------------------------------------------

fn void VehicleWheelRendererComponent.onObjectCreated(&self)
{
	GameObjectPtr gameObject = self.context.getGameObject();

	self.vehicleControllerComponent = gameObject.getComponent(VehicleControllerComponent);
	basis::@assertd(self.vehicleControllerComponent != null, "Vehicle controller component not found.");

	self.vehicleController = self.vehicleControllerComponent.controller;
}

fn void VehicleWheelRendererComponent.tick(&self, float tickDeltaTime)
{
	foreach (i, &wheel : self.wheelVisuals)
	{
		VehicleWheelStateInfo wheelInfo = self.vehicleController.getWheelStateInfo(i);

		Vec3 pos = wheelInfo.localTransform.position;
		Quaternion ori = wheelInfo.localTransform.orientation;

		if (i % 2 != 0) // if side-right wheel
		{
			Quaternion rightWheelFlip = quaternion::IDENTITY;
			rightWheelFlip.setRotationY(basis::math::PI);
			ori = ori.concatenate(rightWheelFlip);
		}

		wheel.sceneNode.setPosition(pos);
		wheel.sceneNode.setOrientation(ori);
	}
}

fn void VehicleWheelRendererComponent.createWheels(&self, AllocString[] wheelMaterialPaths, AllocString[] wheelMeshPaths)
{
	if (self.wheelVisualsCreated)
	{
		self.destroyWheelVisuals();
	}

	self.createWheelVisuals(wheelMaterialPaths, wheelMeshPaths);
}

fn void VehicleWheelRendererComponent.setWheelVisible(&self, uint wheelIndex, bool visible)
{
	basis::@assert((sz)wheelIndex < self.wheelVisuals.len());
	WheelVisuals* wheel = &self.wheelVisuals[(sz)wheelIndex];
	wheel.meshInstance.setVisible(visible);
}

//----------------------------------------------------

fn void VehicleWheelRendererComponent.createWheelVisuals(&self, AllocString[] wheelMaterialPaths, AllocString[] wheelMeshPaths)
{
	basis::@assert(wheelMaterialPaths.len == wheelMeshPaths.len);

	RendererPtr renderer = self.context.getRenderer();
	RenderScenePtr renderScene = renderer.getPrimaryScene();

	MaterialResourcePtr[MAX_WHEEL_COUNT] matResources;
	MeshResourcePtr[MAX_WHEEL_COUNT] meshResources;

	GameObjectPtr go = self.context.getGameObject();

	for (sz i = 0; i < wheelMaterialPaths.len; ++i)
	{
		matResources[i] = resource_manager::acquireResource{MaterialResourcePtr}(wheelMaterialPaths[i].str());
		meshResources[i] = resource_manager::acquireResource{MeshResourcePtr}(wheelMeshPaths[i].str());

		MaterialPtr material = matResources[i].getSharedMaterial();
		MeshPtr mesh = meshResources[i].getSharedMesh();
		MeshInstancePtr meshInstance = renderScene.createDynamicMeshInstance(mesh, { material });
		SceneNodePtr parentNode = self.context.transform.getRenderSceneNode();
		SceneNodePtr sceneNode = parentNode.createChildNode();
		sceneNode.attachMeshInstance(meshInstance);

		meshInstance.setFlagValue(MeshInstanceFlags.RENDERED_USING_LIGHT_PROBE_GI, true);

		self.wheelVisuals.push({
			.mesh = mesh,
			.material = material,
			.meshInstance = meshInstance,
			.sceneNode = sceneNode,
		});

		go.addGameObjectMeshInstanceMapping(meshInstance);
	}

	// Remove references in a separate loop to keep the resources alive during the creation
	// of all wheels even if they all use the same resources.

	for (sz i = 0; i < wheelMaterialPaths.len; ++i)
	{
		matResources[i].release();
		meshResources[i].release();
	}

	self.wheelVisualsCreated = true;
}

fn void VehicleWheelRendererComponent.destroyWheelVisuals(&self)
{
	basis::@assert(self.wheelVisualsCreated);

	RendererPtr renderer = self.context.getRenderer();
	RenderScenePtr renderScene = renderer.getPrimaryScene();
	GameObjectPtr go = self.context.getGameObject();

	foreach (&wheel : self.wheelVisuals)
	{
		wheel.sceneNode.detachAll();

		go.removeGameObjectMeshInstanceMapping(wheel.meshInstance);

		renderScene.destroyMeshInstance(wheel.meshInstance);
		renderScene.destroySceneNode(wheel.sceneNode);

		wheel.mesh.release();
		wheel.material.release();
	}

	self.wheelVisuals.clear();
	self.wheelVisualsCreated = false;
}
