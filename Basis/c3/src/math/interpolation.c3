// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::interpolation;
import basis::math;

//----------------------------------------------------

struct TransformInterpolator
{
	bool hasTransforms;
	Vec3 currentPosition;
	Quaternion currentOrientation;
	Vec3 previousPosition;
	Quaternion previousOrientation;
}

//----------------------------------------------------

fn void TransformInterpolator.pushTransform(&self, Vec3 position, Quaternion orientation)
{
	if (!self.hasTransforms)
	{
		// The first time we push a transform we need to push the transform to both current and previous.
		self.currentPosition = position;
		self.currentOrientation = orientation;
		self.hasTransforms = true;
	}

	// Store the previous transform.
	self.previousPosition = self.currentPosition;
	self.previousOrientation = self.currentOrientation;

	// Push the new transform.
	self.currentPosition = position;
	self.currentOrientation = orientation;
}

fn void TransformInterpolator.getInterpolatedTransform(&self, float interpolationFactor, Vec3* position, Quaternion* orientation)
{
	if (self.hasTransforms)
	{
		*position = self.previousPosition.lerp(self.currentPosition, interpolationFactor);
		*orientation = basis::math::quaternion::slerp(interpolationFactor, self.previousOrientation, self.currentOrientation);
	}
}

fn void TransformInterpolator.clear(&self)
{
	self.hasTransforms = false;
}

//----------------------------------------------------

struct VectorInterpolator
{
	bool hasValues;
	Vec3 current;
	Vec3 previous;
}

fn void VectorInterpolator.pushVector(&self, Vec3 value)
{
	if (!self.hasValues)
	{
		// The first time we push a value we need to push the value to both current and previous.
		self.current = value;
		self.hasValues = true;
	}

	self.previous = self.current;
	self.current = value;
}

fn Vec3 VectorInterpolator.getInterpolatedVector(&self, float interpolationFactor)
{
	if (self.hasValues) return self.previous.lerp(self.current, interpolationFactor);
	return vec3::ZERO;
}

fn void VectorInterpolator.clear(&self)
{
	self.hasValues = false;
}

//----------------------------------------------------

struct QuaternionInterpolator
{
	bool hasValues;
	Quaternion current;
	Quaternion previous;
}

fn void QuaternionInterpolator.pushQuaternion(&self, Quaternion value)
{
	if (!self.hasValues)
	{
		// The first time we push a value we need to push the value to both current and previous.
		self.current = value;
		self.hasValues = true;
	}

	self.previous = self.current;
	self.current = value;
}

fn Quaternion QuaternionInterpolator.getInterpolatedQuaternion(&self, float interpolationFactor)
{
	if (self.hasValues) return basis::math::quaternion::slerp(interpolationFactor, self.previous, self.current);
	return quaternion::IDENTITY;
}

fn void QuaternionInterpolator.clear(&self)
{
	self.hasValues = false;
}

//----------------------------------------------------

struct FloatInterpolator
{
	bool hasValues;
	float current;
	float previous;
}

fn void FloatInterpolator.pushFloat(&self, float value)
{
	if (!self.hasValues)
	{
		// The first time we push a value we need to push the value to both current and previous.
		self.current = value;
		self.hasValues = true;
	}

	self.previous = self.current;
	self.current = value;
}

fn float FloatInterpolator.getInterpolatedFloat(&self, float interpolationFactor)
{
	if (self.hasValues) return basis::math::lerp(interpolationFactor, self.previous, self.current);
	return 0.0f;
}

fn void FloatInterpolator.clear(&self)
{
	self.hasValues = false;
}
