// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_scene;
import basis;
import basis::bindings;
import basis::delegate;
import std::collections::list;
import std::collections::map;
import std::collections::fixedlist;
import std::thread;

const uint RESULT_BUFFER_SIZE @local = 32;
const uint OVERLAP_RESULT_BUFFER_SIZE @local = 256;

struct PhysicsScenePtr
{
	CppPtr cppPtr;
}

fn bool PhysicsScenePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsScenePtr.addActor(&self, PhysicsActorPtr actor)
{
	api::physicsScene_addActor(self.cppPtr, actor.cppPtr);
}

fn void PhysicsScenePtr.removeActor(&self, PhysicsActorPtr actor)
{
	api::physicsScene_removeActor(self.cppPtr, actor.cppPtr);
}

fn void PhysicsScenePtr.addJoint(&self, PhysicsJointPtr joint)
{
	api::physicsScene_addJoint(self.cppPtr, joint.cppPtr, (uint)joint.jointType);
}

fn void PhysicsScenePtr.removeJoint(&self, PhysicsJointPtr joint)
{
	api::physicsScene_removeJoint(self.cppPtr, joint.cppPtr, (uint)joint.jointType);
}

fn void PhysicsScenePtr.addVehicleController(&self, VehicleControllerPtr controller)
{
	api::physicsScene_addVehicleController(self.cppPtr, controller.cppPtr);
}

fn void PhysicsScenePtr.removeVehicleController(&self, VehicleControllerPtr controller)
{
	api::physicsScene_removeVehicleController(self.cppPtr, controller.cppPtr);
}

fn void PhysicsScenePtr.applyRadialForce(&self, Vec3 center, float radius, float strength, Easing falloff, bool accelerationChange)
{
	api::physicsScene_applyRadialForce(self.cppPtr, &center, radius, strength, (uint)falloff, accelerationChange);
}

fn void PhysicsScenePtr.applyRadialImpulse(&self, Vec3 center, float radius, float strength, Easing falloff, bool velocityChange)
{
	api::physicsScene_applyRadialImpulse(self.cppPtr, &center, radius, strength, (uint)falloff, velocityChange);
}

fn bool PhysicsScenePtr.sphereSweep(&self, float sphereRadius, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult* result)
{
	PhysicsInteropRayCastResult interopResult;
	bool wasHit = api::physicsScene_sphereSweep(self.cppPtr, sphereRadius, &origin, &direction, maxDistance, &interopResult) == 1;

	if (wasHit) result.initFromInterop(interopResult);

	return wasHit;
}

fn uint PhysicsScenePtr.sphereSweepEx(&self, float sphereRadius, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult[] results, uint blockingActorTypes)
{
	PhysicsInteropRayCastResult[RESULT_BUFFER_SIZE] interopResults;
	uint resultCount = results.len < RESULT_BUFFER_SIZE ? (uint)results.len : RESULT_BUFFER_SIZE;

	uint hitCount = api::physicsScene_sphereSweepEx(self.cppPtr, sphereRadius, &origin, &direction, maxDistance, &interopResults[0], resultCount, blockingActorTypes);

	for (uint i = 0; i < hitCount; ++i)
	{
		results[i].initFromInterop(interopResults[i]);
	}

	return hitCount;
}

// Overlap queries write up to results.len entries and return the number written.
// A return value equal to results.len means there may have been more hits.
// hitActorTypes is a bit mask of PhysicsActorType values.

fn uint PhysicsScenePtr.getSphereOverlapping(&self, Vec3 center, float radius, OverlapResult[] results, uint hitActorTypes)
{
	PhysicsInteropOverlapResult[OVERLAP_RESULT_BUFFER_SIZE] interopResults;
	uint resultCount = results.len < OVERLAP_RESULT_BUFFER_SIZE ? (uint)results.len : OVERLAP_RESULT_BUFFER_SIZE;

	uint hitCount = api::physicsScene_getSphereOverlapping(self.cppPtr, &center, radius, &interopResults[0], resultCount, hitActorTypes);

	copyOverlapResults(interopResults[:hitCount], results);
	return hitCount;
}

fn uint PhysicsScenePtr.getBoxOverlapping(&self, float width, float height, float depth, PhysicsTransform transform, OverlapResult[] results, uint hitActorTypes)
{
	PhysicsInteropOverlapResult[OVERLAP_RESULT_BUFFER_SIZE] interopResults;
	uint resultCount = results.len < OVERLAP_RESULT_BUFFER_SIZE ? (uint)results.len : OVERLAP_RESULT_BUFFER_SIZE;

	uint hitCount = api::physicsScene_getBoxOverlapping(self.cppPtr, width, height, depth, &transform.position, &transform.orientation, &interopResults[0], resultCount, hitActorTypes);

	copyOverlapResults(interopResults[:hitCount], results);
	return hitCount;
}

fn uint PhysicsScenePtr.getConvexMeshOverlapping(&self, PhysicsConvexMeshPtr convexMesh, PhysicsTransform transform, OverlapResult[] results, uint hitActorTypes)
{
	PhysicsInteropOverlapResult[OVERLAP_RESULT_BUFFER_SIZE] interopResults;
	uint resultCount = results.len < OVERLAP_RESULT_BUFFER_SIZE ? (uint)results.len : OVERLAP_RESULT_BUFFER_SIZE;

	uint hitCount = api::physicsScene_getConvexMeshOverlapping(self.cppPtr, convexMesh.cppPtr, &transform.position, &transform.orientation, &interopResults[0], resultCount, hitActorTypes);

	copyOverlapResults(interopResults[:hitCount], results);
	return hitCount;
}

fn bool PhysicsScenePtr.castRay(&self, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult* result)
{
	PhysicsInteropRayCastResult interopResult;
	bool wasHit = api::physicsScene_castRay(self.cppPtr, &origin, &direction, maxDistance, &interopResult) == 1;

	if (wasHit) result.initFromInterop(interopResult);

	return wasHit;
}

fn bool PhysicsScenePtr.castRayEx(&self, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult* result, uint blockingActorTypes)
{
	PhysicsInteropRayCastResult interopResult;
	bool wasHit = api::physicsScene_castRayEx(self.cppPtr, &origin, &direction, maxDistance, &interopResult, blockingActorTypes) == 1;

	if (wasHit) result.initFromInterop(interopResult);

	return wasHit;
}

fn bool PhysicsScenePtr.castRayWithCallback(&self, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult* result, uint blockingActorTypes, RayCastCallback* callback)
{
	PhysicsInteropRayCastResult interopResult;
	bool needsPostFilter = callback.shouldReportHitPostFilter.isBound();

	bool wasHit = api::physicsScene_castRayWithCallback(
		self.cppPtr,
		&origin,
		&direction,
		maxDistance,
		&interopResult,
		blockingActorTypes,
		(IntPtr)callback,
		needsPostFilter,
		&rayCastShouldReportHitWrapper,
		&rayCastShouldReportHitPostFilterWrapper) == 1;

	if (wasHit) result.initFromInterop(interopResult);

	return wasHit;
}

fn uint PhysicsScenePtr.sphereSweepWithCallback(&self, float sphereRadius, Vec3 origin, Vec3 direction, float maxDistance, RayCastResult[] results, uint blockingActorTypes, RayCastCallback* callback)
{
	PhysicsInteropRayCastResult[RESULT_BUFFER_SIZE] interopResults;
	uint resultCount = results.len < RESULT_BUFFER_SIZE ? (uint)results.len : RESULT_BUFFER_SIZE;
	bool needsPostFilter = callback.shouldReportHitPostFilter.isBound();

	uint hitCount = api::physicsScene_sphereSweepWithCallback(
		self.cppPtr,
		sphereRadius,
		&origin,
		&direction,
		maxDistance,
		&interopResults[0],
		resultCount,
		blockingActorTypes,
		(IntPtr)callback,
		needsPostFilter,
		&rayCastShouldReportHitWrapper,
		&rayCastShouldReportHitPostFilterWrapper);

	for (uint i = 0; i < hitCount; ++i)
	{
		results[i].initFromInterop(interopResults[i]);
	}

	return hitCount;
}

fn bool PhysicsScenePtr.sweepActorWithCallback(&self, PhysicsActorPtr actor, Vec3 direction, float maxDistance, RayCastResult* result, uint blockingActorTypes, RayCastCallback* callback)
{
	PhysicsInteropRayCastResult interopResult;
	bool needsPostFilter = callback.shouldReportHitPostFilter.isBound();

	bool wasHit = api::physicsScene_sweepActorWithCallback(
		self.cppPtr,
		actor.cppPtr,
		&direction,
		maxDistance,
		&interopResult,
		blockingActorTypes,
		(IntPtr)callback,
		needsPostFilter,
		&rayCastShouldReportHitWrapper,
		&rayCastShouldReportHitPostFilterWrapper) == 1;

	if (wasHit) result.initFromInterop(interopResult);

	return wasHit;
}

fn void PhysicsScenePtr.resetCollisionFiltering(&self, PhysicsActorPtr actor)
{
	api::physicsScene_resetCollisionFiltering(self.cppPtr, actor.cppPtr);
}

//----------------------------------------------------

struct OverlapResult
{
	CppPtr physicsActorCppPtr;
	PhysicsActorType physicsActorType;
	CppPtr gameObjectCppPtr;
}

fn void OverlapResult.initFromInterop(&self, PhysicsInteropOverlapResult interop)
{
	self.physicsActorCppPtr = interop.physicsActorCppPtr;
	self.physicsActorType = (PhysicsActorType)interop.physicsActorType;
	self.gameObjectCppPtr = interop.gameObjectCppPtr;
}

fn PhysicsActorPtr OverlapResult.getPhysicsActor(&self)
{
	return { .cppPtr = self.physicsActorCppPtr, .actorType = self.physicsActorType };
}

fn GameObjectPtr OverlapResult.getGameObject(&self)
{
	return { .cppPtr = self.gameObjectCppPtr };
}

fn void copyOverlapResults(PhysicsInteropOverlapResult[] interopResults, OverlapResult[] results) @local
{
	foreach (i, interop : interopResults)
	{
		results[i].initFromInterop(interop);
	}
}

//----------------------------------------------------

struct RayCastResult
{
	Vec3 hitPoint;
	Vec3 hitPointNormal;
	float distance;
	CppPtr hitGameObjectCppPtr;
	CppPtr physicsActorCppPtr;
	PhysicsActorType physicsActorType;
}

fn void RayCastResult.init(&self)
{
	*self = { .physicsActorType = PhysicsActorType.RIGID_BODY_DYNAMIC };
}

fn void RayCastResult.initFromInterop(&self, PhysicsInteropRayCastResult interop)
{
	self.hitPoint = interop.hitPoint;
	self.hitPointNormal = interop.hitPointNormal;
	self.distance = interop.distance;
	self.hitGameObjectCppPtr = interop.hitGameObjectCppPtr;
	self.physicsActorCppPtr = interop.hitPhysicsActorCppPtr;
	self.physicsActorType = (PhysicsActorType)interop.hitPhysicsActorType;
}

fn PhysicsActorPtr RayCastResult.getPhysicsActor(&self)
{
	return { .cppPtr = self.physicsActorCppPtr, .actorType = self.physicsActorType };
}

fn GameObjectPtr RayCastResult.getGameObject(&self)
{
	return { .cppPtr = self.hitGameObjectCppPtr };
}

fn PhysicsInteropRayCastResult RayCastResult.toInterop(&self)
{
	return {
		.hitPoint = self.hitPoint,
		.hitPointNormal = self.hitPointNormal,
		.distance = self.distance,
		.hitGameObjectCppPtr = (uptr)self.hitGameObjectCppPtr,
		.hitPhysicsActorCppPtr = (uptr)self.physicsActorCppPtr,
		.hitPhysicsActorType = (uint)self.physicsActorType,
	};
}

//----------------------------------------------------

alias ShouldReportHitDelegate = RetDelegate1{PhysicsActorPtr, bool};
alias ShouldReportHitPostFilterDelegate = RetDelegate4{PhysicsActorPtr, Vec3, Vec3, PhysicsMaterialPtr, bool};

struct RayCastCallback
{
	// Should the raycast report a hit for the given actor?
	ShouldReportHitDelegate shouldReportHit;

	// Post-filter raycast callback. Should the raycast report a hit for the given actor?
	// You can leave this delegate unbound if you don't need the hit position or normal. Not requiring a post filter is better for performance.
	ShouldReportHitPostFilterDelegate shouldReportHitPostFilter;
}

//----------------------------------------------------

// A raycast callback which ignores the given actor. The return value
// of get() should be passed to castRayWithCallback() when using.
struct IgnoreActorRaycastCallback
{
	PhysicsActorPtr actor;

	// Don't access directly, but via get().
	RayCastCallback cb;
}

fn void IgnoreActorRaycastCallback.init(&self, PhysicsActorPtr actor)
{
	*self = { .actor = actor };
}

fn RayCastCallback* IgnoreActorRaycastCallback.get(&self)
{
	// We bind the delegate here, instead of in init() since the self ptr is likely stable here.
	self.cb.shouldReportHit.initMethod(self, &IgnoreActorRaycastCallback.shouldReportHit);
	return &self.cb;
}

fn bool IgnoreActorRaycastCallback.shouldReportHit(&self, PhysicsActorPtr actor)
{
	return self.actor.cppPtr != actor.cppPtr;
}

//----------------------------------------------------

// A raycast callback which only reports hits with the given actor.
// The return value of get() should be passed to castRayWithCallback() when using.
struct OnlyActorRaycastCallback
{
	PhysicsActorPtr actor;
	RayCastCallback cb;
}

fn void OnlyActorRaycastCallback.init(&self, PhysicsActorPtr actor)
{
	*self = { .actor = actor };
}

fn RayCastCallback* OnlyActorRaycastCallback.get(&self)
{
	self.cb.shouldReportHit.initMethod(self, &OnlyActorRaycastCallback.shouldReportHit);
	return &self.cb;
}

fn bool OnlyActorRaycastCallback.shouldReportHit(&self, PhysicsActorPtr actor)
{
	return self.actor.cppPtr == actor.cppPtr;
}

//----------------------------------------------------

// A raycast callback which ignores actors associated with the given game object.
// The return value of get() should be passed to castRayWithCallback() when using.
struct IgnoreGameObjectRaycastCallback
{
	GameObjectPtr gameObject;

	// Don't access directly, but via get().
	RayCastCallback cb;
}

fn void IgnoreGameObjectRaycastCallback.init(&self, GameObjectPtr gameObject)
{
	*self = { .gameObject = gameObject };
}

fn RayCastCallback* IgnoreGameObjectRaycastCallback.get(&self)
{
	// We bind the delegate here, instead of in init() since the self ptr is likely stable here.
	self.cb.shouldReportHit.initMethod(self, &IgnoreGameObjectRaycastCallback.shouldReportHit);
	return &self.cb;
}

fn bool IgnoreGameObjectRaycastCallback.shouldReportHit(&self, PhysicsActorPtr actor)
{
	GameObjectPtr go = actor.getAssociatedGameObject();
	return self.gameObject.cppPtr != go.cppPtr;
}

//----------------------------------------------------

// Internal callbacks:

fn int rayCastShouldReportHitWrapper(IntPtr callbackPtr, IntPtr actorCppPtr, uint actorTypeInt) @local
{
	RayCastCallback* cb = (RayCastCallback*)callbackPtr;
	PhysicsActorPtr actor = { .cppPtr = actorCppPtr, .actorType = (PhysicsActorType)actorTypeInt };

	bool? ret = cb.shouldReportHit.call(actor);
	if (catch err = ret)
	{
		basis::@assertf(false, "Error calling raycast shouldReportHit(): %s", err);
		return 0;
	}

	return ret ? 1 : 0;
}

fn int rayCastShouldReportHitPostFilterWrapper(IntPtr callbackPtr, IntPtr actorCppPtr, uint actorTypeInt,
	InteropVec3* pos, InteropVec3* norm, IntPtr materialCppPtr) @local
{
	RayCastCallback* cb = (RayCastCallback*)callbackPtr;
	PhysicsActorPtr actor = { .cppPtr = actorCppPtr, .actorType = (PhysicsActorType)actorTypeInt };
	PhysicsMaterialPtr material = { .cppPtr = materialCppPtr };

	if (!cb.shouldReportHitPostFilter.isBound()) return 0;

	bool? ret = cb.shouldReportHitPostFilter.call(actor, *pos, *norm, material);
	if (catch err = ret)
	{
		basis::@assertf(false, "Error calling raycast shouldReportHitPostFilter(): %s", err);
		return 0;
	}

	return ret ? 1 : 0;
}

//----------------------------------------------------

// Collision callbacks:

struct CollisionPoint
{
	Vec3 position;
	Vec3 normal;
	Vec3 impulse;
	float force;
	float closingSpeed;
	PhysicsMaterialPtr material0;
	PhysicsMaterialPtr material1;
}

struct CollisionData
{
	PhysicsShapePtr shape0;
	PhysicsShapePtr shape1;

	// The actors the two shapes belong to. Either may be null (e.g. a removed actor).
	PhysicsActorPtr actor0;
	PhysicsActorPtr actor1;

	FixedList{CollisionPoint, (sz)bindings::MAX_COLLISION_POINT_COUNT} collisionPoints;
}

alias CollisionCallback = VoidDelegate1{CollisionData*};

alias CollisionCallbackID = uint;

//----------------------------------------------------

struct CollisionCallbackState
{
	CollisionCallbackID id;
	CppPtr sceneIntPtr;
	CollisionCallback cb;
}

struct GlobalData
{
	Mutex mutex;
	List{CollisionCallbackState} callbackStates;
	HashMap{CppPtr, uint} sceneToCallbackCountMap;
	CollisionCallbackID idAccumulator;
	bool initialized;
}

fn GlobalData* getG() @local
{
	return &basis::g.physics_scene;
}

// Wasm modules run single threaded, and std's mutex isn't implemented there.
fn void lockMutex(GlobalData* g) @local
{
	$if !env::WASM:
		g.mutex.lock();
	$endif
}

fn void unlockMutex(GlobalData* g) @local
{
	$if !env::WASM:
		g.mutex.unlock();
	$endif
}

//----------------------------------------------------

fn void init()
{
	GlobalData* g = getG();

	$if !env::WASM:
		g.mutex.init()!!;
	$endif
	g.callbackStates.init(basis::g.allocator);
	g.sceneToCallbackCountMap.init(basis::g.allocator);
	g.initialized = true;
}

fn void deinit()
{
	GlobalData* g = getG();

	g.callbackStates.free();
	g.sceneToCallbackCountMap.free();
	$if !env::WASM:
		g.mutex.destroy();
	$endif
	g.initialized = false;
}

fn CollisionCallbackID registerCollisionCallback(PhysicsScenePtr scene, CollisionCallback cb)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	basis::@assertd(g.initialized, "Collision callback states not initialized. Call physics_scene::init() first.");

	++g.idAccumulator;

	CollisionCallbackState state = { .id = g.idAccumulator, .sceneIntPtr = scene.cppPtr, .cb = cb };
	g.callbackStates.push(state);

	bool needsToEnableCallbacks = true;

	if (try count = g.sceneToCallbackCountMap.get_ref(scene.cppPtr))
	{
		needsToEnableCallbacks = *count == 0;
		++(*count);
	}
	else
	{
		g.sceneToCallbackCountMap.set(scene.cppPtr, 1);
	}

	if (needsToEnableCallbacks)
	{
		api::physicsScene_setCollisionCallbacksEnabled(basis::getLibCppPtr(), scene.cppPtr, 1);
	}

	return g.idAccumulator;
}

fn void unregisterCollisionCallback(CollisionCallbackID id)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	basis::@assertd(g.initialized, "Collision callback states not initialized. Call physics_scene::init() first.");

	CppPtr sceneIntPtr = 0;

	foreach (i, state : g.callbackStates)
	{
		if (state.id == id)
		{
			sceneIntPtr = state.sceneIntPtr;
			g.callbackStates.remove_at(i);
			break;
		}
	}

	if (sceneIntPtr != 0)
	{
		if (try count = g.sceneToCallbackCountMap.get_ref(sceneIntPtr))
		{
			basis::@assert(*count > 0);
			--(*count);

			if (*count == 0)
			{
				api::physicsScene_setCollisionCallbacksEnabled(basis::getLibCppPtr(), sceneIntPtr, 0);
			}
		}
	}
}

fn void _onCollisionCallback(CppPtr sceneIntPtr, CollisionData* collisionData)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	foreach (state : g.callbackStates)
	{
		if (state.sceneIntPtr == sceneIntPtr)
		{
			state.cb.call(collisionData);
		}
	}
}
