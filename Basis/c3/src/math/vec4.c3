// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::vec4;
import basis::math;
import basis::binary_stream;

typedef Vec4 = inline float[<4>];

const Vec4 ZERO = { 0, 0, 0, 0 };
const Vec4 ONE = { 1, 1, 1, 1 };
const Vec4 UNIT_X = { 1, 0, 0, 0 };
const Vec4 UNIT_Y = { 0, 1, 0, 0 };
const Vec4 UNIT_Z = { 0, 0, 1, 0 };
const Vec4 UNIT_W = { 0, 0, 0, 1 };

fn Vec4 fromVec3(Vec3 v, float w)
{
	return { v.x, v.y, v.z, w };
}

fn Vec4 fromSlice(float[] slice)
{
	return { slice[0], slice[1], slice[2], slice[3] };
}

//----------------------------------------------------

// Scalar and component-wise operators. Without these, mixing in a float variable
// would give the plain vector type back instead of Vec4.

fn Vec4 Vec4.multiplyFloat(self, float f) @operator_s(*)
{
	return { self.x * f, self.y * f, self.z * f, self.w * f };
}

fn Vec4 Vec4.mulComponentwise(self, Vec4 other) @operator(*)
{
	return { self.x * other.x, self.y * other.y, self.z * other.z, self.w * other.w };
}

fn Vec4 Vec4.divideFloat(self, float f) @operator(/)
{
	return { self.x / f, self.y / f, self.z / f, self.w / f };
}

fn Vec4 Vec4.divComponentwise(self, Vec4 other) @operator(/)
{
	return { self.x / other.x, self.y / other.y, self.z / other.z, self.w / other.w };
}

fn float Vec4.dot(self, Vec4 other)
{
	return self.x * other.x + self.y * other.y + self.z * other.z + self.w * other.w;
}

fn float Vec4.length(self)
{
	return basis::math::sqrt(self.dot(self));
}

fn float Vec4.squaredLength(self)
{
	return self.dot(self);
}

// 0 gives self, 1 gives other.
fn Vec4 Vec4.lerp(self, Vec4 other, float amount)
{
	return self + (other - self) * amount;
}

fn Vec3 Vec4.toVec3(self)
{
	return { self.x, self.y, self.z };
}

//----------------------------------------------------

fn void Vec4.deserialize(&self, BinaryReadStream* stream)
{
	float x = stream.getFloat();
	float y = stream.getFloat();
	float z = stream.getFloat();
	float w = stream.getFloat();
	*self = { x, y, z, w };
}

fn void Vec4.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.x);
	stream.putFloat(self.y);
	stream.putFloat(self.z);
	stream.putFloat(self.w);
}
