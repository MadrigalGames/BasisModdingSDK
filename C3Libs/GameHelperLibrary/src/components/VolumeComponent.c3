// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::components::volume_component;
import basis;
import basis::editor;
import basis::exposed_properties;
import ghl::volume_shape;

const Vec3 DEFAULT_BOX_SIZE = { 10.0f, 10.0f, 10.0f };

struct VolumeComponent @Component("ghl.VolumeComponent")
{
	GameObjectComponent context;

	ExposedLayoutItem shape @ExposedCategory("Shape", "");
	VolumeShapeKind shapeType @Exposed(VolumeShapeKind.BOX, "parent=shape");
	Vec3 boxSize @Exposed(DEFAULT_BOX_SIZE, "parent=shape"); // Full extents, oriented with the object.
	float sphereRadius @Exposed(5.0f, "parent=shape");
}

//----------------------------------------------------

fn void VolumeComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
}

//----------------------------------------------------

fn void VolumeComponent.drawEditor(&self, bool selected, bool hoveredOver)
{
	if (editor::shouldDrawTriggerVolume(selected))
	{
		VolumeShape volumeShape = self.getShape();
		volumeShape.debugDraw(selected ? color::WHITE : color::ORANGE);
	}
}

fn bool VolumeComponent.isExposedPropertyVisible(&self, String propertyName)
{
	switch (propertyName)
	{
		case "boxSize":
			return self.shapeType == VolumeShapeKind.BOX;
		case "sphereRadius":
			return self.shapeType == VolumeShapeKind.SPHERE;
		default:
			return true;
	}
}

//----------------------------------------------------

fn VolumeShape VolumeComponent.getShape(&self)
{
	Vec3 position = self.context.transform.getPosition();

	if (self.shapeType == VolumeShapeKind.SPHERE)
	{
		return volume_shape::initSphere(position, self.sphereRadius);
	}

	return volume_shape::initBox(position, self.context.transform.getOrientation(), self.boxSize);
}
