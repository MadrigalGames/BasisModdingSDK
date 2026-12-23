// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::sound_manager;
import basis;
import byprod;
import byprod::bindings;

fn GroupBusPtr getMasterGroupBus()
{
	GroupBusPtr bus = { .cppPtr = byprod::bindings::api::byProdSoundManager_getMasterGroupBus() };
	return bus;
}

fn GroupBusPtr getGroupBus(String path)
{
	InteropString interopPath = basis::toInteropString(path);
	GroupBusPtr bus = { .cppPtr = byprod::bindings::api::byProdSoundManager_getGroupBus(&interopPath) };
	return bus;
}

fn EventDescriptionPtr getEventDesc(String path)
{
	InteropString interopPath = basis::toInteropString(path);
	EventDescriptionPtr eventDesc = { .cppPtr = byprod::bindings::api::byProdSoundManager_getEventDesc(&interopPath) };
	return eventDesc;
}

fn void playAndForget2D(EventDescriptionPtr eventDesc, bool autoPause)
{
	byprod::bindings::api::byProdSoundManager_playAndForget2D(eventDesc.cppPtr, autoPause);
}

fn void playAndForget3D(EventDescriptionPtr eventDesc, Vec3 position, bool autoPause)
{
	byprod::bindings::api::byProdSoundManager_playAndForget3D(eventDesc.cppPtr, &position, autoPause);
}

fn void playByPathAndForget2D(String path, bool autoPause)
{
	InteropString interopPath = basis::toInteropString(path);
	byprod::bindings::api::byProdSoundManager_playByPathAndForget2D(&interopPath, autoPause);
}

fn void playByPathAndForget3D(String path, Vec3 position, bool autoPause)
{
	InteropString interopPath = basis::toInteropString(path);
	byprod::bindings::api::byProdSoundManager_playByPathAndForget3D(&interopPath, &position, autoPause);
}

// The bulk audio operations below are protected by a lock on the C++ side, so they are
// safe to call from the server thread even though it is not the thread that loads the
// byProd projects. Nothing else in this file is safe to call off the main thread.
// This only works when the server runs in the same process as a client that has loaded
// byProd project data. A dedicated server with no byProd instance has nothing to query.

fn float getBulkAudioAssetDuration(String path)
{
	InteropString interopPath = basis::toInteropString(path);
	return byprod::bindings::api::byProdSoundManager_getBulkAudioAssetDuration(&interopPath);
}

fn float getBulkAudioAssetDurationByHash(uint pathHash)
{
	return byprod::bindings::api::byProdSoundManager_getBulkAudioAssetDurationByHash(pathHash);
}

fn uint getBulkAudioAssetID(String path)
{
	InteropString interopPath = basis::toInteropString(path);
	return byprod::bindings::api::byProdSoundManager_getBulkAudioAssetID(&interopPath);
}

struct BulkAudioAssetData
{
	float duration;
	uint assetID;
}

fn BulkAudioAssetData? getBulkAudioAssetData(String path)
{
	InteropString interopPath = basis::toInteropString(path);
	BulkAudioAssetData data = { .duration = -1.0f, .assetID = 0xFFFFFFFF };
	if (byprod::bindings::api::byProdSoundManager_getBulkAudioAssetData(&interopPath, &data.duration, &data.assetID) == 0) return NOT_FOUND~;
	return data;
}
