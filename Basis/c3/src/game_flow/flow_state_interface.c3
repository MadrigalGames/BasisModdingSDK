// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::flow_state_interface;
import basis;

alias FlowStateFn = fn void(FlowStateInterface* self);
alias UpdateFn = fn void(FlowStateInterface* self, float deltaTime);
alias IsLoadingCompleteFn = fn bool(FlowStateInterface* self);
alias OnMessageReceivedFn = fn void(FlowStateInterface* self, Message message, StringHash senderNameHash, MessageParametersPtr parameters);
alias DestroyFn = fn void(FlowStateInterface* self, Allocator allocator);

struct VirtualTable
{
	FlowStateFn deinit;
	FlowStateFn onEnter;
	FlowStateFn onExit;
	UpdateFn update;
	IsLoadingCompleteFn isLoadingComplete;
	OnMessageReceivedFn onMessageReceived;

	// Special function which, given an allocator, deallocates the typed object this interface belongs to.
	DestroyFn destroy;

	FlowStateFn beforeHotReload;
	FlowStateFn afterHotReload;
}

struct FlowStateInterface
{
	IntPtr object;
	VirtualTable* vTable;
}

fn void FlowStateInterface.deinit(&self)
{
	self.vTable.deinit(self);
}

fn void FlowStateInterface.onEnter(&self)
{
	self.vTable.onEnter(self);
}

fn void FlowStateInterface.onExit(&self)
{
	self.vTable.onExit(self);
}

fn void FlowStateInterface.update(&self, float deltaTime)
{
	self.vTable.update(self, deltaTime);
}

fn bool FlowStateInterface.isLoadingComplete(&self)
{
	return self.vTable.isLoadingComplete(self);
}

fn void FlowStateInterface.onMessageReceived(&self, Message message, StringHash senderNameHash, MessageParametersPtr parameters)
{
	self.vTable.onMessageReceived(self, message, senderNameHash, parameters);
}

fn void FlowStateInterface.destroy(&self, Allocator allocator)
{
	self.vTable.destroy(self, allocator);
}

fn void FlowStateInterface.beforeHotReload(&self)
{
	self.vTable.beforeHotReload(self);
}

fn void FlowStateInterface.afterHotReload(&self)
{
	self.vTable.afterHotReload(self);
}

//----------------------------------------------------

fn void setupVTable(FlowStateInterface* iface, VirtualTable* vTable) <FlowStateType>
{
	vTable.deinit = fn void(FlowStateInterface* self) {
		$if $defined(FlowStateType.deinit):
			((FlowStateType*)self.object).deinit();
		$endif
	};
	vTable.onEnter = fn void(FlowStateInterface* self) {
		$if $defined(FlowStateType.onEnter):
			((FlowStateType*)self.object).onEnter();
		$endif
	};
	vTable.onExit = fn void(FlowStateInterface* self) {
		$if $defined(FlowStateType.onExit):
			((FlowStateType*)self.object).onExit();
		$endif
	};
	vTable.update = fn void(FlowStateInterface* self, float deltaTime) {
		$if $defined(FlowStateType.update):
			((FlowStateType*)self.object).update(deltaTime);
		$endif
	};
	vTable.isLoadingComplete = fn bool(FlowStateInterface* self) {
		$if $defined(FlowStateType.isLoadingComplete):
			return ((FlowStateType*)self.object).isLoadingComplete();
		$else
			return true;
		$endif
	};
	vTable.onMessageReceived = fn void(FlowStateInterface* self, Message message, StringHash senderNameHash, MessageParametersPtr parameters) {
		$if $defined(FlowStateType.onMessageReceived):
			((FlowStateType*)self.object).onMessageReceived(message, senderNameHash, parameters);
		$endif
	};
	vTable.destroy = fn void(FlowStateInterface* self, Allocator allocator) {
		FlowStateType* typedFlowState = (FlowStateType*)self.object;
		alloc::free(allocator, self.vTable);
		alloc::free(allocator, typedFlowState);
	};
	vTable.beforeHotReload = fn void(FlowStateInterface* self) {
		$if $defined(FlowStateType.beforeHotReload):
			((FlowStateType*)self.object).beforeHotReload();
		$endif
	};
	vTable.afterHotReload = fn void(FlowStateInterface* self) {
		$if $defined(FlowStateType.afterHotReload):
			((FlowStateType*)self.object).afterHotReload();
		$endif
	};

	iface.vTable = vTable;
}
