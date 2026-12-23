// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis @feat(!BASIS_BUILD_AS_APP);
import basis::angelscript::type_registration;
import basis::mod_controller_interface;

// Mod controller interface. Used when building the library as a mod.

//----------------------------------------------------

fn void mod_onAppStartup(IntPtr64 modControllerInterfaceIntPtr) @export("Mod_onAppStartup")
{
	castIntPtr(modControllerInterfaceIntPtr).onAppStartup();
}

fn void mod_beforeAppShutdown(IntPtr64 modControllerInterfaceIntPtr) @export("Mod_beforeAppShutdown")
{
	castIntPtr(modControllerInterfaceIntPtr).beforeAppShutdown();
}

fn void mod_onServerCreated(IntPtr64 modControllerInterfaceIntPtr) @export("Mod_onServerCreated")
{
	castIntPtr(modControllerInterfaceIntPtr).onServerCreated();
}

fn void mod_beforeServerDestroyed(IntPtr64 modControllerInterfaceIntPtr) @export("Mod_beforeServerDestroyed")
{
	castIntPtr(modControllerInterfaceIntPtr).beforeServerDestroyed();
}

fn void mod_clientUpdate(IntPtr64 modControllerInterfaceIntPtr, float deltaTime) @export("Mod_clientUpdate")
{
	castIntPtr(modControllerInterfaceIntPtr).onClientUpdate(deltaTime);
}

fn void mod_serverUpdate(IntPtr64 modControllerInterfaceIntPtr, float deltaTime) @export("Mod_serverUpdate")
{
	castIntPtr(modControllerInterfaceIntPtr).onServerUpdate(deltaTime);
}

fn void mod_clientTick(IntPtr64 modControllerInterfaceIntPtr, float tickDeltaTime) @export("Mod_clientTick")
{
	castIntPtr(modControllerInterfaceIntPtr).onClientTick(tickDeltaTime);
}

fn void mod_serverTick(IntPtr64 modControllerInterfaceIntPtr, float tickDeltaTime) @export("Mod_serverTick")
{
	castIntPtr(modControllerInterfaceIntPtr).onServerTick(tickDeltaTime);
}

fn void mod_registerAngelScriptTypes(IntPtr64 modControllerInterfaceIntPtr, CppPtr regPtr) @export("Mod_registerAngelScriptTypes")
{
	TypeRegistration reg = { .cppPtr = regPtr };
	castIntPtr(modControllerInterfaceIntPtr).registerAngelScriptTypes(reg);
}

//----------------------------------------------------

fn ModControllerInterface* castIntPtr(IntPtr64 intPtr) @local
{
	return (ModControllerInterface*)(IntPtr)intPtr;
}
