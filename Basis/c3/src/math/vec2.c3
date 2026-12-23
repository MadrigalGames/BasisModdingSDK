// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::vec2;
import basis;
import basis::math;
import basis::binary_stream;

typedef Vec2 = inline float[<2>];

const Vec2 ZERO = { 0, 0 };
const Vec2 ONE = { 1, 1 };
const Vec2 UNIT_X = { 1, 0 };
const Vec2 UNIT_Y = { 0, 1 };

fn Vec2 fromSlice(float[] slice)
{
	return { slice[0], slice[1] };
}

fn Vec2 smoothStep(float p, Vec2 v0, Vec2 v1)
{
	return { basis::math::smoothStep(p, v0.x, v1.x), basis::math::smoothStep(p, v0.y, v1.y) };
}

//----------------------------------------------------

// Scalar and component-wise operators. Without these, mixing in a float variable
// would give the plain vector type back instead of Vec2.

fn Vec2 Vec2.multiplyFloat(self, float f) @operator_s(*)
{
	return { self.x * f, self.y * f };
}

fn Vec2 Vec2.mulComponentwise(self, Vec2 other) @operator(*)
{
	return { self.x * other.x, self.y * other.y };
}

fn Vec2 Vec2.divideFloat(self, float f) @operator(/)
{
	return { self.x / f, self.y / f };
}

fn Vec2 Vec2.divComponentwise(self, Vec2 other) @operator(/)
{
	return { self.x / other.x, self.y / other.y };
}

fn float Vec2.dot(self, Vec2 other)
{
	return self.x * other.x + self.y * other.y;
}

fn float Vec2.length(self)
{
	return basis::math::sqrt(self.dot(self));
}

fn float Vec2.squaredLength(self)
{
	return self.dot(self);
}

// 0 gives self, 1 gives other.
fn Vec2 Vec2.lerp(self, Vec2 other, float amount)
{
	return self + (other - self) * amount;
}

fn float Vec2.perpDot(self, Vec2 other)
{
	return self.y * other.x - self.x * other.y;
}

fn Vec2 Vec2.normalized(self)
{
	float len = self.length();
	basis::@assertd(len > 0.0f, "Zero Vec2 length in normalized().");
	return self * (1.0f / len);
}

fn float Vec2.normalizeAndReturnPrevLength(&self)
{
	float len = self.length();
	basis::@assertd(len > 0.0f, "Zero Vec2 length in normalizeAndReturnPrevLength().");
	*self = *self / len;
	return len;
}

//----------------------------------------------------

fn void Vec2.deserialize(&self, BinaryReadStream* stream)
{
	float x = stream.getFloat();
	float y = stream.getFloat();
	*self = { x, y };
}

fn void Vec2.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.x);
	stream.putFloat(self.y);
}
