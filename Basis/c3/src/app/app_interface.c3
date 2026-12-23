// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::app_interface;
import basis;
import basis::bindings;

alias AppFn = fn void(AppInterface* self);
alias AppDeltaTimeFn = fn void(AppInterface* self, float deltaTime);
alias CreatePlayerControllerFn = fn IntPtr(AppInterface* self, InteropTypedPtr contextCppPtr, int hostID);
alias DestroyPlayerControllerFn = fn void(AppInterface* self, IntPtr interfaceIntPtr);
alias RegisterAngelScriptTypesFn = fn void(AppInterface* self, TypeRegistration reg);
alias SetDefaultConfigOptionsFn = fn void(AppInterface* self, ConfigOptionsPtr configOptions);

struct VirtualTable
{
	AppFn onAppStartup;
	AppFn beforeAppShutdown;

	AppFn onServerCreated;
	AppFn beforeServerDestroyed;

	AppFn initClientGameFlow;
	AppFn initServerGameFlow;
	AppFn setInputMappings;

	CreatePlayerControllerFn createClientPlayerController;
	DestroyPlayerControllerFn destroyClientPlayerController;
	CreatePlayerControllerFn createServerPlayerController;
	DestroyPlayerControllerFn destroyServerPlayerController;

	AppDeltaTimeFn onClientUpdate;
	AppDeltaTimeFn onServerUpdate;
	AppDeltaTimeFn onClientTick;
	AppDeltaTimeFn onServerTick;

	RegisterAngelScriptTypesFn registerAngelScriptTypes;

	SetDefaultConfigOptionsFn setDefaultConfigOptions;
}

// A hand-rolled vtable for the same reason as ComponentFactoryInterface. setInputMappings
// and the player controller hooks are required on the app type, the rest are optional.
struct AppInterface
{
	IntPtr object;
	VirtualTable* vTable;
}

fn void AppInterface.onAppStartup(&self)
{
	self.vTable.onAppStartup(self);
}

fn void AppInterface.beforeAppShutdown(&self)
{
	self.vTable.beforeAppShutdown(self);
}

fn void AppInterface.onServerCreated(&self)
{
	self.vTable.onServerCreated(self);
}

fn void AppInterface.beforeServerDestroyed(&self)
{
	self.vTable.beforeServerDestroyed(self);
}

fn void AppInterface.initClientGameFlow(&self)
{
	self.vTable.initClientGameFlow(self);
}

fn void AppInterface.initServerGameFlow(&self)
{
	self.vTable.initServerGameFlow(self);
}

fn void AppInterface.setInputMappings(&self)
{
	self.vTable.setInputMappings(self);
}

fn IntPtr AppInterface.createClientPlayerController(&self, InteropTypedPtr contextCppPtr, int hostID)
{
	return self.vTable.createClientPlayerController(self, contextCppPtr, hostID);
}

fn void AppInterface.destroyClientPlayerController(&self, IntPtr interfaceIntPtr)
{
	self.vTable.destroyClientPlayerController(self, interfaceIntPtr);
}

fn IntPtr AppInterface.createServerPlayerController(&self, InteropTypedPtr contextCppPtr, int hostID)
{
	return self.vTable.createServerPlayerController(self, contextCppPtr, hostID);
}

fn void AppInterface.destroyServerPlayerController(&self, IntPtr interfaceIntPtr)
{
	self.vTable.destroyServerPlayerController(self, interfaceIntPtr);
}

fn void AppInterface.onClientUpdate(&self, float deltaTime)
{
	self.vTable.onClientUpdate(self, deltaTime);
}

fn void AppInterface.onServerUpdate(&self, float deltaTime)
{
	self.vTable.onServerUpdate(self, deltaTime);
}

fn void AppInterface.onClientTick(&self, float tickDeltaTime)
{
	self.vTable.onClientTick(self, tickDeltaTime);
}

fn void AppInterface.onServerTick(&self, float tickDeltaTime)
{
	self.vTable.onServerTick(self, tickDeltaTime);
}

fn void AppInterface.registerAngelScriptTypes(&self, TypeRegistration reg)
{
	self.vTable.registerAngelScriptTypes(self, reg);
}

fn void AppInterface.setDefaultConfigOptions(&self, ConfigOptionsPtr configOptions)
{
	self.vTable.setDefaultConfigOptions(self, configOptions);
}

//----------------------------------------------------

fn void setupVTable(AppInterface* iface, VirtualTable* vTable) <AppType>
{
	vTable.onAppStartup = fn void(AppInterface* self) {
		$if $defined(AppType.onAppStartup):
			((AppType*)self.object).onAppStartup();
		$endif
	};
	vTable.beforeAppShutdown = fn void(AppInterface* self) {
		$if $defined(AppType.beforeAppShutdown):
			((AppType*)self.object).beforeAppShutdown();
		$endif
	};
	vTable.onServerCreated = fn void(AppInterface* self) {
		$if $defined(AppType.onServerCreated):
			((AppType*)self.object).onServerCreated();
		$endif
	};
	vTable.beforeServerDestroyed = fn void(AppInterface* self) {
		$if $defined(AppType.beforeServerDestroyed):
			((AppType*)self.object).beforeServerDestroyed();
		$endif
	};
	vTable.initClientGameFlow = fn void(AppInterface* self) {
		$if $defined(AppType.initClientGameFlow):
			((AppType*)self.object).initClientGameFlow();
		$endif
	};
	vTable.initServerGameFlow = fn void(AppInterface* self) {
		$if $defined(AppType.initServerGameFlow):
			((AppType*)self.object).initServerGameFlow();
		$endif
	};
	vTable.setInputMappings = fn void(AppInterface* self) {
		((AppType*)self.object).setInputMappings();
	};
	vTable.createClientPlayerController = fn IntPtr(AppInterface* self, InteropTypedPtr contextCppPtr, int hostID) {
		return ((AppType*)self.object).createClientPlayerController(contextCppPtr, hostID);
	};
	vTable.destroyClientPlayerController = fn void(AppInterface* self, IntPtr interfaceIntPtr) {
		((AppType*)self.object).destroyClientPlayerController(interfaceIntPtr);
	};
	vTable.createServerPlayerController = fn IntPtr(AppInterface* self, InteropTypedPtr contextCppPtr, int hostID) {
		return ((AppType*)self.object).createServerPlayerController(contextCppPtr, hostID);
	};
	vTable.destroyServerPlayerController = fn void(AppInterface* self, IntPtr interfaceIntPtr) {
		((AppType*)self.object).destroyServerPlayerController(interfaceIntPtr);
	};
	vTable.onClientUpdate = fn void(AppInterface* self, float deltaTime) {
		$if $defined(AppType.onClientUpdate):
			((AppType*)self.object).onClientUpdate(deltaTime);
		$endif
	};
	vTable.onServerUpdate = fn void(AppInterface* self, float deltaTime) {
		$if $defined(AppType.onServerUpdate):
			((AppType*)self.object).onServerUpdate(deltaTime);
		$endif
	};
	vTable.onClientTick = fn void(AppInterface* self, float tickDeltaTime) {
		$if $defined(AppType.onClientTick):
			((AppType*)self.object).onClientTick(tickDeltaTime);
		$endif
	};
	vTable.onServerTick = fn void(AppInterface* self, float tickDeltaTime) {
		$if $defined(AppType.onServerTick):
			((AppType*)self.object).onServerTick(tickDeltaTime);
		$endif
	};
	vTable.registerAngelScriptTypes = fn void(AppInterface* self, TypeRegistration reg) {
		$if $defined(AppType.registerAngelScriptTypes):
			((AppType*)self.object).registerAngelScriptTypes(reg);
		$endif
	};
	vTable.setDefaultConfigOptions = fn void(AppInterface* self, ConfigOptionsPtr configOptions) {
		$if $defined(AppType.setDefaultConfigOptions):
			((AppType*)self.object).setDefaultConfigOptions(configOptions);
		$endif
	};

	iface.vTable = vTable;
}
