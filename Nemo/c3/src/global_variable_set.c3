// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::global_variable_set;
import basis;
import nemo;
import nemo::bindings;

struct GlobalVariableSetPtr
{
	CppPtr cppPtr;
}

fn bool GlobalVariableSetPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn String GlobalVariableSetPtr.getPath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::globalVariableSet_getPath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn float GlobalVariableSetPtr.readFloat(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::globalVariableSet_readFloat(self.cppPtr, &interopName);
}

fn void GlobalVariableSetPtr.writeFloat(&self, String name, float value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::globalVariableSet_writeFloat(self.cppPtr, &interopName, value);
}

fn int GlobalVariableSetPtr.readInt(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::globalVariableSet_readInt(self.cppPtr, &interopName);
}

fn void GlobalVariableSetPtr.writeInt(&self, String name, int value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::globalVariableSet_writeInt(self.cppPtr, &interopName, value);
}

fn bool GlobalVariableSetPtr.readBool(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::globalVariableSet_readBool(self.cppPtr, &interopName) == 1;
}

fn void GlobalVariableSetPtr.writeBool(&self, String name, bool value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::globalVariableSet_writeBool(self.cppPtr, &interopName, value ? 1 : 0);
}

fn String GlobalVariableSetPtr.readString(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString valueInteropString;
	nemo::bindings::api::globalVariableSet_readString(self.cppPtr, &interopName, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void GlobalVariableSetPtr.writeString(&self, String name, String value)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopValue = basis::toInteropString(value);
	nemo::bindings::api::globalVariableSet_writeString(self.cppPtr, &interopName, &interopValue);
}

fn void GlobalVariableSetPtr.setDefaultInt(&self, String name, int value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::globalVariableSet_setDefaultInt(self.cppPtr, &interopName, value);
}

fn void GlobalVariableSetPtr.setDefaultBool(&self, String name, bool value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::globalVariableSet_setDefaultBool(self.cppPtr, &interopName, value ? 1 : 0);
}
