// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::mat43;
import basis::math;
import basis::binary_stream;

// Row vectors: x, y, z axes and the translation, one row each.
struct Mat43
{
	float e11;
	float e12;
	float e13;
	float e21;
	float e22;
	float e23;
	float e31;
	float e32;
	float e33;
	float e41;
	float e42;
	float e43;
}

const Mat43 IDENTITY = { .e11 = 1, .e22 = 1, .e33 = 1 };

fn Mat43 init(Vec3 x, Vec3 y, Vec3 z, Vec3 t)
{
	return {
		.e11 = x.x, .e12 = x.y, .e13 = x.z,
		.e21 = y.x, .e22 = y.y, .e23 = y.z,
		.e31 = z.x, .e32 = z.y, .e33 = z.z,
		.e41 = t.x, .e42 = t.y, .e43 = t.z,
	};
}

fn Mat43 fromLocalAxesPosition(Vec3 localX, Vec3 localY, Vec3 localZ, Vec3 position)
{
	return init(localX, localY, localZ, position);
}

fn Mat43 fromOrientationPosition(Quaternion orientation, Vec3 position)
{
	float xx = 2.0f * orientation.x;
	float yy = 2.0f * orientation.y;
	float zz = 2.0f * orientation.z;

	return {
		.e11 = 1.0f - (yy * orientation.y + zz * orientation.z),
		.e12 = yy * orientation.x + zz * orientation.w,
		.e13 = zz * orientation.x - yy * orientation.w,

		.e21 = yy * orientation.x - zz * orientation.w,
		.e22 = 1.0f - (xx * orientation.x + zz * orientation.z),
		.e23 = zz * orientation.y + xx * orientation.w,

		.e31 = zz * orientation.x + yy * orientation.w,
		.e32 = zz * orientation.y - xx * orientation.w,
		.e33 = 1.0f - (xx * orientation.x + yy * orientation.y),

		.e41 = position.x,
		.e42 = position.y,
		.e43 = position.z,
	};
}

fn Mat43 initRotationX(float angle)
{
	float sinAngle = basis::math::sin(angle);
	float cosAngle = basis::math::cos(angle);

	return {
		.e11 = 1.0f, .e12 = 0.0f, .e13 = 0.0f,
		.e21 = 0.0f, .e22 = cosAngle, .e23 = sinAngle,
		.e31 = 0.0f, .e32 = -sinAngle, .e33 = cosAngle,
		.e41 = 0.0f, .e42 = 0.0f, .e43 = 0.0f,
	};
}

fn Mat43 initRotationY(float angle)
{
	float sinAngle = basis::math::sin(angle);
	float cosAngle = basis::math::cos(angle);

	return {
		.e11 = cosAngle, .e12 = 0.0f, .e13 = -sinAngle,
		.e21 = 0.0f, .e22 = 1.0f, .e23 = 0.0f,
		.e31 = sinAngle, .e32 = 0.0f, .e33 = cosAngle,
		.e41 = 0.0f, .e42 = 0.0f, .e43 = 0.0f,
	};
}

fn Mat43 initRotationZ(float angle)
{
	float sinAngle = basis::math::sin(angle);
	float cosAngle = basis::math::cos(angle);

	return {
		.e11 = cosAngle, .e12 = sinAngle, .e13 = 0.0f,
		.e21 = -sinAngle, .e22 = cosAngle, .e23 = 0.0f,
		.e31 = 0.0f, .e32 = 0.0f, .e33 = 1.0f,
		.e41 = 0.0f, .e42 = 0.0f, .e43 = 0.0f,
	};
}

fn Mat43 fromEulerAnglesXYZ(Vec3 eulerAngles)
{
	Mat43 x = initRotationX(eulerAngles.x);
	Mat43 y = initRotationY(eulerAngles.y);
	Mat43 z = initRotationZ(eulerAngles.z);
	return x.concatenate(y).concatenate(z);
}

//----------------------------------------------------

fn Vec3 Mat43.getX(self)
{
	return { self.e11, self.e12, self.e13 };
}

fn Vec3 Mat43.getY(self)
{
	return { self.e21, self.e22, self.e23 };
}

fn Vec3 Mat43.getZ(self)
{
	return { self.e31, self.e32, self.e33 };
}

fn Vec3 Mat43.getT(self)
{
	return { self.e41, self.e42, self.e43 };
}

fn Vec4 Mat43.getX4(self)
{
	return { self.e11, self.e12, self.e13, 0.0f };
}

fn Vec4 Mat43.getY4(self)
{
	return { self.e21, self.e22, self.e23, 0.0f };
}

fn Vec4 Mat43.getZ4(self)
{
	return { self.e31, self.e32, self.e33, 0.0f };
}

fn Vec4 Mat43.getT4(self)
{
	return { self.e41, self.e42, self.e43, 1.0f };
}

fn Mat43 Mat43.inverse(self)
{
	float v0 = self.e31 * self.e42 - self.e32 * self.e41;
	float v1 = self.e31 * self.e43 - self.e33 * self.e41;
	float v2 = self.e31;
	float v3 = self.e32 * self.e43 - self.e33 * self.e42;
	float v4 = self.e32;
	float v5 = self.e33;

	float t00 = (v5 * self.e22 - v4 * self.e23);
	float t10 = -(v5 * self.e21 - v2 * self.e23);
	float t20 = (v4 * self.e21 - v2 * self.e22);
	float t30 = -(v3 * self.e21 - v1 * self.e22 + v0 * self.e23);

	float invDet = 1.0f / (t00 * self.e11 + t10 * self.e12 + t20 * self.e13);

	float d00 = t00 * invDet;
	float d10 = t10 * invDet;
	float d20 = t20 * invDet;
	float d30 = t30 * invDet;

	float d01 = -(v5 * self.e12 - v4 * self.e13) * invDet;
	float d11 = (v5 * self.e11 - v2 * self.e13) * invDet;
	float d21 = -(v4 * self.e11 - v2 * self.e12) * invDet;
	float d31 = (v3 * self.e11 - v1 * self.e12 + v0 * self.e13) * invDet;

	v0 = self.e21 * self.e42 - self.e22 * self.e41;
	v1 = self.e21 * self.e43 - self.e23 * self.e41;
	v2 = self.e21;
	v3 = self.e22 * self.e43 - self.e23 * self.e42;
	v4 = self.e22;
	v5 = self.e23;

	float d02 = (v5 * self.e12 - v4 * self.e13) * invDet;
	float d12 = -(v5 * self.e11 - v2 * self.e13) * invDet;
	float d22 = (v4 * self.e11 - v2 * self.e12) * invDet;
	float d32 = -(v3 * self.e11 - v1 * self.e12 + v0 * self.e13) * invDet;

	return {
		.e11 = d00, .e12 = d01, .e13 = d02,
		.e21 = d10, .e22 = d11, .e23 = d12,
		.e31 = d20, .e32 = d21, .e33 = d22,
		.e41 = d30, .e42 = d31, .e43 = d32,
	};
}

// Inverse of a rotation plus translation, no scale or shear.
// The rotation part is orthonormal, so its inverse is its transpose.
fn Mat43 Mat43.inverseRT(self)
{
	Vec3 x = self.getX();
	Vec3 y = self.getY();
	Vec3 z = self.getZ();
	Vec3 t = self.getT();

	return {
		.e11 = x.x, .e12 = y.x, .e13 = z.x,
		.e21 = x.y, .e22 = y.y, .e23 = z.y,
		.e31 = x.z, .e32 = y.z, .e33 = z.z,
		.e41 = -t.dot(x),
		.e42 = -t.dot(y),
		.e43 = -t.dot(z),
	};
}

// Applies self first, then m.
fn Mat43 Mat43.concatenate(self, Mat43 m)
{
	Mat43 r;

	r.e11 = self.e11 * m.e11 + self.e12 * m.e21 + self.e13 * m.e31;
	r.e12 = self.e11 * m.e12 + self.e12 * m.e22 + self.e13 * m.e32;
	r.e13 = self.e11 * m.e13 + self.e12 * m.e23 + self.e13 * m.e33;

	r.e21 = self.e21 * m.e11 + self.e22 * m.e21 + self.e23 * m.e31;
	r.e22 = self.e21 * m.e12 + self.e22 * m.e22 + self.e23 * m.e32;
	r.e23 = self.e21 * m.e13 + self.e22 * m.e23 + self.e23 * m.e33;

	r.e31 = self.e31 * m.e11 + self.e32 * m.e21 + self.e33 * m.e31;
	r.e32 = self.e31 * m.e12 + self.e32 * m.e22 + self.e33 * m.e32;
	r.e33 = self.e31 * m.e13 + self.e32 * m.e23 + self.e33 * m.e33;

	r.e41 = self.e41 * m.e11 + self.e42 * m.e21 + self.e43 * m.e31 + m.e41;
	r.e42 = self.e41 * m.e12 + self.e42 * m.e22 + self.e43 * m.e32 + m.e42;
	r.e43 = self.e41 * m.e13 + self.e42 * m.e23 + self.e43 * m.e33 + m.e43;

	return r;
}

fn Vec3 Mat43.transformPoint(self, Vec3 v)
{
	return {
		self.e11 * v.x + self.e21 * v.y + self.e31 * v.z + self.e41,
		self.e12 * v.x + self.e22 * v.y + self.e32 * v.z + self.e42,
		self.e13 * v.x + self.e23 * v.y + self.e33 * v.z + self.e43,
	};
}

fn Vec3 Mat43.transformDirection(self, Vec3 v)
{
	return {
		self.e11 * v.x + self.e21 * v.y + self.e31 * v.z,
		self.e12 * v.x + self.e22 * v.y + self.e32 * v.z,
		self.e13 * v.x + self.e23 * v.y + self.e33 * v.z,
	};
}

fn Vec4 Mat43.transform(self, Vec4 v)
{
	return {
		self.e11 * v.x + self.e21 * v.y + self.e31 * v.z + self.e41 * v.w,
		self.e12 * v.x + self.e22 * v.y + self.e32 * v.z + self.e42 * v.w,
		self.e13 * v.x + self.e23 * v.y + self.e33 * v.z + self.e43 * v.w,
		v.w,
	};
}

fn void Mat43.setTranslation(&self, Vec3 t)
{
	self.e41 = t.x;
	self.e42 = t.y;
	self.e43 = t.z;
}

fn void Mat43.lookAt(&self, Vec3 eyePos, Vec3 lookAtPos, Vec3 upDir)
{
	self.lookTo(lookAtPos - eyePos, upDir);
}

fn void Mat43.lookTo(&self, Vec3 eyeDir, Vec3 upDir)
{
	Vec3 r2 = eyeDir.normalized();
	Vec3 r0 = upDir.cross(r2).normalized();
	Vec3 r1 = r2.cross(r0);

	*self = init(r0, r1, r2, vec3::ZERO);
}

fn void Mat43.lookAtSafe(&self, Vec3 eyePos, Vec3 lookAtPos, Vec3 upDir)
{
	self.lookToSafe(lookAtPos - eyePos, upDir);
}

fn void Mat43.lookToSafe(&self, Vec3 eyeDir, Vec3 upDir)
{
	// Check if the upDir and eyeDir are parallel. If they are, we need to alter upDir a little.
	Vec3 ed = eyeDir.normalized();
	Vec3 ud = upDir.normalized();

	if (basis::math::abs(ed.dot(ud)) >= 0.999f)
	{
		const float ONE_DEGREE_IN_RADIANS = 0.0174533f;
		Quaternion q = basis::math::quaternion::initRotationX(ONE_DEGREE_IN_RADIANS);
		ud = q.applyRotationTo(ud);
	}

	self.lookTo(ed, ud);
}

fn void Mat43.deserialize(&self, BinaryReadStream* stream)
{
	self.e11 = stream.getFloat();
	self.e12 = stream.getFloat();
	self.e13 = stream.getFloat();

	self.e21 = stream.getFloat();
	self.e22 = stream.getFloat();
	self.e23 = stream.getFloat();

	self.e31 = stream.getFloat();
	self.e32 = stream.getFloat();
	self.e33 = stream.getFloat();

	self.e41 = stream.getFloat();
	self.e42 = stream.getFloat();
	self.e43 = stream.getFloat();
}

fn void Mat43.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.e11);
	stream.putFloat(self.e12);
	stream.putFloat(self.e13);

	stream.putFloat(self.e21);
	stream.putFloat(self.e22);
	stream.putFloat(self.e23);

	stream.putFloat(self.e31);
	stream.putFloat(self.e32);
	stream.putFloat(self.e33);

	stream.putFloat(self.e41);
	stream.putFloat(self.e42);
	stream.putFloat(self.e43);
}

//----------------------------------------------------
// Tests

macro void expectVec3ApproxEqual(Vec3 expected, Vec3 actual) @local
{
	test::eq_approx(expected.x, actual.x, delta: 1e-5);
	test::eq_approx(expected.y, actual.y, delta: 1e-5);
	test::eq_approx(expected.z, actual.z, delta: 1e-5);
}

macro void expectMat43ApproxEqual(Mat43 expected, Mat43 actual) @local
{
	expectVec3ApproxEqual(expected.getX(), actual.getX());
	expectVec3ApproxEqual(expected.getY(), actual.getY());
	expectVec3ApproxEqual(expected.getZ(), actual.getZ());
	expectVec3ApproxEqual(expected.getT(), actual.getT());
}

fn void fromOrientationPositionMatchesInitRotationY() @test
{
	float theta = basis::math::PI / 4.0f;
	Mat43 mq = fromOrientationPosition(basis::math::quaternion::initRotationY(theta), vec3::ZERO);
	Mat43 mm = initRotationY(theta);
	Vec3 v = { 1, 2, 3 };
	expectVec3ApproxEqual(mm.transformPoint(v), mq.transformPoint(v));
}

fn void fromOrientationPositionMatchesApplyRotationTo() @test
{
	Quaternion q = basis::math::quaternion::initFromAngleAxis(1.2f, { 0.3f, 0.7f, 0.5f });
	Mat43 m = fromOrientationPosition(q, vec3::ZERO);
	Vec3 v = { 1, 2, 3 };
	expectVec3ApproxEqual(q.applyRotationTo(v), m.transformPoint(v));
}

fn void quaternionRotationAgreesWithDirectRotationMatrix() @test
{
	float[*] angles = { 0.1f, 0.5f, 1.0f, 1.5f, -0.3f, basis::math::PI / 2.0f, basis::math::PI / 3.0f };
	Vec3[*] testVectors = {
		{ 1.0f, 2.0f, 3.0f },
		{ -0.5f, 0.7f, 0.3f },
		{ 5.0f, 0.0f, -2.0f },
	};

	for (int axis = 0; axis < 3; ++axis)
	{
		foreach (angle : angles)
		{
			Quaternion quat;
			Mat43 direct;

			switch (axis)
			{
				case 0:
					quat = basis::math::quaternion::initRotationX(angle);
					direct = initRotationX(angle);
				case 1:
					quat = basis::math::quaternion::initRotationY(angle);
					direct = initRotationY(angle);
				default:
					quat = basis::math::quaternion::initRotationZ(angle);
					direct = initRotationZ(angle);
			}

			Mat43 viaQuat = fromOrientationPosition(quat, vec3::ZERO);

			foreach (v : testVectors)
			{
				expectVec3ApproxEqual(direct.transformPoint(v), viaQuat.transformPoint(v));
			}
		}
	}
}

fn void transformDirectionAgreesWithApplyRotationTo() @test
{
	Quaternion[*] quaternions = {
		basis::math::quaternion::initRotationY(0.5f),
		basis::math::quaternion::initRotationX(-0.3f),
		basis::math::quaternion::initRotationZ(1.0f),
		basis::math::quaternion::initRotationY(0.7f).concatenate(basis::math::quaternion::initRotationX(0.2f)),
	};
	Vec3[*] directions = {
		{ 1.0f, 0.0f, 0.0f },
		{ 0.0f, 1.0f, 0.0f },
		{ 0.0f, 0.0f, 1.0f },
		{ -0.5f, 0.7f, 0.3f },
	};

	foreach (q : quaternions)
	{
		// transformDirection ignores translation, so a zero translation suffices.
		Mat43 m = fromOrientationPosition(q, vec3::ZERO);

		foreach (d : directions)
		{
			expectVec3ApproxEqual(q.applyRotationTo(d), m.transformDirection(d));
		}
	}
}

fn void transformPointAppliesRotationThenTranslation() @test
{
	Quaternion[*] quaternions = {
		basis::math::quaternion::initRotationY(0.5f),
		basis::math::quaternion::initRotationX(-0.3f),
		basis::math::quaternion::initRotationZ(1.0f),
		basis::math::quaternion::initRotationY(0.7f).concatenate(basis::math::quaternion::initRotationX(0.2f)),
	};
	Vec3[*] translations = {
		{ 0.0f, 0.0f, 0.0f },
		{ 5.0f, 0.0f, 0.0f },
		{ 1.0f, -2.0f, 3.0f },
	};
	Vec3[*] points = {
		{ 1.0f, 0.0f, 0.0f },
		{ 0.0f, 1.0f, 0.0f },
		{ 0.0f, 0.0f, 1.0f },
		{ 1.0f, 2.0f, 3.0f },
	};

	foreach (q : quaternions)
	{
		foreach (t : translations)
		{
			Mat43 m = fromOrientationPosition(q, t);

			foreach (p : points)
			{
				// Rigid-transform a point: rotate, then translate.
				expectVec3ApproxEqual(m.transformDirection(p) + t, m.transformPoint(p));
			}
		}
	}
}

// Known answers for the axis rotations, in the engine's left-handed, Y up, Z forward space.
fn void axisRotationsKnownAnswers() @test
{
	float quarter = basis::math::HALF_PI;
	expectVec3ApproxEqual({ 0, 0, -1 }, initRotationY(quarter).transformPoint(vec3::UNIT_X));
	expectVec3ApproxEqual({ 0, 0, 1 }, initRotationX(quarter).transformPoint(vec3::UNIT_Y));
	expectVec3ApproxEqual({ 0, 1, 0 }, initRotationZ(quarter).transformPoint(vec3::UNIT_X));
}

// Pins the current composition order: a.concatenate(b) applies a first, then b.
fn void concatenateAppliesLeftOperandFirst() @test
{
	Mat43 a = initRotationX(basis::math::HALF_PI);
	Mat43 b = initRotationY(basis::math::HALF_PI);
	Vec3 v = vec3::UNIT_Y;

	expectVec3ApproxEqual({ 1, 0, 0 }, a.concatenate(b).transformPoint(v));
	expectVec3ApproxEqual(b.transformPoint(a.transformPoint(v)), a.concatenate(b).transformPoint(v));
}

fn void inverseUndoesTransform() @test
{
	Quaternion q = basis::math::quaternion::initFromAngleAxis(0.8f, { 0.2f, -0.6f, 0.4f });
	Mat43 m = fromOrientationPosition(q, { 3.0f, -1.0f, 2.5f });

	expectMat43ApproxEqual(IDENTITY, m.concatenate(m.inverse()));
	expectMat43ApproxEqual(m.inverse(), m.inverseRT());
}
