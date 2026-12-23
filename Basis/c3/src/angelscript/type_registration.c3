// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::angelscript::type_registration;
import basis;
import basis::bindings;

struct TypeRegistration
{
	CppPtr cppPtr;
}

// Register an enum with AngelScript. We require the user to give the enum name rather
// than reading it from the type, to allow registering the enum exactly how we want.
// The value names are read from the given enum type and converted to PascalCase
// (RELEASE_WHEN_FINISHED becomes ReleaseWhenFinished), the values are the ordinals.
macro void TypeRegistration.registerEnum(&self, String typeName, $Type)
{
	self.registerEnumType(typeName);

	$foreach $i, $name : $Type::names:
		self.registerEnumValue(typeName, @str_pascalcase(@str_lower($name)), $i);
	$endforeach
}

macro void TypeRegistration.registerConstset(&self, String typeName, $Type)
{
	self.registerEnumType(typeName);

	String[$Type::names.len] names;
	$foreach $i, $name : $Type::names:
		names[$i] = @str_pascalcase(@str_lower($name));
	$endforeach

	foreach (i, value : $Type::values)
	{
		self.registerEnumValue(typeName, names[i], (int)($Typefrom($Type::inner))value);
	}
}

fn void TypeRegistration.registerEnumType(&self, String typeName)
{
	InteropString interopTypeName = basis::toInteropString(typeName);
	api::zigAngelScriptTypeRegistration_registerEnumType(self.cppPtr, &interopTypeName);
}

fn void TypeRegistration.registerEnumValue(&self, String typeName, String valueName, int value)
{
	InteropString interopTypeName = basis::toInteropString(typeName);
	InteropString interopValueName = basis::toInteropString(valueName);
	api::zigAngelScriptTypeRegistration_registerEnumValue(self.cppPtr, &interopTypeName, &interopValueName, value);
}
