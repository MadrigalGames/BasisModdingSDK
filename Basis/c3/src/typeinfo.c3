// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::typeinfo;
import basis;

// Matches the BASIS_TYPE_* values on the C++ side.
constset TypeID : int
{
	INVALID = 0,
	FLOAT = 1,
	DOUBLE = 2,
	INT8 = 3,
	UINT8 = 4,
	INT16 = 5,
	UINT16 = 6,
	INT32 = 7,
	UINT32 = 8,
	INT64 = 9,
	UINT64 = 10,
	BOOL = 11,
	STRING = 12,
	RESOURCE_REF = 13,
	VEC2 = 14,
	VEC3 = 15,
	VEC4 = 16,
	MAT4 = 17,
	QUATERNION = 18,
	GAME_OBJECT_TRANSFORM = 19,
	COLOR = 20,
	NAMED_VALUE_COLLECTION = 21,
	VEC2_INT = 22,
	VEC3_INT = 23,
	SCRIPT_CODE = 24,
	GAME_OBJECT_REF = 25,
	EMPTY = 26,
	ENUM = 27,
	MAT43 = 28,
	MAT3 = 29,
}

constset ResourceTypeID : int
{
	UNKNOWN = 0,
	RAW_DATA_FILE = 1,
	CURVE = 2,
	JSON_DOCUMENT = 3,
	MATERIAL = 4,
	TEXTURE = 5,
	SHADER_PROGRAM = 6,
	MESH = 7,
	PARTICLE_SYSTEM = 8,
	VIDEO_CLIP = 9,
}

macro TypeID getTypeID($Type)
{
	$switch $Type::typeid:
		$case float::typeid: return TypeID.FLOAT;
		$case double::typeid: return TypeID.DOUBLE;

		$case ichar::typeid: return TypeID.INT8;
		$case char::typeid: return TypeID.UINT8;
		$case short::typeid: return TypeID.INT16;
		$case ushort::typeid: return TypeID.UINT16;
		$case int::typeid: return TypeID.INT32;
		$case uint::typeid: return TypeID.UINT32;
		$case long::typeid: return TypeID.INT64;
		$case ulong::typeid: return TypeID.UINT64;
		$case bool::typeid: return TypeID.BOOL;

		$case Vec2::typeid: return TypeID.VEC2;
		$case Vec3::typeid: return TypeID.VEC3;
		$case Vec4::typeid: return TypeID.VEC4;
		$case Quaternion::typeid: return TypeID.QUATERNION;
		$case Mat43::typeid: return TypeID.MAT43;
		$case Color::typeid: return TypeID.COLOR;
		$case GameObjectRef::typeid: return TypeID.GAME_OBJECT_REF;

		$default: return TypeID.INVALID;
	$endswitch
}

macro ResourceTypeID getResourceTypeID($Type)
{
	$switch $Type::typeid:
		$case RawDataFilePtr::typeid: return ResourceTypeID.RAW_DATA_FILE;
		$case JsonResourcePtr::typeid: return ResourceTypeID.JSON_DOCUMENT;
		$case MaterialResourcePtr::typeid: return ResourceTypeID.MATERIAL;
		$case TextureResourcePtr::typeid: return ResourceTypeID.TEXTURE;
		$case MeshResourcePtr::typeid: return ResourceTypeID.MESH;
		$case CurveResourcePtr::typeid: return ResourceTypeID.CURVE;
		$default: return ResourceTypeID.UNKNOWN;
	$endswitch
}

// A hash of the type's fully qualified name.
fn uint getNameHashFromType() <Type>
{
	return basis::makeStringHash(Type::qname);
}
