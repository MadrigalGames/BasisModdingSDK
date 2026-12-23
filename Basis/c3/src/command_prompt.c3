// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::command_prompt;
import basis;
import basis::bindings;

const sz MAX_FUNCTION_PARAM_COUNT @local = 4;

fn void parseCommand(String command)
{
	InteropString interopCommand = basis::toInteropString(command);
	api::commandPrompt_parseCommand(&interopCommand);
}

fn void fmtAndParseCommand(String fmt, args...) @format(0)
{
	@pool()
	{
		parseCommand(string::tformat(fmt, ...args));
	};
}

fn void registerIntValue(
	String namespace,
	String name,
	FP_void_i32 setCallback,
	FP_i32 getCallback,
	bool onServer,
	String helpText)
{
	InteropString interopNamespace = basis::toInteropString(namespace);
	InteropString interopName = basis::toInteropString(name);
	InteropString interopHelpText = basis::toInteropString(helpText);
	api::commandPrompt_registerIntValue(&interopNamespace, &interopName, setCallback, getCallback, onServer ? 1 : 0, &interopHelpText);
}

fn void registerFloatValue(
	String namespace,
	String name,
	FP_void_f32 setCallback,
	FP_f32 getCallback,
	bool onServer,
	String helpText)
{
	InteropString interopNamespace = basis::toInteropString(namespace);
	InteropString interopName = basis::toInteropString(name);
	InteropString interopHelpText = basis::toInteropString(helpText);
	api::commandPrompt_registerFloatValue(&interopNamespace, &interopName, setCallback, getCallback, onServer ? 1 : 0, &interopHelpText);
}

fn void registerBoolValue(
	String namespace,
	String name,
	FP_void_bool setCallback,
	FP_bool getCallback,
	bool onServer,
	String helpText)
{
	InteropString interopNamespace = basis::toInteropString(namespace);
	InteropString interopName = basis::toInteropString(name);
	InteropString interopHelpText = basis::toInteropString(helpText);
	api::commandPrompt_registerBoolValue(&interopNamespace, &interopName, setCallback, getCallback, onServer ? 1 : 0, &interopHelpText);
}

fn void registerFunction(
	String namespace,
	String name,
	FP_void callback,
	TypeID[] paramTypes,
	bool onServer,
	String helpText)
{
	basis::@assert(paramTypes.len <= MAX_FUNCTION_PARAM_COUNT);

	InteropString interopNamespace = basis::toInteropString(namespace);
	InteropString interopName = basis::toInteropString(name);
	InteropString interopHelpText = basis::toInteropString(helpText);

	int[MAX_FUNCTION_PARAM_COUNT] intParams;
	foreach (i, paramType : paramTypes)
	{
		intParams[i] = (int)paramType;
	}

	api::commandPrompt_registerFunction(&interopNamespace, &interopName, callback, &intParams[0], (uint)paramTypes.len, onServer ? 1 : 0, &interopHelpText);
}

fn void unregister(String namespace, String name)
{
	InteropString interopNamespace = basis::toInteropString(namespace);
	InteropString interopName = basis::toInteropString(name);
	api::commandPrompt_unregister(&interopNamespace, &interopName);
}

fn void outputLine(String fmt, args...) @format(0)
{
	@pool()
	{
		InteropString interopData = basis::toInteropString(string::tformat(fmt, ...args));
		api::commandPrompt_outputLine(&interopData);
	};
}

fn void outputErrorLine(String fmt, args...) @format(0)
{
	@pool()
	{
		InteropString interopData = basis::toInteropString(string::tformat(fmt, ...args));
		api::commandPrompt_outputErrorLine(&interopData);
	};
}

fn int getIntParameter()
{
	return api::commandPrompt_getIntParameter();
}

fn float getFloatParameter()
{
	return api::commandPrompt_getFloatParameter();
}

fn bool getBoolParameter()
{
	return api::commandPrompt_getBoolParameter() == 1;
}

// In wasm the string lives in temp memory, so copy it if it needs to stay around.
fn String getStringParameter()
{
	InteropString str;
	api::commandPrompt_getStringParameter(&str);
	return basis::fromInteropString(&str);
}
