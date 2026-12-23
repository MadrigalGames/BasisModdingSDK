// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::state_machine;
import basis;
import basis::bindings;
import basis::flow_state_interface;
import std::collections::list;

struct StateData
{
	StringHash nameHash;
	FlowStateInterface* ifacePtr;
}

struct StateMachine
{
	Allocator allocator;
	CppPtr cppPtr;

	List{StateData} flowStates;
}

fn void StateMachine.init(&self, Allocator allocator, CppPtr cppPtr)
{
	self.allocator = allocator;
	self.cppPtr = cppPtr;
	self.flowStates.init(allocator);
}

fn void StateMachine.deinit(&self)
{
	// Make sure the actual flow states are deleted here before emptying the list.
	foreach (element : self.flowStates)
	{
		element.ifacePtr.destroy(self.allocator);
	}

	self.flowStates.free();
}

fn bool StateMachine.isNull(&self)
{
	return self.cppPtr == 0;
}

// $Type needs the members `FlowStateInterface iface` and `FlowStateContext context`, and
// may have an init() method and the optional flow state hooks.
macro void StateMachine.registerFlowState(&self, String stateName, $Type, FlowStateFlags flags)
{
	$Type* statePtr = alloc::new(self.allocator, $Type);
	statePtr.iface.object = (IntPtr)statePtr;
	flow_state_interface::setupVTable{$Type}(&statePtr.iface, alloc::new(self.allocator, flow_state_interface::VirtualTable));

	InteropString interopName = basis::toInteropString(stateName);
	InteropTypedPtr flowStateCppPtr;

	// Register the state ptr and the name with the C++ side here and get back the cppPtr.
	api::stateMachine_registerFlowState(
		basis::getLibCppPtr(),
		self.cppPtr,
		&interopName,
		(IntPtr)&statePtr.iface,
		(int)flags,
		&flowStateCppPtr);

	statePtr.context.init(self.allocator, flowStateCppPtr);

	StateData data = { .nameHash = basis::makeStringHash(stateName), .ifacePtr = &statePtr.iface };
	self.flowStates.push(data);

	$if $defined($Type.init):
		statePtr.init();
	$endif
}

fn void StateMachine.setCallbacksForGroup(&self, String groupName, FP_void enterCallback, FP_void exitCallback)
{
	InteropString interopName = basis::toInteropString(groupName);
	api::stateMachine_setCallbacksForGroup(self.cppPtr, &interopName, enterCallback, exitCallback);
}

fn void StateMachine.clearCallbacksForGroup(&self, String groupName)
{
	InteropString interopName = basis::toInteropString(groupName);
	api::stateMachine_clearCallbacksForGroup(self.cppPtr, &interopName);
}

//----------------------------------------------------

fn void StateMachine.beforeHotReload(&self)
{
	foreach (element : self.flowStates)
	{
		element.ifacePtr.beforeHotReload();
	}
}

fn void StateMachine.afterHotReload(&self)
{
	foreach (element : self.flowStates)
	{
		element.ifacePtr.afterHotReload();
	}
}

macro void StateMachine.fixupStateVTable(&self, String stateName, $Type)
{
	StringHash nameHash = basis::makeStringHash(stateName);

	foreach (element : self.flowStates)
	{
		if (element.nameHash == nameHash)
		{
			flow_state_interface::setupVTable{$Type}(element.ifacePtr, element.ifacePtr.vTable);
			return;
		}
	}
}
