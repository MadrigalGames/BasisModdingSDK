// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_convexmesh;
import basis;
import basis::bindings;

struct PhysicsConvexMeshPtr
{
	CppPtr cppPtr;
}

fn bool PhysicsConvexMeshPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsConvexMeshPtr.addRef(&self)
{
	api::physicsConvexMesh_addRef(self.cppPtr);
}

fn void PhysicsConvexMeshPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsConvexMesh_release(self.cppPtr);
	}
}

fn void PhysicsConvexMeshPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
