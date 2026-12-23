// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::aabb;
import basis;
import basis::math;

struct Aabb
{
	Vec3 min;
	Vec3 max;
	bool hasPoints;
}

const Aabb EMPTY = {
	.min = { basis::math::LARGEST_NUMBER, basis::math::LARGEST_NUMBER, basis::math::LARGEST_NUMBER },
	.max = { -basis::math::LARGEST_NUMBER, -basis::math::LARGEST_NUMBER, -basis::math::LARGEST_NUMBER },
	.hasPoints = false,
};

fn Aabb init(Vec3 min, Vec3 max)
{
	Aabb self = EMPTY;
	self.addPoint(min);
	self.addPoint(max);
	return self;
}

fn Aabb initEmpty()
{
	return EMPTY;
}

//----------------------------------------------------

fn void Aabb.clear(&self)
{
	*self = EMPTY;
}

fn void Aabb.addPoint(&self, Vec3 point)
{
	if (point.x > self.max.x) self.max.x = point.x;
	if (point.x < self.min.x) self.min.x = point.x;

	if (point.y > self.max.y) self.max.y = point.y;
	if (point.y < self.min.y) self.min.y = point.y;

	if (point.z > self.max.z) self.max.z = point.z;
	if (point.z < self.min.z) self.min.z = point.z;

	self.hasPoints = true;
}

fn void Aabb.addAabb(&self, Aabb aabb)
{
	self.addPoint(aabb.min);
	self.addPoint(aabb.max);
}

fn Vec3 Aabb.getSize(self)
{
	return self.max - self.min;
}

fn void Aabb.getCenterAndExtents(self, Vec3* center, Vec3* extents)
{
	*center = (self.min + self.max) * 0.5f;
	*extents = (self.max - self.min) * 0.5f;
}

fn Vec3 Aabb.getCorner(self, sz cornerIndex)
{
	basis::@assert(cornerIndex >= 0 && cornerIndex < 8);

	switch (cornerIndex)
	{
		case 0: return self.min;
		case 1: return { self.max.x, self.min.y, self.min.z };
		case 2: return { self.min.x, self.min.y, self.max.z };
		case 3: return { self.max.x, self.min.y, self.max.z };
		case 4: return { self.min.x, self.max.y, self.min.z };
		case 5: return { self.max.x, self.max.y, self.min.z };
		case 6: return { self.min.x, self.max.y, self.max.z };
		default: return self.max;
	}
}

fn void Aabb.scale(&self, float s)
{
	if (!self.hasPoints) return;

	Vec3 center;
	Vec3 extents;
	self.getCenterAndExtents(&center, &extents);

	if (basis::math::vec3sAlmostEqual(extents, vec3::ZERO)) return;

	self.min = center - extents * s;
	self.max = center + extents * s;
}

fn bool Aabb.containsVec3(self, Vec3 point)
{
	return (point.x >= self.min.x) && (point.x <= self.max.x) &&
		(point.y >= self.min.y) && (point.y <= self.max.y) &&
		(point.z >= self.min.z) && (point.z <= self.max.z);
}

fn bool Aabb.containsAabb(self, Aabb aabb)
{
	return self.containsVec3(aabb.max) && self.containsVec3(aabb.min);
}

fn bool Aabb.intersectsRay(self, Vec3 rayOrigin, Vec3 rayDirection)
{
	return self.intersectsRayEx(rayOrigin, rayDirection, 0.0f, basis::math::LARGE_NUMBER, null);
}

fn bool Aabb.intersectsRayEx(self, Vec3 rayOrigin, Vec3 rayDirection, float nearClip, float farClip, float* distance)
{
	if (!self.hasPoints) return false;

	// Based on "An Efficient and Robust Ray-Box Intersection Algorithm"
	// Williams, Barrus, Morley and Shirley. University of Utah.
	// http://www.cs.utah.edu/~awilliam/box/box.pdf

	Vec3 inverseDir = { 1.0f / rayDirection.x, 1.0f / rayDirection.y, 1.0f / rayDirection.z };
	sz[3] signs = { inverseDir.x < 0 ? 1 : 0, inverseDir.y < 0 ? 1 : 0, inverseDir.z < 0 ? 1 : 0 };
	Vec3[2] bounds = { self.min, self.max };

	float tmin = (bounds[signs[0]].x - rayOrigin.x) * inverseDir.x;
	float tmax = (bounds[1 - signs[0]].x - rayOrigin.x) * inverseDir.x;
	float tymin = (bounds[signs[1]].y - rayOrigin.y) * inverseDir.y;
	float tymax = (bounds[1 - signs[1]].y - rayOrigin.y) * inverseDir.y;

	if ((tmin > tymax) || (tymin > tmax)) return false;

	if (tymin > tmin) tmin = tymin;
	if (tymax < tmax) tmax = tymax;

	float tzmin = (bounds[signs[2]].z - rayOrigin.z) * inverseDir.z;
	float tzmax = (bounds[1 - signs[2]].z - rayOrigin.z) * inverseDir.z;

	if ((tmin > tzmax) || (tzmin > tmax)) return false;

	if (tzmin > tmin) tmin = tzmin;
	if (tzmax < tmax) tmax = tzmax;

	if ((tmin < farClip) && (tmax > nearClip))
	{
		if (distance)
		{
			*distance = basis::math::max(tmin, tymin);
			*distance = basis::math::max(tzmin, *distance);
		}
		return true;
	}

	return false;
}

//----------------------------------------------------

fn void Aabb.debugDraw(self)
{
	self.debugDrawWithColor(color::WHITE);
}

fn void Aabb.debugDrawWithColor(self, Color color)
{
	self.debugDrawWithColorAndTransform(color, mat43::IDENTITY);
}

fn void Aabb.debugDrawWithColorAndTransform(self, Color color, Mat43 transform)
{
	Vec3 minA = transform.transformPoint(self.min);
	Vec3 minB = transform.transformPoint({ self.min.x, self.max.y, self.min.z });
	Vec3 minC = transform.transformPoint({ self.min.x, self.max.y, self.max.z });
	Vec3 minD = transform.transformPoint({ self.min.x, self.min.y, self.max.z });

	Vec3 maxA = transform.transformPoint({ self.max.x, self.min.y, self.min.z });
	Vec3 maxB = transform.transformPoint({ self.max.x, self.max.y, self.min.z });
	Vec3 maxC = transform.transformPoint(self.max);
	Vec3 maxD = transform.transformPoint({ self.max.x, self.min.y, self.max.z });

	debug_draw::drawLine3D(minA, minB, color);
	debug_draw::drawLine3D(minB, minC, color);
	debug_draw::drawLine3D(minC, minD, color);
	debug_draw::drawLine3D(minD, minA, color);

	debug_draw::drawLine3D(maxA, maxB, color);
	debug_draw::drawLine3D(maxB, maxC, color);
	debug_draw::drawLine3D(maxC, maxD, color);
	debug_draw::drawLine3D(maxD, maxA, color);

	debug_draw::drawLine3D(minA, maxA, color);
	debug_draw::drawLine3D(minB, maxB, color);
	debug_draw::drawLine3D(minC, maxC, color);
	debug_draw::drawLine3D(minD, maxD, color);
}
