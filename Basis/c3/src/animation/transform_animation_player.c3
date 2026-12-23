// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::animation::transform_animation_player;
import basis;

constset State : int
{
	STOPPED = 0,
	PAUSED = 1,
	PLAYING = 2,
	PLAYED_TO_THE_END = 3,
}

struct TransformAnimationPlayer
{
	// The animation, use init() to set. Null for none.
	TransformAnimation* animation;

	// The current state of the player. Use play(), pause() etc. to set.
	State state;

	// The current time. Use setPlaybackPosition() to set.
	float currentTime;

	// The current output values of the animation player.
	Vec3 currentPosition;
	Quaternion currentOrientation;

	// These can be set directly.
	float playbackSpeed;
	bool looping;

	// Internal bokkeeping.
	uint searchFrameIndex;
	float animationFrameDuration;
}

fn void TransformAnimationPlayer.init(&self, TransformAnimation* animation)
{
	float frameDuration = 0.0f;
	if (animation)
	{
		frameDuration = 1.0f / (float)animation.framerate;
	}

	*self = {
		.animation = animation,
		.state = State.STOPPED,
		.currentTime = 0.0f,
		.currentPosition = vec3::ZERO,
		.currentOrientation = quaternion::IDENTITY,
		.playbackSpeed = 1.0f,
		.looping = false,
		.searchFrameIndex = 0,
		.animationFrameDuration = frameDuration,
	};
}

//----------------------------------------------------

fn void TransformAnimationPlayer.play(&self)
{
	if (!self.animation) return;

	if (self.state == State.STOPPED || self.state == State.PLAYED_TO_THE_END)
	{
		if (self.playbackSpeed >= 0.0f)
		{
			self.searchFrameIndex = 0;
			self.jumpToFirstFrame();
		}
		else
		{
			sz frameCount = self.animation.frames.len();
			basis::@assert(frameCount > 0);
			self.searchFrameIndex = (uint)(frameCount - 1);
			self.jumpToLastFrame();
		}
	}

	self.state = State.PLAYING;
}

fn void TransformAnimationPlayer.pause(&self)
{
	self.state = State.PAUSED;
}

fn void TransformAnimationPlayer.stop(&self)
{
	if (!self.animation) return;

	if (self.state != State.STOPPED)
	{
		if (self.playbackSpeed >= 0.0f)
		{
			self.searchFrameIndex = 0;
			self.jumpToFirstFrame();
		}
		else
		{
			sz frameCount = self.animation.frames.len();
			basis::@assert(frameCount > 0);
			self.searchFrameIndex = (uint)(frameCount - 1);
			self.jumpToLastFrame();
		}
	}

	self.state = State.STOPPED;
}

fn void TransformAnimationPlayer.setPlaybackPosition(&self, float time)
{
	if (self.animation)
	{
		self.currentTime = time;
		self.updateAtCurrentTime();
	}
}

fn void TransformAnimationPlayer.jumpToFirstFrame(&self)
{
	if (!self.animation) return;

	self.currentTime = 0.0f;
	self.currentPosition = self.animation.frames[0].position;
	self.currentOrientation = self.animation.frames[0].orientation;
}

fn void TransformAnimationPlayer.jumpToLastFrame(&self)
{
	if (!self.animation) return;

	self.currentTime = self.animation.length;
	sz frameCount = self.animation.frames.len();
	basis::@assert(frameCount > 0);
	self.currentPosition = self.animation.frames[frameCount - 1].position;
	self.currentOrientation = self.animation.frames[frameCount - 1].orientation;
}

//----------------------------------------------------

// Updates the animation. Returns true if the result was updated (ie. the transform
// was changed somehow), otherwise false.
fn bool TransformAnimationPlayer.update(&self, float deltaTime)
{
	TransformAnimation* anim = self.animation;
	if (!anim || self.state != State.PLAYING) return false;

	self.currentTime += deltaTime * self.playbackSpeed;

	if (self.currentTime >= anim.length && self.playbackSpeed >= 0.0f)
	{
		if (self.looping)
		{
			self.currentTime -= anim.length;
			self.searchFrameIndex = 0;
		}
		else
		{
			self.currentTime = anim.length;
			self.state = State.PLAYED_TO_THE_END;

			sz frameCount = anim.frames.len();
			basis::@assert(frameCount > 0);
			self.currentPosition = anim.frames[frameCount - 1].position;
			self.currentOrientation = anim.frames[frameCount - 1].orientation;
			return true;
		}
	}
	else if (self.currentTime < 0.0f && self.playbackSpeed < 0.0f)
	{
		if (self.looping)
		{
			self.currentTime += anim.length;
			self.searchFrameIndex = (uint)(anim.frames.len() - 1);
		}
		else
		{
			self.currentTime = 0.0f;
			self.state = State.PLAYED_TO_THE_END;

			self.currentPosition = anim.frames[0].position;
			self.currentOrientation = anim.frames[0].orientation;
			return true;
		}
	}

	self.updateAtCurrentTime();
	return true;
}

//----------------------------------------------------

fn void TransformAnimationPlayer.updateAtCurrentTime(&self)
{
	TransformAnimation* anim = self.animation;
	if (!anim) return;

	sz f0 = 0;
	sz f1 = 0;
	float factor = 0.0f;
	self.getCurrentFrames(&f0, &f1, &factor);

	Vec3 p0 = anim.frames[f0].position;
	Vec3 p1 = anim.frames[f1].position;

	Quaternion o0 = anim.frames[f0].orientation;
	Quaternion o1 = anim.frames[f1].orientation;

	self.currentPosition = p0.lerp(p1, factor);
	self.currentOrientation = quaternion::slerp(factor, o0, o1);
}

fn void TransformAnimationPlayer.getCurrentFrames(&self, sz* f0, sz* f1, float* factor)
{
	TransformAnimation* anim = self.animation;
	if (!anim) return;

	if (self.currentTime <= 0.0f)
	{
		*f0 = 0;
		*f1 = 1;
		*factor = 0.0f;
	}
	else if (self.currentTime >= anim.length)
	{
		sz frameCount = anim.frames.len();
		*f0 = frameCount - 2;
		*f1 = frameCount - 1;
		*factor = 1.0f;
	}
	else
	{
		float searchFrameTime = 0.0f;
		float nextFrameTime = 0.0f;

		while (true)
		{
			searchFrameTime = self.animationFrameDuration * (float)self.searchFrameIndex;
			nextFrameTime = self.animationFrameDuration * (float)(self.searchFrameIndex + 1);

			if (searchFrameTime <= self.currentTime && nextFrameTime >= self.currentTime)
			{
				break;
			}

			if (self.currentTime < searchFrameTime)
			{
				--self.searchFrameIndex;
			}
			else
			{
				++self.searchFrameIndex;
			}
		}

		*f0 = (sz)self.searchFrameIndex;
		*f1 = (sz)self.searchFrameIndex + 1;
		*factor = basis::math::remapFloat(self.currentTime, searchFrameTime, nextFrameTime, 0.0f, 1.0f);
	}
}
