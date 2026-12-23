// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::quaternion;
import basis;
import basis::math;
import basis::binary_stream;

struct Quaternion
{
	float w;
	float x;
	float y;
	float z;
}

const Quaternion IDENTITY = { .w = 1, .x = 0, .y = 0, .z = 0 };

fn Quaternion init(float w, float x, float y, float z)
{
	return { .w = w, .x = x, .y = y, .z = z };
}

fn Quaternion initFromRotationMatrix(Mat43 m)
{
	Quaternion q = IDENTITY;
	q.fromRotationMatrix(m);
	return q;
}

fn Quaternion initFromAngleAxis(float theta, Vec3 axis)
{
	Vec3 normalizedAxis = axis.normalized();

	// Compute the half angle and its sin.
	float thetaOver2 = theta * 0.5f;
	float sinThetaOver2 = basis::math::sin(thetaOver2);

	return {
		.w = basis::math::cos(thetaOver2),
		.x = normalizedAxis.x * sinThetaOver2,
		.y = normalizedAxis.y * sinThetaOver2,
		.z = normalizedAxis.z * sinThetaOver2,
	};
}

fn Quaternion initRotationX(float theta)
{
	Quaternion q = IDENTITY;
	q.setRotationX(theta);
	return q;
}

fn Quaternion initRotationY(float theta)
{
	Quaternion q = IDENTITY;
	q.setRotationY(theta);
	return q;
}

fn Quaternion initRotationZ(float theta)
{
	Quaternion q = IDENTITY;
	q.setRotationZ(theta);
	return q;
}

fn Quaternion initFromSlice(float[] slice)
{
	return { .w = slice[0], .x = slice[1], .y = slice[2], .z = slice[3] };
}

fn Quaternion slerp(float t, Quaternion q0, Quaternion q1)
{
	// From 3D Math Primer for Games and Graphics Development:

	// Check for out-of range parameter and return edge points if so
	if (t <= 0.0f) return q0;
	if (t >= 1.0f) return q1;

	// Compute "cosine of angle between quaternions" using dot product
	float cosOmega = q0.dot(q1);

	// If negative dot, use -q1. Two quaternions q and -q
	// represent the same rotation, but may produce
	// different slerp. We chose q or -q to rotate using
	// the acute angle.
	float q1w = q1.w;
	float q1x = q1.x;
	float q1y = q1.y;
	float q1z = q1.z;

	if (cosOmega < 0.0f)
	{
		q1w = -q1w;
		q1x = -q1x;
		q1y = -q1y;
		q1z = -q1z;
		cosOmega = -cosOmega;
	}

	// Compute interpolation fraction, checking for quaternions almost exactly the same
	float k0;
	float k1;

	if (cosOmega > 0.9999f)
	{
		// Very close - just use linear interpolation, which will protect against a divide by zero
		k0 = 1.0f - t;
		k1 = t;
	}
	else
	{
		// Compute the sin of the angle using the trig identity sin^2(omega) + cos^2(omega) = 1
		float sinOmega = basis::math::sqrt(1.0f - cosOmega * cosOmega);

		// Compute the angle from its sin and cosine
		float omega = basis::math::atan2(sinOmega, cosOmega);

		// Compute inverse of denominator, so we only have to divide once
		float oneOverSinOmega = 1.0f / sinOmega;

		// Compute interpolation parameters
		k0 = basis::math::sin((1.0f - t) * omega) * oneOverSinOmega;
		k1 = basis::math::sin(t * omega) * oneOverSinOmega;
	}

	return {
		.w = k0 * q0.w + k1 * q1w,
		.x = k0 * q0.x + k1 * q1x,
		.y = k0 * q0.y + k1 * q1y,
		.z = k0 * q0.z + k1 * q1z,
	};
}

//----------------------------------------------------

fn void Quaternion.setRotationX(&self, float theta)
{
	float thetaOver2 = theta * 0.5f;
	self.w = basis::math::cos(thetaOver2);
	self.x = basis::math::sin(thetaOver2);
	self.y = 0.0f;
	self.z = 0.0f;
}

fn void Quaternion.setRotationY(&self, float theta)
{
	float thetaOver2 = theta * 0.5f;
	self.w = basis::math::cos(thetaOver2);
	self.x = 0.0f;
	self.y = basis::math::sin(thetaOver2);
	self.z = 0.0f;
}

fn void Quaternion.setRotationZ(&self, float theta)
{
	float thetaOver2 = theta * 0.5f;
	self.w = basis::math::cos(thetaOver2);
	self.x = 0.0f;
	self.y = 0.0f;
	self.z = basis::math::sin(thetaOver2);
}

fn float Quaternion.length(self)
{
	return basis::math::sqrt(self.w * self.w + self.x * self.x + self.y * self.y + self.z * self.z);
}

fn void Quaternion.normalize(&self)
{
	float len = self.length();

	// Protect against divide by zero.
	basis::@assertd(len > 0.0f, "Zero length quaternion in normalize().");

	float oneOverLen = 1.0f / len;
	self.w *= oneOverLen;
	self.x *= oneOverLen;
	self.y *= oneOverLen;
	self.z *= oneOverLen;
}

fn float Quaternion.dot(self, Quaternion rhs)
{
	return self.w * rhs.w + self.x * rhs.x + self.y * rhs.y + self.z * rhs.z;
}

fn void Quaternion.fromRotationMatrix(&self, Mat43 m)
{
	// Algorithm in Ken Shoemake's article in 1987 SIGGRAPH course notes article "Quaternion Calculus and Fast Animation".

	float trace = m.e11 + m.e22 + m.e33;

	// Matrix becomes unstable if the trace is too small.
	if (trace > 0.0f)
	{
		float root = basis::math::sqrt(trace + 1.0f);
		self.w = 0.5f * root;
		root = 0.5f / root;
		self.x = (m.e23 - m.e32) * root;
		self.y = (m.e31 - m.e13) * root;
		self.z = (m.e12 - m.e21) * root;
	}
	else
	{
		// Allows indexing into the vector part of the quaternion.
		float*[3] v = { &self.x, &self.y, &self.z };

		// The rotation part of the matrix, for easy indexing below.
		float[3][3] rot = {
			{ m.e11, m.e12, m.e13 },
			{ m.e21, m.e22, m.e23 },
			{ m.e31, m.e32, m.e33 },
		};

		sz i = 0;
		sz j = 1;
		sz k = 2;

		if (rot[1][1] > rot[0][0])
		{
			// The second trace component is larger than the first.
			i = 1;
			j = 2;
			k = 0;
		}

		if (rot[2][2] > rot[i][i])
		{
			// The third trace component is larger than the first or second.
			i = 2;
			j = 0;
			k = 1;
		}

		float root = basis::math::sqrt(rot[i][i] - rot[j][j] - rot[k][k] + 1.0f);
		*v[i] = 0.5f * root;
		root = 0.5f / root;
		self.w = (rot[j][k] - rot[k][j]) * root;
		*v[j] = (rot[j][i] + rot[i][j]) * root;
		*v[k] = (rot[k][i] + rot[i][k]) * root;
	}
}

fn void Quaternion.fromLocalAxes(&self, Vec3 localX, Vec3 localY, Vec3 localZ)
{
	Mat43 m = basis::math::mat43::fromLocalAxesPosition(localX, localY, localZ, vec3::ZERO);
	self.fromRotationMatrix(m);
}

fn Quaternion Quaternion.conjugate(self)
{
	// Same rotation amount. Opposite axis of rotation.
	return { .w = self.w, .x = -self.x, .y = -self.y, .z = -self.z };
}

fn Quaternion Quaternion.inverse(self)
{
	float norm = self.w * self.w + self.x * self.x + self.y * self.y + self.z * self.z;

	if (norm > 0.0f)
	{
		float oneOverNorm = 1.0f / norm;
		return init(self.w * oneOverNorm, -self.x * oneOverNorm, -self.y * oneOverNorm, -self.z * oneOverNorm);
	}

	basis::@assertd(false, "Error inverting quaternion!");
	return IDENTITY; // Error fallback.
}

// The rotations occur in order from right to left, ie. q is applied first.
fn Quaternion Quaternion.concatenate(self, Quaternion q)
{
	return {
		.w = self.w * q.w - self.x * q.x - self.y * q.y - self.z * q.z,
		.x = self.w * q.x + self.x * q.w + self.y * q.z - self.z * q.y,
		.y = self.w * q.y + self.y * q.w + self.z * q.x - self.x * q.z,
		.z = self.w * q.z + self.z * q.w + self.x * q.y - self.y * q.x,
	};
}

fn Vec3 Quaternion.applyRotationTo(self, Vec3 direction)
{
	Vec3 v = direction;
	float oldLen = v.normalizeAndReturnPrevLength();

	Quaternion vecQuat = { .w = 0.0f, .x = v.x, .y = v.y, .z = v.z };

	Quaternion resQuat = vecQuat.concatenate(self.conjugate());
	resQuat = self.concatenate(resQuat);

	return { resQuat.x * oldLen, resQuat.y * oldLen, resQuat.z * oldLen };
}

fn float Quaternion.getRotationAngle(self)
{
	// From 3D Math Primer for Games and Graphics Development:

	// Compute the half angle. Remember that w = cos(theta / 2)
	float thetaOver2 = basis::math::safeAcos(self.w);

	return thetaOver2 * 2.0f;
}

fn Vec3 Quaternion.getRotationAxis(self)
{
	// From 3D Math Primer for Games and Graphics Development:

	// Compute sin^2(theta/2). Remember that w = cos(theta/2),
	// and sin^2(x) + cos^2(x) = 1
	float sinThetaOver2Sq = 1.0f - self.w * self.w;

	// Protect against numerical imprecision
	if (sinThetaOver2Sq <= 0.0f)
	{
		// Identity quaternion, or numerical imprecision. Just
		// return any valid vector, since it doesn't matter
		return vec3::UNIT_X;
	}

	float oneOverSinThetaOver2 = 1.0f / basis::math::sqrt(sinThetaOver2Sq);

	return { self.x * oneOverSinThetaOver2, self.y * oneOverSinThetaOver2, self.z * oneOverSinThetaOver2 };
}

fn void Quaternion.invert(&self)
{
	*self = self.inverse();
}

fn void Quaternion.deserialize(&self, BinaryReadStream* stream)
{
	self.w = stream.getFloat();
	self.x = stream.getFloat();
	self.y = stream.getFloat();
	self.z = stream.getFloat();
}

fn void Quaternion.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.w);
	stream.putFloat(self.x);
	stream.putFloat(self.y);
	stream.putFloat(self.z);
}

//----------------------------------------------------
// Tests

macro void expectVec3ApproxEqual(Vec3 expected, Vec3 actual) @local
{
	test::eq_approx(expected.x, actual.x, delta: 1e-5);
	test::eq_approx(expected.y, actual.y, delta: 1e-5);
	test::eq_approx(expected.z, actual.z, delta: 1e-5);
}

fn void fromRotationMatrixMatchesInitRotationY() @test
{
	float theta = basis::math::PI / 4.0f;
	Quaternion qm = initFromRotationMatrix(basis::math::mat43::initRotationY(theta));
	Quaternion qd = initRotationY(theta);
	Vec3 v = { 1, 2, 3 };
	assert(basis::math::vec3sAlmostEqual(qd.applyRotationTo(v), qm.applyRotationTo(v)));
}

fn void quaternionMat43RoundTripPreservesRotation() @test
{
	Quaternion q = initFromAngleAxis(1.2f, { 0.3f, 0.7f, 0.5f });
	Mat43 m = basis::math::mat43::fromOrientationPosition(q, vec3::ZERO);
	Quaternion qr = initFromRotationMatrix(m);
	Vec3 v = { 1, 2, 3 };
	assert(basis::math::vec3sAlmostEqual(q.applyRotationTo(v), qr.applyRotationTo(v)));
}

// Known answers for the axis rotations, in the engine's left-handed, Y up, Z forward space.
fn void axisRotationsKnownAnswers() @test
{
	float quarter = basis::math::HALF_PI;
	expectVec3ApproxEqual({ 0, 0, -1 }, initRotationY(quarter).applyRotationTo(vec3::UNIT_X));
	expectVec3ApproxEqual({ 0, 0, 1 }, initRotationX(quarter).applyRotationTo(vec3::UNIT_Y));
	expectVec3ApproxEqual({ 0, 1, 0 }, initRotationZ(quarter).applyRotationTo(vec3::UNIT_X));
}

// Pins the current composition order: a.concatenate(b) applies b first, then a.
fn void concatenateAppliesRightOperandFirst() @test
{
	Quaternion qa = initRotationX(basis::math::HALF_PI);
	Quaternion qb = initRotationY(basis::math::HALF_PI);
	Vec3 v = vec3::UNIT_Y;

	expectVec3ApproxEqual({ 0, 0, 1 }, qa.concatenate(qb).applyRotationTo(v));
	expectVec3ApproxEqual(qa.applyRotationTo(qb.applyRotationTo(v)), qa.concatenate(qb).applyRotationTo(v));
}
