// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::game_object::game_object;
import basis;
import basis::bindings;

struct GameObjectPtr
{
	CppPtr cppPtr;
}

fn bool GameObjectPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

// In wasm the name lives in temp memory, so copy it if it needs to stay around.
fn String GameObjectPtr.getName(&self)
{
	InteropString str;
	api::gameObject_getName(self.cppPtr, &str);
	return basis::fromInteropString(&str);
}

// In wasm the type lives in temp memory, so copy it if it needs to stay around.
fn String GameObjectPtr.getType(&self)
{
	InteropString str;
	api::gameObject_getType(self.cppPtr, &str);
	return basis::fromInteropString(&str);
}

// Returns null if the object has no component with the given short name.
macro GameObjectPtr.getComponentByName(&self, $Type, String shortName)
{
	InteropString interopName = basis::toInteropString(shortName);
	IntPtr componentIntPtr = api::gameObject_getComponentPtrByShortName(self.cppPtr, &interopName);
	return ($Type*)componentIntPtr;
}

// Returns null if the object has no component of the given type.
macro GameObjectPtr.getComponent(&self, $Type)
{
	String typeName = basis::components::getComponentTypeName{$Type}();
	InteropString interopName = basis::toInteropString(typeName);
	IntPtr componentIntPtr = api::gameObject_getComponentPtrByTypeName(self.cppPtr, &interopName);
	return ($Type*)componentIntPtr;
}

fn void GameObjectPtr.addGameObjectMeshInstanceMapping(&self, MeshInstancePtr meshInstance)
{
	api::gameObject_addGameObjectMeshInstanceMapping(self.cppPtr, meshInstance.cppPtr);
}

fn void GameObjectPtr.removeGameObjectMeshInstanceMapping(&self, MeshInstancePtr meshInstance)
{
	api::gameObject_removeGameObjectMeshInstanceMapping(self.cppPtr, meshInstance.cppPtr);
}

fn StringHash GameObjectPtr.getNameHash(&self)
{
	return api::gameObject_getNameHash(self.cppPtr);
}

fn bool GameObjectPtr.getWorldTransform(&self, Vec3* position, Quaternion* orientation)
{
	Vec3 pos;
	Quaternion ori;

	if (api::gameObject_getWorldTransform(self.cppPtr, &pos, &ori) == 0) return false;

	*position = pos;
	*orientation = ori;
	return true;
}

fn bool GameObjectPtr.setWorldTransform(&self, Vec3 position, Quaternion orientation, bool teleport)
{
	return api::gameObject_setWorldTransform(self.cppPtr, &position, &orientation, teleport) == 1;
}

fn bool GameObjectPtr.setWorldTransformWithVelocities(&self, Vec3 position, Quaternion orientation, Vec3 linearVelocity, Vec3 angularVelocity, bool teleport)
{
	return api::gameObject_setWorldTransformWithVelocities(self.cppPtr, &position, &orientation, &linearVelocity, &angularVelocity, teleport) == 1;
}

fn Vec3 GameObjectPtr.getWorldPosition(&self)
{
	Vec3 pos = vec3::ZERO;
	Quaternion ori = quaternion::IDENTITY;
	self.getWorldTransform(&pos, &ori);
	return pos;
}

fn MeshComponentData? GameObjectPtr.getMeshComponentData(&self, String shortName)
{
	CppPtr sceneNodeCppPtr = 0;
	CppPtr meshCppPtr = 0;
	CppPtr meshInstanceCppPtr = 0;

	InteropString interopName = basis::toInteropString(shortName);

	if (api::gameObject_getMeshComponentData(
		self.cppPtr,
		&interopName,
		&sceneNodeCppPtr,
		&meshCppPtr,
		&meshInstanceCppPtr) == 0)
	{
		return NOT_FOUND~;
	}

	MeshComponentData data = {
		.sceneNode = { .cppPtr = sceneNodeCppPtr, .ownsMemory = false },
		.mesh = { .cppPtr = meshCppPtr },
		.meshInstance = { .cppPtr = meshInstanceCppPtr },
	};
	return data;
}

fn MeshComponentData GameObjectPtr.getAndAssertMeshComponentData(&self, String shortName)
{
	MeshComponentData? data = self.getMeshComponentData(shortName);
	basis::@assertf(@ok(data), "Could not find mesh component data \"%s\".", shortName);

	MeshComponentData result = data ?? (MeshComponentData){};

	// The mesh component might be created but not fully initialized at this point. Assert that it is.
	basis::@assertf(
		!result.meshInstance.isNull(),
		"Mesh component \"%s\" hasn't created its mesh instance yet.",
		shortName);

	return result;
}

fn PhysicsActorPtr GameObjectPtr.getPhysicsActor(&self)
{
	CppPtr actorCppPtr = 0;
	uint actorType = 0;

	if (api::gameObject_getPhysicsActor(self.cppPtr, &actorCppPtr, &actorType) == 0)
	{
		PhysicsActorPtr nullActor = { .cppPtr = 0, .actorType = PhysicsActorType.RIGID_BODY_DYNAMIC };
		return nullActor;
	}

	PhysicsActorPtr actor = { .cppPtr = actorCppPtr, .actorType = (PhysicsActorType)actorType };
	return actor;
}

fn uint GameObjectPtr.getGameTag(&self)
{
	return api::gameObject_getGameTag(self.cppPtr);
}

fn void GameObjectPtr.setGameTag(&self, uint tag)
{
	api::gameObject_setGameTag(self.cppPtr, tag);
}

fn SceneNodePtr GameObjectPtr.getRenderSceneNode(&self)
{
	SceneNodePtr node = { .cppPtr = api::gameObject_getRenderSceneNode(self.cppPtr), .ownsMemory = false };
	return node;
}

// Fills outIDs with the obstacle IDs of every NavMeshObstacleComponent on this
// object for the given nav mesh. Returns the IDs written.
fn NavMeshObstacleID[] GameObjectPtr.getNavMeshObstacleIDs(&self, NavMeshID navMeshID, NavMeshObstacleID[] outIDs)
{
	uint count = api::gameObject_getNavMeshObstacleIDs(self.cppPtr, (uint)navMeshID, outIDs.ptr, (uint)outIDs.len);
	return outIDs[:count];
}
