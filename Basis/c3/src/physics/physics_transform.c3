// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_transform;
import basis;

struct PhysicsTransform
{
	Vec3 position;
	Quaternion orientation;
}

const PhysicsTransform IDENTITY = { .position = vec3::ZERO, .orientation = quaternion::IDENTITY };

fn PhysicsTransform init(Vec3 position, Quaternion orientation)
{
	return { .position = position, .orientation = orientation };
}

fn PhysicsTransform initFromMatrix(Mat43 matrix)
{
	return { .position = matrix.getT(), .orientation = quaternion::initFromRotationMatrix(matrix) };
}
