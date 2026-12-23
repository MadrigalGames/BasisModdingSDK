// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::host::server;
import basis;
import basis::bindings;

struct ServerPtr
{
	CppPtr cppPtr;
	Allocator allocator;
}

fn bool ServerPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn GameSessionPtr ServerPtr.getGameSession(&self)
{
	GameSessionPtr session = { .cppPtr = api::server_getGameSession(self.cppPtr) };
	return session;
}

fn GameStatePtr ServerPtr.getGameState(&self)
{
	GameStatePtr state = { .cppPtr = api::server_getGameState(self.cppPtr) };
	return state;
}

fn CppPtr ServerPtr.getPhysicsEnginePtr(&self)
{
	return api::server_getPhysicsEnginePtr(self.cppPtr);
}

fn PhysicsScenePtr ServerPtr.getPrimaryPhysicsScene(&self)
{
	PhysicsScenePtr scene = { .cppPtr = api::server_getPrimaryPhysicsScene(self.cppPtr) };
	return scene;
}

fn MessageNode* ServerPtr.createMessageNode(&self, String messageNodeName)
{
	InteropString interopName = basis::toInteropString(messageNodeName);
	MessageNode* messageNodePtr = alloc::new(self.allocator, MessageNode);
	messageNodePtr.cppPtr = api::server_createMessageNode(
		basis::getLibCppPtr(),
		self.cppPtr,
		&interopName,
		(IntPtr)messageNodePtr);
	messageNodePtr.allocator = self.allocator;
	messageNodePtr.name.initWithContents(self.allocator, messageNodeName);

	return messageNodePtr;
}

fn CppPtr ServerPtr.addRPCListener(&self, OnRPCReceivedFn f, IntPtr userData)
{
	return api::server_addRPCListener(self.cppPtr, (IntPtr)f, userData);
}

fn void ServerPtr.removeRPCListener(&self, CppPtr listenerPtr)
{
	api::server_removeRPCListener(self.cppPtr, listenerPtr);
}

fn void ServerPtr.sendNetworkMessageToHostID(&self, char[] data, bool reliable, int hostID)
{
	basis::@assertd(data.len > 0, "Trying to send zero-length network message.");
	api::server_sendNetworkMessageToHostID(self.cppPtr, data.ptr, (uint)data.len, reliable, hostID);
}

fn void ServerPtr.sendNetworkMessageToPeer(&self, char[] data, bool reliable, CppPtr peerCppPtr)
{
	basis::@assertd(data.len > 0, "Trying to send zero-length network message.");
	api::server_sendNetworkMessageToPeer(self.cppPtr, data.ptr, (uint)data.len, reliable, peerCppPtr);
}

fn void ServerPtr.endGameSession(&self)
{
	api::server_endGameSession(self.cppPtr);
}
