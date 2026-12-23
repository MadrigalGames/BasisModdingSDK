// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::save_game;
import basis;
import basis::app;
import basis::in_place_string;
import basis::json_helper;

// An owner of save state, a component or a global system, has fn State captureState(&self) and
// fn void? restoreState(&self, State state), where State is a struct the JSON conversion in
// json_helper supports. The strings and slices of a restored state only live during the call.

const String SECTION_GLOBAL = "__GlobalData";
const String SECTION_GAME_STATE = "__GameStateData";

const String GLOBAL_DATA_FORMAT_VERSION = "__FormatVersion";
const String GLOBAL_DATA_LEVEL_PATH = "__LevelPath";
const String GLOBAL_DATA_GAME_TYPE = "__GameType";

// AfterLevelLoad if the manager needs to be restored after the game objects have been created.
constset RestoreTiming : int
{
	BEFORE_LEVEL_LOAD = 0,
	AFTER_LEVEL_LOAD = 1,
}

// The save state type of an owner, ie. the return type of its captureState(). Types without
// one get void, since the alias is resolved for every type a component factory is instantiated with.
alias SaveStateOf <Owner> = $Typefrom($defined(Owner.captureState)
	??? $Typeof(&Owner.captureState)::returns
	: void::typeid);

alias GlobalSystemCaptureFn = fn void(GlobalSystemInterface* self, InteropBuffer* stateData);
alias GlobalSystemRestoreFn = fn void(GlobalSystemInterface* self, InteropString* stateData);

struct GlobalSystemInterface
{
	IntPtr object;
	GlobalSystemCaptureFn captureFn;
	GlobalSystemRestoreFn restoreFn;
	bool onClient;
	RestoreTiming restoreTiming;
	bool captureOnClient;
}

fn void GlobalSystemInterface.captureState(&self, InteropBuffer* stateData)
{
	self.captureFn(self, stateData);
}

fn void GlobalSystemInterface.restoreState(&self, InteropString* stateData)
{
	self.restoreFn(self, stateData);
}

//----------------------------------------------------

const sz KEY_CAPACITY @local = 64;

struct GlobalSystem
{
	GlobalSystemInterface iface;

	// Copied, since a literal dangles after a hot reload.
	InPlaceString{KEY_CAPACITY} key;
	bool registered;
}

macro void GlobalSystem.register(&self, AppContext* appContext, owner, String key, bool onClient, RestoreTiming restoreTiming)
{
	self.registerInternal(appContext, (IntPtr)owner, &captureWrapper{$Typeof(*owner)}, &restoreWrapper{$Typeof(*owner)},
		key, onClient, restoreTiming, false);
}

macro void GlobalSystem.registerCapturedOnClient(&self, AppContext* appContext, owner, String key, RestoreTiming restoreTiming)
{
	self.registerInternal(appContext, (IntPtr)owner, &captureWrapper{$Typeof(*owner)}, &restoreWrapper{$Typeof(*owner)},
		key, true, restoreTiming, true);
}

fn void GlobalSystem.registerInternal(
	&self,
	AppContext* appContext,
	IntPtr object,
	GlobalSystemCaptureFn captureFn,
	GlobalSystemRestoreFn restoreFn,
	String key,
	bool onClient,
	RestoreTiming restoreTiming,
	bool captureOnClient)
{
	basis::@assert(!self.registered);

	self.iface = {
		.object = object,
		.captureFn = captureFn,
		.restoreFn = restoreFn,
		.onClient = onClient,
		.restoreTiming = restoreTiming,
		.captureOnClient = captureOnClient,
	};

	if (catch err = self.key.set(key))
	{
		basis::fatalErrorWithMessage("Save game global system key too long.");
	}

	appContext.registerSaveGameGlobalSystem(self.key.str(), &self.iface);
	self.registered = true;
}

// Points the capture and restore wrappers at the new library's code.
macro void GlobalSystem.afterHotReload(&self, owner)
{
	if (self.registered)
	{
		self.iface.captureFn = &captureWrapper{$Typeof(*owner)};
		self.iface.restoreFn = &restoreWrapper{$Typeof(*owner)};
	}
}

fn void GlobalSystem.unregister(&self, AppContext* appContext)
{
	if (!self.registered) return;

	appContext.unregisterSaveGameGlobalSystem(self.key.str(), self.iface.onClient);
	self.registered = false;
}

fn void captureWrapper(GlobalSystemInterface* iface, InteropBuffer* stateData) <Owner>
{
	captureSaveState{Owner}((Owner*)iface.object, Owner::name, stateData);
}

fn void restoreWrapper(GlobalSystemInterface* iface, InteropString* stateData) <Owner>
{
	restoreSaveState{Owner}((Owner*)iface.object, Owner::name, basis::fromInteropString(stateData));
}

//----------------------------------------------------

// The state goes out as JSON text. Save data never stops the game, a failure is printed and
// the owner is skipped.
fn void captureSaveState(Owner* owner, String ownerName, InteropBuffer* stateData) <Owner>
{
	@pool()
	{
		DString out;
		out.tinit();

		if (catch err = json_helper::write{SaveStateOf{Owner}}(&out, owner.captureState()))
		{
			basis::printf("Could not write the save state of %s: %s\n", ownerName, err);
			stateData.len = 0;
		}
		else if (out.len() >= (sz)stateData.capacity)
		{
			basis::printf("The save state of %s does not fit, %d bytes.\n", ownerName, out.len());
			stateData.len = 0;
		}
		else
		{
			basis::copyToInteropBuffer(stateData, out.str_view());
		}
	};
}

fn void restoreSaveState(Owner* owner, String ownerName, String json) <Owner>
{
	@pool()
	{
		SaveStateOf{Owner}? state = json_helper::read{SaveStateOf{Owner}}(tmem, json);

		if (catch err = state)
		{
			basis::printf("Could not read the save state of %s: %s\n", ownerName, err);
		}

		if (try s = state)
		{
			if (catch err = owner.restoreState(s))
			{
				basis::printf("Could not restore the save state of %s: %s\n", ownerName, err);
			}
		}
	};
}
