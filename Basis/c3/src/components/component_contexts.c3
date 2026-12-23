// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::component_contexts;

import basis;
import basis::bindings;

// The context types are matched by name against the C++ component contexts.

struct GameObjectComponent
{
	Allocator allocator;
	InteropTypedPtr cppPtr;
	TransformApi transform;
	EditorApi editor;
	bool isOnClient;
}

fn void GameObjectComponent.init(&self, Allocator allocator, InteropTypedPtr cppPtr, bool onClient)
{
	self.allocator = allocator;
	self.cppPtr = cppPtr;
	self.transform.init(cppPtr);
	self.editor.init(cppPtr);
	self.isOnClient = onClient;
}

// In wasm the name lives in temp memory, so copy it if it needs to stay around.
fn String GameObjectComponent.getName(&self)
{
	InteropString str;
	basis::bindings::api::componentContext_getName(self.cppPtr, &str);
	return basis::fromInteropString(&str);
}

fn bool GameObjectComponent.onClient(&self)
{
	return self.isOnClient;
}

fn bool GameObjectComponent.onServer(&self)
{
	return !self.isOnClient;
}

fn bool GameObjectComponent.inEditor(&self)
{
	return basis::bindings::api::componentContext_inEditor(self.cppPtr);
}

fn ClientPtr GameObjectComponent.getClient(&self)
{
	ClientPtr client = {
		.cppPtr = basis::bindings::api::componentContext_getClient(self.cppPtr),
		.allocator = self.allocator,
	};
	return client;
}

fn ServerPtr GameObjectComponent.getServer(&self)
{
	ServerPtr server = {
		.cppPtr = basis::bindings::api::componentContext_getServer(self.cppPtr),
		.allocator = self.allocator,
	};
	return server;
}

fn HostPtr GameObjectComponent.getHost(&self)
{
	HostPtr host;
	if (self.onClient())
	{
		host.initFromClient(self.getClient());
	}
	else
	{
		host.initFromServer(self.getServer());
	}
	return host;
}

// fn void GameObjectComponent.setNeedsUpdate(&self, bool needsUpdate)
// {
// 	basis::bindings::api::componentContext_setNeedsUpdate(self.cppPtr, needsUpdate ? 1 : 0);
// }

// fn void GameObjectComponent.setNeedsPreTick(&self, bool needsPreTick)
// {
// 	basis::bindings::api::componentContext_setNeedsPreTick(self.cppPtr, needsPreTick ? 1 : 0);
// }

// fn void GameObjectComponent.setNeedsTick(&self, bool needsTick)
// {
// 	basis::bindings::api::componentContext_setNeedsTick(self.cppPtr, needsTick ? 1 : 0);
// }

fn GameObjectPtr GameObjectComponent.getGameObject(&self)
{
	GameObjectPtr object = { .cppPtr = basis::bindings::api::componentContext_getGameObject(self.cppPtr) };
	return object;
}

fn void GameObjectComponent.subscribeToMessageCategory(&self, int cat)
{
	basis::bindings::api::componentContext_subscribeToMessageCategory(self.cppPtr, cat);
}

fn MessageParametersPtr GameObjectComponent.allocMsgParams(&self)
{
	MessageParametersPtr parameters;
	parameters.init(basis::bindings::api::componentContext_allocMsgParams(self.cppPtr));
	return parameters;
}

fn void GameObjectComponent.sendMessage(&self, Message message)
{
	basis::bindings::api::componentContext_sendMessage(self.cppPtr, message, 0);
}

fn void GameObjectComponent.sendMessageWithParams(&self, Message message, MessageParametersPtr parameters)
{
	basis::bindings::api::componentContext_sendMessage(self.cppPtr, message, parameters.cppPtr);
}

fn PhysicsEnginePtr GameObjectComponent.getPhysicsEngine(&self)
{
	PhysicsEnginePtr engine = { .cppPtr = basis::bindings::api::componentContext_getPhysicsEnginePtr(self.cppPtr) };
	return engine;
}

fn PhysicsScenePtr GameObjectComponent.getPrimaryPhysicsScene(&self)
{
	PhysicsScenePtr scene = { .cppPtr = basis::bindings::api::componentContext_getPrimaryPhysicsScene(self.cppPtr) };
	return scene;
}

fn RendererPtr GameObjectComponent.getRenderer(&self)
{
	basis::@assertd(self.onClient(), "Trying to access the renderer on the server.");
	RendererPtr renderer = { .cppPtr = basis::bindings::api::componentContext_getRenderer(self.cppPtr) };
	return renderer;
}

fn GameSessionPtr GameObjectComponent.getGameSession(&self)
{
	GameSessionPtr session = { .cppPtr = basis::bindings::api::componentContext_getGameSession(self.cppPtr) };
	return session;
}

fn GameStatePtr GameObjectComponent.getGameState(&self)
{
	GameStatePtr state = { .cppPtr = basis::bindings::api::componentContext_getGameState(self.cppPtr) };
	return state;
}

fn PipeID GameObjectComponent.registerPipe(&self, String pipename, PipeDirection direction, bool reliable)
{
	InteropString interopName = basis::toInteropString(pipename);
	return basis::bindings::api::componentContext_registerPipe(self.cppPtr, &interopName, (int)direction, reliable);
}

fn void GameObjectComponent.writeToPipe(&self, PipeID pipe, char[] data)
{
	basis::bindings::api::componentContext_writeToPipe(self.cppPtr, pipe, data.ptr, (uint)data.len);
}

fn void GameObjectComponent.callScriptOnTick(&self, float tickDeltaTime)
{
	basis::bindings::api::componentContext_callScriptOnTick(self.cppPtr, tickDeltaTime);
}

fn AngelScriptFunctionPtr GameObjectComponent.getScriptFunctionByDecl(&self, String decl)
{
	InteropString interopDecl = basis::toInteropString(decl);
	AngelScriptFunctionPtr function = { .cppPtr = basis::bindings::api::componentContext_getScriptFunctionByDecl(self.cppPtr, &interopDecl) };
	return function;
}

fn AngelScriptFunctionPtr GameObjectComponent.getScriptFunctionByASFuncPtr(&self, CallbackHandle funcPtr)
{
	AngelScriptFunctionPtr function = { .cppPtr = basis::bindings::api::componentContext_getScriptFunctionByASFuncPtr(self.cppPtr, funcPtr) };
	return function;
}

fn void GameObjectComponent.setScriptGlobalHandle(&self, String handleName, CppPtr value)
{
	InteropString interopName = basis::toInteropString(handleName);
	basis::bindings::api::componentContext_setScriptGlobalHandle(self.cppPtr, &interopName, value);
}

//----------------------------------------------------

struct AvatarTrackingComponent
{
	inline GameObjectComponent base;
}

fn bool AvatarTrackingComponent.isClientLocalAvatar(&self)
{
	return basis::bindings::api::componentContext_isClientLocalAvatar(self.cppPtr);
}

fn int AvatarTrackingComponent.getAvatarHostID(&self)
{
	return basis::bindings::api::componentContext_getAvatarHostID(self.cppPtr);
}

fn bool AvatarTrackingComponent.canReadInput(&self)
{
	if (self.isClientLocalAvatar()) return true;
	if (self.onServer() && self.getAvatarHostID() != -1) return true;
	return false;
}

fn float AvatarTrackingComponent.getInputRange(&self, ushort inputID)
{
	return basis::bindings::api::componentContext_getInputRange(self.cppPtr, inputID);
}

fn bool AvatarTrackingComponent.getInputState(&self, ushort inputID)
{
	return basis::bindings::api::componentContext_getInputState(self.cppPtr, inputID);
}

fn bool AvatarTrackingComponent.getInputAction(&self, ushort inputID)
{
	return basis::bindings::api::componentContext_getInputAction(self.cppPtr, inputID);
}

//----------------------------------------------------

struct TransformApi
{
	InteropTypedPtr contextCppPtr;
}

fn void TransformApi.init(&self, InteropTypedPtr contextCppPtr)
{
	self.contextCppPtr = contextCppPtr;
}

fn Vec3 TransformApi.getPosition(&self)
{
	Vec3 position;
	basis::bindings::api::componentContext_getPosition(self.contextCppPtr, &position);
	return position;
}

fn void TransformApi.setPosition(&self, Vec3 position)
{
	basis::bindings::api::componentContext_setPosition(self.contextCppPtr, &position);
}

fn Quaternion TransformApi.getOrientation(&self)
{
	Quaternion orientation;
	basis::bindings::api::componentContext_getOrientation(self.contextCppPtr, &orientation);
	return orientation;
}

fn void TransformApi.setOrientation(&self, Quaternion orientation)
{
	basis::bindings::api::componentContext_setOrientation(self.contextCppPtr, &orientation);
}

fn Vec3 TransformApi.getLinearVelocity(&self)
{
	Vec3 velocity;
	basis::bindings::api::componentContext_getLinearVelocity(self.contextCppPtr, &velocity);
	return velocity;
}

fn Vec3 TransformApi.getAngularVelocity(&self)
{
	Vec3 velocity;
	basis::bindings::api::componentContext_getAngularVelocity(self.contextCppPtr, &velocity);
	return velocity;
}

fn void TransformApi.setTransform(&self, Vec3 position, Quaternion orientation, bool teleport)
{
	basis::bindings::api::componentContext_setTransform(self.contextCppPtr, &position, &orientation, teleport);
}

fn void TransformApi.setTransformWithVelocities(&self, Vec3 position, Quaternion orientation, Vec3 linearVelocity, Vec3 angularVelocity, bool teleport)
{
	basis::bindings::api::componentContext_setTransformWithVelocities(self.contextCppPtr, &position, &orientation, &linearVelocity, &angularVelocity, teleport);
}

fn Mat43 TransformApi.getWorldMatrix(&self)
{
	Mat43 worldMatrix;
	basis::bindings::api::componentContext_getWorldMatrix(self.contextCppPtr, &worldMatrix);
	return worldMatrix;
}

fn SceneNodePtr TransformApi.getRenderSceneNode(&self)
{
	SceneNodePtr node = { .cppPtr = basis::bindings::api::componentContext_getRenderSceneNode(self.contextCppPtr) };
	return node;
}

fn CharacterControllerPtr TransformApi.getCharacterController(&self)
{
	CharacterControllerPtr controller = { .cppPtr = basis::bindings::api::componentContext_getCharacterController(self.contextCppPtr) };
	return controller;
}

fn PhysicsActorPtr TransformApi.getPhysicsActor(&self)
{
	CppPtr actorCppPtr;
	uint actorType;
	bool found = basis::bindings::api::componentContext_getPhysicsActor(self.contextCppPtr, &actorCppPtr, &actorType);
	basis::@assert(found);

	PhysicsActorPtr actor = { .cppPtr = actorCppPtr, .actorType = (PhysicsActorType)actorType };
	return actor;
}

//----------------------------------------------------

struct EditorApi
{
	InteropTypedPtr contextCppPtr;
}

fn void EditorApi.init(&self, InteropTypedPtr contextCppPtr)
{
	self.contextCppPtr = contextCppPtr;
}

fn void EditorApi.flushExposedProperties(&self)
{
	basis::bindings::api::componentContext_flushExposedProperties(self.contextCppPtr);
}

fn GameObjectPtr EditorApi.getParentGameObject(&self)
{
	GameObjectPtr object = { .cppPtr = basis::bindings::api::componentContext_getParentGameObject(self.contextCppPtr) };
	return object;
}
