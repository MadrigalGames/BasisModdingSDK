// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::interpolated_transform;
import basis::math;

// A helper struct to make working with interpolated transforms easier.
// Use set() or set the position and orientation directly to update the transform.
// Every tick, call tick() to make sure the interpolator is updated at the correct time.
// Use getInterpolatedTransform() or applyToSceneNode() every update to apply the
// interpolated transform to a mesh or some other visual object that needs interpolation.
struct InterpolatedTransform
{
	Vec3 position;
	Quaternion orientation;
	TransformInterpolator interpolator;
}

// The orientation must not stay zeroed, so call this (or set()) before the first tick().
fn void InterpolatedTransform.init(&self)
{
	self.position = vec3::ZERO;
	self.orientation = quaternion::IDENTITY;
	self.interpolator.clear();
}

fn void InterpolatedTransform.set(&self, Vec3 position, Quaternion orientation)
{
	self.position = position;
	self.orientation = orientation;
}

fn void InterpolatedTransform.tick(&self)
{
	self.interpolator.pushTransform(self.position, self.orientation);
}

fn void InterpolatedTransform.getInterpolatedTransform(&self, float interpolationFactor, Vec3* position, Quaternion* orientation)
{
	self.interpolator.getInterpolatedTransform(interpolationFactor, position, orientation);
}

fn void InterpolatedTransform.applyToSceneNode(&self, float interpolationFactor, SceneNodePtr sceneNode)
{
	Vec3 p = vec3::ZERO;
	Quaternion o = quaternion::IDENTITY;

	self.interpolator.getInterpolatedTransform(interpolationFactor, &p, &o);

	sceneNode.setPosition(p);
	sceneNode.setOrientation(o);
}
