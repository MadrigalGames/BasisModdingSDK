// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::resources::resource_types;
import basis;
import basis::bindings;

//----------------------------------------------------

struct RawDataFilePtr
{
	CppPtr cppPtr;
}

fn bool RawDataFilePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn char[] RawDataFilePtr.getRawData(&self)
{
	InteropString data;
	api::resource_getRawData(self.cppPtr, &data);
	return data.ptr[:data.len];
}

fn void RawDataFilePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void RawDataFilePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void RawDataFilePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct JsonResourcePtr
{
	CppPtr cppPtr;
}

fn bool JsonResourcePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn String JsonResourcePtr.getJsonData(&self)
{
	InteropString data;
	api::resource_getRawData(self.cppPtr, &data);
	return basis::fromInteropString(&data);
}

fn void JsonResourcePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void JsonResourcePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void JsonResourcePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct MaterialResourcePtr
{
	CppPtr cppPtr;
}

fn bool MaterialResourcePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn MaterialPtr MaterialResourcePtr.getSharedMaterial(&self)
{
	MaterialPtr material = { .cppPtr = api::resource_getSharedMaterial(self.cppPtr) };
	return material;
}

fn void MaterialResourcePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void MaterialResourcePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void MaterialResourcePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct TextureResourcePtr
{
	CppPtr cppPtr;
}

fn bool TextureResourcePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void TextureResourcePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void TextureResourcePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void TextureResourcePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct MeshResourcePtr
{
	CppPtr cppPtr;
}

fn bool MeshResourcePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn MeshPtr MeshResourcePtr.getSharedMesh(&self)
{
	MeshPtr mesh = { .cppPtr = api::resource_getSharedMesh(self.cppPtr) };
	return mesh;
}

fn bool MeshResourcePtr.hasPhysicsMesh(&self)
{
	return api::resource_hasPhysicsMesh(self.cppPtr) == 1;
}

// Points into the resource's data.
fn char[] MeshResourcePtr.getPhysicsMeshData(&self)
{
	InteropString data;
	api::resource_getPhysicsMeshData(self.cppPtr, &data);
	return data.ptr[:data.len];
}

fn void MeshResourcePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void MeshResourcePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void MeshResourcePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

//----------------------------------------------------

struct CurveResourcePtr
{
	CppPtr cppPtr;
}

fn bool CurveResourcePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn float CurveResourcePtr.getYAtX(&self, float x)
{
	return api::resource_getCurveYAtX(self.cppPtr, x);
}

fn void CurveResourcePtr.addRef(&self)
{
	api::resource_addRef(self.cppPtr);
}

fn void CurveResourcePtr.release(&self)
{
	api::resource_release(self.cppPtr);
}

fn void CurveResourcePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
