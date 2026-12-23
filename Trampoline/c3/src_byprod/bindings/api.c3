// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::bindings::api;
import basis;
import byprod::bindings @public;
import basis::binary_stream;

// Public wrappers over the generated function pointers, which are @private.

//----------------------------------------------------

// class ByProdSoundManager

fn CppPtr byProdSoundManager_getMasterGroupBus()
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getMasterGroupBus_WASM();
	$else
		return (CppPtr)byprod::bindings::funcPtr_ByProdSoundManager_getMasterGroupBus();
	$endif
}

fn CppPtr byProdSoundManager_getGroupBus(InteropString* path)
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getGroupBus_WASM(path.ptr, path.len);
	$else
		return (CppPtr)byprod::bindings::funcPtr_ByProdSoundManager_getGroupBus(path);
	$endif
}

fn CppPtr byProdSoundManager_getEventDesc(InteropString* path)
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getEventDesc_WASM(path.ptr, path.len);
	$else
		return (CppPtr)byprod::bindings::funcPtr_ByProdSoundManager_getEventDesc(path);
	$endif
}

fn void byProdSoundManager_playAndForget2D(CppPtr eventDescCppPtr, bool autoPause)
{
	$if env::WASM:
		byprod::bindings::byProdSoundManager_playAndForget2D_WASM(eventDescCppPtr, autoPause);
	$else
		byprod::bindings::funcPtr_ByProdSoundManager_playAndForget2D((uptr)eventDescCppPtr, (autoPause ? 1 : 0));
	$endif
}

fn void byProdSoundManager_playAndForget3D(CppPtr eventDescCppPtr, InteropVec3* position, bool autoPause)
{
	$if env::WASM:
		byprod::bindings::byProdSoundManager_playAndForget3D_WASM(eventDescCppPtr, position.x, position.y, position.z, autoPause);
	$else
		byprod::bindings::funcPtr_ByProdSoundManager_playAndForget3D((uptr)eventDescCppPtr, position, (autoPause ? 1 : 0));
	$endif
}

fn void byProdSoundManager_playByPathAndForget2D(InteropString* eventPath, bool autoPause)
{
	$if env::WASM:
		byprod::bindings::byProdSoundManager_playByPathAndForget2D_WASM(eventPath.ptr, eventPath.len, autoPause);
	$else
		byprod::bindings::funcPtr_ByProdSoundManager_playByPathAndForget2D(eventPath, (autoPause ? 1 : 0));
	$endif
}

fn void byProdSoundManager_playByPathAndForget3D(InteropString* eventPath, InteropVec3* position, bool autoPause)
{
	$if env::WASM:
		byprod::bindings::byProdSoundManager_playByPathAndForget3D_WASM(eventPath.ptr, eventPath.len, position.x, position.y, position.z, autoPause);
	$else
		byprod::bindings::funcPtr_ByProdSoundManager_playByPathAndForget3D(eventPath, position, (autoPause ? 1 : 0));
	$endif
}

fn float byProdSoundManager_getBulkAudioAssetDuration(InteropString* path)
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getBulkAudioAssetDuration_WASM(path.ptr, path.len);
	$else
		return byprod::bindings::funcPtr_ByProdSoundManager_getBulkAudioAssetDuration(path);
	$endif
}

fn float byProdSoundManager_getBulkAudioAssetDurationByHash(uint pathHash)
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getBulkAudioAssetDurationByHash_WASM(pathHash);
	$else
		return byprod::bindings::funcPtr_ByProdSoundManager_getBulkAudioAssetDurationByHash(pathHash);
	$endif
}

fn uint byProdSoundManager_getBulkAudioAssetID(InteropString* path)
{
	$if env::WASM:
		return byprod::bindings::byProdSoundManager_getBulkAudioAssetID_WASM(path.ptr, path.len);
	$else
		return byprod::bindings::funcPtr_ByProdSoundManager_getBulkAudioAssetID(path);
	$endif
}

fn int byProdSoundManager_getBulkAudioAssetData(InteropString* path, float* outDuration, uint* outAssetID)
{
	$if env::WASM:
		char[8] valueBuffer;
		if (byprod::bindings::byProdSoundManager_getBulkAudioAssetData_WASM(path.ptr, path.len, &valueBuffer[0], valueBuffer.len) == 0) return 0;

		BinaryReadStream stream = binary_stream::initReadStream(valueBuffer[..], true);
		*outDuration = stream.getFloat();
		*outAssetID = stream.getInt(uint);
		return 1;
	$else
		return byprod::bindings::funcPtr_ByProdSoundManager_getBulkAudioAssetData(path, outDuration, outAssetID);
	$endif
}

// ===============================

// class GroupBus

fn float groupBus_getVolume(CppPtr cppPtr)
{
	$if env::WASM:
		return byprod::bindings::groupBus_getVolume_WASM(cppPtr);
	$else
		return byprod::bindings::funcPtr_GroupBus_getVolume((uptr)cppPtr);
	$endif
}

fn void groupBus_setVolume(CppPtr cppPtr, float volume)
{
	$if env::WASM:
		byprod::bindings::groupBus_setVolume_WASM(cppPtr, volume);
	$else
		byprod::bindings::funcPtr_GroupBus_setVolume((uptr)cppPtr, volume);
	$endif
}

// ===============================

// class EventDescription

fn CppPtr eventDescription_createInstance(CppPtr cppPtr, int autoPause)
{
	$if env::WASM:
		return byprod::bindings::eventDescription_createInstance_WASM(cppPtr, (autoPause == 1));
	$else
		return (CppPtr)byprod::bindings::funcPtr_EventDescription_createInstance((uptr)cppPtr, autoPause);
	$endif
}

fn CppPtr eventDescription_createInstanceWithAutoPauseTickLevel(CppPtr cppPtr, uint autoPauseTickLevel)
{
	$if env::WASM:
		return byprod::bindings::eventDescription_createInstanceWithAutoPauseTickLevel_WASM(cppPtr, autoPauseTickLevel);
	$else
		return (CppPtr)byprod::bindings::funcPtr_EventDescription_createInstanceWithAutoPauseTickLevel((uptr)cppPtr, autoPauseTickLevel);
	$endif
}

fn uint eventDescription_getParameterIndex(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		return byprod::bindings::eventDescription_getParameterIndex_WASM(cppPtr, name.ptr, name.len);
	$else
		return byprod::bindings::funcPtr_EventDescription_getParameterIndex((uptr)cppPtr, name);
	$endif
}

fn float eventDescription_getLength(CppPtr cppPtr)
{
	$if env::WASM:
		return byprod::bindings::eventDescription_getLength_WASM(cppPtr);
	$else
		return byprod::bindings::funcPtr_EventDescription_getLength((uptr)cppPtr);
	$endif
}

// ===============================

// class EventInstance

fn void eventInstance_release(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_release_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_release((uptr)cppPtr);
	$endif
}

fn void eventInstance_releaseWhenFinished(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_releaseWhenFinished_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_releaseWhenFinished((uptr)cppPtr);
	$endif
}

fn void eventInstance_releaseAfterFadeOut(CppPtr cppPtr, float fadeOutDuration)
{
	$if env::WASM:
		byprod::bindings::eventInstance_releaseAfterFadeOut_WASM(cppPtr, fadeOutDuration);
	$else
		byprod::bindings::funcPtr_EventInstance_releaseAfterFadeOut((uptr)cppPtr, fadeOutDuration);
	$endif
}

fn uint eventInstance_getState(CppPtr cppPtr)
{
	$if env::WASM:
		return byprod::bindings::eventInstance_getState_WASM(cppPtr);
	$else
		return byprod::bindings::funcPtr_EventInstance_getState((uptr)cppPtr);
	$endif
}

fn void eventInstance_start(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_start_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_start((uptr)cppPtr);
	$endif
}

fn void eventInstance_pause(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_pause_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_pause((uptr)cppPtr);
	$endif
}

fn void eventInstance_unpause(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_unpause_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_unpause((uptr)cppPtr);
	$endif
}

fn void eventInstance_stop(CppPtr cppPtr)
{
	$if env::WASM:
		byprod::bindings::eventInstance_stop_WASM(cppPtr);
	$else
		byprod::bindings::funcPtr_EventInstance_stop((uptr)cppPtr);
	$endif
}

fn void eventInstance_setParameterByName(CppPtr cppPtr, InteropString* name, float value)
{
	$if env::WASM:
		byprod::bindings::eventInstance_setParameterByName_WASM(cppPtr, name.ptr, name.len, value);
	$else
		byprod::bindings::funcPtr_EventInstance_setParameterByName((uptr)cppPtr, name, value);
	$endif
}

fn void eventInstance_setParameterByIndex(CppPtr cppPtr, uint index, float value)
{
	$if env::WASM:
		byprod::bindings::eventInstance_setParameterByIndex_WASM(cppPtr, index, value);
	$else
		byprod::bindings::funcPtr_EventInstance_setParameterByIndex((uptr)cppPtr, index, value);
	$endif
}

fn void eventInstance_setWaveAssetRefParameterByName(CppPtr cppPtr, InteropString* name, uint waveAssetID)
{
	$if env::WASM:
		byprod::bindings::eventInstance_setWaveAssetRefParameterByName_WASM(cppPtr, name.ptr, name.len, waveAssetID);
	$else
		byprod::bindings::funcPtr_EventInstance_setWaveAssetRefParameterByName((uptr)cppPtr, name, waveAssetID);
	$endif
}

fn void eventInstance_setWaveAssetRefParameterByIndex(CppPtr cppPtr, uint index, uint waveAssetID)
{
	$if env::WASM:
		byprod::bindings::eventInstance_setWaveAssetRefParameterByIndex_WASM(cppPtr, index, waveAssetID);
	$else
		byprod::bindings::funcPtr_EventInstance_setWaveAssetRefParameterByIndex((uptr)cppPtr, index, waveAssetID);
	$endif
}

fn void eventInstance_set3DParameters(CppPtr cppPtr, InteropVec3* position, InteropVec3* linVel)
{
	$if env::WASM:
		byprod::bindings::eventInstance_set3DParameters_WASM(cppPtr, position.x, position.y, position.z, linVel.x, linVel.y, linVel.z);
	$else
		byprod::bindings::funcPtr_EventInstance_set3DParameters((uptr)cppPtr, position, linVel);
	$endif
}

fn void eventInstance_sendSignal(CppPtr cppPtr, InteropString* signal)
{
	$if env::WASM:
		byprod::bindings::eventInstance_sendSignal_WASM(cppPtr, signal.ptr, signal.len);
	$else
		byprod::bindings::funcPtr_EventInstance_sendSignal((uptr)cppPtr, signal);
	$endif
}

fn void eventInstance_fadeIn(CppPtr cppPtr, float fadeInDuration)
{
	$if env::WASM:
		byprod::bindings::eventInstance_fadeIn_WASM(cppPtr, fadeInDuration);
	$else
		byprod::bindings::funcPtr_EventInstance_fadeIn((uptr)cppPtr, fadeInDuration);
	$endif
}

fn float eventInstance_getVolumeMultiplier(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("eventInstance_getVolumeMultiplier is not implemented for wasm.");
		return 0;
	$else
		return byprod::bindings::funcPtr_EventInstance_getVolumeMultiplier((uptr)cppPtr);
	$endif
}

fn void eventInstance_setVolumeMultiplier(CppPtr cppPtr, float volume)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("eventInstance_setVolumeMultiplier is not implemented for wasm.");
	$else
		byprod::bindings::funcPtr_EventInstance_setVolumeMultiplier((uptr)cppPtr, volume);
	$endif
}

// ===============================
