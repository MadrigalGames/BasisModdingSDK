// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::render_scene;
import basis;
import basis::bindings;

constset RayCastHitGroup : uint
{
	NONE = 0,
	MESH = 1 << 0,
	EDITOR_ICON = 1 << 1,
	TERRAIN = 1 << 2,
	DECAL = 1 << 3,
	LIGHT_PROBE = 1 << 4,
	ALL = (1 << 0) | (1 << 1) | (1 << 2) | (1 << 3) | (1 << 4),
}

struct RayCastResult
{
	Vec3 hitPoint;
	Vec3 hitPointNormal;
	CppPtr hitObject;
}

fn RenderablePtr RayCastResult.getHitRenderable(&self)
{
	RenderablePtr renderable = { .cppPtr = self.hitObject };
	return renderable;
}

//----------------------------------------------------

struct RenderScenePtr
{
	CppPtr cppPtr;
}

fn SceneNodePtr RenderScenePtr.getRootSceneNode(&self)
{
	SceneNodePtr node = { .cppPtr = api::renderScene_getRootSceneNode(self.cppPtr) };
	return node;
}

fn void RenderScenePtr.destroySceneNode(&self, SceneNodePtr sceneNode)
{
	api::renderScene_destroySceneNode(self.cppPtr, sceneNode.cppPtr);
}

//----------------------------------------------------

fn CameraPtr RenderScenePtr.createCamera(&self)
{
	CameraPtr camera = { .cppPtr = api::renderScene_createCamera(self.cppPtr) };
	return camera;
}

fn void RenderScenePtr.destroyCamera(&self, CameraPtr camera)
{
	api::renderScene_destroyCamera(self.cppPtr, camera.cppPtr);
}

//----------------------------------------------------

const sz MAX_MESH_INSTANCE_MATERIALS @local = 8;

fn MeshInstancePtr RenderScenePtr.createDynamicMeshInstance(&self, MeshPtr mesh, MaterialPtr[] materials)
{
	basis::@assert(materials.len <= MAX_MESH_INSTANCE_MATERIALS);
	CppPtr[MAX_MESH_INSTANCE_MATERIALS] materialPtrs;
	foreach (i, material : materials) materialPtrs[i] = material.cppPtr;

	MeshInstancePtr instance = { .cppPtr = api::renderScene_createDynamicMeshInstance(self.cppPtr, mesh.cppPtr, &materialPtrs[0], (uint)materials.len) };
	return instance;
}

fn MeshInstancePtr RenderScenePtr.createStaticMeshInstance(&self, MeshPtr mesh, MaterialPtr[] materials, bool addToBVH)
{
	basis::@assert(materials.len <= MAX_MESH_INSTANCE_MATERIALS);
	CppPtr[MAX_MESH_INSTANCE_MATERIALS] materialPtrs;
	foreach (i, material : materials) materialPtrs[i] = material.cppPtr;

	MeshInstancePtr instance = { .cppPtr = api::renderScene_createStaticMeshInstance(self.cppPtr, mesh.cppPtr, &materialPtrs[0], (uint)materials.len, addToBVH) };
	return instance;
}

fn void RenderScenePtr.destroyMeshInstance(&self, MeshInstancePtr meshInstance)
{
	api::renderScene_destroyMeshInstance(self.cppPtr, meshInstance.cppPtr);
}

//----------------------------------------------------

fn bool RenderScenePtr.castRay(&self, Vec3 rayOrigin, Vec3 rayDirection, uint hitGroupMask, bool onlyAABB, RayCastResult* result)
{
	RendererInteropRayCastResult interopResult;
	if (api::renderScene_castRay(self.cppPtr, &rayOrigin, &rayDirection, &interopResult, hitGroupMask, onlyAABB ? 1 : 0) != 1) return false;

	result.hitPoint = interopResult.hitPoint;
	result.hitPointNormal = interopResult.hitPointNormal;
	result.hitObject = (CppPtr)interopResult.hitObject;
	return true;
}

//----------------------------------------------------

fn TireTrackRendererPtr RenderScenePtr.getTireTrackRenderer(&self)
{
	TireTrackRendererPtr tireTrackRenderer = { .cppPtr = api::renderScene_getTireTrackRenderer(self.cppPtr) };
	return tireTrackRenderer;
}
