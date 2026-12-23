// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::svg_animation_player;
import basis;
import basis::math::aabb2d;
import goofy;
import goofy::bindings;
import goofy::render_context;

constset SVGAnimationPlayerState : uint
{
	STOPPED = 0,
	PAUSED = 1,
	PLAYING = 2,
	PLAYED_TO_THE_END = 3,
}

struct SVGAnimationPlayerPtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

fn SVGAnimationPlayerPtr newPlayer()
{
	return { .cppPtr = api::goofySVGAnimationPlayer_newPlayer(), .ownsMemory = true };
}

fn void SVGAnimationPlayerPtr.deinit(&self)
{
	if (self.ownsMemory)
	{
		api::goofySVGAnimationPlayer_deletePlayer(self.cppPtr);
	}

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool SVGAnimationPlayerPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn float SVGAnimationPlayerPtr.getWidth(&self)
{
	return api::goofySVGAnimationPlayer_getWidth(self.cppPtr);
}

fn float SVGAnimationPlayerPtr.getHeight(&self)
{
	return api::goofySVGAnimationPlayer_getHeight(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.setDeltaTimeLimitEnabled(&self, bool enabled)
{
	api::goofySVGAnimationPlayer_setDeltaTimeLimitEnabled(self.cppPtr, enabled ? 1 : 0);
}

fn void SVGAnimationPlayerPtr.loadAnimation(&self, RawDataFilePtr dataFile)
{
	api::goofySVGAnimationPlayer_loadAnimation(self.cppPtr, dataFile.cppPtr);
}

fn void SVGAnimationPlayerPtr.render(&self, UIRenderContext ctxt, Aabb2d rect)
{
	InteropUIRenderContext interopCtxt = ctxt.toInterop();
	api::goofySVGAnimationPlayer_render(self.cppPtr, &interopCtxt, &rect.min, &rect.max);
}

fn void SVGAnimationPlayerPtr.renderUnstretched(&self, UIRenderContext ctxt, Vec2 position, float width, UIPivot pivot)
{
	InteropUIRenderContext interopCtxt = ctxt.toInterop();
	api::goofySVGAnimationPlayer_renderUnstretched(self.cppPtr, &interopCtxt, &position, width, (uint)pivot);
}

fn void SVGAnimationPlayerPtr.play(&self)
{
	api::goofySVGAnimationPlayer_play(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.pause(&self)
{
	api::goofySVGAnimationPlayer_pause(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.stop(&self)
{
	api::goofySVGAnimationPlayer_stop(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.jumpToEnd(&self)
{
	api::goofySVGAnimationPlayer_jumpToEnd(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.setLooping(&self, bool looping)
{
	api::goofySVGAnimationPlayer_setLooping(self.cppPtr, looping ? 1 : 0);
}

fn void SVGAnimationPlayerPtr.update(&self, float deltaTime)
{
	api::goofySVGAnimationPlayer_update(self.cppPtr, deltaTime);
}

fn SVGAnimationPlayerState SVGAnimationPlayerPtr.getState(&self)
{
	return (SVGAnimationPlayerState)api::goofySVGAnimationPlayer_getState(self.cppPtr);
}

fn float SVGAnimationPlayerPtr.getCurrentTime(&self)
{
	return api::goofySVGAnimationPlayer_getCurrentTime(self.cppPtr);
}

fn void SVGAnimationPlayerPtr.setCurrentTime(&self, float time)
{
	api::goofySVGAnimationPlayer_setCurrentTime(self.cppPtr, time);
}
