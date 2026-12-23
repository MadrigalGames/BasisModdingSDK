// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::messaging;
import basis;
import basis::bindings;
import basis::delegate;

const int FIRST_GAME_MESSAGE_CATEGORY = 100;
const int FIRST_GAME_MESSAGE = 1000;

alias Message = int;

struct MessageParametersPtr
{
	CppPtr cppPtr;
}

fn void MessageParametersPtr.init(&self, CppPtr cppPtr)
{
	self.cppPtr = cppPtr;
}

fn void MessageParametersPtr.addInt(&self, int i)
{
	api::messageParameters_addInt(self.cppPtr, i);
}

fn int MessageParametersPtr.getInt(&self)
{
	return api::messageParameters_getInt(self.cppPtr);
}

fn void MessageParametersPtr.addUint(&self, uint i)
{
	api::messageParameters_addUint(self.cppPtr, i);
}

fn uint MessageParametersPtr.getUint(&self)
{
	return api::messageParameters_getUint(self.cppPtr);
}

fn void MessageParametersPtr.addUint64(&self, ulong i)
{
	api::messageParameters_addUint64(self.cppPtr, i);
}

fn ulong MessageParametersPtr.getUint64(&self)
{
	return api::messageParameters_getUint64(self.cppPtr);
}

fn void MessageParametersPtr.addFloat(&self, float f)
{
	api::messageParameters_addFloat(self.cppPtr, f);
}

fn float MessageParametersPtr.getFloat(&self)
{
	return api::messageParameters_getFloat(self.cppPtr);
}

fn void MessageParametersPtr.addVec3(&self, Vec3 v)
{
	api::messageParameters_addVec3(self.cppPtr, &v);
}

fn Vec3 MessageParametersPtr.getVec3(&self)
{
	Vec3 v;
	api::messageParameters_getVec3(self.cppPtr, &v);
	return v;
}

fn void MessageParametersPtr.addVec4(&self, Vec4 v)
{
	api::messageParameters_addVec4(self.cppPtr, &v);
}

fn Vec4 MessageParametersPtr.getVec4(&self)
{
	Vec4 v;
	api::messageParameters_getVec4(self.cppPtr, &v);
	return v;
}

fn void MessageParametersPtr.addQuaternion(&self, Quaternion v)
{
	api::messageParameters_addQuaternion(self.cppPtr, &v);
}

fn Quaternion MessageParametersPtr.getQuaternion(&self)
{
	Quaternion v;
	api::messageParameters_getQuaternion(self.cppPtr, &v);
	return v;
}

fn void MessageParametersPtr.addString(&self, String v)
{
	InteropString interopV = basis::toInteropString(v);
	api::messageParameters_addString(self.cppPtr, &interopV);
}

// In wasm the string lives in temp memory, so copy it if it needs to stay around.
fn String MessageParametersPtr.getString(&self)
{
	InteropString interopV;
	api::messageParameters_getString(self.cppPtr, &interopV);
	return basis::fromInteropString(&interopV);
}

//----------------------------------------------------

alias MessageReceivedDelegate = VoidDelegate3{Message, StringHash, MessageParametersPtr};

// Message nodes are generic messaging objects that can send and receive messages
// from/in any part of the code. Use the createMessageNode() methods of the
// client/server to create a message node, and use the deinit() method of the node
// object to destroy it when it is no longer needed. Message node addresses need to
// be stable and thus they are always created on the heap.
struct MessageNode
{
	CppPtr cppPtr;
	Allocator allocator;
	MessageReceivedDelegate onMessageReceived;
	AllocString name;
}

fn void MessageNode.deinit(&self)
{
	self.name.deinit();
	api::messageNode_destroy(self.cppPtr); // Destroy the node on the C++ side.
	alloc::free(self.allocator, self); // Destroy the node on the C3 side.
}

fn void MessageNode.subscribeToMessageCategory(&self, int cat)
{
	api::messageNode_subscribeToMessageCategory(self.cppPtr, cat);
}

fn MessageParametersPtr MessageNode.allocMsgParams(&self)
{
	MessageParametersPtr parameters;
	parameters.init(api::messageNode_allocMsgParams(self.cppPtr));
	return parameters;
}

fn void MessageNode.sendMessage(&self, Message message)
{
	api::messageNode_sendMessage(self.cppPtr, message, 0);
}

fn void MessageNode.sendMessageWithParams(&self, Message message, MessageParametersPtr parameters)
{
	api::messageNode_sendMessage(self.cppPtr, message, parameters.cppPtr);
}
