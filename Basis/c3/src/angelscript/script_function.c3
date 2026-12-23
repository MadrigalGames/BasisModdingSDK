// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::angelscript::script_function;
import basis;
import basis::bindings;

struct AngelScriptFunctionPtr
{
	CppPtr cppPtr;
}

fn bool AngelScriptFunctionPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void AngelScriptFunctionPtr.prepareCall(&self)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_prepareCall(self.cppPtr);
}

fn void AngelScriptFunctionPtr.setBoolParam(&self, uint i, bool value)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_setBoolParam(self.cppPtr, i, value);
}

fn void AngelScriptFunctionPtr.setIntParam(&self, uint i, int value)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_setIntParam(self.cppPtr, i, value);
}

fn void AngelScriptFunctionPtr.setUintParam(&self, uint i, uint value)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_setUintParam(self.cppPtr, i, value);
}

fn void AngelScriptFunctionPtr.setFloatParam(&self, uint i, float value)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_setFloatParam(self.cppPtr, i, value);
}

fn void AngelScriptFunctionPtr.setStringParam(&self, uint i, String value)
{
	basis::@assert(self.cppPtr != 0);
	InteropString interopValue = basis::toInteropString(value);
	api::angelScriptFunction_setStringParam(self.cppPtr, i, &interopValue);
}

fn void AngelScriptFunctionPtr.setGameObjectRefParam(&self, uint i, StringHash objectNameHash, HostPtr host)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_setGameObjectRefParam(self.cppPtr, i, objectNameHash, host.cppPtr, host.isClient);
}

fn bool AngelScriptFunctionPtr.getReturnBool(&self)
{
	basis::@assert(self.cppPtr != 0);
	return api::angelScriptFunction_getReturnBool(self.cppPtr) == 1;
}

fn int AngelScriptFunctionPtr.getReturnInt(&self)
{
	basis::@assert(self.cppPtr != 0);
	return api::angelScriptFunction_getReturnInt(self.cppPtr);
}

fn uint AngelScriptFunctionPtr.getReturnUint(&self)
{
	basis::@assert(self.cppPtr != 0);
	return api::angelScriptFunction_getReturnUint(self.cppPtr);
}

fn float AngelScriptFunctionPtr.getReturnFloat(&self)
{
	basis::@assert(self.cppPtr != 0);
	return api::angelScriptFunction_getReturnFloat(self.cppPtr);
}

fn void AngelScriptFunctionPtr.executeCall(&self)
{
	basis::@assert(self.cppPtr != 0);
	api::angelScriptFunction_executeCall(self.cppPtr);
}
