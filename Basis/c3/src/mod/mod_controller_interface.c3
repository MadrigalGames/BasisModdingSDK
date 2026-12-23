// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::mod_controller_interface;
import basis;

alias ControllerFn = fn void(ModControllerInterface* self);
alias ControllerDeltaTimeFn = fn void(ModControllerInterface* self, float deltaTime);
alias RegisterAngelScriptTypesFn = fn void(ModControllerInterface* self, TypeRegistration reg);

struct VirtualTable
{
	ControllerFn onAppStartup;
	ControllerFn beforeAppShutdown;
	ControllerFn onServerCreated;
	ControllerFn beforeServerDestroyed;
	ControllerDeltaTimeFn onClientUpdate;
	ControllerDeltaTimeFn onServerUpdate;
	ControllerDeltaTimeFn onClientTick;
	ControllerDeltaTimeFn onServerTick;
	RegisterAngelScriptTypesFn registerAngelScriptTypes;
}

// A hand-rolled vtable for the same reason as ComponentFactoryInterface. Every hook
// is optional on the controller type.
struct ModControllerInterface
{
	IntPtr object;
	VirtualTable* vTable;
}

fn void ModControllerInterface.onAppStartup(&self)
{
	self.vTable.onAppStartup(self);
}

fn void ModControllerInterface.beforeAppShutdown(&self)
{
	self.vTable.beforeAppShutdown(self);
}

fn void ModControllerInterface.onServerCreated(&self)
{
	self.vTable.onServerCreated(self);
}

fn void ModControllerInterface.beforeServerDestroyed(&self)
{
	self.vTable.beforeServerDestroyed(self);
}

fn void ModControllerInterface.onClientUpdate(&self, float deltaTime)
{
	self.vTable.onClientUpdate(self, deltaTime);
}

fn void ModControllerInterface.onServerUpdate(&self, float deltaTime)
{
	self.vTable.onServerUpdate(self, deltaTime);
}

fn void ModControllerInterface.onClientTick(&self, float tickDeltaTime)
{
	self.vTable.onClientTick(self, tickDeltaTime);
}

fn void ModControllerInterface.onServerTick(&self, float tickDeltaTime)
{
	self.vTable.onServerTick(self, tickDeltaTime);
}

fn void ModControllerInterface.registerAngelScriptTypes(&self, TypeRegistration reg)
{
	self.vTable.registerAngelScriptTypes(self, reg);
}

//----------------------------------------------------

fn void setupVTable(ModControllerInterface* iface, VirtualTable* vTable) <ControllerType>
{
	vTable.onAppStartup = fn void(ModControllerInterface* self) {
		$if $defined(ControllerType.onAppStartup):
			((ControllerType*)self.object).onAppStartup();
		$endif
	};
	vTable.beforeAppShutdown = fn void(ModControllerInterface* self) {
		$if $defined(ControllerType.beforeAppShutdown):
			((ControllerType*)self.object).beforeAppShutdown();
		$endif
	};
	vTable.onServerCreated = fn void(ModControllerInterface* self) {
		$if $defined(ControllerType.onServerCreated):
			((ControllerType*)self.object).onServerCreated();
		$endif
	};
	vTable.beforeServerDestroyed = fn void(ModControllerInterface* self) {
		$if $defined(ControllerType.beforeServerDestroyed):
			((ControllerType*)self.object).beforeServerDestroyed();
		$endif
	};
	vTable.onClientUpdate = fn void(ModControllerInterface* self, float deltaTime) {
		$if $defined(ControllerType.onClientUpdate):
			((ControllerType*)self.object).onClientUpdate(deltaTime);
		$endif
	};
	vTable.onServerUpdate = fn void(ModControllerInterface* self, float deltaTime) {
		$if $defined(ControllerType.onServerUpdate):
			((ControllerType*)self.object).onServerUpdate(deltaTime);
		$endif
	};
	vTable.onClientTick = fn void(ModControllerInterface* self, float tickDeltaTime) {
		$if $defined(ControllerType.onClientTick):
			((ControllerType*)self.object).onClientTick(tickDeltaTime);
		$endif
	};
	vTable.onServerTick = fn void(ModControllerInterface* self, float tickDeltaTime) {
		$if $defined(ControllerType.onServerTick):
			((ControllerType*)self.object).onServerTick(tickDeltaTime);
		$endif
	};
	vTable.registerAngelScriptTypes = fn void(ModControllerInterface* self, TypeRegistration reg) {
		$if $defined(ControllerType.registerAngelScriptTypes):
			((ControllerType*)self.object).registerAngelScriptTypes(reg);
		$endif
	};

	iface.vTable = vTable;
}
