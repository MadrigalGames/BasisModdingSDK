// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::exposed_properties::exposed_property_layout_reader;
import basis;
import basis::angelscript::script_code;
import basis::binary_stream;
import basis::bindings;
import basis::game_object::game_object_ref;

// Property layouts are only ever read from the main thread, so we can use a global temp buffer.
const sz TEMP_BUFFER_SIZE @local = 256 * 1024;
char[TEMP_BUFFER_SIZE] tempBuffer @local;

// Every property currently reports version 1.
const int VERSION_ADDED @local = 1;

struct ExposedPropertyLayoutReaderPtr
{
	CppPtr cppPtr;
	Allocator allocator;
}

fn void ExposedPropertyLayoutReaderPtr.init(&self, int version)
{
	api::exposedPropertyLayoutReader_init(self.cppPtr, version);
}

// Integers, floats and bools are written as is, other types need a serialize(self, BinaryWriteStream*) method.
macro void ExposedPropertyLayoutReaderPtr.processProperty(&self, $Type, String name, defaultValue, String options)
{
	// An integer default is passed as an int value, not a literal, and C3 won't implicitly narrow it or change
	// its sign, so a uint or ushort field needs the explicit cast.
	$Type typedDefaultValue = $Type::kind == SIGNED_INT ||| $Type::kind == UNSIGNED_INT ??? ($Type)defaultValue : defaultValue;

	BinaryWriteStream stream = binary_stream::initWriteStream(tempBuffer[..], true);

	$switch $Type::kind:
		$case SIGNED_INT:
		$case UNSIGNED_INT:
			stream.putInt($Type, typedDefaultValue);
		$case FLOAT:
			$if $Type::typeid != float::typeid:
				$error "Exposed properties of type double are not supported.";
			$endif
			stream.putFloat(typedDefaultValue);
		$case BOOL:
			stream.putBool(typedDefaultValue);
		$default:
			stream.put($Type, typedDefaultValue);
	$endswitch

	InteropString interopName = basis::toInteropString(name);
	InteropString interopOptions = basis::toInteropString(options);

	TypeID typeID = typeinfo::getTypeID($Type);

	api::exposedPropertyLayoutReader_processProperty(self.cppPtr, &interopName, (int)typeID, &tempBuffer[0], (uint)stream.cursorPosition, VERSION_ADDED, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processString(&self, String name, String defaultValue, String options)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopDefaultValue = basis::toInteropString(defaultValue);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processString(self.cppPtr, &interopName, &interopDefaultValue, VERSION_ADDED, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processResourceRef(&self, String name, ResourceTypeID resourceTypeID, String defaultValue, String options)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopDefaultValue = basis::toInteropString(defaultValue);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processResourceRef(self.cppPtr, &interopName, (int)resourceTypeID, &interopDefaultValue, VERSION_ADDED, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processGameObjectRef(&self, String name, String defaultValue, String options)
{
	BinaryWriteStream stream = binary_stream::initWriteStream(tempBuffer[..], true);

	// We "fake" writing a GameObjectRef here in order to not have to provide an allocator just to create a temp GameObjectRef.
	game_object_ref::serializeStatic(defaultValue, basis::makeStringHash(defaultValue), &stream);

	InteropString interopName = basis::toInteropString(name);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processProperty(self.cppPtr, &interopName, (int)TypeID.GAME_OBJECT_REF, &tempBuffer[0], (uint)stream.cursorPosition, VERSION_ADDED, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processScriptCode(&self, String name, Template template, String options)
{
	BinaryWriteStream stream = binary_stream::initWriteStream(tempBuffer[..], true);

	ScriptCode sc;
	sc.initTemplate(self.allocator, template);
	sc.serialize(&stream);
	sc.deinit();

	InteropString interopName = basis::toInteropString(name);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processProperty(self.cppPtr, &interopName, (int)TypeID.SCRIPT_CODE, &tempBuffer[0], (uint)stream.cursorPosition, VERSION_ADDED, &interopOptions);
}

// The value names are read from the enum and converted to PascalCase (SOME_VALUE becomes
// SomeValue), the integral values are the ordinals.
macro void ExposedPropertyLayoutReaderPtr.processEnum(&self, $Type, String name, defaultValue, String options)
{
	$Type typedDefaultValue = defaultValue;

	InteropString[$Type::names.len] names;
	uint[$Type::names.len] integrals;

	$foreach $i, $valueName : $Type::names:
		names[$i] = basis::toInteropString(@str_pascalcase(@str_lower($valueName)));
		integrals[$i] = $i;
	$endforeach

	InteropString interopName = basis::toInteropString(name);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processEnum(self.cppPtr, &interopName, (uint)typedDefaultValue.ordinal, &names[0], &integrals[0], (uint)$Type::names.len, VERSION_ADDED, &interopOptions);
}

// Listed like an enum, with the names converted the same way, but the integral values are the constants' own values.
macro void ExposedPropertyLayoutReaderPtr.processConstset(&self, $Type, String name, defaultValue, String options)
{
	$Type typedDefaultValue = defaultValue;

	InteropString[$Type::names.len] names;
	uint[$Type::names.len] integrals;

	$foreach $i, $valueName : $Type::names:
		names[$i] = basis::toInteropString(@str_pascalcase(@str_lower($valueName)));
	$endforeach

	foreach (i, value : $Type::values)
	{
		integrals[i] = (uint)($Typefrom($Type::inner))value;
	}

	InteropString interopName = basis::toInteropString(name);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processEnum(self.cppPtr, &interopName, (uint)($Typefrom($Type::inner))typedDefaultValue,
		&names[0], &integrals[0], (uint)$Type::names.len, VERSION_ADDED, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processButton(&self, String actionID, String actionName, String buttonText, String options)
{
	InteropString interopActionID = basis::toInteropString(actionID);
	InteropString interopActionName = basis::toInteropString(actionName);
	InteropString interopButtonText = basis::toInteropString(buttonText);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processButton(self.cppPtr, &interopActionID, &interopActionName, &interopButtonText, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.processCategory(&self, String categoryName, String displayName, String options)
{
	InteropString interopCategoryName = basis::toInteropString(categoryName);
	InteropString interopDisplayName = basis::toInteropString(displayName);
	InteropString interopOptions = basis::toInteropString(options);

	api::exposedPropertyLayoutReader_processCategory(self.cppPtr, &interopCategoryName, &interopDisplayName, &interopOptions);
}

fn void ExposedPropertyLayoutReaderPtr.allPropertiesProcessed(&self)
{
	api::exposedPropertyLayoutReader_allPropertiesProcessed(self.cppPtr);
}
