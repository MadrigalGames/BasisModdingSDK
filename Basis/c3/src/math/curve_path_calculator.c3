// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::curve_path_calculator;
import basis;
import basis::math;

alias CurvePathCalculator2D = CurvePathCalculator{Vec2};
alias CurvePathCalculator3D = CurvePathCalculator{Vec3};

struct CurvePathCalculator <Vector>
{
	sz maxPointCount;
	bool hasAllocatedBuffers;
	Allocator allocator;

	// Buffers:
	Vector[] resultBuffer;
	Vector[] targetBuffer;
	float[] lowerDiagBuffer;
	float[] mainDiagBuffer;
	float[] upperDiagBuffer;
	Vector[] newTargetBuffer;
	float[] newUpperDiagBuffer;
}

fn void CurvePathCalculator.init(&self, Allocator allocator, sz maxPointCount)
{
	self.maxPointCount = maxPointCount;
	self.hasAllocatedBuffers = false;
	self.allocator = allocator;
}

fn void CurvePathCalculator.deinit(&self)
{
	self.freeBuffers();
}

// Calculates the path so that it smoothly passes through the given points.
// Returns the full length of the calculated path.
fn float CurvePathCalculator.calculateFromPoints(&self, CurvePath{Vector}* curvePath, Vector[] points)
{
	basis::@assertd(points.len >= 2, "At least two positions needed to construct a curve path.");
	basis::@assert(points.len <= self.maxPointCount);

	if (!self.hasAllocatedBuffers) self.allocateBuffers();

	return self.calculateFromPointsInternal(curvePath, points);
}

//----------------------------------------------------

fn void CurvePathCalculator.allocateBuffers(&self)
{
	if (self.hasAllocatedBuffers) return;

	sz segmentCount = self.maxPointCount - 1;

	self.resultBuffer = alloc::new_array(self.allocator, Vector, segmentCount * 2);
	self.targetBuffer = alloc::new_array(self.allocator, Vector, segmentCount);
	self.lowerDiagBuffer = alloc::new_array(self.allocator, float, segmentCount - 1);
	self.mainDiagBuffer = alloc::new_array(self.allocator, float, segmentCount);
	self.upperDiagBuffer = alloc::new_array(self.allocator, float, segmentCount - 1);
	self.newTargetBuffer = alloc::new_array(self.allocator, Vector, segmentCount);
	self.newUpperDiagBuffer = alloc::new_array(self.allocator, float, segmentCount - 1);

	self.hasAllocatedBuffers = true;
}

fn void CurvePathCalculator.freeBuffers(&self)
{
	if (!self.hasAllocatedBuffers) return;

	alloc::free(self.allocator, self.resultBuffer.ptr);
	alloc::free(self.allocator, self.targetBuffer.ptr);
	alloc::free(self.allocator, self.lowerDiagBuffer.ptr);
	alloc::free(self.allocator, self.mainDiagBuffer.ptr);
	alloc::free(self.allocator, self.upperDiagBuffer.ptr);
	alloc::free(self.allocator, self.newTargetBuffer.ptr);
	alloc::free(self.allocator, self.newUpperDiagBuffer.ptr);

	self.hasAllocatedBuffers = false;
}

fn float CurvePathCalculator.calculateFromPointsInternal(&self, CurvePath{Vector}* curvePath, Vector[] points)
{
	curvePath.segments.clear();

	if (points.len == 2)
	{
		Vector startToEnd = points[1] - points[0];

		curvePath.segments.push({});
		CurveSegment{Vector}* s = &curvePath.segments[0];

		s.curve.set(points[0], points[0] + startToEnd * 0.1f, points[1], points[0] + startToEnd * 0.9f);
		s.length = startToEnd.length();
		s.startT = 0.0f;
		s.endT = 1.0f;

		return s.length;
	}

	sz segmentCount = points.len - 1;
	float totalLength = 0.0f;

	// Calculate the control points for a smooth path.
	self.computeControlPoints(segmentCount, points);

	// Init the curve segments.
	for (sz i = 0; i < segmentCount; ++i)
	{
		curvePath.segments.push({});
		CurveSegment{Vector}* s = &curvePath.segments[i];
		s.curve.set(points[i], self.resultBuffer[i], points[i + 1], self.resultBuffer[segmentCount + i]);
	}

	// Calculate the length of each segment.
	for (sz i = 0; i < segmentCount; ++i)
	{
		const float RESOLUTION = 100.0f;
		const float STEP_SIZE = 1.0f / RESOLUTION;

		CurveSegment{Vector}* s = &curvePath.segments[i];
		s.length = 0.0f;

		float t = 0.0f;
		Vector prevPos = s.curve.getPointAtT(t);

		while (t < 1.0f)
		{
			t = basis::math::clamp(t + STEP_SIZE, 0.0f, 1.0f);
			Vector p = s.curve.getPointAtT(t);
			s.length += (p - prevPos).length();
			prevPos = p;
		}

		totalLength += s.length;
	}

	// Calculate at which values of t the segments start and end.
	float distanceTravelled = 0.0f;

	for (sz i = 0; i < segmentCount; ++i)
	{
		CurveSegment{Vector}* s = &curvePath.segments[i];
		s.startT = distanceTravelled / totalLength;
		distanceTravelled += s.length;

		if (i != 0) curvePath.segments[i - 1].endT = s.startT;
		if (i == segmentCount - 1) s.endT = 1.0f;
	}

	return totalLength;
}

// Ported from Java code here: https://www.stkent.com/2015/07/03/building-smooth-paths-using-bezier-curves.html
//----------------------------------------------------
// The MIT License (MIT)
//
// Copyright (c) 2015-2023 Stuart Kent
//
// Permission is hereby granted, free of charge, to any person obtaining a copy of this software and
// associated documentation files (the "Software"), to deal in the Software without restriction,
// including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense,
// and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so,
// subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all copies or substantial
// portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
// IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
// WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
//----------------------------------------------------

fn void CurvePathCalculator.computeControlPoints(&self, sz n, Vector[] knots)
{
	self.constructTargetVector(n, knots);
	self.constructLowerDiagonalVector(n - 1);
	self.constructMainDiagonalVector(n);
	self.constructUpperDiagonalVector(n - 1);

	// forward sweep for control points c_i,0:
	self.newUpperDiagBuffer[0] = self.upperDiagBuffer[0] / self.mainDiagBuffer[0];
	self.newTargetBuffer[0] = self.targetBuffer[0] * (1.0f / self.mainDiagBuffer[0]);

	for (sz i = 1; i < n - 1; ++i)
	{
		self.newUpperDiagBuffer[i] = self.upperDiagBuffer[i] / (self.mainDiagBuffer[i] - self.lowerDiagBuffer[i - 1] * self.newUpperDiagBuffer[i - 1]);
	}

	for (sz i = 1; i < n; ++i)
	{
		float targetScale = 1.0f / (self.mainDiagBuffer[i] - self.lowerDiagBuffer[i - 1] * self.newUpperDiagBuffer[i - 1]);
		self.newTargetBuffer[i] = (self.targetBuffer[i] - self.newTargetBuffer[i - 1] * self.lowerDiagBuffer[i - 1]) * targetScale;
	}

	// backward sweep for control points c_i,0:
	self.resultBuffer[n - 1] = self.newTargetBuffer[n - 1];

	for (sz i = n - 2; i >= 0; i--)
	{
		self.resultBuffer[i] = self.newTargetBuffer[i] - self.resultBuffer[i + 1] * self.newUpperDiagBuffer[i];
	}

	// calculate remaining control points c_i,1 directly:
	for (sz i = 0; i < n - 1; ++i)
	{
		self.resultBuffer[n + i] = knots[i + 1] * 2.0f - self.resultBuffer[i + 1];
	}

	self.resultBuffer[2 * n - 1] = (knots[n] + self.resultBuffer[n - 1]) * 0.5f;
}

fn void CurvePathCalculator.constructTargetVector(&self, sz n, Vector[] knots)
{
	self.targetBuffer[0] = knots[0] + knots[1] * 2.0f;

	for (sz i = 1; i < n - 1; ++i)
	{
		self.targetBuffer[i] = (knots[i] * 2.0f + knots[i + 1]) * 2.0f;
	}

	self.targetBuffer[n - 1] = knots[n - 1] * 8.0f + knots[n];
}

fn void CurvePathCalculator.constructLowerDiagonalVector(&self, sz n)
{
	for (sz i = 0; i < n - 1; ++i) self.lowerDiagBuffer[i] = 1.0f;
	self.lowerDiagBuffer[n - 1] = 2.0f;
}

fn void CurvePathCalculator.constructMainDiagonalVector(&self, sz n)
{
	self.mainDiagBuffer[0] = 2.0f;
	for (sz i = 1; i < n - 1; ++i) self.mainDiagBuffer[i] = 4.0f;
	self.mainDiagBuffer[n - 1] = 7.0f;
}

fn void CurvePathCalculator.constructUpperDiagonalVector(&self, sz n)
{
	for (sz i = 0; i < n; ++i) self.upperDiagBuffer[i] = 1.0f;
}
