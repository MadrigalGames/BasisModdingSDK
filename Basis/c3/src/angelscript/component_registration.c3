// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::angelscript::component_registration;
import basis;
import basis::bindings;

struct ComponentRegistration
{
	CppPtr cppPtr;
}

fn void ComponentRegistration.registerComponentType(&self, String typeName)
{
	InteropString interopTypeName = basis::toInteropString(typeName);
	api::zigAngelScriptComponentRegistration_registerComponentType(self.cppPtr, &interopTypeName);
}

// The function is a function pointer or a lambda taking the component's pointer pair address
// followed by the script parameters.
macro void ComponentRegistration.registerComponentMethod(&self, String declaration, function)
{
	$assert $Typeof(function)::kind == FUNC : "registerComponentMethod takes a function pointer or a lambda.";
	self.registerComponentMethodPtr(declaration, (IntPtr)((void*)function));
}

fn void ComponentRegistration.registerComponentMethodPtr(&self, String declaration, IntPtr functionPtr)
{
	InteropString interopDeclaration = basis::toInteropString(declaration);
	api::zigAngelScriptComponentRegistration_registerComponentMethod(self.cppPtr, &interopDeclaration, functionPtr);
}

fn void ComponentRegistration.registerComponentEventAutoComplete(&self, String declaration)
{
	InteropString interopDeclaration = basis::toInteropString(declaration);
	api::zigAngelScriptComponentRegistration_registerComponentEventAutoComplete(self.cppPtr, &interopDeclaration);
}
