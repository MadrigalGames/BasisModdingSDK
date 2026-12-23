// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::aabb2d;
import basis::math;

struct Aabb2d
{
	Vec2 min;
	Vec2 max;
	bool hasPoints;
}

const Aabb2d UNIT_BOUNDS = { .min = { 0, 0 }, .max = { 1, 1 }, .hasPoints = true };

const Aabb2d EMPTY = {
	.min = { basis::math::LARGEST_NUMBER, basis::math::LARGEST_NUMBER },
	.max = { -basis::math::LARGEST_NUMBER, -basis::math::LARGEST_NUMBER },
	.hasPoints = false,
};

fn Aabb2d init(float minX, float minY, float maxX, float maxY)
{
	return { .min = { minX, minY }, .max = { maxX, maxY }, .hasPoints = true };
}

// init() for constants, which can't call a function.
macro Aabb2d @init($minX, $minY, $maxX, $maxY)
{
	return { .min = { $minX, $minY }, .max = { $maxX, $maxY }, .hasPoints = true };
}

fn Aabb2d initFromVec2(Vec2 min, Vec2 max)
{
	return { .min = min, .max = max, .hasPoints = true };
}

fn Aabb2d initEmpty()
{
	return EMPTY;
}

//----------------------------------------------------

fn void Aabb2d.clear(&self)
{
	*self = EMPTY;
}

fn void Aabb2d.addPoint(&self, Vec2 point)
{
	if (point.x > self.max.x) self.max.x = point.x;
	if (point.x < self.min.x) self.min.x = point.x;

	if (point.y > self.max.y) self.max.y = point.y;
	if (point.y < self.min.y) self.min.y = point.y;

	self.hasPoints = true;
}

fn void Aabb2d.addPointXY(&self, float x, float y)
{
	self.addPoint({ x, y });
}

fn void Aabb2d.addAabb(&self, Aabb2d aabb)
{
	self.addPoint(aabb.min);
	self.addPoint(aabb.max);
}

fn float Aabb2d.getXSize(self)
{
	return self.max.x - self.min.x;
}

fn float Aabb2d.getYSize(self)
{
	return self.max.y - self.min.y;
}

fn Vec2 Aabb2d.getSize(self)
{
	return self.max - self.min;
}

fn bool Aabb2d.contains(self, Vec2 point)
{
	return (point.x >= self.min.x) && (point.x <= self.max.x) && (point.y >= self.min.y) && (point.y <= self.max.y);
}
