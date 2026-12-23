// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::json_helper;
import basis;
import std::collections::object;
import std::encoding::json;

// Converts values to and from JSON with full control over the layout. Structs become objects,
// arrays and slices arrays, vector types objects with x, y, z and w keys (r, g, b and a for
// Color), and enums and constsets the PascalCase form of their value names. Reading ignores unknown keys,
// leaves missing ones zeroed, or at the values a struct's setDefaults(&self) gives them, and matches
// enum names regardless of case and underscores.

excuse
{
	INVALID_FLOAT,
	UNEXPECTED_TYPE,
	UNKNOWN_ENUM_VALUE,
}

// JSON text written into a document as it is, and read back as text. For a field whose content
// the surrounding type does not know, eg. another system's save state.
struct RawJson
{
	String text;
}

const String[4] VECTOR_KEYS @local = { "x", "y", "z", "w" };
const String[4] COLOR_KEYS @local = { "r", "g", "b", "a" };

//----------------------------------------------------

fn void? write(DString* out, Type value) <Type>
{
	$switch:
		$case Type::typeid == RawJson::typeid:
			out.append_string(value.text.len > 0 ? value.text : "{}");
		$case Type::typeid == String::typeid:
			writeString(out, value);
		$case Type::kind == TYPEDEF &&& $Typefrom(Type::inner)::kind == VECTOR:
			out.append_char('{');
			for (sz i = 0; i < $Typefrom(Type::inner)::len; ++i)
			{
				if (i > 0) out.append_char(',');
				writeString(out, Type::typeid == Color::typeid ? COLOR_KEYS[i] : VECTOR_KEYS[i]);
				out.append_char(':');
				write{$Typefrom(Type::inner)::inner}(out, value[i])!;
			}
			out.append_char('}');
		$case Type::kind == STRUCT:
			out.append_char('{');
			$foreach $i, $member : Type::members:
				$if $member.name == "":
					$error "Anonymous members are not supported in JSON conversion.";
				$endif
				$if $i > 0:
					out.append_char(',');
				$endif
				writeString(out, $member.name);
				out.append_char(':');
				write{$member.type}(out, value.$member)!;
			$endforeach
			out.append_char('}');
		$case Type::kind == ARRAY:
			writeArray{Type::inner}(out, value[..])!;
		$case Type::kind == SLICE:
			writeArray{Type::inner}(out, value)!;
		$case Type::kind == ENUM:
			writeEnum{Type}(out, value);
		$case Type::kind == CONSTDEF &&& $defined(Type::names):
			writeConstset{Type}(out, value)!;
		$case Type::kind == CONSTDEF ||| Type::kind == TYPEDEF:
			write{Type::inner}(out, ($Typefrom(Type::inner))value)!;
		$case Type::kind == SIGNED_INT ||| Type::kind == UNSIGNED_INT:
			out.appendf("%d", value);
		$case Type::kind == FLOAT:
			writeFloat(out, (double)value, Type::typeid == float::typeid)!;
		$case Type::kind == BOOL:
			out.append_string(value ? "true" : "false");
		$default:
			$error "Unsupported type in JSON conversion.";
	$endswitch
}

// The strings and slices of the result are allocated with the allocator.
fn Type? read(Allocator allocator, String json) <Type>
{
	Object* root = json::parse(allocator, json)!;
	defer root.free();

	return readObject{Type}(allocator, root);
}

// Like read(), from an already parsed object, eg. one member of a larger document.
fn Type? readObject(Allocator allocator, Object* obj) <Type>
{
	Type result;
	readValue{Type}(allocator, obj, &result)!;
	return result;
}

//----------------------------------------------------

fn void? writeArray(DString* out, Element[] elements) <Element> @local
{
	out.append_char('[');
	foreach (i, element : elements)
	{
		if (i > 0) out.append_char(',');
		write{Element}(out, element)!;
	}
	out.append_char(']');
}

fn void writeEnum(DString* out, Enum value) <Enum> @local
{
	String[Enum::names.len] names;
	$foreach $i, $name : Enum::names:
		names[$i] = @str_pascalcase(@str_lower($name));
	$endforeach

	writeString(out, names[value.ordinal]);
}

// A constset value is written by name like an enum value. A value that matches none of the
// constants, eg. a combination of flags, is written as its number.
fn void? writeConstset(DString* out, Constset value) <Constset> @local
{
	String[Constset::names.len] names;
	$foreach $i, $name : Constset::names:
		names[$i] = @str_pascalcase(@str_lower($name));
	$endforeach

	foreach (i, constant : Constset::values)
	{
		if (constant == value)
		{
			writeString(out, names[i]);
			return;
		}
	}

	write{Constset::inner}(out, ($Typefrom(Constset::inner))value)!;
}

fn void? writeFloat(DString* out, double value, bool singlePrecision) @local
{
	// Only NaN and infinity give a nonzero difference here.
	if (value - value != 0.0) return INVALID_FLOAT~;

	// Nine significant digits read a float back exactly, seventeen a double.
	if (singlePrecision)
	{
		out.appendf("%.9g", value);
	}
	else
	{
		out.appendf("%.17g", value);
	}
}

fn void writeString(DString* out, String str) @local
{
	out.append_char('"');

	foreach (c : str)
	{
		switch (c)
		{
			case '"':
				out.append_string("\\\"");
			case '\\':
				out.append_string("\\\\");
			case '\n':
				out.append_string("\\n");
			case '\r':
				out.append_string("\\r");
			case '\t':
				out.append_string("\\t");
			default:
				if (c < 0x20)
				{
					out.appendf("\\u%04x", c);
				}
				else
				{
					out.append_char(c);
				}
		}
	}

	out.append_char('"');
}

//----------------------------------------------------

fn void? readValue(Allocator allocator, Object* obj, Type* out) <Type> @local
{
	$switch:
		$case Type::typeid == RawJson::typeid:
			out.text = json::marshal_try(allocator, obj)!;
		$case Type::typeid == String::typeid:
			if (!obj.is_string()) return UNEXPECTED_TYPE~;
			*out = obj.s.copy(allocator);
		$case Type::kind == TYPEDEF &&& $Typefrom(Type::inner)::kind == VECTOR:
			if (!obj.is_map()) return UNEXPECTED_TYPE~;
			for (sz i = 0; i < $Typefrom(Type::inner)::len; ++i)
			{
				String key = Type::typeid == Color::typeid ? COLOR_KEYS[i] : VECTOR_KEYS[i];
				if (try element = obj.get(key))
				{
					$Typefrom($Typefrom(Type::inner)::inner) value;
					readValue{$Typefrom(Type::inner)::inner}(allocator, element, &value)!;
					(*out)[i] = value;
				}
			}
		$case Type::kind == STRUCT:
			if (!obj.is_map()) return UNEXPECTED_TYPE~;
			$if $defined(out.setDefaults()):
				out.setDefaults();
			$endif
			$foreach $member : Type::members:
				if (try child = obj.get($member.name))
				{
					readValue{$member.type}(allocator, child, &out.$member)!;
				}
			$endforeach
		$case Type::kind == ARRAY:
			if (!obj.is_array()) return UNEXPECTED_TYPE~;
			sz count = obj.get_len() < Type::len ? obj.get_len() : Type::len;
			for (sz i = 0; i < count; ++i)
			{
				readValue{Type::inner}(allocator, obj.get_at(i), &(*out)[i])!;
			}
		$case Type::kind == SLICE:
			if (!obj.is_array()) return UNEXPECTED_TYPE~;
			*out = alloc::new_array(allocator, $Typefrom(Type::inner), obj.get_len());
			for (sz i = 0; i < obj.get_len(); ++i)
			{
				readValue{Type::inner}(allocator, obj.get_at(i), &(*out)[i])!;
			}
		$case Type::kind == ENUM:
			*out = readEnum{Type}(obj)!;
		$case Type::kind == CONSTDEF &&& $defined(Type::names):
			if (obj.is_string())
			{
				*out = constsetFromName{Type}(obj.s)!;
			}
			else
			{
				readValue{Type::inner}(allocator, obj, ($Typefrom(Type::inner)*)out)!;
			}
		$case Type::kind == CONSTDEF ||| Type::kind == TYPEDEF:
			readValue{Type::inner}(allocator, obj, ($Typefrom(Type::inner)*)out)!;
		$case Type::kind == SIGNED_INT ||| Type::kind == UNSIGNED_INT ||| Type::kind == FLOAT:
			if (obj.is_int())
			{
				*out = (Type)obj.i;
			}
			else if (obj.is_float())
			{
				*out = (Type)obj.f;
			}
			else
			{
				return UNEXPECTED_TYPE~;
			}
		$case Type::kind == BOOL:
			if (!obj.is_bool()) return UNEXPECTED_TYPE~;
			*out = obj.b;
		$default:
			$error "Unsupported type in JSON conversion.";
	$endswitch
}

fn Enum? readEnum(Object* obj) <Enum> @local
{
	if (obj.is_int())
	{
		if (obj.i < 0 || obj.i >= Enum::names.len) return UNKNOWN_ENUM_VALUE~;
		return Enum::from_ordinal((sz)obj.i);
	}

	if (!obj.is_string()) return UNEXPECTED_TYPE~;

	return enumFromName{Enum}(obj.s);
}

// The enum value with the given name, matched like enumNamesMatch(),
// eg. for reading names out of hand-parsed JSON.
fn Enum? enumFromName(String name) <Enum>
{
	foreach (i, valueName : Enum::names)
	{
		if (enumNamesMatch(name, valueName)) return Enum::from_ordinal(i);
	}

	return UNKNOWN_ENUM_VALUE~;
}

// The constset value with the given name, matched like enumNamesMatch().
fn Constset? constsetFromName(String name) <Constset>
{
	foreach (i, constantName : Constset::names)
	{
		if (enumNamesMatch(name, constantName)) return Constset::values[i];
	}

	return UNKNOWN_ENUM_VALUE~;
}

// Compares regardless of case and underscores, so SomeValue, SOME_VALUE and some_value match.
fn bool enumNamesMatch(String a, String b) @local
{
	sz i = 0;
	sz j = 0;

	while (true)
	{
		while (i < a.len && a[i] == '_') ++i;
		while (j < b.len && b[j] == '_') ++j;

		if (i == a.len || j == b.len) return i == a.len && j == b.len;
		if (ascii::to_lower(a[i]) != ascii::to_lower(b[j])) return false;

		++i;
		++j;
	}
}

//----------------------------------------------------

// Members of a parsed JSON object. A missing member asserts.

fn float getFloatMember(Object* object, String name)
{
	return numberAsFloat(getMember(object, name, "float"));
}

fn uint getUint32Member(Object* object, String name)
{
	return (uint)getMember(object, name, "uint32").i;
}

fn int getInt32Member(Object* object, String name)
{
	return (int)getMember(object, name, "int32").i;
}

fn bool getBoolMember(Object* object, String name)
{
	return getMember(object, name, "bool").b;
}

fn String getStringMember(Object* object, String name)
{
	return getMember(object, name, "string").s;
}

// An array, read with get_len() and get_at().
fn Object* getArrayMember(Object* object, String name)
{
	return getMember(object, name, "array");
}

fn Vec2 getVec2Member(Object* object, String name)
{
	Object* array = getMember(object, name, "vec2");
	return { numberAsFloat(array.get_at(0)), numberAsFloat(array.get_at(1)) };
}

fn Vec3 getVec3Member(Object* object, String name)
{
	Object* array = getMember(object, name, "vec3");
	return { numberAsFloat(array.get_at(0)), numberAsFloat(array.get_at(1)), numberAsFloat(array.get_at(2)) };
}

fn Vec4 getVec4Member(Object* object, String name)
{
	Object* array = getMember(object, name, "vec4");
	return { numberAsFloat(array.get_at(0)), numberAsFloat(array.get_at(1)),
		numberAsFloat(array.get_at(2)), numberAsFloat(array.get_at(3)) };
}

// Integers and floats both, since a JSON number may be written either way.
fn float numberAsFloat(Object* value)
{
	return value.is_int() ? (float)value.i : (float)value.f;
}

fn Object* getMember(Object* object, String name, String kind) @local
{
	basis::@assertf(object.has_key(name), "The %s member '%s' is missing.", kind, name);
	return object.get(name) ?? null;
}
