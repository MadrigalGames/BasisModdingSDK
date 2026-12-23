// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::game_session;
import basis;
import basis::bindings;

constset GameSessionType : int
{
	SINGLE_PLAYER = 0,
	LAN_GAME = 1,
	INTERNET_GAME = 2,
	LEVEL_EDITOR = 3,
	ASSET_BROWSER = 4,
	UNKNOWN = -1,
}

constset TickLevel : uint
{
	NONE = 0,
	PARTIAL = 1,
	FULL = 2,
}

struct ClientProxy
{
	int hostID;
}

fn void ClientProxy.initFromHostID(&self, int hostID)
{
	self.hostID = hostID;
}

fn void ClientProxy.initFromInterop(&self, InteropClientProxy interop)
{
	self.hostID = interop.hostID;
}

//----------------------------------------------------

struct GameSessionPtr
{
	CppPtr cppPtr;
}

fn bool GameSessionPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn GameSessionType GameSessionPtr.getSessionType(&self)
{
	return (GameSessionType)api::gameSession_getSessionType(self.cppPtr);
}

fn bool GameSessionPtr.isToolSession(&self)
{
	GameSessionType t = self.getSessionType();
	return t == GameSessionType.LEVEL_EDITOR || t == GameSessionType.ASSET_BROWSER;
}

// Returns the number of clients connected to the server game session.
// Returns 0 when called on a client.
fn uint GameSessionPtr.getClientCount(&self)
{
	return api::gameSession_getClientCount(self.cppPtr);
}

// Gets a client proxy, given the client's index.
// Returns a null proxy when called on a client.
fn ClientProxy GameSessionPtr.getClient(&self, uint clientIndex)
{
	InteropClientProxy interop;
	api::gameSession_getClient(self.cppPtr, clientIndex, &interop);

	ClientProxy proxy;
	proxy.initFromInterop(interop);
	return proxy;
}

fn bool GameSessionPtr.isPaused(&self)
{
	return api::gameSession_isPaused(self.cppPtr) == 1;
}

// Commented out to avoid mixing bool-pause semantics with the richer TickLevel
// semantics. Use `requestSetTickLevel` instead with an explicit level.
// fn void GameSessionPtr.requestPause(&self, bool paused)
// {
// 	api::gameSession_requestPause(self.cppPtr, paused ? 1 : 0);
// }

fn TickLevel GameSessionPtr.getTickLevel(&self)
{
	return (TickLevel)api::gameSession_getTickLevel(self.cppPtr);
}

// Server-authoritative direct write. For client-initiated changes use `requestSetTickLevel`.
fn void GameSessionPtr.setTickLevel(&self, TickLevel level)
{
	api::gameSession_setTickLevel(self.cppPtr, (uint)level);
}

// When called on a client, requests the server to set the tick level.
// Has no effect when called on the server.
fn void GameSessionPtr.requestSetTickLevel(&self, TickLevel level)
{
	api::gameSession_requestSetTickLevel(self.cppPtr, (uint)level);
}

fn bool GameSessionPtr.hasStarted(&self)
{
	return api::gameSession_hasStarted(self.cppPtr) == 1;
}

fn bool GameSessionPtr.hasEnded(&self)
{
	return api::gameSession_hasEnded(self.cppPtr) == 1;
}

fn LevelDataPtr GameSessionPtr.getLevelData(&self)
{
	LevelDataPtr levelData = { .cppPtr = api::gameSession_getLevelData(self.cppPtr) };
	return levelData;
}

fn bool GameSessionPtr.isContinuousSession(&self)
{
	return api::gameSession_isContinuousSession(self.cppPtr) == 1;
}

// Game-specific type name. Empty for sessions the engine created on its own, such as the tools.
// In wasm the name lives in temp memory, so copy it if it needs to stay around.
fn String GameSessionPtr.getGameTypeName(&self)
{
	InteropString interopName;
	api::gameSession_getGameTypeName(self.cppPtr, &interopName);
	return basis::fromInteropString(&interopName);
}

// Is this session restored from a save file, ie. a loaded save?
fn bool GameSessionPtr.isRestoredFromSave(&self)
{
	return api::gameSession_isRestoredFromSave(self.cppPtr) == 1;
}
