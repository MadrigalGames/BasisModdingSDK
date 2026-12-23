// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::player_controller;
import basis;
import basis::bindings;
import basis::typeinfo;

// Convenience functions for creating/destroying player controllers:

// ControllerType needs the members `PlayerControllerInterface iface` and a `context` of type
// ClientPlayerController or ServerPlayerController, and may have an init(&self, int hostID)
// method and the optional controller hooks.
fn PlayerControllerInterface* createController(Allocator allocator, InteropTypedPtr contextCppPtr, int hostID) <ControllerType>
{
	ControllerType* ctrlPtr = alloc::new(allocator, ControllerType);

	ctrlPtr.iface.object = (IntPtr)ctrlPtr;
	ctrlPtr.iface.typeNameHash = typeinfo::getNameHashFromType{ControllerType}();
	setupVTable{ControllerType}(&ctrlPtr.iface, alloc::new(allocator, VirtualTable));

	ctrlPtr.context.init(contextCppPtr, allocator);

	$if $defined(ControllerType.init):
		ctrlPtr.init(hostID);
	$endif

	return &ctrlPtr.iface;
}

fn void destroyController(IntPtr interfaceIntPtr) <ControllerType>
{
	PlayerControllerInterface* interfacePtr = (PlayerControllerInterface*)interfaceIntPtr;
	ControllerType* ctrlPtr = (ControllerType*)interfacePtr.object;
	Allocator allocator = ctrlPtr.context.allocator;

	$if $defined(ControllerType.deinit):
		ctrlPtr.deinit();
	$endif

	alloc::free(allocator, interfacePtr.vTable);
	alloc::free(allocator, ctrlPtr);
}

//----------------------------------------------------

alias ControllerFn = fn void(PlayerControllerInterface* self);
alias ControllerDeltaTimeFn = fn void(PlayerControllerInterface* self, float deltaTime);
alias OnMessageReceivedFn = fn void(PlayerControllerInterface* self, Message message, StringHash senderNameHash, MessageParametersPtr parameters);

struct VirtualTable
{
	ControllerDeltaTimeFn update;
	ControllerDeltaTimeFn tick;
	OnMessageReceivedFn onMessageReceived;
	ControllerFn beforeHotReload;
	ControllerFn afterHotReload;
}

// A hand-rolled vtable for the same reason as ComponentFactoryInterface. Every hook
// is optional on the controller type.
struct PlayerControllerInterface
{
	IntPtr object;
	uint typeNameHash;
	VirtualTable* vTable;
}

fn void PlayerControllerInterface.update(&self, float deltaTime)
{
	self.vTable.update(self, deltaTime);
}

fn void PlayerControllerInterface.tick(&self, float tickDeltaTime)
{
	self.vTable.tick(self, tickDeltaTime);
}

fn void PlayerControllerInterface.onMessageReceived(&self, Message message, StringHash senderNameHash, MessageParametersPtr parameters)
{
	self.vTable.onMessageReceived(self, message, senderNameHash, parameters);
}

fn void PlayerControllerInterface.beforeHotReload(&self)
{
	self.vTable.beforeHotReload(self);
}

fn void PlayerControllerInterface.afterHotReload(&self)
{
	self.vTable.afterHotReload(self);
}

fn void setupVTable(PlayerControllerInterface* iface, VirtualTable* vTable) <ControllerType>
{
	vTable.update = fn void(PlayerControllerInterface* self, float deltaTime) {
		$if $defined(ControllerType.update):
			((ControllerType*)self.object).update(deltaTime);
		$endif
	};
	vTable.tick = fn void(PlayerControllerInterface* self, float tickDeltaTime) {
		$if $defined(ControllerType.tick):
			((ControllerType*)self.object).tick(tickDeltaTime);
		$endif
	};
	vTable.onMessageReceived = fn void(PlayerControllerInterface* self, Message message, StringHash senderNameHash, MessageParametersPtr parameters) {
		$if $defined(ControllerType.onMessageReceived):
			((ControllerType*)self.object).onMessageReceived(message, senderNameHash, parameters);
		$endif
	};
	vTable.beforeHotReload = fn void(PlayerControllerInterface* self) {
		$if $defined(ControllerType.beforeHotReload):
			((ControllerType*)self.object).beforeHotReload();
		$endif
	};
	vTable.afterHotReload = fn void(PlayerControllerInterface* self) {
		$if $defined(ControllerType.afterHotReload):
			((ControllerType*)self.object).afterHotReload();
		$endif
	};

	iface.vTable = vTable;
}

//----------------------------------------------------

struct ClientPlayerController
{
	InteropTypedPtr cppPtr;
	Allocator allocator;
}

fn void ClientPlayerController.init(&self, InteropTypedPtr cppPtr, Allocator allocator)
{
	self.cppPtr = cppPtr;
	self.allocator = allocator;
}

fn ClientPtr ClientPlayerController.getClient(&self)
{
	return { .cppPtr = api::playerController_getClient(self.cppPtr), .allocator = self.allocator };
}

fn float ClientPlayerController.getInputRange(&self, ushort inputID)
{
	return api::playerController_getInputRange(self.cppPtr, inputID);
}

fn bool ClientPlayerController.getInputState(&self, ushort inputID)
{
	return api::playerController_getInputState(self.cppPtr, inputID);
}

fn bool ClientPlayerController.getInputAction(&self, ushort inputID)
{
	return api::playerController_getInputAction(self.cppPtr, inputID);
}

fn void ClientPlayerController.subscribeToMessageCategory(&self, int cat)
{
	api::playerController_subscribeToMessageCategory(self.cppPtr, cat);
}

fn MessageParametersPtr ClientPlayerController.allocMsgParams(&self)
{
	MessageParametersPtr parameters;
	parameters.init(api::playerController_allocMsgParams(self.cppPtr));
	return parameters;
}

fn void ClientPlayerController.sendMessage(&self, Message message)
{
	api::playerController_sendMessage(self.cppPtr, message, 0);
}

fn void ClientPlayerController.sendMessageWithParams(&self, Message message, MessageParametersPtr parameters)
{
	api::playerController_sendMessage(self.cppPtr, message, parameters.cppPtr);
}

//----------------------------------------------------

struct ServerPlayerController
{
	InteropTypedPtr cppPtr;
	Allocator allocator;
}

fn void ServerPlayerController.init(&self, InteropTypedPtr cppPtr, Allocator allocator)
{
	self.cppPtr = cppPtr;
	self.allocator = allocator;
}

fn ServerPtr ServerPlayerController.getServer(&self)
{
	return { .cppPtr = api::playerController_getServer(self.cppPtr), .allocator = self.allocator };
}

fn float ServerPlayerController.getInputRange(&self, ushort inputID)
{
	return api::playerController_getInputRange(self.cppPtr, inputID);
}

fn bool ServerPlayerController.getInputState(&self, ushort inputID)
{
	return api::playerController_getInputState(self.cppPtr, inputID);
}

fn bool ServerPlayerController.getInputAction(&self, ushort inputID)
{
	return api::playerController_getInputAction(self.cppPtr, inputID);
}

fn void ServerPlayerController.subscribeToMessageCategory(&self, int cat)
{
	api::playerController_subscribeToMessageCategory(self.cppPtr, cat);
}

fn MessageParametersPtr ServerPlayerController.allocMsgParams(&self)
{
	MessageParametersPtr parameters;
	parameters.init(api::playerController_allocMsgParams(self.cppPtr));
	return parameters;
}

fn void ServerPlayerController.sendMessage(&self, Message message)
{
	api::playerController_sendMessage(self.cppPtr, message, 0);
}

fn void ServerPlayerController.sendMessageWithParams(&self, Message message, MessageParametersPtr parameters)
{
	api::playerController_sendMessage(self.cppPtr, message, parameters.cppPtr);
}
