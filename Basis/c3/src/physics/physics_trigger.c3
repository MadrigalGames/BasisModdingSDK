// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_trigger;
import basis;
import basis::delegate;
import std::collections::map;
import std::thread;

alias TriggerEnterCallback = VoidDelegate1{PhysicsActorPtr};
alias TriggerExitCallback = VoidDelegate2{PhysicsActorPtr, bool};

struct TriggerCallbackState
{
	TriggerEnterCallback enterCB;
	TriggerExitCallback exitCB;
}

alias CallbackStateMap = HashMap{CppPtr, TriggerCallbackState};

struct GlobalData
{
	Mutex mutex;
	CallbackStateMap callbackStates;
	bool initialized;
}

fn GlobalData* getG() @local
{
	return &basis::g.physics_trigger;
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
	g.initialized = true;
}

fn void deinit()
{
	GlobalData* g = getG();

	g.callbackStates.free();
	$if !env::WASM:
		g.mutex.destroy();
	$endif
	g.initialized = false;
}

//----------------------------------------------------

fn void registerEnterCallback(PhysicsActorPtr trigger, TriggerEnterCallback cb)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	basis::@assertd(g.initialized, "Trigger callback states not initialized. Call physics_trigger::init() first.");
	basis::@assertd(trigger.actorType == PhysicsActorType.TRIGGER, "Cannot set callback. Not a trigger.");

	TriggerCallbackState* state = g.callbackStates.get_or_create_ref(trigger.cppPtr);
	basis::@assert(!state.enterCB.isBound());
	state.enterCB = cb;
}

fn void registerExitCallback(PhysicsActorPtr trigger, TriggerExitCallback cb)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	basis::@assertd(g.initialized, "Trigger callback states not initialized. Call physics_trigger::init() first.");
	basis::@assertd(trigger.actorType == PhysicsActorType.TRIGGER, "Cannot set callback. Not a trigger.");

	TriggerCallbackState* state = g.callbackStates.get_or_create_ref(trigger.cppPtr);
	basis::@assert(!state.exitCB.isBound());
	state.exitCB = cb;
}

fn void unregisterCallbacks(PhysicsActorPtr trigger)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	basis::@assertd(g.initialized, "Trigger callback states not initialized. Call physics_trigger::init() first.");

	g.callbackStates.remove(trigger.cppPtr);
}

fn void _onTriggerEnterEvent(CppPtr triggerActorIntPtr, CppPtr otherActorIntPtr, uint otherActorType)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	if (try entry = g.callbackStates.get(triggerActorIntPtr))
	{
		if (entry.enterCB.isBound())
		{
			PhysicsActorPtr otherActor = { .cppPtr = otherActorIntPtr, .actorType = (PhysicsActorType)otherActorType };
			entry.enterCB.call(otherActor);
		}
	}
}

fn void _onTriggerExitEvent(CppPtr triggerActorIntPtr, CppPtr otherActorIntPtr, uint otherActorType, bool otherActorRemoved)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	if (try entry = g.callbackStates.get(triggerActorIntPtr))
	{
		if (entry.exitCB.isBound())
		{
			PhysicsActorPtr otherActor = { .cppPtr = otherActorIntPtr, .actorType = (PhysicsActorType)otherActorType };
			entry.exitCB.call(otherActor, otherActorRemoved);
		}
	}
}

//----------------------------------------------------

// Helper struct which keeps track of enter/exiting game objects
// based on the actors fed to it.
struct TriggerGameObjectFilter
{
	HashMap{StringHash, uint} gameObjectEnterCount;
}

fn void TriggerGameObjectFilter.init(&self, Allocator allocator)
{
	self.gameObjectEnterCount.init(allocator);
}

fn void TriggerGameObjectFilter.deinit(&self)
{
	self.gameObjectEnterCount.free();
	self.gameObjectEnterCount = {};
}

//----------------------------------------------------

// Returns the game object when its first actor enters.
fn GameObjectPtr? TriggerGameObjectFilter.enter(&self, PhysicsActorPtr actor)
{
	GameObjectPtr obj = actor.getAssociatedGameObject();

	if (!obj.isNull())
	{
		StringHash nameHash = obj.getNameHash();

		if (try count = self.gameObjectEnterCount.get_ref(nameHash))
		{
			++(*count);
		}
		else
		{
			self.gameObjectEnterCount.set(nameHash, 1);
			return obj;
		}
	}

	return NOT_FOUND~;
}

// Returns the game object when its last actor exits.
fn GameObjectPtr? TriggerGameObjectFilter.exit(&self, PhysicsActorPtr actor)
{
	GameObjectPtr obj = actor.getAssociatedGameObject();

	if (!obj.isNull())
	{
		StringHash nameHash = obj.getNameHash();

		uint* count = self.gameObjectEnterCount.get_ref(nameHash) ?? null;
		basis::@assert(count != null);

		--(*count);

		if (*count == 0)
		{
			self.gameObjectEnterCount.remove(nameHash);
			return obj;
		}
	}

	return NOT_FOUND~;
}
