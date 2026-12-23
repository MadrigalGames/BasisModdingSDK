// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::mesh_geometry;
import basis;
import basis::bindings;
import basis::binary_stream;

alias IndexType = ushort;

struct MeshGeometryPtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

fn MeshGeometryPtr newGeometry()
{
	return { .cppPtr = api::meshGeometry_newGeometry(), .ownsMemory = true };
}

fn void MeshGeometryPtr.deinit(&self)
{
	if (self.ownsMemory) api::meshGeometry_deleteGeometry(self.cppPtr);

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool MeshGeometryPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void MeshGeometryPtr.clear(&self)
{
	api::meshGeometry_clear(self.cppPtr);
}

fn MeshGeometryLodLevelPtr MeshGeometryPtr.addLodLevel(&self)
{
	MeshGeometryLodLevelPtr lodLevel = { .cppPtr = api::meshGeometry_addLodLevel(self.cppPtr) };
	return lodLevel;
}

fn MeshGeometryLodLevelPtr MeshGeometryPtr.getLodLevel(&self, char lodLevelIndex)
{
	MeshGeometryLodLevelPtr lodLevel = { .cppPtr = api::meshGeometry_getLodLevel(self.cppPtr, lodLevelIndex) };
	return lodLevel;
}

fn char MeshGeometryPtr.getLodLevelCount(&self)
{
	return api::meshGeometry_getLodLevelCount(self.cppPtr);
}

//----------------------------------------------------

struct MeshGeometryLodLevelPtr
{
	CppPtr cppPtr;
}

fn void MeshGeometryLodLevelPtr.clear(&self)
{
	api::meshGeometryLodLevel_clear(self.cppPtr);
}

fn MeshGeometrySubMeshPtr MeshGeometryLodLevelPtr.addSubMesh(&self, VertexFormatType vertexFormatType)
{
	MeshGeometrySubMeshPtr subMesh = { .cppPtr = api::meshGeometryLodLevel_addSubMesh(self.cppPtr, (int)vertexFormatType) };
	return subMesh;
}

fn MeshGeometrySubMeshPtr MeshGeometryLodLevelPtr.getSubMesh(&self, char subMeshIndex)
{
	MeshGeometrySubMeshPtr subMesh = { .cppPtr = api::meshGeometryLodLevel_getSubMesh(self.cppPtr, subMeshIndex) };
	return subMesh;
}

fn char MeshGeometryLodLevelPtr.getSubMeshCount(&self)
{
	return api::meshGeometryLodLevel_getSubMeshCount(self.cppPtr);
}

//----------------------------------------------------

struct MeshGeometrySubMeshPtr
{
	CppPtr cppPtr;
}

fn void MeshGeometrySubMeshPtr.clear(&self)
{
	api::meshGeometrySubMesh_clear(self.cppPtr);
}

fn void MeshGeometrySubMeshPtr.addIndex(&self, IndexType index)
{
	api::meshGeometrySubMesh_addIndex(self.cppPtr, index);
}

// Accepts any integer type, the value must fit in an IndexType.
macro void MeshGeometrySubMeshPtr.addIndexAny(&self, index)
{
	self.addIndex((IndexType)index);
}

fn void MeshGeometrySubMeshPtr.addFace(&self, IndexType index0, IndexType index1, IndexType index2)
{
	api::meshGeometrySubMesh_addFace(self.cppPtr, index0, index1, index2);
}

// Accepts any integer types, the values must fit in an IndexType.
macro void MeshGeometrySubMeshPtr.addFaceAny(&self, index0, index1, index2)
{
	self.addFace((IndexType)index0, (IndexType)index1, (IndexType)index2);
}

// vertex is one of the vertex_formats types.
macro void MeshGeometrySubMeshPtr.addVertex(&self, vertex)
{
	char[128] buffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
	stream.put($Typeof(vertex), vertex);
	api::meshGeometrySubMesh_addVertex(self.cppPtr, &buffer[0], (uint)stream.cursorPosition);
}

fn VertexFormatType MeshGeometrySubMeshPtr.getVertexFormatType(&self)
{
	return (VertexFormatType)api::meshGeometrySubMesh_getVertexFormatType(self.cppPtr);
}

fn uint MeshGeometrySubMeshPtr.getVertexCount(&self)
{
	return api::meshGeometrySubMesh_getVertexCount(self.cppPtr);
}

fn uint MeshGeometrySubMeshPtr.getIndexCount(&self)
{
	return api::meshGeometrySubMesh_getIndexCount(self.cppPtr);
}
