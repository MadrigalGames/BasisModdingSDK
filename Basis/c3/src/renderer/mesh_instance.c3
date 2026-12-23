// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::mesh_instance;
import basis;
import basis::bindings;

constset MeshInstanceFlags : int
{
	BLOCKS_NAV_MESH = 1 << 0,
	LIGHT_PROBE_VISUALIZATION = 1 << 1,
	RENDERED_USING_LIGHTMAP_GI = 1 << 2, // If set, this mesh uses lightmaps when rendered.
	RENDERED_USING_LIGHT_PROBE_GI = 1 << 3, // If set, this mesh uses light probes when rendered.
	AFFECTS_LIGHTMAP_GI = 1 << 4, // If set, this mesh affects lightmaps, ie. is visible when baking lightmaps.
	AFFECTS_LIGHT_PROBE_GI = 1 << 5, // If set, this mesh affects light probes, ie. is visible when baking light probes.
	EDITOR_ONLY_MESH = 1 << 6, // If set, this mesh is only visible in the editor, eg. waypoints.
}

struct MeshInstancePtr
{
	CppPtr cppPtr;
}

fn bool MeshInstancePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void MeshInstancePtr.setVisible(&self, bool visible)
{
	api::meshInstance_setVisible(self.cppPtr, visible);
}

fn bool MeshInstancePtr.isVisible(&self)
{
	return api::meshInstance_isVisible(self.cppPtr);
}

fn MaterialPtr MeshInstancePtr.getMaterial(&self, uint subMeshIndex)
{
	MaterialPtr material = { .cppPtr = api::meshInstance_getMaterial(self.cppPtr, subMeshIndex) };
	return material;
}

fn void MeshInstancePtr.setMaterial(&self, MaterialPtr material, uint subMeshIndex)
{
	api::meshInstance_setMaterial(self.cppPtr, material.cppPtr, subMeshIndex);
}

fn int MeshInstancePtr.getFlags(&self)
{
	return api::meshInstance_getFlags(self.cppPtr);
}

fn bool MeshInstancePtr.isFlagSet(&self, MeshInstanceFlags flag)
{
	return api::meshInstance_isFlagSet(self.cppPtr, (int)flag) == 1;
}

fn void MeshInstancePtr.setFlagValue(&self, MeshInstanceFlags flag, bool value)
{
	api::meshInstance_setFlagValue(self.cppPtr, (int)flag, value ? 1 : 0);
}

fn void MeshInstancePtr.updateLightProbeData(&self)
{
	api::meshInstance_updateLightProbeData(self.cppPtr);
}

fn bool MeshInstancePtr.isAttached(&self)
{
	return api::meshInstance_getParentSceneNode(self.cppPtr) != 0;
}

fn SceneNodePtr MeshInstancePtr.getParentSceneNode(&self)
{
	SceneNodePtr node = { .cppPtr = api::meshInstance_getParentSceneNode(self.cppPtr) };
	return node;
}

fn void MeshInstancePtr.setCullDistanceMultiplier(&self, float multiplier)
{
	api::meshInstance_setCullDistanceMultiplier(self.cppPtr, multiplier);
}

fn float MeshInstancePtr.getCullDistanceMultiplier(&self)
{
	return api::meshInstance_getCullDistanceMultiplier(self.cppPtr);
}
