// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

// ===============================

// class ByProdSoundManager

extern fn CppPtr byProdSoundManager_getMasterGroupBus_WASM() @wasm("env", "ByProdSoundManager_getMasterGroupBus_WASM");
extern fn CppPtr byProdSoundManager_getGroupBus_WASM(char* pathPtr, uint pathLength) @wasm("env", "ByProdSoundManager_getGroupBus_WASM");
extern fn CppPtr byProdSoundManager_getEventDesc_WASM(char* pathPtr, uint pathLength) @wasm("env", "ByProdSoundManager_getEventDesc_WASM");
extern fn void byProdSoundManager_playAndForget2D_WASM(CppPtr eventDescCppPtr, bool autoPause) @wasm("env", "ByProdSoundManager_playAndForget2D_WASM");
extern fn void byProdSoundManager_playAndForget3D_WASM(CppPtr eventDescCppPtr, float positionX, float positionY, float positionZ, bool autoPause) @wasm("env", "ByProdSoundManager_playAndForget3D_WASM");
extern fn void byProdSoundManager_playByPathAndForget2D_WASM(char* eventPathPtr, uint eventPathLength, bool autoPause) @wasm("env", "ByProdSoundManager_playByPathAndForget2D_WASM");
extern fn void byProdSoundManager_playByPathAndForget3D_WASM(char* eventPathPtr, uint eventPathLength, float positionX, float positionY, float positionZ, bool autoPause) @wasm("env", "ByProdSoundManager_playByPathAndForget3D_WASM");
extern fn float byProdSoundManager_getBulkAudioAssetDuration_WASM(char* pathPtr, uint pathLength) @wasm("env", "ByProdSoundManager_getBulkAudioAssetDuration_WASM");
extern fn float byProdSoundManager_getBulkAudioAssetDurationByHash_WASM(uint pathHash) @wasm("env", "ByProdSoundManager_getBulkAudioAssetDurationByHash_WASM");
extern fn uint byProdSoundManager_getBulkAudioAssetID_WASM(char* pathPtr, uint pathLength) @wasm("env", "ByProdSoundManager_getBulkAudioAssetID_WASM");
extern fn int byProdSoundManager_getBulkAudioAssetData_WASM(char* pathPtr, uint pathLength, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ByProdSoundManager_getBulkAudioAssetData_WASM");

// ===============================

// class GroupBus

extern fn float groupBus_getVolume_WASM(CppPtr cppPtr) @wasm("env", "GroupBus_getVolume_WASM");
extern fn void groupBus_setVolume_WASM(CppPtr cppPtr, float volume) @wasm("env", "GroupBus_setVolume_WASM");

// ===============================

// class EventDescription

extern fn CppPtr eventDescription_createInstance_WASM(CppPtr cppPtr, bool autoPause) @wasm("env", "EventDescription_createInstance_WASM");
extern fn CppPtr eventDescription_createInstanceWithAutoPauseTickLevel_WASM(CppPtr cppPtr, uint autoPauseTickLevel) @wasm("env", "EventDescription_createInstanceWithAutoPauseTickLevel_WASM");
extern fn uint eventDescription_getParameterIndex_WASM(CppPtr cppPtr, char* namePtr, uint nameLength) @wasm("env", "EventDescription_getParameterIndex_WASM");
extern fn float eventDescription_getLength_WASM(CppPtr cppPtr) @wasm("env", "EventDescription_getLength_WASM");

// ===============================

// class EventInstance

extern fn void eventInstance_release_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_release_WASM");
extern fn void eventInstance_releaseWhenFinished_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_releaseWhenFinished_WASM");
extern fn void eventInstance_releaseAfterFadeOut_WASM(CppPtr cppPtr, float fadeOutDuration) @wasm("env", "EventInstance_releaseAfterFadeOut_WASM");
extern fn uint eventInstance_getState_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_getState_WASM");
extern fn void eventInstance_start_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_start_WASM");
extern fn void eventInstance_pause_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_pause_WASM");
extern fn void eventInstance_unpause_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_unpause_WASM");
extern fn void eventInstance_stop_WASM(CppPtr cppPtr) @wasm("env", "EventInstance_stop_WASM");
extern fn void eventInstance_setParameterByName_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, float value) @wasm("env", "EventInstance_setParameterByName_WASM");
extern fn void eventInstance_setParameterByIndex_WASM(CppPtr cppPtr, uint index, float value) @wasm("env", "EventInstance_setParameterByIndex_WASM");
extern fn void eventInstance_setWaveAssetRefParameterByName_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, uint waveAssetID) @wasm("env", "EventInstance_setWaveAssetRefParameterByName_WASM");
extern fn void eventInstance_setWaveAssetRefParameterByIndex_WASM(CppPtr cppPtr, uint index, uint waveAssetID) @wasm("env", "EventInstance_setWaveAssetRefParameterByIndex_WASM");
extern fn void eventInstance_set3DParameters_WASM(CppPtr cppPtr, float posX, float posY, float posZ, float linVelX, float linVelY, float linVelZ) @wasm("env", "EventInstance_set3DParameters_WASM");
extern fn void eventInstance_sendSignal_WASM(CppPtr cppPtr, char* signalPtr, uint signalLength) @wasm("env", "EventInstance_sendSignal_WASM");
extern fn void eventInstance_fadeIn_WASM(CppPtr cppPtr, float fadeInDuration) @wasm("env", "EventInstance_fadeIn_WASM");

// ===============================
