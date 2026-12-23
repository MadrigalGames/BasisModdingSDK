// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::plane;
import basis;
import basis::math;

struct Plane
{
	float a;
	float b;
	float c;
	float d;
}

fn Plane initFromOriginAndNormal(Vec3 origin, Vec3 normal)
{
	basis::@assertd(basis::math::floatsAlmostEqual(normal.squaredLength(), 1.0f), "The normal is not of unit length.");

	return {
		.a = normal.x,
		.b = normal.y,
		.c = normal.z,
		.d = -(origin.x * normal.x + origin.y * normal.y + origin.z * normal.z),
	};
}

//----------------------------------------------------

fn Vec3 Plane.getNormal(self)
{
	return { self.a, self.b, self.c };
}

fn Vec3 Plane.getOrigin(self)
{
	return self.getNormal() * -self.d;
}

fn float Plane.getSignedDistanceToPoint(self, Vec3 p)
{
	return self.getNormal().dot(p - self.getOrigin());
}

fn Vec3 Plane.project(self, Vec3 p)
{
	return p - self.getNormal() * self.getSignedDistanceToPoint(p);
}
