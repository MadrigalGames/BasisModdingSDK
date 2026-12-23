// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::render_object;
import basis;
import basis::resources::resource_manager;

enum RenderObjectInstanceType : char
{
	MOVABLE, // Dynamic mesh instance (ie. it can be moved around).
	IMMOVABLE, // Static mesh instance (ie. it can be moved around (esp. in the editors) but it is supposed to be stationary in the game.
	IMMOVABLE_BVH, // Static mesh instance placed into the BVH (ie. it shouldn't be moved around without rebuilding the BVH).
}

struct ManualMeshData
{
	VertexFormatType vertexFormatType;
	uint vertexCount;
	uint indexCount;
}

// The mesh data can come from any of the following:
enum MeshSourceKind : char
{
	MESH_RESOURCE_PATH,
	MESH_GEOMETRY_MUTABLE,
	MESH_GEOMETRY_IMMUTABLE,
	MANUAL_MESH,
}

struct MeshSource
{
	MeshSourceKind kind;
	union
	{
		String meshResourcePath;
		MeshGeometryPtr meshGeometry; // Both geometry kinds.
		ManualMeshData manualMesh;
	}
}

// A helper struct for encapsulating the data needed to put a mesh instance into a render scene.
struct RenderObject
{
	RendererPtr renderer;
	RenderScenePtr renderScene;

	MeshPtr mesh;
	MaterialPtr material;
	MaterialResourcePtr materialResource;

	SceneNodePtr sceneNode;
	bool hasDedicatedNode;

	MeshInstancePtr meshInstance;
	RenderObjectInstanceType meshInstanceType;

	GameObjectPtr gameObject; // May be null.
}

//----------------------------------------------------

// The mesh instance is attached to parentNode, or the scene root node if parentNode is null. With
// createDedicatedNode set, a new child node is created under that node for the mesh instance,
// and destroyed again in deinit().
fn void RenderObject.init(
	&self,
	RendererPtr renderer,
	RenderObjectInstanceType meshInstanceType,
	MeshSource meshSource,
	String materialResourcePath,
	SceneNodePtr parentNode,
	bool createDedicatedNode,
	GameObjectPtr gameObject)
{
	*self = {
		.renderer = renderer,
		.renderScene = renderer.getPrimaryScene(),
		.hasDedicatedNode = createDedicatedNode,
		.gameObject = gameObject,
	};

	SceneNodePtr attachNode = parentNode.isNull() ? self.renderScene.getRootSceneNode() : parentNode;
	self.sceneNode = createDedicatedNode ? attachNode.createChildNode() : attachNode;

	self.initInternal(meshInstanceType, meshSource, materialResourcePath);
}

// Call this if the resources have been updated, to update the render object.
fn void RenderObject.reloadResources(&self)
{
	self.deinitMeshInstance();
	self.material.releaseAndZero();

	self.material = self.materialResource.getSharedMaterial();
	self.initMeshInstance();

	// TODO: If the mesh source is a mesh resource, refresh the mesh here too.
}

fn void RenderObject.deinit(&self)
{
	if (!self.isInitialized()) return;
	self.deinitInternal();
}

fn bool RenderObject.isInitialized(&self)
{
	// If the mesh instance is null we assume the object never got initialized.
	return !self.meshInstance.isNull();
}

//----------------------------------------------------

fn void RenderObject.initInternal(&self, RenderObjectInstanceType meshInstanceType, MeshSource meshSource, String materialResourcePath)
{
	switch (meshSource.kind)
	{
		case MESH_RESOURCE_PATH:
			MeshResourcePtr meshRes = resource_manager::acquireResource{MeshResourcePtr}(meshSource.meshResourcePath);
			self.mesh = meshRes.getSharedMesh();
			meshRes.release();
		case MESH_GEOMETRY_MUTABLE:
			self.mesh = self.renderer.createMesh(meshSource.meshGeometry, false, "Mutable RenderObject mesh");
		case MESH_GEOMETRY_IMMUTABLE:
			self.mesh = self.renderer.createMesh(meshSource.meshGeometry, true, "Immutable RenderObject mesh");
		case MANUAL_MESH:
			ManualMeshData data = meshSource.manualMesh;
			self.mesh = self.renderer.createMeshManual(data.vertexFormatType, data.vertexCount, data.indexCount, "Manual RenderObject mesh");
	}

	self.materialResource = resource_manager::acquireResource{MaterialResourcePtr}(materialResourcePath);
	self.material = self.materialResource.getSharedMaterial();

	self.meshInstanceType = meshInstanceType;
	self.initMeshInstance();
}

fn void RenderObject.deinitInternal(&self)
{
	self.deinitMeshInstance();

	if (self.hasDedicatedNode)
	{
		self.renderScene.destroySceneNode(self.sceneNode);
	}

	self.mesh.releaseAndZero();
	self.material.releaseAndZero();

	self.renderer = {};
	self.renderScene = {};
	self.sceneNode = {};
	self.hasDedicatedNode = false;
	self.meshInstance = {};

	self.materialResource.releaseAndZero();
}

//----------------------------------------------------

fn void RenderObject.initMeshInstance(&self)
{
	MaterialPtr[1] materials = { self.material };
	bool addToBvh = self.meshInstanceType == RenderObjectInstanceType.IMMOVABLE_BVH;

	self.meshInstance = self.meshInstanceType == RenderObjectInstanceType.MOVABLE
		? self.renderScene.createDynamicMeshInstance(self.mesh, materials[..])
		: self.renderScene.createStaticMeshInstance(self.mesh, materials[..], addToBvh);

	if (!self.gameObject.isNull())
	{
		self.gameObject.addGameObjectMeshInstanceMapping(self.meshInstance);
	}

	self.sceneNode.attachMeshInstance(self.meshInstance);
}

fn void RenderObject.deinitMeshInstance(&self)
{
	self.sceneNode.detachMeshInstance(self.meshInstance);

	if (!self.gameObject.isNull())
	{
		self.gameObject.removeGameObjectMeshInstanceMapping(self.meshInstance);
	}

	self.renderScene.destroyMeshInstance(self.meshInstance);
}
