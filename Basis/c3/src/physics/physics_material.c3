// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_material;
import basis;
import basis::bindings;

// Note! Keep in sync with the C++ side.
constset PhysicsMaterialType : int
{
	OBJECT = 0,
	ENVIRONMENT = 1,
	TRIGGER = 2,
	VEHICLE_WHEEL = 3,
	VEHICLE_WHEEL_SWEPT = 4,
	VEHICLE_CHASSIS = 5,
	CHARACTER = 6,
	GHOST = 7,

	// These groups behave like Object, but they ignore collisions between objects within the same group.
	OBJECT_IGNORE_INTERNAL_COLLISIONS_1 = 8,
	OBJECT_IGNORE_INTERNAL_COLLISIONS_2 = 9,
}

struct PhysicsMaterialPtr
{
	CppPtr cppPtr;
}

fn PhysicsMaterialPtr createMaterial(
	CppPtr physicsEnginePtr,
	PhysicsMaterialType materialType,
	float staticFriction,
	float dynamicFriction,
	float restitution,
	bool drivable,
	bool walkable)
{
	return {
		.cppPtr = api::physicsMaterial_createMaterial(
			physicsEnginePtr,
			(int)materialType,
			staticFriction,
			dynamicFriction,
			restitution,
			drivable,
			walkable),
	};
}

fn bool PhysicsMaterialPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsMaterialPtr.addRef(&self)
{
	api::physicsMaterial_addRef(self.cppPtr);
}

fn void PhysicsMaterialPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsMaterial_release(self.cppPtr);
	}
}

fn void PhysicsMaterialPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

fn BasePhysicsMaterialName PhysicsMaterialPtr.getBasePhysicsMaterialName(&self)
{
	return (BasePhysicsMaterialName)api::physicsMaterial_getBasePhysicsMaterialName(self.cppPtr);
}

fn bool PhysicsMaterialPtr.isDrivable(&self)
{
	return api::physicsMaterial_isDrivable(self.cppPtr);
}
