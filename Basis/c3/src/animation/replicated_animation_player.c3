// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::animation::replicated_animation_player;

import basis;
import basis::network::propagated_value;

const float DEFAULT_TOLERANCE = 0.15f; // Seconds of drift before the client reseeds.
const float NOTICEABLE_DRIFT @local = 0.03f; // Below this even a forced reseed is not worth the jump.

// A transform animation player whose playback time the server owns. Both hosts play the
// animation, the client for smooth motion between updates, and the client is pulled back onto
// the server's time when it drifts, which is what a stall that skipped ticks leaves behind.
// Play, pause and seeks stay the owner's business through the player field. The owner forwards
// its hot reload hooks and tells the player when the client lost tick time.
// The time value is propagated from this struct, so it must stay at the same address, typically
// as a member of a component.
struct ReplicatedTransformAnimationPlayer
{
	TransformAnimationPlayer player;
	PropagatedValue{float} time;
	bool onClient;
	float tolerance;

	float serverTime;
	bool serverTimeReceived;
	bool resyncPending;
	bool callbacksSet;
	bool jumped;
}

fn void ReplicatedTransformAnimationPlayer.init(&self, GameObjectComponent* context, String valueName, TransformAnimation* animation)
{
	*self = { .onClient = context.onClient(), .tolerance = DEFAULT_TOLERANCE };
	self.player.init(animation);
	self.time.init(context, valueName, false, false, 0.0f);
}

fn void ReplicatedTransformAnimationPlayer.deinit(&self)
{
	self.tearDownCallbacks();
	self.time.deinit();
}

fn void ReplicatedTransformAnimationPlayer.beforeHotReload(&self)
{
	self.tearDownCallbacks();
}

fn void ReplicatedTransformAnimationPlayer.afterHotReload(&self)
{
	self.setupCallbacks();
}

fn void ReplicatedTransformAnimationPlayer.setAnimation(&self, TransformAnimation* animation)
{
	self.player.init(animation);
	self.ensureCallbacks();
}

// The client lost tick time, MESSAGE_TICK_TIME_SKIPPED. The next server time applies however small the drift looks.
fn void ReplicatedTransformAnimationPlayer.onTickTimeSkipped(&self)
{
	basis::@assertd(self.onClient, "Only the client loses tick time.");
	self.resyncPending = true;
}

//----------------------------------------------------

// Advances the animation like TransformAnimationPlayer.update and returns whether the pose
// changed. The client first follows the server's time, the server publishes its own.
fn bool ReplicatedTransformAnimationPlayer.update(&self, float deltaTime)
{
	self.ensureCallbacks();
	self.jumped = false;

	if (self.onClient)
	{
		self.followServerTime();
	}

	bool moved = self.player.update(deltaTime);

	if (!self.onClient)
	{
		self.publishTime();
	}

	return moved;
}

// Whether the last update reseeded onto the server's time. A body driven by this player
// should be teleported that time, not swept.
fn bool ReplicatedTransformAnimationPlayer.jumpedThisUpdate(&self)
{
	return self.jumped;
}

//----------------------------------------------------

// The delegates need this struct's final address, which init cannot know, so they are
// hooked on first use and again after a hot reload.
fn void ReplicatedTransformAnimationPlayer.ensureCallbacks(&self)
{
	if (self.callbacksSet) return;
	self.setupCallbacks();
}

fn void ReplicatedTransformAnimationPlayer.setupCallbacks(&self)
{
	self.time.setValueChangedCallback(self, &ReplicatedTransformAnimationPlayer.onTimeChanged);
	self.callbacksSet = true;
}

fn void ReplicatedTransformAnimationPlayer.tearDownCallbacks(&self)
{
	self.time.clearValueChangedCallback();
	self.callbacksSet = false;
}

// The time goes out every tick while playing, and once more when playback stops, so a
// client that lost ticks lands on the same frame.
fn void ReplicatedTransformAnimationPlayer.publishTime(&self)
{
	if (!self.player.animation) return;

	if (self.player.state == transform_animation_player::State.PLAYING || self.player.currentTime != self.time.get())
	{
		self.time.set(self.player.currentTime);
	}
}

fn void ReplicatedTransformAnimationPlayer.followServerTime(&self)
{
	if (!self.serverTimeReceived) return;
	self.serverTimeReceived = false;

	if (!self.player.animation) return;

	float drift = basis::math::abs(self.player.currentTime - self.serverTime);
	if (drift <= self.tolerance && !self.resyncPending) return;

	self.resyncPending = false;
	if (drift <= NOTICEABLE_DRIFT) return;
	self.jumped = true;
	self.player.searchFrameIndex = 0;
	self.player.setPlaybackPosition(self.serverTime);
}

fn void ReplicatedTransformAnimationPlayer.onTimeChanged(&self, float time, bool localChange, double valueTime)
{
	if (localChange) return;

	self.serverTime = time;
	self.serverTimeReceived = true;
}
