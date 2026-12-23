// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_trimesh;
import basis;
import basis::bindings;

struct PhysicsTriMeshPtr
{
	CppPtr cppPtr;
}

fn bool PhysicsTriMeshPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsTriMeshPtr.addRef(&self)
{
	api::physicsTriMesh_addRef(self.cppPtr);
}

fn void PhysicsTriMeshPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsTriMesh_release(self.cppPtr);
	}
}

fn void PhysicsTriMeshPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

fn uint PhysicsTriMeshPtr.getTriangleCount(&self)
{
	return api::physicsTriMesh_getTriangleCount(self.cppPtr);
}

fn void PhysicsTriMeshPtr.getTriangleVertices(&self, uint triangle, Vec3* p0, Vec3* p1, Vec3* p2)
{
	api::physicsTriMesh_getTriangleVertices(self.cppPtr, triangle, p0, p1, p2);
}

// Square distance between the point and the mesh, or 0.0 if the point is inside the object,
// or -1.0 if an error occurred (geometry type is not supported, or invalid pose).
// closestPoint and closestIndex may be null.
fn float PhysicsTriMeshPtr.pointDistance(&self, Vec3 point, PhysicsTransform meshTransform, Vec3* closestPoint, uint* closestIndex)
{
	return api::physicsTriMesh_pointDistance(
		self.cppPtr,
		&point,
		&meshTransform.position,
		&meshTransform.orientation,
		closestPoint,
		closestIndex);
}
