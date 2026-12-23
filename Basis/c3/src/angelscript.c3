// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::angelscript;
import basis;
import basis::bindings;

alias StringRefConstIn = IntPtr; // Parameter of type: "const string &in"
alias StringRefOut = IntPtr; // Parameter of type: "string &out"

alias CallbackHandle = IntPtr; // Parameter of type "Callback@" or similar.

alias GameObjectRefConstIn = IntPtr; // Parameter of type: "const gameobject &in"
alias GameObjectRefOut = IntPtr; // Parameter of type: "gameobject &out"

alias ColorRefConstIn = IntPtr; // Parameter of type: "const Color &in"
alias ColorRefOut = IntPtr; // Parameter of type: "Color &out"

//----------------------------------------------------

// A runtime-only handle to something, eg. a sound event. ScriptRuntimeHandles in script global data
// don't get saved/loaded by the save game system because the handles' values aren't necessarily
// going to be the same after a reload. NOTE: Keep in sync with ScriptRuntimeHandle in C++!
struct RuntimeHandle
{
	uint kind;
	uint value;
}

const uint RUNTIME_HANDLE_KIND_NONE = 0;
const uint RUNTIME_HANDLE_KIND_GAME_FIRST = 1000;

const RuntimeHandle RUNTIME_HANDLE_NONE = { .kind = RUNTIME_HANDLE_KIND_NONE, .value = 0 };

fn void RuntimeHandle.init(&self, uint kind, uint value)
{
	self.kind = kind;
	self.value = value;
}

fn bool RuntimeHandle.isSet(&self)
{
	return self.value != 0;
}

//----------------------------------------------------

// Used to cast a pointerPairAddress into a component of the
// given type, eg. for use as the self pointer in a bound function.
fn ComponentType* getComponentSelf(IntPtr pointerPairAddress) <ComponentType>
{
	CppC3PointerPair* pointerPair = (CppC3PointerPair*)pointerPairAddress;
	return (ComponentType*)pointerPair.c3;
}

//----------------------------------------------------

// Get the string value of a "const string &in" parameter in a bound function.
fn String getStringRefConstIn(StringRefConstIn p)
{
	InteropString valueInteropString;
	api::angelScriptUtils_getStringRefConstIn(p, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

// Set the string value of a "string &out" parameter in a bound function.
fn void setStringRefOut(StringRefOut p, String val)
{
	InteropString valueInteropString = basis::toInteropString(val);
	api::angelScriptUtils_setStringRefOut(p, &valueInteropString);
}

// Get the string value (object name) of a "const gameobject &in" parameter in a bound function.
fn String getGameObjectRefConstIn(GameObjectRefConstIn p)
{
	InteropString valueInteropString;
	api::angelScriptUtils_getGameObjectRefConstIn(p, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

// Get the string hash value (object name hash) of a "const gameobject &in" parameter in a bound function.
fn StringHash getHashFromGameObjectRefConstIn(GameObjectRefConstIn p)
{
	return api::angelScriptUtils_getHashFromGameObjectRefConstIn(p);
}

// Set the string value (object name) of a "gameobject &out" parameter in a bound function.
fn void setGameObjectRefOut(GameObjectRefOut p, String val)
{
	InteropString valueInteropString = basis::toInteropString(val);
	api::angelScriptUtils_setGameObjectRefOut(p, &valueInteropString);
}

// Get the value of a "const Color &in" parameter in a bound function.
fn Color getColorRefConstIn(ColorRefConstIn p)
{
	Color value;
	api::angelScriptUtils_getColorRefConstIn(p, &value);
	return value;
}

// Set the value of a "Color &out" parameter in a bound function.
fn void setColorRefOut(ColorRefOut p, Color val)
{
	api::angelScriptUtils_setColorRefOut(p, &val);
}

//----------------------------------------------------

// Calls AddRef() on a asIScriptFunction* represented by a CallbackHandle.
fn void addRefToASFuncPtr(CallbackHandle funcPtr)
{
	api::angelScriptUtils_addRefToASFuncPtr(funcPtr);
}

// Calls Release() on a asIScriptFunction* represented by a CallbackHandle.
fn void releaseASFuncPtr(CallbackHandle funcPtr)
{
	api::angelScriptUtils_releaseASFuncPtr(funcPtr);
}
