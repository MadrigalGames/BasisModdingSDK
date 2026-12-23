// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::components::vehicle_controller_component;
import basis;

struct VehicleControllerComponent @Component("vhl.VehicleControllerComponent")
{
	GameObjectComponent context;

	VehicleControllerPtr controller;
	PhysicsActorPtr chassisRB;
}

//----------------------------------------------------

fn void VehicleControllerComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
}

fn void VehicleControllerComponent.destroy(&self)
{
	self.destroyController();
}

//----------------------------------------------------

fn void VehicleControllerComponent.createController(
	&self,
	VehicleControllerDescription* controllerDesc,
	VehicleControllerType controllerType,
	PhysicsActorPtr chassisRigidBody)
{
	VehicleControllerDescription descCopy = *controllerDesc;
	descCopy.chassisRigidBody = chassisRigidBody;

	self.chassisRB = chassisRigidBody;

	self.chassisRB.addRef();
	self.chassisRB.setMassData(descCopy.chassisMass, descCopy.chassisCenterOfMass);

	PhysicsEnginePtr physicsEngine = self.context.getPhysicsEngine();
	self.controller = physicsEngine.createVehicleController(&descCopy, controllerType);

	if (controllerType != VehicleControllerType.TYPE_NO_DRIVE)
	{
		self.controller.forceGearChange(VehicleGear.GEAR_1);
	}

	PhysicsScenePtr scene = self.context.getPrimaryPhysicsScene();
	scene.addVehicleController(self.controller);
}

fn void VehicleControllerComponent.recreateController(&self, VehicleControllerDescription* controllerDesc)
{
	basis::@assert(!self.controller.isNull());
	basis::@assert(!self.chassisRB.isNull());

	VehicleControllerDescription descCopy = *controllerDesc;
	descCopy.chassisRigidBody = self.chassisRB;

	self.chassisRB.setMassData(descCopy.chassisMass, descCopy.chassisCenterOfMass);

	self.controller.reinit(&descCopy);
}

fn void VehicleControllerComponent.destroyController(&self)
{
	if (!self.controller.isNull())
	{
		PhysicsScenePtr scene = self.context.getPrimaryPhysicsScene();
		scene.removeVehicleController(self.controller);
		self.controller.releaseAndZero();
	}

	if (!self.chassisRB.isNull())
	{
		self.chassisRB.releaseAndZero();
	}
}

//----------------------------------------------------

struct SaveState @local
{
	VehicleDynamicState dynamic;
}

fn SaveState VehicleControllerComponent.captureState(&self)
{
	SaveState state;

	if (self.controller.isNull())
	{
		state.dynamic.init();
		return state;
	}

	state.dynamic = self.controller.getDynamicState();
	return state;
}

fn void? VehicleControllerComponent.restoreState(&self, SaveState state)
{
	if (self.controller.isNull()) return;

	self.controller.setDynamicState(state.dynamic);
}
