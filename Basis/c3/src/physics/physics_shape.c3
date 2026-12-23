// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_shape;
import basis;
import basis::bindings;

constset ShapeType : int
{
	BOX = 0,
	SPHERE = 1,
	CAPSULE = 2,
	CYLINDER = 3, // Cylinder with central axis align with the Y axis.
	CYLINDER_X = 4, // Cylinder with central axis align with the X axis.
	CYLINDER_Z = 5, // Cylinder with central axis align with the Z axis.
	PLANE = 6,
	CONVEX_HULL = 7,
	TRI_MESH = 8,
}

struct PhysicsShapePtr
{
	CppPtr cppPtr;
}

fn bool PhysicsShapePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsShapePtr.addRef(&self)
{
	api::physicsShape_addRef(self.cppPtr);
}

fn void PhysicsShapePtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsShape_release(self.cppPtr);
	}
}

fn void PhysicsShapePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
