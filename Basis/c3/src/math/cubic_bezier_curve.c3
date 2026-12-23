// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::cubic_bezier_curve;
import basis;
import basis::math;

alias CubicBezierCurve2D = CubicBezierCurve{Vec2};
alias CubicBezierCurve3D = CubicBezierCurve{Vec3};

struct CubicBezierCurve <Vector>
{
	Vector startPoint;
	Vector startPointTangent;
	Vector endPoint;
	Vector endPointTangent;
}

fn void CubicBezierCurve.set(&self, Vector startPoint, Vector startPointTangent, Vector endPoint, Vector endPointTangent)
{
	self.startPoint = startPoint;
	self.startPointTangent = startPointTangent;
	self.endPoint = endPoint;
	self.endPointTangent = endPointTangent;
}

// Get a point on the curve given a value, t, which goes from 0 (at the start point) to 1 (at the end point).
fn Vector CubicBezierCurve.getPointAtT(&self, float t)
{
	basis::@assertd(t >= 0.0f && t <= 1.0f, "The value of t must be between 0 and 1.");

	float u = 1.0f - t;
	float tt = t * t;
	float uu = u * u;
	float uuu = uu * u;
	float ttt = tt * t;

	Vector p = self.startPoint * uuu; // first term
	p += self.startPointTangent * (3.0f * uu * t); // second term
	p += self.endPointTangent * (3.0f * u * tt); // third term
	p += self.endPoint * ttt; // fourth term

	return p;
}

// Get the first derivative on the curve given a value, t, which goes from 0 (at the start point) to 1 (at the end point).
fn Vector CubicBezierCurve.getDerivativeAtT(&self, float t)
{
	basis::@assertd(t >= 0.0f && t <= 1.0f, "The value of t must be between 0 and 1.");

	float u = 1.0f - t;
	float tt = t * t;
	float uu = u * u;

	Vector p = (self.startPointTangent - self.startPoint) * (uu * 3.0f);
	p += (self.endPointTangent - self.startPointTangent) * (t * u * 6.0f);
	p += (self.endPoint - self.endPointTangent) * (tt * 3.0f);

	return p;
}
