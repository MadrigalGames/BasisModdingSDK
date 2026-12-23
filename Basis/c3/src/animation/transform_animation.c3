// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::animation::transform_animation;
import basis;
import basis::binary_stream;
import std::collections::list;

struct Frame
{
	Vec3 position;
	Quaternion orientation;
}

struct TransformAnimation
{
	float length;
	uint framerate;
	List{Frame} frames;
}

fn void TransformAnimation.init(&self, Allocator allocator)
{
	self.length = 0.0f;
	self.framerate = 0;
	self.frames.init(allocator);
}

fn void TransformAnimation.deinit(&self)
{
	self.frames.free();
}

//----------------------------------------------------

fn void? TransformAnimation.tryDeserialize(&self, BinaryReadStream* stream)
{
	self.frames.clear();

	self.length = stream.getFloat();
	self.framerate = stream.getInt(uint);

	uint frameCount = stream.getInt(uint);
	self.frames.reserve((sz)frameCount);

	for (uint i = 0; i < frameCount; ++i)
	{
		Frame frame = { .position = stream.get(Vec3), .orientation = stream.get(Quaternion) };
		self.frames.push(frame);
	}
}
