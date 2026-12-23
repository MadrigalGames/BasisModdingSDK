// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math;
import basis;
import basis::bindings;
import basis::math::vec2, basis::math::vec3, basis::math::vec4, basis::math::vec2int, basis::math::vec3int;
import std::math @norecurse;
import std::math::random;

alias Prng = Xoshiro256pp;

constset CoordinateSpace : int
{
	LOCAL = 0,
	PARENT = 1,
	WORLD = 2,
}

const float PI = (float)std::math::PI;
const float HALF_PI = (float)std::math::HALF_PI;
const float TWO_PI = (float)(std::math::PI * 2.0);
const float SQRT2 = (float)std::math::SQRT2;
const float FLOAT_MAX = (float)std::math::FLOAT_MAX;

const float LARGEST_NUMBER = 3.402823466e+38f;
const float SMALLEST_NUMBER = 1.175494351e-38f;

const float LARGE_NUMBER = 1.0e+20f;

//----------------------------------------------------

// Scalar functions. Basis code uses these rather than importing std::math, whose
// type names (Vec3, Mat4, Quaternion) would clash with the Basis math types.

fn float sin(float x)
{
	return std::math::sin(x);
}

fn float cos(float x)
{
	return std::math::cos(x);
}

fn float sqrt(float x)
{
	return std::math::sqrt(x);
}

fn float abs(float x)
{
	return std::math::abs(x);
}

fn float sign(float x)
{
	if (x > 0.0f) return 1.0f;
	if (x < 0.0f) return -1.0f;
	return 0.0f;
}

fn float acos(float x)
{
	return std::math::acos(x);
}

fn float atan2(float y, float x)
{
	return std::math::atan2(y, x);
}

fn float round(float x)
{
	return std::math::round(x);
}

fn float floor(float x)
{
	return std::math::floor(x);
}

fn float ceil(float x)
{
	return std::math::ceil(x);
}

fn float exp(float x)
{
	return std::math::exp(x);
}

fn float min(float a, float b)
{
	return a < b ? a : b;
}

fn float max(float a, float b)
{
	return a > b ? a : b;
}

fn float clamp(float x, float lower, float upper)
{
	return max(lower, min(x, upper));
}

fn float degreesToRadians(float degrees)
{
	return degrees * (PI / 180.0f);
}

//----------------------------------------------------

// Compile-time versions of the scalar functions. They take compile-time values, so constants can use them.

macro float @abs($x) => $x < 0.0f ? -$x : $x;
macro float @degreesToRadians($degrees) => $degrees * (PI / 180.0f);

// Casting to long drops the fraction, rounding toward zero. That is already the floor of a
// positive value and the ceiling of a negative one, so `@floor` steps a negative value with a
// fraction down by one, and `@ceil` steps a positive one up.
macro float @floor($x) => (float)(long)$x - ($x < 0.0f && (float)(long)$x != $x ? 1.0f : 0.0f);
macro float @ceil($x) => (float)(long)$x + ($x > 0.0f && (float)(long)$x != $x ? 1.0f : 0.0f);

//----------------------------------------------------

fn bool floatsAlmostEqual(float v1, float v2)
{
	return abs(v1 - v2) <= 0.000001f;
}

fn bool floatsAlmostEqualEpsilon(float v1, float v2, float epsilon)
{
	return abs(v1 - v2) <= epsilon;
}

fn bool vec2sAlmostEqual(Vec2 v1, Vec2 v2)
{
	return floatsAlmostEqual(v1.x, v2.x) && floatsAlmostEqual(v1.y, v2.y);
}

fn bool vec3sAlmostEqual(Vec3 v1, Vec3 v2)
{
	return floatsAlmostEqual(v1.x, v2.x) && floatsAlmostEqual(v1.y, v2.y) && floatsAlmostEqual(v1.z, v2.z);
}

//----------------------------------------------------

fn float lerp(float p, float f0, float f1)
{
	return f0 + p * (f1 - f0);
}

fn float smoothStep(float p, float f0, float f1)
{
	return lerp((p * p) * (3.0f - 2.0f * p), f0, f1);
}

//----------------------------------------------------

fn float remapFloat(float p, float oldMin, float oldMax, float newMin, float newMax)
{
	// oldMin cannot be larger than oldMax, but newMin can be larger than newMax.
	if (oldMin > oldMax)
	{
		return remapFloat(p, oldMax, oldMin, newMax, newMin);
	}

	float clampedP = clamp(p, oldMin, oldMax);
	return newMin + (clampedP - oldMin) * (newMax - newMin) / (oldMax - oldMin);
}

fn float getRandomFloat(Random rng, float min, float max)
{
	return min + random::next_float(rng) * (max - min);
}

fn uint getRandomUint(Random rng, uint min, uint max)
{
	ulong range = (ulong)max - (ulong)min + 1;
	return (uint)((ulong)min + rng.next_long() % range);
}

fn int getRandomInt(Random rng, int min, int max)
{
	ulong range = (ulong)((long)max - (long)min + 1);
	return (int)((long)min + (long)(rng.next_long() % range));
}

// The seed comes from the engine, so this also works on WASM without WASI.
fn Prng initNewPrng()
{
	Prng prng;
	prng.set_seed_long(basis::bindings::api::core_getRandomSeed());
	return prng;
}

//----------------------------------------------------

fn Vec2 rotateVec2(Vec2 p, Vec2 origin, float angle)
{
	float x = cos(angle) * (p.x - origin.x) - sin(angle) * (p.y - origin.y) + origin.x;
	float y = sin(angle) * (p.x - origin.x) + cos(angle) * (p.y - origin.y) + origin.y;
	return { x, y };
}

// Checks if two 2D lines intersect. If out is given, it is set to the point along lineB (0-1) where the intersection occurs.
fn bool intersectLines2D(Vec2 lineAStart, Vec2 lineAEnd, Vec2 lineBStart, Vec2 lineBEnd, float* out)
{
	Vec2 a = lineAEnd - lineAStart;
	Vec2 b = lineBEnd - lineBStart;

	float f = a.perpDot(b);
	if (floatsAlmostEqual(f, 0.0f))
	{
		// Lines are parallel.
		return false;
	}

	Vec2 c = lineBEnd - lineAEnd;
	float aa = a.perpDot(c);
	float bb = b.perpDot(c);

	if (f < 0.0f)
	{
		if (aa > 0.0f) return false;
		if (bb > 0.0f) return false;
		if (aa < f) return false;
		if (bb < f) return false;
	}
	else
	{
		if (aa < 0.0f) return false;
		if (bb < 0.0f) return false;
		if (aa > f) return false;
		if (bb > f) return false;
	}

	if (out) *out = 1.0f - (aa / f);

	return true;
}

//----------------------------------------------------

// A version of acos that checks for invalid x values and returns safe values regardless.
fn float safeAcos(float x)
{
	if (x <= -1.0f) return PI;
	if (x >= 1.0f) return 0.0f;
	return acos(x);
}
