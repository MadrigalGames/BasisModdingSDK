// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::vec3;
import basis;
import basis::math;
import basis::binary_stream;

typedef Vec3 = inline float[<3>];

const Vec3 ZERO = { 0, 0, 0 };
const Vec3 ONE = { 1, 1, 1 };
const Vec3 UNIT_X = { 1, 0, 0 };
const Vec3 UNIT_Y = { 0, 1, 0 };
const Vec3 UNIT_Z = { 0, 0, 1 };

fn Vec3 fromSlice(float[] slice)
{
	return { slice[0], slice[1], slice[2] };
}

fn Vec3 lerp(float p, Vec3 v0, Vec3 v1)
{
	return {
		basis::math::lerp(p, v0.x, v1.x),
		basis::math::lerp(p, v0.y, v1.y),
		basis::math::lerp(p, v0.z, v1.z),
	};
}

fn Vec3 smoothStep(float p, Vec3 v0, Vec3 v1)
{
	return {
		basis::math::smoothStep(p, v0.x, v1.x),
		basis::math::smoothStep(p, v0.y, v1.y),
		basis::math::smoothStep(p, v0.z, v1.z),
	};
}

//----------------------------------------------------

// Scalar and component-wise operators. Without these, mixing in a float variable
// would give the plain vector type back instead of Vec3.

fn Vec3 Vec3.multiplyFloat(self, float f) @operator_s(*)
{
	return { self.x * f, self.y * f, self.z * f };
}

fn Vec3 Vec3.mulComponentwise(self, Vec3 other) @operator(*)
{
	return { self.x * other.x, self.y * other.y, self.z * other.z };
}

fn Vec3 Vec3.divideFloat(self, float f) @operator(/)
{
	return { self.x / f, self.y / f, self.z / f };
}

fn Vec3 Vec3.divComponentwise(self, Vec3 other) @operator(/)
{
	return { self.x / other.x, self.y / other.y, self.z / other.z };
}

fn float Vec3.dot(self, Vec3 other)
{
	return self.x * other.x + self.y * other.y + self.z * other.z;
}

fn Vec3 Vec3.cross(self, Vec3 other)
{
	return {
		self.y * other.z - self.z * other.y,
		self.z * other.x - self.x * other.z,
		self.x * other.y - self.y * other.x,
	};
}

fn float Vec3.length(self)
{
	return basis::math::sqrt(self.dot(self));
}

fn float Vec3.squaredLength(self)
{
	return self.dot(self);
}

// 0 gives self, 1 gives other.
fn Vec3 Vec3.lerp(self, Vec3 other, float amount)
{
	return self + (other - self) * amount;
}

fn Vec3 Vec3.normalized(self)
{
	float len = self.length();
	basis::@assertd(len > 0.0f, "Zero Vec3 length in normalized().");
	return self * (1.0f / len);
}

fn float Vec3.normalizeAndReturnPrevLength(&self)
{
	float len = self.length();
	basis::@assertd(len > 0.0f, "Zero Vec3 length in normalizeAndReturnPrevLength().");
	*self = *self / len;
	return len;
}

fn void Vec3.deserialize(&self, BinaryReadStream* stream)
{
	float x = stream.getFloat();
	float y = stream.getFloat();
	float z = stream.getFloat();
	*self = { x, y, z };
}

fn void Vec3.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.x);
	stream.putFloat(self.y);
	stream.putFloat(self.z);
}

//----------------------------------------------------
// Tests

fn void crossIsComponentFormula() @test
{
	Vec3 a = { 1, 2, 3 };
	Vec3 b = { -4, 5, 0.5f };
	Vec3 expected = {
		a.y * b.z - a.z * b.y,
		a.z * b.x - a.x * b.z,
		a.x * b.y - a.y * b.x,
	};
	assert(basis::math::vec3sAlmostEqual(a.cross(b), expected));
	assert(basis::math::vec3sAlmostEqual(UNIT_X.cross(UNIT_Y), UNIT_Z));
}

fn void normalizedMatchesDivisionByLength() @test
{
	Vec3 v = { 3, -4, 12 };
	assert(basis::math::vec3sAlmostEqual(v.normalized(), { 3.0f / 13.0f, -4.0f / 13.0f, 12.0f / 13.0f }));
}
