// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::app;
import basis;
import basis::app_interface;
import basis::bindings;
import basis::common;
import basis::save_game;
import basis::state_machine;

constset FlowStateFlags : int
{
	NONE = 0,
	BAIL_OUT = 1 << 0,
}

constset AppMode : int
{
	GAME = 0,
	LEVEL_EDITOR = 1,
	ASSET_BROWSER = 2,
}

const sz MAX_LAYER_COUNT @local = 32;
const sz MAX_SESSION_OBJECT_COUNT @local = 32;

// Creates an app of type AppType. It must have the members `AppInterface iface` and
// `AppContext context`, and may have init() and deinit() methods.
fn AppType* create(Allocator allocator) <AppType>
{
	AppType* app = alloc::new(allocator, AppType);

	app.iface.object = (IntPtr)app;
	app_interface::setupVTable{AppType}(&app.iface, alloc::new(allocator, app_interface::VirtualTable));

	CppPtr cppPtr = api::app_createApp(basis::getLibCppPtr(), (IntPtr)&app.iface);
	app.context.init(allocator, cppPtr);

	$if $defined(AppType.init):
		app.init();
	$endif

	return app;
}

fn void destroy(AppType* app) <AppType>
{
	Allocator allocator = app.context.allocator;

	$if $defined(AppType.deinit):
		app.deinit();
	$endif

	app.context.deinit();

	alloc::free(allocator, app.iface.vTable);
	alloc::free(allocator, app);
}

//----------------------------------------------------

struct AppContext
{
	Allocator allocator;
	CppPtr cppPtr;

	// The game flow SMs are lazily created in getClientGameFlowStateMachine()
	// and getServerGameFlowStateMachine() but can be accessed directly after
	// being created.
	StateMachine clientGameFlowStateMachine;
	StateMachine serverGameFlowStateMachine;

	CompletionCallback createGameCallback;
	CompletionCallback leaveGameCallback;
	CompletionCallback saveGameCallback;

	AppMode cachedAppMode;
	bool appModeCached;
}

fn void AppContext.init(&self, Allocator allocator, CppPtr cppPtr)
{
	*self = { .allocator = allocator, .cppPtr = cppPtr };
}

fn void AppContext.deinit(&self)
{
	if (!self.clientGameFlowStateMachine.isNull())
	{
		self.clientGameFlowStateMachine.deinit();
		self.clientGameFlowStateMachine = {};
	}

	if (!self.serverGameFlowStateMachine.isNull())
	{
		self.serverGameFlowStateMachine.deinit();
		self.serverGameFlowStateMachine = {};
	}
}

fn AppMode AppContext.getAppMode(&self)
{
	if (!self.appModeCached)
	{
		self.cachedAppMode = (AppMode)api::app_getAppMode(self.cppPtr);
		self.appModeCached = true;
	}

	return self.cachedAppMode;
}

fn ClientPtr AppContext.getClient(&self)
{
	return { .cppPtr = api::app_getClient(self.cppPtr), .allocator = self.allocator };
}

fn ServerPtr AppContext.getServer(&self)
{
	return { .cppPtr = api::app_getServer(self.cppPtr), .allocator = self.allocator };
}

fn void AppContext.registerMessage(&self, int message, int category)
{
	api::app_registerMessage(self.cppPtr, message, category);
}

// Input:

fn void AppContext.addInput(&self, ushort inputID, InputType inputType)
{
	api::app_addInput(self.cppPtr, inputID, (int)inputType);
}

fn uint AppContext.getInputBufferSize(&self)
{
	return api::app_getInputBufferSize(self.cppPtr);
}

fn void AppContext.clearInputMappings(&self)
{
	api::app_clearInputMappings(self.cppPtr);
}

fn void AppContext.mapInput(&self, ushort inputID, InputSource source, char contextID, float valueMultiplier)
{
	self.mapInputWithFlags(inputID, source, contextID, valueMultiplier, InputMappingFlags.NONE);
}

fn void AppContext.mapInputWithFlags(&self, ushort inputID, InputSource source, char contextID, float valueMultiplier, int flags)
{
	api::app_mapInput(self.cppPtr, inputID, (int)source, contextID, valueMultiplier, flags);
}

fn void AppContext.mapKeyboardInput(&self, ushort inputID, KeyCode keyCode, char contextID)
{
	self.mapKeyboardInputWithFlags(inputID, keyCode, contextID, InputMappingFlags.NONE);
}

fn void AppContext.mapKeyboardInputWithFlags(&self, ushort inputID, KeyCode keyCode, char contextID, int flags)
{
	api::app_mapKeyboardInput(self.cppPtr, inputID, (int)keyCode, contextID, flags);
}

fn void AppContext.mapMouseButtonInput(&self, ushort inputID, MouseButtonID mouseButton, char contextID)
{
	self.mapMouseButtonInputWithFlags(inputID, mouseButton, contextID, InputMappingFlags.NONE);
}

fn void AppContext.mapMouseButtonInputWithFlags(&self, ushort inputID, MouseButtonID mouseButton, char contextID, int flags)
{
	api::app_mapMouseButtonInput(self.cppPtr, inputID, (int)mouseButton, contextID, flags);
}

fn void AppContext.mapGamepadButtonInput(&self, ushort inputID, GamepadButton gamepadButton, char contextID)
{
	self.mapGamepadButtonInputWithFlags(inputID, gamepadButton, contextID, InputMappingFlags.NONE);
}

fn void AppContext.mapGamepadButtonInputWithFlags(&self, ushort inputID, GamepadButton gamepadButton, char contextID, int flags)
{
	api::app_mapGamepadButtonInput(self.cppPtr, inputID, (int)gamepadButton, contextID, flags);
}

// Game flow:

// The game flow state machines are created the first time getClientGameFlowStateMachine() or
// getServerGameFlowStateMachine() is called. After that, the same SM is returned for subsequent calls.

fn StateMachine* AppContext.getClientGameFlowStateMachine(&self)
{
	if (self.clientGameFlowStateMachine.isNull())
	{
		self.clientGameFlowStateMachine.init(self.allocator, api::app_getClientGameFlowStateMachine(self.cppPtr));
	}

	return &self.clientGameFlowStateMachine;
}

fn StateMachine* AppContext.getServerGameFlowStateMachine(&self)
{
	if (self.serverGameFlowStateMachine.isNull())
	{
		self.serverGameFlowStateMachine.init(self.allocator, api::app_getServerGameFlowStateMachine(self.cppPtr));
	}

	return &self.serverGameFlowStateMachine;
}

// Game session creation:

// Creates a local server, connects to the game, joins it as the creator
// and starts loading into the given level, with the given layers and
// session objects. Must be called on the client.
fn void AppContext.createAndLoadSPGame(
	&self,
	String gameName,
	String gameTypeName,
	String levelPath,
	String[] layers,
	GameObjectCreationParametersPtr[] sessionObjects,
	bool continuous,
	CompletionCallback callback)
{
	basis::@assert(layers.len <= MAX_LAYER_COUNT);
	basis::@assert(sessionObjects.len <= MAX_SESSION_OBJECT_COUNT);

	InteropString gameNameInteropString = basis::toInteropString(gameName);
	InteropString gameTypeNameInteropString = basis::toInteropString(gameTypeName);
	InteropString levelPathInteropString = basis::toInteropString(levelPath);

	InteropString[MAX_LAYER_COUNT] layerInteropStrings;
	CppPtr[MAX_SESSION_OBJECT_COUNT] sessionObjectCppPtrs;

	foreach (i, layer : layers)
	{
		layerInteropStrings[i] = basis::toInteropString(layer);
	}

	foreach (i, obj : sessionObjects)
	{
		sessionObjectCppPtrs[i] = obj.cppPtr;
	}

	self.createGameCallback = callback;

	api::app_createAndLoadSPGame(
		self.cppPtr,
		&gameNameInteropString,
		&gameTypeNameInteropString,
		&levelPathInteropString,
		&layerInteropStrings[0],
		(uint)layers.len,
		&sessionObjectCppPtrs[0],
		(uint)sessionObjects.len,
		continuous ? 1 : 0,
		&onSPGameCreated,
		(IntPtr64)(IntPtr)self);
}

// Creates a local server, connects to the game and joins it as the creator.
// Must be called on the client.
fn void AppContext.createSPGame(
	&self,
	String gameName,
	String gameTypeName,
	bool continuous,
	CompletionCallback callback)
{
	InteropString gameNameInteropString = basis::toInteropString(gameName);
	InteropString gameTypeNameInteropString = basis::toInteropString(gameTypeName);

	self.createGameCallback = callback;

	api::app_createSPGame(
		self.cppPtr,
		&gameNameInteropString,
		&gameTypeNameInteropString,
		continuous ? 1 : 0,
		&onSPGameCreated,
		(IntPtr64)(IntPtr)self);
}

// Starts loading into the given level, with the given layers and
// session objects. Before calling this, a game must already have
// been created and joined, eg. with a call to createSPGame().
// Must be called on the client.
fn void AppContext.loadSPGame(
	&self,
	String levelPath,
	String[] layers,
	GameObjectCreationParametersPtr[] sessionObjects)
{
	basis::@assert(layers.len <= MAX_LAYER_COUNT);
	basis::@assert(sessionObjects.len <= MAX_SESSION_OBJECT_COUNT);

	InteropString levelPathInteropString = basis::toInteropString(levelPath);

	InteropString[MAX_LAYER_COUNT] layerInteropStrings;
	CppPtr[MAX_SESSION_OBJECT_COUNT] sessionObjectCppPtrs;

	foreach (i, layer : layers)
	{
		layerInteropStrings[i] = basis::toInteropString(layer);
	}

	foreach (i, obj : sessionObjects)
	{
		sessionObjectCppPtrs[i] = obj.cppPtr;
	}

	api::app_loadSPGame(
		self.cppPtr,
		&levelPathInteropString,
		&layerInteropStrings[0],
		(uint)layers.len,
		&sessionObjectCppPtrs[0],
		(uint)sessionObjects.len);
}

// Starts loading the given save game file, with the given layers and
// session objects. The level comes from the file. Before calling this,
// a game must already have been created and joined, eg. with a call to
// createSPGame(). Must be called on the client.
fn void AppContext.loadSPSaveGame(
	&self,
	String saveGameFilePath,
	String[] layers,
	GameObjectCreationParametersPtr[] sessionObjects)
{
	basis::@assert(layers.len <= MAX_LAYER_COUNT);
	basis::@assert(sessionObjects.len <= MAX_SESSION_OBJECT_COUNT);

	InteropString saveGameFilePathInteropString = basis::toInteropString(saveGameFilePath);

	InteropString[MAX_LAYER_COUNT] layerInteropStrings;
	CppPtr[MAX_SESSION_OBJECT_COUNT] sessionObjectCppPtrs;

	foreach (i, layer : layers)
	{
		layerInteropStrings[i] = basis::toInteropString(layer);
	}

	foreach (i, obj : sessionObjects)
	{
		sessionObjectCppPtrs[i] = obj.cppPtr;
	}

	api::app_loadSPSaveGame(
		self.cppPtr,
		&saveGameFilePathInteropString,
		&layerInteropStrings[0],
		(uint)layers.len,
		&sessionObjectCppPtrs[0],
		(uint)sessionObjects.len);
}

// Registers a global system, eg. a manager, with the save game system of one host.
// Use save_game::GlobalSystem rather than calling this directly.
fn void AppContext.registerSaveGameGlobalSystem(&self, String key, GlobalSystemInterface* system)
{
	InteropString keyInteropString = basis::toInteropString(key);

	api::app_registerSaveGameGlobalSystem(
		self.cppPtr,
		system.onClient ? 1 : 0,
		&keyInteropString,
		(IntPtr64)(IntPtr)system,
		system.restoreTiming == RestoreTiming.AFTER_LEVEL_LOAD ? 1 : 0,
		system.captureOnClient ? 1 : 0);
}

fn void AppContext.unregisterSaveGameGlobalSystem(&self, String key, bool onClient)
{
	InteropString keyInteropString = basis::toInteropString(key);
	api::app_unregisterSaveGameGlobalSystem(self.cppPtr, onClient ? 1 : 0, &keyInteropString);
}

// Captures one registered global system of one host as JSON text, outside a save game, eg. for
// the campaign's saves between levels. NOT_FOUND when no system has the key. The caller owns the text.
fn String? AppContext.captureSaveGameGlobalSystem(&self, String key, bool onClient, Allocator allocator)
{
	InteropString keyInteropString = basis::toInteropString(key);
	int onClientInt = onClient ? 1 : 0;

	char[] text = alloc::alloc_array(allocator, char, 16 * 1024);
	int length = api::app_captureSaveGameGlobalSystem(self.cppPtr, onClientInt, &keyInteropString, text.ptr, (uint)text.len);
	if (length < 0)
	{
		alloc::free(allocator, text.ptr);
		return NOT_FOUND~;
	}

	if (length > text.len)
	{
		alloc::free(allocator, text.ptr);
		text = alloc::alloc_array(allocator, char, (sz)length);
		api::app_captureSaveGameGlobalSystem(self.cppPtr, onClientInt, &keyInteropString, text.ptr, (uint)text.len);
	}
	else if (length < text.len)
	{
		text = alloc::realloc_array(allocator, text.ptr, char, (sz)length);
	}

	return (String)text;
}

// Restores one registered global system of one host from JSON text. False when no system has
// the key or the text is not a JSON object.
fn bool AppContext.restoreSaveGameGlobalSystem(&self, String key, bool onClient, String text)
{
	InteropString keyInteropString = basis::toInteropString(key);
	InteropString textInteropString = basis::toInteropString(text);
	return api::app_restoreSaveGameGlobalSystem(self.cppPtr, onClient ? 1 : 0, &keyInteropString, &textInteropString) == 1;
}

// Saves the current game to the given file. Returns false when the engine
// refuses, eg. outside a running game or while another save is in flight,
// in which case the callback never runs. Must be called on the client.
fn bool AppContext.saveCurrentGame(&self, String saveGameFilePath, CompletionCallback callback)
{
	InteropString saveGameFilePathInteropString = basis::toInteropString(saveGameFilePath);

	bool started = api::app_saveCurrentGame(
		self.cppPtr,
		&saveGameFilePathInteropString,
		&onGameSaved,
		(IntPtr64)(IntPtr)self) == 1;

	// A refused save must not touch the callback of one already in flight.
	if (started)
	{
		self.saveGameCallback = callback;
	}

	return started;
}

// Leaves the current game session, and optionally disconnects from
// the server completely. Must be called on the client.
fn void AppContext.leaveGame(&self, bool alsoDisconnectFromServer, CompletionCallback callback)
{
	self.leaveGameCallback = callback;

	api::app_leaveGame(
		self.cppPtr,
		alsoDisconnectFromServer ? 1 : 0,
		&onGameLeft,
		(IntPtr64)(IntPtr)self);
}

//----------------------------------------------------

fn void onSPGameCreated(IntPtr64 context, int resultCode) @local
{
	AppContext* self = (AppContext*)(IntPtr)context;

	if (self.createGameCallback.isBound())
	{
		self.createGameCallback.call((ResultCode)resultCode);
	}
}

fn void onGameLeft(IntPtr64 context, int resultCode) @local
{
	AppContext* self = (AppContext*)(IntPtr)context;

	if (self.leaveGameCallback.isBound())
	{
		self.leaveGameCallback.call((ResultCode)resultCode);
	}
}

fn void onGameSaved(IntPtr64 context, int resultCode) @local
{
	AppContext* self = (AppContext*)(IntPtr)context;

	if (self.saveGameCallback.isBound())
	{
		CompletionCallback cb = self.saveGameCallback;
		self.saveGameCallback = {};
		cb.call((ResultCode)resultCode);
	}
}

//----------------------------------------------------

// Functions not belonging to an app (context) pointer:

fn bool isLocalServerRunning()
{
	return api::app_isLocalServerRunning() == 1;
}

fn bool isServerThreadRunning()
{
	return api::app_isServerThreadRunning() == 1;
}

fn bool hasCommandLineParameter(String parameter)
{
	InteropString parameterInteropString = basis::toInteropString(parameter);
	return api::app_hasCommandLineParameter(&parameterInteropString) == 1;
}

// In wasm the value lives in temp memory, so copy it if it needs to stay around.
fn String getCommandLineParameter(String parameter)
{
	InteropString parameterInteropString = basis::toInteropString(parameter);
	InteropString valueInteropString;
	api::app_getCommandLineParameter(&parameterInteropString, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn ConfigOptionsPtr getConfigOptions()
{
	return { .cppPtr = api::app_getConfigOptions() };
}
