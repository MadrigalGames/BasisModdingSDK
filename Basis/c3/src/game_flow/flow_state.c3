// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::flow_state;
import basis;
import basis::bindings;

struct FlowStateContext
{
	Allocator allocator;
	InteropTypedPtr cppPtr;
}

fn void FlowStateContext.init(&self, Allocator allocator, InteropTypedPtr cppPtr)
{
	self.allocator = allocator;
	self.cppPtr = cppPtr;
}

fn void FlowStateContext.startTransition(&self, String name)
{
	api::flowState_startTransition(self.cppPtr, name.ptr, (uint)name.len);
}

fn void FlowStateContext.subscribeToMessageCategory(&self, int cat)
{
	api::flowState_subscribeToMessageCategory(self.cppPtr, cat);
}

fn MessageParametersPtr FlowStateContext.allocMsgParams(&self)
{
	MessageParametersPtr parameters;
	parameters.init(api::flowState_allocMsgParams(self.cppPtr));
	return parameters;
}

fn void FlowStateContext.sendMessage(&self, Message message)
{
	api::flowState_sendMessage(self.cppPtr, message, 0);
}

fn void FlowStateContext.sendMessageWithParams(&self, Message message, MessageParametersPtr parameters)
{
	api::flowState_sendMessage(self.cppPtr, message, parameters.cppPtr);
}

fn ClientPtr FlowStateContext.getClient(&self)
{
	return { .cppPtr = api::flowState_getClient(self.cppPtr), .allocator = self.allocator };
}

fn ServerPtr FlowStateContext.getServer(&self)
{
	return { .cppPtr = api::flowState_getServer(self.cppPtr), .allocator = self.allocator };
}
