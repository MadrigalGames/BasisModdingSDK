// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::exposed_properties;
import basis;
import basis::alloc_string;
import basis::angelscript::script_code;
import basis::binary_stream;
import basis::bindings;
import basis::exposed_properties::exposed_property_layout_reader;
import basis::game_object::game_object_ref;

// Exposed properties are struct fields tagged with one of the attributes below, listed to the
// editor in field order. Categories and buttons are ExposedLayoutItem fields, whose name is the
// category name or the button's action ID.
//
//   float speed @Exposed(1.0f, "displayName=Speed");
//   ExposedLayoutItem advanced @ExposedCategory("Advanced", "");
//   AllocString meshPath @ExposedResourceRef(ResourceTypeID.MESH, "", "parent=advanced");
//
// @Exposed takes the kind from the field type, which can be a number, bool, vector or color,
// an enum (backed by its ordinal), a constset (backed by its values), an AllocString or
// InPlaceString, or a GameObjectRef.

constset ExposedPropertyType : int
{
	PROPERTY = 0,
	BUTTON = 1,
	CATEGORY = 2,
}

typedef ExposedLayoutItem = char;

// The tag values of "exposed_kind". The attribute macros use the literals.
const int KIND_VALUE = 1;
const int KIND_RESOURCE_REF = 2;
const int KIND_SCRIPT_CODE = 3;
const int KIND_CATEGORY = 4;
const int KIND_BUTTON = 5;

attrmacro @Exposed(defaultValue, options) = @tag("exposed_kind", 1), @tag("exposed_default", defaultValue), @tag("exposed_options", options);
attrmacro @ExposedResourceRef(resourceType, defaultValue, options) = @tag("exposed_kind", 2), @tag("exposed_resource_type", resourceType), @tag("exposed_default", defaultValue), @tag("exposed_options", options);
attrmacro @ExposedScriptCode(template, options) = @tag("exposed_kind", 3), @tag("exposed_template", template), @tag("exposed_options", options);
attrmacro @ExposedCategory(displayName, options) = @tag("exposed_kind", 4), @tag("exposed_display_name", displayName), @tag("exposed_options", options);
attrmacro @ExposedButton(actionName, buttonText, options) = @tag("exposed_kind", 5), @tag("exposed_action_name", actionName), @tag("exposed_button_text", buttonText), @tag("exposed_options", options);

//----------------------------------------------------

macro bool hasExposedProperties($Type) @const
{
	var $has = false;
	$foreach $m : $Type::members:
		$if $m.has_tag("exposed_kind"):
			$has = true;
		$endif
	$endforeach
	return $has;
}

// AllocString and InPlaceString fields, the latter recognized by its str() method.
macro bool isStringType($FieldType) @const
{
	return $FieldType::typeid == AllocString::typeid ||| ($FieldType::typeid != GameObjectRef::typeid &&& $defined($FieldType.str));
}

macro TypeID valueTypeID($FieldType) @const
{
	$switch:
		$case isStringType($FieldType): return TypeID.STRING;
		$case $FieldType::typeid == GameObjectRef::typeid: return TypeID.GAME_OBJECT_REF;
		$case $FieldType::kind == ENUM ||| $FieldType::kind == CONSTDEF: return TypeID.ENUM;
		$default: return typeinfo::getTypeID($FieldType);
	$endswitch
}

//----------------------------------------------------

macro void readLayout($Type, ExposedPropertyLayoutReaderPtr reader)
{
	reader.init(1); // Every layout currently reports version 1.

	$foreach $m : $Type::members:
		$if $m.has_tag("exposed_kind"):
			var $kind = $m.get_tag("exposed_kind");
			var $FieldType = $Typefrom($m.type);

			$switch:
				$case $kind == KIND_VALUE:
					$switch:
						$case isStringType($FieldType):
							reader.processString($m.name, $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
						$case $FieldType::typeid == GameObjectRef::typeid:
							reader.processGameObjectRef($m.name, $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
						$case $FieldType::kind == ENUM:
							reader.processEnum($FieldType, $m.name, $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
						$case $FieldType::kind == CONSTDEF:
							reader.processConstset($FieldType, $m.name, $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
						$default:
							reader.processProperty($FieldType, $m.name, $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
					$endswitch
				$case $kind == KIND_RESOURCE_REF:
					reader.processResourceRef($m.name, $m.get_tag("exposed_resource_type"), $m.get_tag("exposed_default"), $m.get_tag("exposed_options"));
				$case $kind == KIND_SCRIPT_CODE:
					reader.processScriptCode($m.name, $m.get_tag("exposed_template"), $m.get_tag("exposed_options"));
				$case $kind == KIND_CATEGORY:
					reader.processCategory($m.name, $m.get_tag("exposed_display_name"), $m.get_tag("exposed_options"));
				$case $kind == KIND_BUTTON:
					reader.processButton($m.name, $m.get_tag("exposed_action_name"), $m.get_tag("exposed_button_text"), $m.get_tag("exposed_options"));
			$endswitch
		$endif
	$endforeach

	reader.allPropertiesProcessed();
}

// Returns the number of entries written to metaBuffer.
macro uint readMeta($Type, InteropExposedPropertyMeta* metaBuffer, uint metaBufferLength, InteropBuffer* defaultValueBuffer, InteropBuffer* stringBuffer, Allocator allocator)
{
	BinaryWriteStream defaultValueStream;
	defaultValueStream.init(defaultValueBuffer.ptr[:defaultValueBuffer.capacity], true);

	BinaryWriteStream stringStream;
	stringStream.init(stringBuffer.ptr[:stringBuffer.capacity], true);

	uint i = 0;

	$foreach $m : $Type::members:
		$if $m.has_tag("exposed_kind"):
			var $kind = $m.get_tag("exposed_kind");
			var $FieldType = $Typefrom($m.type);

			{
				basis::@assertd(i < metaBufferLength, "Exposed property meta buffer too small.");
				InteropExposedPropertyMeta* meta = &metaBuffer[i];

				$switch:
					$case $kind == KIND_CATEGORY:
						meta.exposedPropertyType = (int)ExposedPropertyType.CATEGORY;
						meta.typeID = (int)TypeID.EMPTY;
						meta.versionAdded = -1;
					$case $kind == KIND_BUTTON:
						meta.exposedPropertyType = (int)ExposedPropertyType.BUTTON;
						meta.typeID = (int)TypeID.EMPTY;
						meta.versionAdded = -1;
					$default:
						meta.exposedPropertyType = (int)ExposedPropertyType.PROPERTY;
						meta.versionAdded = 1;
						meta.defaultValueBufferOffset = (int)defaultValueStream.cursorPosition;

						$switch:
							$case $kind == KIND_RESOURCE_REF:
								meta.typeID = (int)TypeID.RESOURCE_REF;
								defaultValueStream.putString($m.get_tag("exposed_default"));
							$case $kind == KIND_SCRIPT_CODE:
								meta.typeID = (int)TypeID.SCRIPT_CODE;
								ScriptCode sc;
								sc.initTemplate(allocator, $m.get_tag("exposed_template"));
								sc.serialize(&defaultValueStream);
								sc.deinit();
							$default:
								meta.typeID = (int)valueTypeID($FieldType);
								serializeDefaultValue($FieldType, &defaultValueStream, $m.get_tag("exposed_default"));
						$endswitch
				$endswitch

				meta.nameStartOffset = (uint)stringStream.cursorPosition;
				meta.nameLength = (uint)$m.name.len;
				stringStream.write($m.name);

				String options = $m.get_tag("exposed_options");
				meta.optionsStartOffset = (uint)stringStream.cursorPosition;
				meta.optionsLength = (uint)options.len;
				stringStream.write(options);

				++i;
			}
		$endif
	$endforeach

	defaultValueBuffer.len = (uint)defaultValueStream.cursorPosition;
	stringBuffer.len = (uint)stringStream.cursorPosition;

	return i;
}

// Direction 0 reads the values from the buffer into the component, 1 writes them to the buffer.
macro void syncValues($Type, component, InteropBuffer* valueBuffer, int direction)
{
	if (direction == 0)
	{
		BinaryReadStream valueStream;
		valueStream.init(valueBuffer.ptr[:valueBuffer.capacity], true);

		$foreach $m : $Type::members:
			$if $m.has_tag("exposed_kind") &&& $m.get_tag("exposed_kind") <= KIND_SCRIPT_CODE:
				var $FieldType = $Typefrom($m.type);

				$switch:
					$case $FieldType::typeid == AllocString::typeid:
						valueStream.deserializeString(&component.$m);
					$case isStringType($FieldType):
						if (catch valueStream.deserializeInPlaceString(&component.$m))
						{
							basis::@assertd(false, "Error deserializing an exposed in-place string property.");
						}
					$case $FieldType::typeid == GameObjectRef::typeid:
						component.$m.deserialize(&valueStream);
					$case $FieldType::typeid == ScriptCode::typeid:
						if (catch component.$m.tryDeserialize(&valueStream))
						{
							basis::@assertd(false, "Error deserializing an exposed script code property.");
						}
					$case $FieldType::kind == ENUM:
						component.$m = $FieldType::from_ordinal(valueStream.getInt(uint));
					$case $FieldType::kind == CONSTDEF:
						component.$m = ($FieldType)($Typefrom($FieldType::inner))valueStream.getInt(uint);
					$case $FieldType::kind == SIGNED_INT ||| $FieldType::kind == UNSIGNED_INT:
						component.$m = valueStream.getInt($FieldType);
					$case $FieldType::kind == FLOAT:
						component.$m = valueStream.getFloat();
					$case $FieldType::kind == BOOL:
						component.$m = valueStream.getBool();
					$default:
						component.$m.deserialize(&valueStream);
				$endswitch
			$endif
		$endforeach

		valueBuffer.len = (uint)valueStream.cursorPosition;
	}
	else
	{
		BinaryWriteStream valueStream;
		valueStream.init(valueBuffer.ptr[:valueBuffer.capacity], true);

		$foreach $m : $Type::members:
			$if $m.has_tag("exposed_kind") &&& $m.get_tag("exposed_kind") <= KIND_SCRIPT_CODE:
				var $FieldType = $Typefrom($m.type);

				$switch:
					$case isStringType($FieldType):
						valueStream.putString(component.$m.str());
					$case $FieldType::typeid == GameObjectRef::typeid:
						component.$m.serialize(&valueStream);
					$case $FieldType::typeid == ScriptCode::typeid:
						component.$m.serialize(&valueStream);
					$case $FieldType::kind == ENUM:
						valueStream.putInt(uint, (uint)component.$m.ordinal);
					$case $FieldType::kind == CONSTDEF:
						valueStream.putInt(uint, (uint)($Typefrom($FieldType::inner))component.$m);
					$case $FieldType::kind == SIGNED_INT ||| $FieldType::kind == UNSIGNED_INT:
						valueStream.putInt($FieldType, component.$m);
					$case $FieldType::kind == FLOAT:
						valueStream.putFloat(component.$m);
					$case $FieldType::kind == BOOL:
						valueStream.putBool(component.$m);
					$default:
						valueStream.put($FieldType, component.$m);
				$endswitch
			$endif
		$endforeach

		valueBuffer.len = (uint)valueStream.cursorPosition;
	}
}

macro void serializeDefaultValue($FieldType, BinaryWriteStream* stream, defaultValue) @local
{
	$switch:
		$case isStringType($FieldType):
			stream.putString(defaultValue);
		$case $FieldType::typeid == GameObjectRef::typeid:
			game_object_ref::serializeStatic(defaultValue, basis::makeStringHash(defaultValue), stream);
		$case $FieldType::kind == ENUM:
			$FieldType value = defaultValue;
			stream.putInt(uint, (uint)value.ordinal);
		$case $FieldType::kind == CONSTDEF:
			$FieldType value = defaultValue;
			stream.putInt(uint, (uint)($Typefrom($FieldType::inner))value);
		$case $FieldType::kind == SIGNED_INT ||| $FieldType::kind == UNSIGNED_INT:
			stream.putInt($FieldType, ($FieldType)defaultValue);
		$case $FieldType::kind == FLOAT:
			stream.putFloat(defaultValue);
		$case $FieldType::kind == BOOL:
			stream.putBool(defaultValue);
		$default:
			stream.put($FieldType, defaultValue);
	$endswitch
}
