// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::collision_filter;
import basis;
import basis::physics::physics_scene;

// ActorCollisionFilter

// Listens for collisions involving a single actor, coalesces them, and fires one callback
// per other game object, with its highest-impact collision within a short settle window.
// After firing it stays quiet for a minimum time. The owner holds one as a member, ticks
// it every tick, and gives the callback to fire.

// Impact is measured as impulse magnitude (kg*m/s). Closing speed is how fast the two
// surfaces were approaching along the contact normal at the start of the physics step
// that reported the contact (m/s).

struct CollisionFilterEvent
{
	GameObjectPtr otherGameObject;
	PhysicsActorPtr otherActor;
	float impact;
	float closingSpeed;
	Vec3 position;
	Vec3 normal;
}

alias CollisionFilterCallback = VoidDelegate1{CollisionFilterEvent*};

const usz MAX_EVENTS_PER_WINDOW = 4;

enum CollisionFilterState : char
{
	IDLE,
	COLLECTING,
	COOLDOWN,
}

struct ActorCollisionFilter
{
	PhysicsScenePtr scene;
	PhysicsActorPtr actor;

	float minImpact;
	float settleWindow;
	float minTimeBetweenEvents;

	CollisionFilterCallback callback;

	CollisionCallbackID collisionCallbackID;

	CollisionFilterState state;
	float settleTimer;
	float cooldownTimer;

	CollisionFilterEvent[MAX_EVENTS_PER_WINDOW] events;
	usz eventCount;
}

//----------------------------------------------------

// settleWindow may be 0, which makes the filter fire on the next tick with the
// highest-impact collision seen that frame. A larger value waits to catch the true
// peak of an impact, which usually arrives a tick or two after first contact.
fn void ActorCollisionFilter.init(
	&self,
	PhysicsScenePtr scene,
	PhysicsActorPtr actor,
	float minImpact,
	float settleWindow,
	float minTimeBetweenEvents,
	CollisionFilterCallback callback)
{
	*self = {
		.scene = scene,
		.actor = actor,
		.minImpact = minImpact,
		.settleWindow = settleWindow,
		.minTimeBetweenEvents = minTimeBetweenEvents,
		.callback = callback,
	};

	self.collisionCallbackID = physics_scene::registerCollisionCallback(scene,
		delegate::method(CollisionCallback, self, &ActorCollisionFilter.onCollision));
}

fn void ActorCollisionFilter.deinit(&self)
{
	physics_scene::unregisterCollisionCallback(self.collisionCallbackID);
	self.collisionCallbackID = 0;
}

fn void ActorCollisionFilter.tick(&self, float tickDeltaTime)
{
	switch (self.state)
	{
		case IDLE:
			break;
		case COLLECTING:
			self.settleTimer -= tickDeltaTime;
			if (self.settleTimer <= 0.0f)
			{
				foreach (&event : self.events[:self.eventCount])
				{
					self.callback.call(event);
				}
				self.cooldownTimer = self.minTimeBetweenEvents;
				self.state = CollisionFilterState.COOLDOWN;
			}
		case COOLDOWN:
			self.cooldownTimer -= tickDeltaTime;
			if (self.cooldownTimer <= 0.0f)
			{
				self.state = CollisionFilterState.IDLE;
			}
	}
}

fn void ActorCollisionFilter.onCollision(&self, CollisionData* collisionData)
{
	if (self.state == CollisionFilterState.COOLDOWN) return;

	// Find which side of the collision is the other actor, if our actor is involved.
	PhysicsActorPtr otherActor;
	if (collisionData.actor0.cppPtr == self.actor.cppPtr)
	{
		otherActor = collisionData.actor1;
	}
	else if (collisionData.actor1.cppPtr == self.actor.cppPtr)
	{
		otherActor = collisionData.actor0;
	}
	else
	{
		return;
	}

	// Pick the collision point with the highest impulse magnitude.
	float impact = 0.0f;
	float closingSpeed = 0.0f;
	Vec3 position = vec3::ZERO;
	Vec3 normal = vec3::ZERO;
	foreach (&cp : collisionData.collisionPoints)
	{
		closingSpeed = basis::math::max(closingSpeed, cp.closingSpeed);
		float pointImpact = cp.impulse.length();
		if (pointImpact > impact)
		{
			impact = pointImpact;
			position = cp.position;
			normal = cp.normal;
		}
	}

	if (impact < self.minImpact) return;

	if (self.state == CollisionFilterState.IDLE)
	{
		self.eventCount = 0;
		self.settleTimer = self.settleWindow;
		self.state = CollisionFilterState.COLLECTING;
	}

	keepHighestPerObject(self, {
		.otherGameObject = otherActor.getAssociatedGameObject(),
		.otherActor = otherActor,
		.impact = impact,
		.closingSpeed = closingSpeed,
		.position = position,
		.normal = normal,
	});
}

fn void keepHighestPerObject(ActorCollisionFilter* self, CollisionFilterEvent event) @local
{
	foreach (&existing : self.events[:self.eventCount])
	{
		if (existing.otherGameObject.cppPtr == event.otherGameObject.cppPtr)
		{
			float maxClosingSpeed = basis::math::max(existing.closingSpeed, event.closingSpeed);
			if (event.impact > existing.impact) *existing = event;
			existing.closingSpeed = maxClosingSpeed;
			return;
		}
	}

	if (self.eventCount < MAX_EVENTS_PER_WINDOW)
	{
		self.events[self.eventCount] = event;
		++self.eventCount;
		return;
	}

	sz lowest = 0;
	foreach (i, &existing : self.events)
	{
		if (existing.impact < self.events[lowest].impact) lowest = i;
	}
	if (event.impact > self.events[lowest].impact) self.events[lowest] = event;
}

//----------------------------------------------------

struct SaveState
{
	float cooldownTimer; // Zero when not cooling down.
}

// A collision still settling is not saved, the window is a few ticks.
fn SaveState ActorCollisionFilter.captureState(&self)
{
	return { .cooldownTimer = self.state == CollisionFilterState.COOLDOWN ? self.cooldownTimer : 0.0f };
}

fn void ActorCollisionFilter.restoreState(&self, SaveState state)
{
	if (state.cooldownTimer > 0.0f)
	{
		self.state = CollisionFilterState.COOLDOWN;
		self.cooldownTimer = state.cooldownTimer;
	}
}
