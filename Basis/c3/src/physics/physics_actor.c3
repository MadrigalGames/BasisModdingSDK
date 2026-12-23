// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_actor;
import basis;
import basis::bindings;

constset PhysicsActorType : uint
{
	RIGID_BODY_DYNAMIC = 1 << 0,
	RIGID_BODY_STATIC = 1 << 1,
	TRIGGER = 1 << 2,
	HEIGHT_FIELD = 1 << 3,
	CHARACTER_CONTROLLER = 1 << 4,
}

//----------------------------------------------------

constset TriggerBufferedEventType : uint
{
	OBJECT_ENTERED = 0,
	OBJECT_EXITED = 1,
}

struct TriggerBufferedEvent
{
	TriggerBufferedEventType eventType;
	PhysicsActorPtr otherActor;
	bool otherActorRemoved;
}

//----------------------------------------------------

struct PhysicsActorPtr
{
	CppPtr cppPtr;
	PhysicsActorType actorType;
}

fn bool PhysicsActorPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsActorPtr.setWorldTransform(&self, PhysicsTransform transform)
{
	api::physicsActor_setWorldTransform(self.cppPtr, &transform.position, &transform.orientation);
}

fn PhysicsTransform PhysicsActorPtr.getWorldTransform(&self)
{
	PhysicsTransform transform;
	api::physicsActor_getWorldTransform(self.cppPtr, &transform.position, &transform.orientation);
	return transform;
}

fn Mat43 PhysicsActorPtr.getWorldMatrix(&self)
{
	PhysicsTransform t = self.getWorldTransform();
	return mat43::fromOrientationPosition(t.orientation, t.position);
}

fn void PhysicsActorPtr.setKinematicTarget(&self, PhysicsTransform transform)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setKinematicTarget(self.cppPtr, &transform.position, &transform.orientation);
}

fn void PhysicsActorPtr.setMassData(&self, float mass, Vec3 centerOfMass)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setMassData(self.cppPtr, mass, &centerOfMass);
}

fn float PhysicsActorPtr.getMass(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	return api::physicsActor_getMass(self.cppPtr);
}

fn void PhysicsActorPtr.setContactReportThreshold(&self, float threshold)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setContactReportThreshold(self.cppPtr, threshold);
}

fn Aabb PhysicsActorPtr.getWorldBounds(&self)
{
	Aabb bounds;
	api::physicsActor_getWorldBounds(self.cppPtr, &bounds.min, &bounds.max);
	bounds.hasPoints = true;
	return bounds;
}

fn void PhysicsActorPtr.associateWithGameObject(&self, GameObjectPtr gameObject)
{
	api::physicsActor_associateWithGameObject(self.cppPtr, gameObject.cppPtr);
}

fn GameObjectPtr PhysicsActorPtr.getAssociatedGameObject(&self)
{
	GameObjectPtr gameObject = { .cppPtr = api::physicsActor_getAssociatedGameObject(self.cppPtr) };
	return gameObject;
}

fn bool PhysicsActorPtr.isSleeping(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	return api::physicsActor_isSleeping(self.cppPtr) == 1;
}

fn void PhysicsActorPtr.wakeUp(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_wakeUp(self.cppPtr);
}

fn void PhysicsActorPtr.putToSleep(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_putToSleep(self.cppPtr);
}

fn void PhysicsActorPtr.setLinearVelocity(&self, Vec3 linVel)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setLinearVelocity(self.cppPtr, &linVel);
}

fn Vec3 PhysicsActorPtr.getLinearVelocity(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	Vec3 linVel;
	api::physicsActor_getLinearVelocity(self.cppPtr, &linVel);
	return linVel;
}

fn void PhysicsActorPtr.setAngularVelocity(&self, Vec3 angVel)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setAngularVelocity(self.cppPtr, &angVel);
}

fn Vec3 PhysicsActorPtr.getAngularVelocity(&self)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	Vec3 angVel;
	api::physicsActor_getAngularVelocity(self.cppPtr, &angVel);
	return angVel;
}

// The force and position are given in world coordinates.
fn void PhysicsActorPtr.addForce(&self, Vec3 force, Vec3 position, bool wakeUpActor)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_addForce(self.cppPtr, &force, &position, wakeUpActor);
}

// The impulse and position are given in world coordinates.
fn void PhysicsActorPtr.addImpulse(&self, Vec3 impulse, Vec3 position, bool wakeUpActor)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_addImpulse(self.cppPtr, &impulse, &position, wakeUpActor);
}

fn void PhysicsActorPtr.setSolverIterationCounts(&self, uint minPositionIters, uint minVelocityIters)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setSolverIterationCounts(self.cppPtr, minPositionIters, minVelocityIters);
}

fn void PhysicsActorPtr.setAngularDamping(&self, float damping)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setAngularDamping(self.cppPtr, damping);
}

fn void PhysicsActorPtr.setMaxAngularVelocity(&self, float maxAngVel)
{
	basis::@assert(self.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC);
	api::physicsActor_setMaxAngularVelocity(self.cppPtr, maxAngVel);
}

fn void PhysicsActorPtr.addRef(&self)
{
	api::physicsActor_addRef(self.cppPtr);
}

fn void PhysicsActorPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsActor_release(self.cppPtr);
	}
}

fn void PhysicsActorPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
