// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::host::client;
import basis;
import basis::bindings;

struct ClientPtr
{
	CppPtr cppPtr;
	Allocator allocator;
}

fn bool ClientPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn int ClientPtr.getHostID(&self)
{
	return api::client_getHostID(self.cppPtr);
}

fn bool ClientPtr.isConnected(&self)
{
	return api::client_isConnected(self.cppPtr) == 1;
}

fn RendererPtr ClientPtr.getRenderer(&self)
{
	RendererPtr renderer = { .cppPtr = api::client_getRenderer(self.cppPtr) };
	return renderer;
}

fn GameSessionPtr ClientPtr.getGameSession(&self)
{
	GameSessionPtr session = { .cppPtr = api::client_getGameSession(self.cppPtr) };
	return session;
}

fn GameStatePtr ClientPtr.getGameState(&self)
{
	GameStatePtr state = { .cppPtr = api::client_getGameState(self.cppPtr) };
	return state;
}

fn CppPtr ClientPtr.getPhysicsEnginePtr(&self)
{
	return api::client_getPhysicsEnginePtr(self.cppPtr);
}

fn PhysicsScenePtr ClientPtr.getPrimaryPhysicsScene(&self)
{
	PhysicsScenePtr scene = { .cppPtr = api::client_getPrimaryPhysicsScene(self.cppPtr) };
	return scene;
}

fn double ClientPtr.getInterpolationFactor(&self)
{
	return api::client_getInterpolationFactor(self.cppPtr);
}

fn float ClientPtr.getInterpolationFactor32(&self)
{
	return (float)api::client_getInterpolationFactor(self.cppPtr);
}

fn MessageNode* ClientPtr.createMessageNode(&self, String messageNodeName)
{
	InteropString interopName = basis::toInteropString(messageNodeName);
	MessageNode* messageNodePtr = alloc::new(self.allocator, MessageNode);
	messageNodePtr.cppPtr = api::client_createMessageNode(
		basis::getLibCppPtr(),
		self.cppPtr,
		&interopName,
		(IntPtr)messageNodePtr);
	messageNodePtr.allocator = self.allocator;
	messageNodePtr.name.initWithContents(self.allocator, messageNodeName);

	return messageNodePtr;
}

fn CppPtr ClientPtr.addRPCListener(&self, OnRPCReceivedFn f, IntPtr userData)
{
	return api::client_addRPCListener(self.cppPtr, (IntPtr)f, userData);
}

fn void ClientPtr.removeRPCListener(&self, CppPtr listenerPtr)
{
	api::client_removeRPCListener(self.cppPtr, listenerPtr);
}

fn void ClientPtr.sendNetworkMessageToHostID(&self, char[] data, bool reliable, int hostID)
{
	basis::@assertd(data.len > 0, "Trying to send zero-length network message.");
	api::client_sendNetworkMessageToHostID(self.cppPtr, data.ptr, (uint)data.len, reliable, hostID);
}

fn void ClientPtr.sendNetworkMessageToPeer(&self, char[] data, bool reliable, CppPtr peerCppPtr)
{
	basis::@assertd(data.len > 0, "Trying to send zero-length network message.");
	api::client_sendNetworkMessageToPeer(self.cppPtr, data.ptr, (uint)data.len, reliable, peerCppPtr);
}
