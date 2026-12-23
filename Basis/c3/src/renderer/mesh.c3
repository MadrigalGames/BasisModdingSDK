// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::mesh;
import basis;
import basis::bindings;

struct MeshPtr
{
	CppPtr cppPtr;
}

fn char MeshPtr.getLodLevelCount(&self)
{
	return api::mesh_getLodLevelCount(self.cppPtr);
}

fn LodLevelPtr MeshPtr.getLodLevel(&self, char lodLevelIndex)
{
	LodLevelPtr lodLevel = { .cppPtr = api::mesh_getLodLevel(self.cppPtr, lodLevelIndex) };
	return lodLevel;
}

fn void MeshPtr.addRef(&self)
{
	api::mesh_addRef(self.cppPtr);
}

fn void MeshPtr.release(&self)
{
	api::mesh_release(self.cppPtr);
}

fn void MeshPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct LodLevelPtr
{
	CppPtr cppPtr;
}

fn char LodLevelPtr.getSubMeshCount(&self)
{
	return api::meshLodLevel_getSubMeshCount(self.cppPtr);
}

fn void LodLevelPtr.setSubMeshCount(&self, char count)
{
	api::meshLodLevel_setSubMeshCount(self.cppPtr, count);
}

fn SubMeshPtr LodLevelPtr.getSubMesh(&self, char subMeshIndex)
{
	SubMeshPtr subMesh = { .cppPtr = api::meshLodLevel_getSubMesh(self.cppPtr, subMeshIndex) };
	return subMesh;
}

fn Aabb LodLevelPtr.getBounds(&self)
{
	Aabb bounds = { .hasPoints = true };
	api::meshLodLevel_getBounds(self.cppPtr, &bounds.min, &bounds.max);
	return bounds;
}

fn void LodLevelPtr.setBounds(&self, Aabb bounds)
{
	api::meshLodLevel_setBounds(self.cppPtr, &bounds.min, &bounds.max);
}

//----------------------------------------------------

struct SubMeshPtr
{
	CppPtr cppPtr;
}

fn VertexFormatType SubMeshPtr.getVertexFormatType(&self)
{
	return (VertexFormatType)api::meshSubMesh_getVertexFormatType(self.cppPtr);
}

fn uint SubMeshPtr.getVertexCount(&self)
{
	return api::meshSubMesh_getVertexCount(self.cppPtr);
}

fn void SubMeshPtr.setVertexCount(&self, uint count)
{
	api::meshSubMesh_setVertexCount(self.cppPtr, count);
}

fn uint SubMeshPtr.getIndexCount(&self)
{
	return api::meshSubMesh_getIndexCount(self.cppPtr);
}

fn void SubMeshPtr.setIndexCount(&self, uint count)
{
	api::meshSubMesh_setIndexCount(self.cppPtr, count);
}

// Points into the C++ mesh data.
fn char[] SubMeshPtr.getVertices(&self)
{
	uint bufferSize;
	char* buffer = api::meshSubMesh_getVertices(self.cppPtr, &bufferSize);
	return buffer[:bufferSize];
}

// Points into the C++ mesh data.
fn ushort[] SubMeshPtr.getIndices(&self)
{
	uint bufferSize;
	ushort* buffer = api::meshSubMesh_getIndices(self.cppPtr, &bufferSize);
	return buffer[:bufferSize];
}
