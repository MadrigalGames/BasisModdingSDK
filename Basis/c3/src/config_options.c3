// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::config_options;
import basis;
import basis::bindings;

struct ConfigOptionsPtr
{
	CppPtr cppPtr;
}

fn void ConfigOptionsPtr.addString(&self, String name, String value)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopValue = basis::toInteropString(value);
	api::configOptions_addString(self.cppPtr, &interopName, &interopValue);
}

fn void ConfigOptionsPtr.addFloat(&self, String name, float value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_addFloat(self.cppPtr, &interopName, value);
}

fn void ConfigOptionsPtr.addInteger(&self, String name, int value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_addInteger(self.cppPtr, &interopName, value);
}

fn void ConfigOptionsPtr.addBool(&self, String name, bool value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_addBool(self.cppPtr, &interopName, value);
}

// In wasm the string lives in temp memory, so copy it if it needs to stay around.
fn String ConfigOptionsPtr.getString(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString str;
	api::configOptions_getString(self.cppPtr, &interopName, &str);
	return basis::fromInteropString(&str);
}

fn float ConfigOptionsPtr.getFloat(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_getFloat(self.cppPtr, &interopName);
}

fn int ConfigOptionsPtr.getInteger(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_getInteger(self.cppPtr, &interopName);
}

fn bool ConfigOptionsPtr.getBool(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_getBool(self.cppPtr, &interopName);
}

fn void ConfigOptionsPtr.setString(&self, String name, String value)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopValue = basis::toInteropString(value);
	api::configOptions_setString(self.cppPtr, &interopName, &interopValue);
}

fn void ConfigOptionsPtr.setFloat(&self, String name, float value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_setFloat(self.cppPtr, &interopName, value);
}

fn void ConfigOptionsPtr.setInteger(&self, String name, int value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_setInteger(self.cppPtr, &interopName, value);
}

fn void ConfigOptionsPtr.setBool(&self, String name, bool value)
{
	InteropString interopName = basis::toInteropString(name);
	api::configOptions_setBool(self.cppPtr, &interopName, value);
}

fn bool ConfigOptionsPtr.hasString(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_hasString(self.cppPtr, &interopName);
}

fn bool ConfigOptionsPtr.hasFloat(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_hasFloat(self.cppPtr, &interopName);
}

fn bool ConfigOptionsPtr.hasInteger(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_hasInteger(self.cppPtr, &interopName);
}

fn bool ConfigOptionsPtr.hasBool(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::configOptions_hasBool(self.cppPtr, &interopName);
}

fn void ConfigOptionsPtr.save(&self)
{
	api::configOptions_save(self.cppPtr);
}
