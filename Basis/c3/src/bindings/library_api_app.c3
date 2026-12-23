// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis @feat(BASIS_BUILD_AS_APP);
import basis::angelscript::type_registration;
import basis::app_interface;
import basis::bindings;
import basis::config_options;

// App interface. Used when building the library as an app, ie. not as a mod.
// The app library is built with -D BASIS_BUILD_AS_APP, mods without it.

//----------------------------------------------------

fn void app_onAppStartup(IntPtr64 appInterfaceIntPtr) @export("App_onAppStartup")
{
	castAppIntPtr(appInterfaceIntPtr).onAppStartup();
}

fn void app_beforeAppShutdown(IntPtr64 appInterfaceIntPtr) @export("App_beforeAppShutdown")
{
	castAppIntPtr(appInterfaceIntPtr).beforeAppShutdown();
}

fn void app_onServerCreated(IntPtr64 appInterfaceIntPtr) @export("App_onServerCreated")
{
	castAppIntPtr(appInterfaceIntPtr).onServerCreated();
}

fn void app_beforeServerDestroyed(IntPtr64 appInterfaceIntPtr) @export("App_beforeServerDestroyed")
{
	castAppIntPtr(appInterfaceIntPtr).beforeServerDestroyed();
}

fn void app_initClientGameFlow(IntPtr64 appInterfaceIntPtr) @export("App_initClientGameFlow")
{
	castAppIntPtr(appInterfaceIntPtr).initClientGameFlow();
}

fn void app_initServerGameFlow(IntPtr64 appInterfaceIntPtr) @export("App_initServerGameFlow")
{
	castAppIntPtr(appInterfaceIntPtr).initServerGameFlow();
}

fn void app_setAppInputMappings(IntPtr64 appInterfaceIntPtr) @export("App_setAppInputMappings")
{
	castAppIntPtr(appInterfaceIntPtr).setInputMappings();
}

fn void app_clientUpdate(IntPtr64 appInterfaceIntPtr, float deltaTime) @export("App_clientUpdate")
{
	castAppIntPtr(appInterfaceIntPtr).onClientUpdate(deltaTime);
}

fn void app_serverUpdate(IntPtr64 appInterfaceIntPtr, float deltaTime) @export("App_serverUpdate")
{
	castAppIntPtr(appInterfaceIntPtr).onServerUpdate(deltaTime);
}

fn void app_clientTick(IntPtr64 appInterfaceIntPtr, float tickDeltaTime) @export("App_clientTick")
{
	castAppIntPtr(appInterfaceIntPtr).onClientTick(tickDeltaTime);
}

fn void app_serverTick(IntPtr64 appInterfaceIntPtr, float tickDeltaTime) @export("App_serverTick")
{
	castAppIntPtr(appInterfaceIntPtr).onServerTick(tickDeltaTime);
}

fn void app_registerAngelScriptTypes(IntPtr64 appInterfaceIntPtr, CppPtr regPtr) @export("App_registerAngelScriptTypes")
{
	TypeRegistration reg = { .cppPtr = regPtr };
	castAppIntPtr(appInterfaceIntPtr).registerAngelScriptTypes(reg);
}

fn IntPtr64 app_createClientPlayerController(IntPtr64 appInterfaceIntPtr, InteropTypedPtr contextCppPtr, int hostID) @export("App_createClientPlayerController")
{
	return castAppIntPtr(appInterfaceIntPtr).createClientPlayerController(contextCppPtr, hostID);
}

fn void app_destroyClientPlayerController(IntPtr64 appInterfaceIntPtr, IntPtr64 interfaceIntPtr) @export("App_destroyClientPlayerController")
{
	castAppIntPtr(appInterfaceIntPtr).destroyClientPlayerController((IntPtr)interfaceIntPtr);
}

fn IntPtr64 app_createServerPlayerController(IntPtr64 appInterfaceIntPtr, InteropTypedPtr contextCppPtr, int hostID) @export("App_createServerPlayerController")
{
	return castAppIntPtr(appInterfaceIntPtr).createServerPlayerController(contextCppPtr, hostID);
}

fn void app_destroyServerPlayerController(IntPtr64 appInterfaceIntPtr, IntPtr64 interfaceIntPtr) @export("App_destroyServerPlayerController")
{
	castAppIntPtr(appInterfaceIntPtr).destroyServerPlayerController((IntPtr)interfaceIntPtr);
}

fn void app_setDefaultConfigOptions(IntPtr64 appInterfaceIntPtr, CppPtr configOptionsPtr) @export("App_setDefaultConfigOptions")
{
	ConfigOptionsPtr configOptions = { .cppPtr = configOptionsPtr };
	castAppIntPtr(appInterfaceIntPtr).setDefaultConfigOptions(configOptions);
}

//----------------------------------------------------

fn AppInterface* castAppIntPtr(IntPtr64 intPtr) @local
{
	return (AppInterface*)(IntPtr)intPtr;
}
