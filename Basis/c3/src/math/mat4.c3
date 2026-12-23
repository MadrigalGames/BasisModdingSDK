// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::mat4;
import basis::math;
import basis::binary_stream;

struct Mat4
{
	float e11;
	float e12;
	float e13;
	float e14;
	float e21;
	float e22;
	float e23;
	float e24;
	float e31;
	float e32;
	float e33;
	float e34;
	float e41;
	float e42;
	float e43;
	float e44;
}

const Mat4 IDENTITY = { .e11 = 1, .e22 = 1, .e33 = 1, .e44 = 1 };

fn Mat4 init(Vec4 x, Vec4 y, Vec4 z, Vec4 t)
{
	return {
		.e11 = x.x, .e12 = x.y, .e13 = x.z, .e14 = x.w,
		.e21 = y.x, .e22 = y.y, .e23 = y.z, .e24 = y.w,
		.e31 = z.x, .e32 = z.y, .e33 = z.z, .e34 = z.w,
		.e41 = t.x, .e42 = t.y, .e43 = t.z, .e44 = t.w,
	};
}

fn Mat4 initFromMat43(Mat43 m)
{
	return {
		.e11 = m.e11, .e12 = m.e12, .e13 = m.e13, .e14 = 0.0f,
		.e21 = m.e21, .e22 = m.e22, .e23 = m.e23, .e24 = 0.0f,
		.e31 = m.e31, .e32 = m.e32, .e33 = m.e33, .e34 = 0.0f,
		.e41 = m.e41, .e42 = m.e42, .e43 = m.e43, .e44 = 1.0f,
	};
}

//----------------------------------------------------

fn Mat4 Mat4.inverse(self)
{
	float v0 = self.e31 * self.e42 - self.e32 * self.e41;
	float v1 = self.e31 * self.e43 - self.e33 * self.e41;
	float v2 = self.e31 * self.e44 - self.e34 * self.e41;
	float v3 = self.e32 * self.e43 - self.e33 * self.e42;
	float v4 = self.e32 * self.e44 - self.e34 * self.e42;
	float v5 = self.e33 * self.e44 - self.e34 * self.e43;

	float t00 = (v5 * self.e22 - v4 * self.e23 + v3 * self.e24);
	float t10 = -(v5 * self.e21 - v2 * self.e23 + v1 * self.e24);
	float t20 = (v4 * self.e21 - v2 * self.e22 + v0 * self.e24);
	float t30 = -(v3 * self.e21 - v1 * self.e22 + v0 * self.e23);

	float invDet = 1.0f / (t00 * self.e11 + t10 * self.e12 + t20 * self.e13 + t30 * self.e14);

	float d00 = t00 * invDet;
	float d10 = t10 * invDet;
	float d20 = t20 * invDet;
	float d30 = t30 * invDet;

	float d01 = -(v5 * self.e12 - v4 * self.e13 + v3 * self.e14) * invDet;
	float d11 = (v5 * self.e11 - v2 * self.e13 + v1 * self.e14) * invDet;
	float d21 = -(v4 * self.e11 - v2 * self.e12 + v0 * self.e14) * invDet;
	float d31 = (v3 * self.e11 - v1 * self.e12 + v0 * self.e13) * invDet;

	v0 = self.e21 * self.e42 - self.e22 * self.e41;
	v1 = self.e21 * self.e43 - self.e23 * self.e41;
	v2 = self.e21 * self.e44 - self.e24 * self.e41;
	v3 = self.e22 * self.e43 - self.e23 * self.e42;
	v4 = self.e22 * self.e44 - self.e24 * self.e42;
	v5 = self.e23 * self.e44 - self.e24 * self.e43;

	float d02 = (v5 * self.e12 - v4 * self.e13 + v3 * self.e14) * invDet;
	float d12 = -(v5 * self.e11 - v2 * self.e13 + v1 * self.e14) * invDet;
	float d22 = (v4 * self.e11 - v2 * self.e12 + v0 * self.e14) * invDet;
	float d32 = -(v3 * self.e11 - v1 * self.e12 + v0 * self.e13) * invDet;

	v0 = self.e32 * self.e21 - self.e31 * self.e22;
	v1 = self.e33 * self.e21 - self.e31 * self.e23;
	v2 = self.e34 * self.e21 - self.e31 * self.e24;
	v3 = self.e33 * self.e22 - self.e32 * self.e23;
	v4 = self.e34 * self.e22 - self.e32 * self.e24;
	v5 = self.e34 * self.e23 - self.e33 * self.e24;

	float d03 = -(v5 * self.e12 - v4 * self.e13 + v3 * self.e14) * invDet;
	float d13 = (v5 * self.e11 - v2 * self.e13 + v1 * self.e14) * invDet;
	float d23 = -(v4 * self.e11 - v2 * self.e12 + v0 * self.e14) * invDet;
	float d33 = (v3 * self.e11 - v1 * self.e12 + v0 * self.e13) * invDet;

	return {
		.e11 = d00, .e12 = d01, .e13 = d02, .e14 = d03,
		.e21 = d10, .e22 = d11, .e23 = d12, .e24 = d13,
		.e31 = d20, .e32 = d21, .e33 = d22, .e34 = d23,
		.e41 = d30, .e42 = d31, .e43 = d32, .e44 = d33,
	};
}

fn Vec4 Mat4.transform(self, Vec4 v)
{
	return {
		self.e11 * v.x + self.e21 * v.y + self.e31 * v.z + self.e41 * v.w,
		self.e12 * v.x + self.e22 * v.y + self.e32 * v.z + self.e42 * v.w,
		self.e13 * v.x + self.e23 * v.y + self.e33 * v.z + self.e43 * v.w,
		self.e14 * v.x + self.e24 * v.y + self.e34 * v.z + self.e44 * v.w,
	};
}

fn Mat4 Mat4.transpose(self)
{
	return {
		.e11 = self.e11, .e12 = self.e21, .e13 = self.e31, .e14 = self.e41,
		.e21 = self.e12, .e22 = self.e22, .e23 = self.e32, .e24 = self.e42,
		.e31 = self.e13, .e32 = self.e23, .e33 = self.e33, .e34 = self.e43,
		.e41 = self.e14, .e42 = self.e24, .e43 = self.e34, .e44 = self.e44,
	};
}

fn void Mat4.setTranslation(&self, Vec3 t)
{
	self.e41 = t.x;
	self.e42 = t.y;
	self.e43 = t.z;
}

//----------------------------------------------------

fn void Mat4.deserialize(&self, BinaryReadStream* stream)
{
	self.e11 = stream.getFloat();
	self.e12 = stream.getFloat();
	self.e13 = stream.getFloat();
	self.e14 = stream.getFloat();

	self.e21 = stream.getFloat();
	self.e22 = stream.getFloat();
	self.e23 = stream.getFloat();
	self.e24 = stream.getFloat();

	self.e31 = stream.getFloat();
	self.e32 = stream.getFloat();
	self.e33 = stream.getFloat();
	self.e34 = stream.getFloat();

	self.e41 = stream.getFloat();
	self.e42 = stream.getFloat();
	self.e43 = stream.getFloat();
	self.e44 = stream.getFloat();
}

fn void Mat4.serialize(self, BinaryWriteStream* stream)
{
	stream.putFloat(self.e11);
	stream.putFloat(self.e12);
	stream.putFloat(self.e13);
	stream.putFloat(self.e14);

	stream.putFloat(self.e21);
	stream.putFloat(self.e22);
	stream.putFloat(self.e23);
	stream.putFloat(self.e24);

	stream.putFloat(self.e31);
	stream.putFloat(self.e32);
	stream.putFloat(self.e33);
	stream.putFloat(self.e34);

	stream.putFloat(self.e41);
	stream.putFloat(self.e42);
	stream.putFloat(self.e43);
	stream.putFloat(self.e44);
}
