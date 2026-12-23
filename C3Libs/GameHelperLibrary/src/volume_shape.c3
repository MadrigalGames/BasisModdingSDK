// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::volume_shape;
import basis;
import basis::binary_stream;
import basis::debug_draw;
import basis::math::aabb;

enum VolumeShapeKind : uint
{
	BOX,
	SPHERE,
}

struct VolumeShape
{
	VolumeShapeKind kind;
	Vec3 position;
	Quaternion orientation;
	Vec3 halfExtents; // Box only.
	float radius; // Sphere only.

	// Derived from the pose, refreshed whenever it changes. Not serialized.
	Mat43 worldToLocal;
}

//----------------------------------------------------

fn VolumeShape initBox(Vec3 position, Quaternion orientation, Vec3 size)
{
	VolumeShape shape = {
		.kind = VolumeShapeKind.BOX,
		.position = position,
		.orientation = orientation,
		.halfExtents = size * 0.5f,
		.radius = 1.0f,
	};
	shape.refresh();
	return shape;
}

fn VolumeShape initSphere(Vec3 position, float radius)
{
	VolumeShape shape = {
		.kind = VolumeShapeKind.SPHERE,
		.position = position,
		.orientation = quaternion::IDENTITY,
		.halfExtents = vec3::ONE,
		.radius = radius,
	};
	shape.refresh();
	return shape;
}

fn void VolumeShape.refresh(&self)
{
	self.worldToLocal = self.localToWorld().inverseRT();
}

fn Mat43 VolumeShape.localToWorld(&self)
{
	return mat43::fromOrientationPosition(self.orientation, self.position);
}

//----------------------------------------------------

// The margin grows the shape outward. Pass 0.0 for the exact shape.
fn bool VolumeShape.containsPoint(&self, Vec3 point, float margin)
{
	if (self.kind == VolumeShapeKind.SPHERE)
	{
		float r = self.radius + margin;
		return (point - self.position).squaredLength() < r * r;
	}

	Vec3 local = self.worldToLocal.transformPoint(point);
	return math::abs(local.x) <= self.halfExtents.x + margin
		&& math::abs(local.y) <= self.halfExtents.y + margin
		&& math::abs(local.z) <= self.halfExtents.z + margin;
}

fn void VolumeShape.debugDraw(&self, Color color)
{
	switch (self.kind)
	{
		case SPHERE:
			debug_draw::drawSphere(self.position, self.radius, color);
		case BOX:
			Aabb box = aabb::init(-self.halfExtents, self.halfExtents);
			box.debugDrawWithColorAndTransform(color, self.localToWorld());
	}
}

//----------------------------------------------------

fn void VolumeShape.serialize(&self, BinaryWriteStream* stream)
{
	stream.putInt(uint, (uint)self.kind.ordinal);
	stream.put(Vec3, self.position);
	stream.put(Quaternion, self.orientation);
	stream.put(Vec3, self.halfExtents);
	stream.putFloat(self.radius);
}

fn void VolumeShape.deserialize(&self, BinaryReadStream* stream)
{
	self.kind = VolumeShapeKind::from_ordinal(stream.getInt(uint));
	self.position = stream.get(Vec3);
	self.orientation = stream.get(Quaternion);
	self.halfExtents = stream.get(Vec3);
	self.radius = stream.getFloat();
	self.refresh();
}
