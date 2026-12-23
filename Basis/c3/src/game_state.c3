// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::game_state;
import basis;
import basis::bindings;

struct GameStatePtr
{
	CppPtr cppPtr;
}

fn bool GameStatePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn GameObjectPtr? GameStatePtr.getGameObject(&self, String objectName)
{
	return self.getGameObjectByNameHash(basis::makeStringHash(objectName));
}

fn GameObjectPtr? GameStatePtr.getGameObjectByNameHash(&self, StringHash objectNameHash)
{
	CppPtr objectCppPtr = api::gameState_getGameObject(self.cppPtr, objectNameHash);
	if (objectCppPtr == 0) return NOT_FOUND~;

	GameObjectPtr object = { .cppPtr = objectCppPtr };
	return object;
}

fn GameObjectPtr? GameStatePtr.getGameObjectFromRenderable(&self, RenderablePtr renderable)
{
	CppPtr objectCppPtr = api::gameState_getGameObjectFromRenderable(self.cppPtr, renderable.cppPtr);
	if (objectCppPtr == 0) return NOT_FOUND~;

	GameObjectPtr object = { .cppPtr = objectCppPtr };
	return object;
}

fn void GameStatePtr.createGameObject(&self, String objectName, String objectType)
{
	InteropString interopName = basis::toInteropString(objectName);
	InteropString interopType = basis::toInteropString(objectType);
	bool propagate = true;

	api::gameState_createGameObject(self.cppPtr, &interopName, &interopType, propagate);
}

fn void GameStatePtr.createGameObjectWithStartTransform(
	&self,
	String objectName,
	String objectType,
	Vec3 position,
	Quaternion orientation)
{
	InteropString interopName = basis::toInteropString(objectName);
	InteropString interopType = basis::toInteropString(objectType);
	bool propagate = true;

	api::gameState_createGameObjectWithStartTransform(self.cppPtr, &interopName, &interopType, &position, &orientation, propagate);
}

fn void GameStatePtr.createGameObjectWithSpawnPointIndex(
	&self,
	String objectName,
	String objectType,
	uint spawnPointIndex)
{
	InteropString interopName = basis::toInteropString(objectName);
	InteropString interopType = basis::toInteropString(objectType);
	bool propagate = true;

	api::gameState_createGameObjectWithSpawnPointIndex(self.cppPtr, &interopName, &interopType, spawnPointIndex, propagate);
}

fn void GameStatePtr.createGameObjectWithSpawnPointName(
	&self,
	String objectName,
	String objectType,
	String spawnPointName)
{
	InteropString interopName = basis::toInteropString(objectName);
	InteropString interopType = basis::toInteropString(objectType);
	InteropString interopSpawnPointName = basis::toInteropString(spawnPointName);
	bool propagate = true;

	api::gameState_createGameObjectWithSpawnPointName(self.cppPtr, &interopName, &interopType, &interopSpawnPointName, propagate);
}

fn void GameStatePtr.createGameObjectWithParameters(&self, GameObjectCreationParametersPtr params)
{
	bool propagate = true;
	api::gameState_createGameObjectWithParameters(self.cppPtr, params.cppPtr, propagate);
}

fn void GameStatePtr.destroyGameObject(&self, StringHash nameHash)
{
	bool propagate = true;
	bool destroyImmediately = false;
	api::gameState_destroyGameObject(self.cppPtr, nameHash, propagate, destroyImmediately);
}

fn bool GameStatePtr.hasGameObject(&self, String objectName)
{
	return api::gameState_hasGameObject(self.cppPtr, basis::makeStringHash(objectName));
}

fn void GameStatePtr.setAvatarObject(&self, StringHash objectNameHash, int hostID)
{
	api::gameState_setAvatarObject(self.cppPtr, objectNameHash, hostID);
}

fn void GameStatePtr.clearAvatarObject(&self, int hostID)
{
	api::gameState_clearAvatarObject(self.cppPtr, hostID);
}

fn StringHash GameStatePtr.getAvatarObjectByHostID(&self, int hostID)
{
	return api::gameState_getAvatarObjectByHostID(self.cppPtr, hostID);
}

fn int GameStatePtr.getHostIDByAvatarObject(&self, StringHash avatarNameHash)
{
	return api::gameState_getHostIDByAvatarObject(self.cppPtr, avatarNameHash);
}

fn void GameStatePtr.broadcastScriptMessage(&self, GameObjectPtr sender, String message)
{
	InteropString interopMessage = basis::toInteropString(message);
	api::gameState_broadcastScriptMessage(self.cppPtr, sender.cppPtr, &interopMessage);
}

fn void GameStatePtr.sendScriptMessageToGameObject(&self, GameObjectPtr sender, GameObjectRef receiver, String message)
{
	InteropString interopReceiverName = basis::toInteropString(receiver.str());
	InteropString interopMessage = basis::toInteropString(message);
	api::gameState_sendScriptMessageToGameObject(self.cppPtr, sender.cppPtr, &interopReceiverName, &interopMessage);
}

fn void GameStatePtr.sendScriptMessageToGameObjectWithName(&self, GameObjectPtr sender, String receiverName, String message)
{
	InteropString interopReceiverName = basis::toInteropString(receiverName);
	InteropString interopMessage = basis::toInteropString(message);
	api::gameState_sendScriptMessageToGameObject(self.cppPtr, sender.cppPtr, &interopReceiverName, &interopMessage);
}

// In wasm the name lives in temp memory, so copy it if it needs to stay around.
fn String GameStatePtr.generateGameObjectName(&self, String prefix, int randomPartLength)
{
	InteropString interopPrefix = basis::toInteropString(prefix);
	InteropString interopResult;
	api::gameState_generateGameObjectName(self.cppPtr, &interopPrefix, randomPartLength, &interopResult);
	return basis::fromInteropString(&interopResult);
}
