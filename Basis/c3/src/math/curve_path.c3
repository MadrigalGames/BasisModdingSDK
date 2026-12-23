// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::curve_path;
import basis;
import basis::binary_stream;
import basis::math;
import std::collections::list;

alias CurvePath2D = CurvePath{Vec2};
alias CurvePath3D = CurvePath{Vec3};

struct CurveSegment <Vector>
{
	CubicBezierCurve{Vector} curve;
	float length;
	float startT;
	float endT;
}

struct LutSample <Vector>
{
	Vector position;
	Vector direction;
	float t;
}

struct CurvePath <Vector>
{
	Allocator allocator;
	List{CurveSegment{Vector}} segments;
	List{LutSample{Vector}} lookupTable;
}

fn void CurvePath.init(&self, Allocator allocator)
{
	self.allocator = allocator;
	self.segments.init(allocator);
	self.lookupTable.init(allocator);
}

fn void CurvePath.deinit(&self)
{
	self.segments.free();
	self.lookupTable.free();
}

//----------------------------------------------------

// Builds the lookup table by sampling the bezier curves.
// Suggested values: sampleDistance = 0.5, tStep = 0.0001.
fn void CurvePath.buildLookupTable(&self, float sampleDistance, float tStep)
{
	List{float} distances;
	distances.init(self.allocator);
	defer distances.free();

	self.lookupTable.free();

	LutSample{Vector} workSample;
	Vector lastStoredPosition;

	// Store the sample at t 0.
	workSample.t = 0.0f;
	self.sampleBezier(workSample.t, &workSample.position, &workSample.direction);
	self.lookupTable.push(workSample);
	lastStoredPosition = workSample.position;
	distances.push(0.0f);

	// Advance along the path storing the position and direction whenever the distance
	// to the last stored sample is large enough.
	for (; workSample.t < 1.0f; workSample.t += tStep)
	{
		self.sampleBezier(workSample.t, &workSample.position, &workSample.direction);
		float distance = (workSample.position - lastStoredPosition).length();

		// We hit the end of the path (or went past it). The last sample is added below.
		if (workSample.t > 0.999f) break;

		// Still on the path, check if the distance to the previous sample is large enough.
		if (distance >= sampleDistance)
		{
			self.lookupTable.push(workSample);
			lastStoredPosition = workSample.position;
			distances.push(distance);
		}
	}

	// Add the last sample, at 1.0.
	workSample.t = 1.0f;
	self.sampleBezier(workSample.t, &workSample.position, &workSample.direction);
	float lastDistance = (workSample.position - lastStoredPosition).length();
	self.lookupTable.push(workSample);
	distances.push(lastDistance);

	// Calculate the T values for the LUT samples across the whole path.
	float totalDistance = 0.0f;
	foreach (d : distances) totalDistance += d;

	for (sz i = 0; i < self.lookupTable.len(); ++i)
	{
		float distanceToThisSample = 0.0f;
		for (sz j = 0; j <= i; ++j) distanceToThisSample += distances[j];

		LutSample{Vector}* lutSample = &self.lookupTable[i];
		lutSample.t = distanceToThisSample / totalDistance;
	}
}

// Sample the underlying bezier curves for a position and direction. This gives
// exact values for the given value of t, but sampling the path many times with
// an increasing value of t is not guaranteed to return positions equally spaced
// from each other, due to how bezier curves behave.
fn void CurvePath.sampleBezier(&self, float t, Vector* position, Vector* direction)
{
	float clampedT = basis::math::clamp(t, 0.0f, 1.0f);
	sz count = self.segments.len();

	// Find the segment and the t for that segment, ts. Then sample the position and direction.
	for (sz i = 0; i < count; ++i)
	{
		CurveSegment{Vector}* s = &self.segments[i];

		if ((clampedT >= s.startT && clampedT < s.endT) || i == count - 1)
		{
			float ts = basis::math::remapFloat(clampedT, s.startT, s.endT, 0.0f, 1.0f);
			*position = s.curve.getPointAtT(ts);
			*direction = s.curve.getDerivativeAtT(ts).normalized();
			return;
		}
	}
}

// Sample the lookup table (if one has been built) for a position and direction.
// This gives interpolated values for the given value of t, ie. the result is
// an approximation of the mathematical value. However, the lookup table is
// built such that samples have equal distance between them which makes these
// values good for animations along the path.
fn void CurvePath.sampleLookupTable(&self, float t, Vector* position, Vector* direction)
{
	sz count = self.lookupTable.len();
	if (count == 0) return;

	// TODO: Change this to a binary search.
	for (sz i = 0; i < count; ++i)
	{
		LutSample{Vector} sample = self.lookupTable[i];

		if (sample.t >= t)
		{
			if (i == 0)
			{
				// First sample.
				*position = sample.position;
				*direction = sample.direction;
			}
			else
			{
				LutSample{Vector} prevSample = self.lookupTable[i - 1];
				float ts = basis::math::remapFloat(t, prevSample.t, sample.t, 0.0f, 1.0f);
				*position = prevSample.position.lerp(sample.position, ts);
				*direction = prevSample.direction.lerp(sample.direction, ts).normalized();
			}
			return;
		}
	}
}

//----------------------------------------------------

// Debug drawing is currently only implemented for Vec3s.
fn void CurvePath.debugDraw(&self, bool drawControlPoints, bool drawLookupTablePositions, Color pathColor)
{
	$if Vector::typeid == Vec3::typeid:
		const Color START_CP_COLOR = { 0, 255, 0, 255 };
		const Color END_CP_COLOR = { 255, 0, 0, 255 };
		const Color LUT_COLOR = color::WHITE;

		foreach (&s : self.segments)
		{
			const float RESOLUTION = 30.0f;
			const float STEP_SIZE = 1.0f / RESOLUTION;

			float t = 0.0f;
			Vector prevPos = s.curve.getPointAtT(t);

			while (t < 1.0f)
			{
				t = basis::math::clamp(t + STEP_SIZE, 0.0f, 1.0f);
				Vector p = s.curve.getPointAtT(t);
				debug_draw::drawLine3D(prevPos, p, pathColor);
				prevPos = p;
			}

			if (drawControlPoints)
			{
				debug_draw::drawSphere(s.curve.startPointTangent, 0.5f, START_CP_COLOR);
				debug_draw::drawLine3D(s.curve.startPoint, s.curve.startPointTangent, START_CP_COLOR);

				debug_draw::drawSphere(s.curve.endPointTangent, 0.5f, END_CP_COLOR);
				debug_draw::drawLine3D(s.curve.endPoint, s.curve.endPointTangent, END_CP_COLOR);
			}
		}

		if (drawLookupTablePositions)
		{
			foreach (s : self.lookupTable)
			{
				debug_draw::drawSphere(s.position, 0.5f, LUT_COLOR);
			}
		}
	$endif
}

//----------------------------------------------------

fn void CurvePath.deserialize(&self, BinaryReadStream* stream)
{
	self.segments.clear();
	self.lookupTable.clear();

	{
		uint segmentCount = stream.getInt(uint);
		self.segments.reserve((sz)segmentCount);

		for (uint i = 0; i < segmentCount; ++i)
		{
			CurveSegment{Vector} s;

			s.curve.startPoint = stream.get(Vector);
			s.curve.startPointTangent = stream.get(Vector);
			s.curve.endPoint = stream.get(Vector);
			s.curve.endPointTangent = stream.get(Vector);

			s.length = stream.getFloat();
			s.startT = stream.getFloat();
			s.endT = stream.getFloat();

			self.segments.push(s);
		}
	}

	{
		uint lutSampleCount = stream.getInt(uint);
		self.lookupTable.reserve((sz)lutSampleCount);

		for (uint i = 0; i < lutSampleCount; ++i)
		{
			LutSample{Vector} s;

			s.position = stream.get(Vector);
			s.direction = stream.get(Vector);
			s.t = stream.getFloat();

			self.lookupTable.push(s);
		}
	}
}

fn void CurvePath.serialize(&self, BinaryWriteStream* stream)
{
	stream.putInt(uint, (uint)self.segments.len());

	foreach (s : self.segments)
	{
		stream.put(Vector, s.curve.startPoint);
		stream.put(Vector, s.curve.startPointTangent);
		stream.put(Vector, s.curve.endPoint);
		stream.put(Vector, s.curve.endPointTangent);

		stream.putFloat(s.length);
		stream.putFloat(s.startT);
		stream.putFloat(s.endT);
	}

	stream.putInt(uint, (uint)self.lookupTable.len());

	foreach (s : self.lookupTable)
	{
		stream.put(Vector, s.position);
		stream.put(Vector, s.direction);
		stream.putFloat(s.t);
	}
}
