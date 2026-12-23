// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

extern fn void componentRegistrationCallback_WASM(
	CppPtr zigLibCppPtr_0,
	uint zigLibCppPtr_1,
	char* typeNamePtr,
	uint typeNameLength,
	uint typeNameHash,
	char* contextTypeNamePtr,
	uint contextTypeNameLength,
	uint updateSortingKey,
	IntPtr64 factoryInterfacePtr,
	uint flags) @wasm("env", "componentRegistrationCallback_WASM");

// ===============================

// class Core

extern fn int core_showAssertDialog_WASM(char* message, uint messageLength, char* caption, uint captionLength) @wasm("env", "Core_showAssertDialog_WASM");
// extern fn char* core_heapAlloc_WASM(ulong len, ulong alignment) @wasm("env", "Core_heapAlloc_WASM");
// extern fn void core_heapFree_WASM(char* buf) @wasm("env", "Core_heapFree_WASM");
extern fn void core_printOnHost_WASM(char* ptr, uint len) @wasm("env", "Core_printOnHost_WASM");
// extern fn void core_beginProfilingSample_WASM(char* name) @wasm("env", "Core_beginProfilingSample_WASM");
// extern fn void core_endProfilingSample_WASM() @wasm("env", "Core_endProfilingSample_WASM");
extern fn ulong core_getRandomSeed_WASM() @wasm("env", "Core_getRandomSeed_WASM");

// ===============================

// class App

extern fn CppPtr app_createApp_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, IntPtr64 zigAppInterfacePtr) @wasm("env", "App_createApp_WASM");
extern fn int app_getAppMode_WASM(CppPtr cppPtr) @wasm("env", "App_getAppMode_WASM");
extern fn CppPtr app_getClient_WASM(CppPtr cppPtr) @wasm("env", "App_getClient_WASM");
extern fn CppPtr app_getServer_WASM(CppPtr cppPtr) @wasm("env", "App_getServer_WASM");
extern fn void app_addInput_WASM(CppPtr cppPtr, ushort inputID, int inputType) @wasm("env", "App_addInput_WASM");
extern fn uint app_getInputBufferSize_WASM(CppPtr cppPtr) @wasm("env", "App_getInputBufferSize_WASM");
extern fn void app_clearInputMappings_WASM(CppPtr cppPtr) @wasm("env", "App_clearInputMappings_WASM");
extern fn void app_mapInput_WASM(CppPtr cppPtr, ushort inputID, int source, char contextID, float valueMultiplier, int flags) @wasm("env", "App_mapInput_WASM");
extern fn void app_mapKeyboardInput_WASM(CppPtr cppPtr, ushort inputID, int keyCode, char contextID, int flags) @wasm("env", "App_mapKeyboardInput_WASM");
extern fn void app_mapMouseButtonInput_WASM(CppPtr cppPtr, ushort inputID, int mouseButton, char contextID, int flags) @wasm("env", "App_mapMouseButtonInput_WASM");
extern fn void app_mapGamepadButtonInput_WASM(CppPtr cppPtr, ushort inputID, int gamepadButton, char contextID, int flags) @wasm("env", "App_mapGamepadButtonInput_WASM");
extern fn void app_registerMessage_WASM(CppPtr cppPtr, int message, int category) @wasm("env", "App_registerMessage_WASM");
extern fn CppPtr app_getClientGameFlowStateMachine_WASM(CppPtr cppPtr) @wasm("env", "App_getClientGameFlowStateMachine_WASM");
extern fn CppPtr app_getServerGameFlowStateMachine_WASM(CppPtr cppPtr) @wasm("env", "App_getServerGameFlowStateMachine_WASM");
// extern fn void app_createAndLoadSPGame_WASM(CppPtr cppPtr, InteropString* gameName, InteropString* gameTypeName, InteropString* levelPath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount, int continuous, FP_void_IntPtr64_i32 callback, ulong callbackContext) @wasm("env", "App_createAndLoadSPGame_WASM");
// extern fn void app_createSPGame_WASM(CppPtr cppPtr, InteropString* gameName, InteropString* gameTypeName, int continuous, FP_void_IntPtr64_i32 callback, ulong callbackContext) @wasm("env", "App_createSPGame_WASM");
// extern fn void app_loadSPGame_WASM(CppPtr cppPtr, InteropString* levelPath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount) @wasm("env", "App_loadSPGame_WASM");
// extern fn int app_saveCurrentGame_WASM(CppPtr cppPtr, InteropString* saveGameFilePath, FP_void_IntPtr64_i32 callback, ulong callbackContext) @wasm("env", "App_saveCurrentGame_WASM");
// extern fn void app_loadSPSaveGame_WASM(CppPtr cppPtr, InteropString* saveGameFilePath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount) @wasm("env", "App_loadSPSaveGame_WASM");
// extern fn void app_leaveGame_WASM(CppPtr cppPtr, int alsoDisconnectFromServer, FP_void_IntPtr64_i32 callback, ulong callbackContext) @wasm("env", "App_leaveGame_WASM");
// extern fn void app_spGameCallbackWrapper_WASM(int resultCode) @wasm("env", "App_spGameCallbackWrapper_WASM");
extern fn int app_isLocalServerRunning_WASM() @wasm("env", "App_isLocalServerRunning_WASM");
extern fn int app_isServerThreadRunning_WASM() @wasm("env", "App_isServerThreadRunning_WASM");
extern fn int app_hasCommandLineParameter_WASM(char* parameterPtr, uint parameterLength) @wasm("env", "App_hasCommandLineParameter_WASM");
extern fn uint app_getCommandLineParameter_WASM(char* parameterPtr, uint parameterLength, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "App_getCommandLineParameter_WASM");

// ===============================

// class ModController

extern fn CppPtr mod_createModController_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, IntPtr64 zigModControllerInterfacePtr) @wasm("env", "Mod_createModController_WASM");
extern fn int mod_getAppMode_WASM(CppPtr cppPtr) @wasm("env", "Mod_getAppMode_WASM");
extern fn CppPtr mod_getClient_WASM(CppPtr cppPtr) @wasm("env", "Mod_getClient_WASM");
extern fn CppPtr mod_getServer_WASM(CppPtr cppPtr) @wasm("env", "Mod_getServer_WASM");
extern fn void mod_registerMessage_WASM(CppPtr cppPtr, int message, int category) @wasm("env", "Mod_registerMessage_WASM");

// ===============================

// class Client

extern fn int client_getHostID_WASM(CppPtr cppPtr) @wasm("env", "Client_getHostID_WASM");
extern fn CppPtr client_getRenderer_WASM(CppPtr cppPtr) @wasm("env", "Client_getRenderer_WASM");
extern fn CppPtr client_getGameSession_WASM(CppPtr cppPtr) @wasm("env", "Client_getGameSession_WASM");
extern fn CppPtr client_getGameState_WASM(CppPtr cppPtr) @wasm("env", "Client_getGameState_WASM");
extern fn CppPtr client_getPhysicsEnginePtr_WASM(CppPtr cppPtr) @wasm("env", "Client_getPhysicsEnginePtr_WASM");
extern fn CppPtr client_getPrimaryPhysicsScene_WASM(CppPtr cppPtr) @wasm("env", "Client_getPrimaryPhysicsScene_WASM");
extern fn double client_getInterpolationFactor_WASM(CppPtr cppPtr) @wasm("env", "Client_getInterpolationFactor_WASM");
extern fn CppPtr client_createMessageNode_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, CppPtr cppPtr, char* messageNodeNamePtr, uint messageNodeNameLength, IntPtr64 zigNodePtr) @wasm("env", "Client_createMessageNode_WASM");
// extern fn CppPtr client_addRPCListener_WASM(CppPtr cppPtr, ulong onRPCReceivedPtr, ulong userData) @wasm("env", "Client_addRPCListener_WASM");
// extern fn void client_removeRPCListener_WASM(CppPtr cppPtr, CppPtr listenerPtr) @wasm("env", "Client_removeRPCListener_WASM");
extern fn void client_sendNetworkMessageToHostID_WASM(CppPtr cppPtr, char* data, uint dataLength, bool reliable, int hostID) @wasm("env", "Client_sendNetworkMessageToHostID_WASM");
extern fn void client_sendNetworkMessageToPeer_WASM(CppPtr cppPtr, char* data, uint dataLength, bool reliable, CppPtr peerCppPtr) @wasm("env", "Client_sendNetworkMessageToPeer_WASM");
extern fn int client_isConnected_WASM(CppPtr cppPtr) @wasm("env", "Client_isConnected_WASM");

// ===============================

// class Server

extern fn CppPtr server_getGameSession_WASM(CppPtr cppPtr) @wasm("env", "Server_getGameSession_WASM");
extern fn CppPtr server_getGameState_WASM(CppPtr cppPtr) @wasm("env", "Server_getGameState_WASM");
extern fn CppPtr server_getPhysicsEnginePtr_WASM(CppPtr cppPtr) @wasm("env", "Server_getPhysicsEnginePtr_WASM");
extern fn CppPtr server_getPrimaryPhysicsScene_WASM(CppPtr cppPtr) @wasm("env", "Server_getPrimaryPhysicsScene_WASM");
extern fn CppPtr server_createMessageNode_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, CppPtr cppPtr, char* messageNodeNamePtr, uint messageNodeNameLength, IntPtr64 zigNodePtr) @wasm("env", "Server_createMessageNode_WASM");
// extern fn CppPtr server_addRPCListener_WASM(CppPtr cppPtr, ulong onRPCReceivedPtr, ulong userData) @wasm("env", "Server_addRPCListener_WASM");
// extern fn void server_removeRPCListener_WASM(CppPtr cppPtr, CppPtr listenerPtr) @wasm("env", "Server_removeRPCListener_WASM");
extern fn void server_sendNetworkMessageToHostID_WASM(CppPtr cppPtr, char* data, uint dataLength, bool reliable, int hostID) @wasm("env", "Server_sendNetworkMessageToHostID_WASM");
extern fn void server_sendNetworkMessageToPeer_WASM(CppPtr cppPtr, char* data, uint dataLength, bool reliable, CppPtr peerCppPtr) @wasm("env", "Server_sendNetworkMessageToPeer_WASM");
extern fn void server_endGameSession_WASM(CppPtr cppPtr) @wasm("env", "Server_endGameSession_WASM");

// ===============================

// class CommandPrompt

extern fn void commandPrompt_parseCommand_WASM(char* commandPtr, uint commandLength) @wasm("env", "CommandPrompt_parseCommand_WASM");
extern fn void commandPrompt_registerIntValue_WASM(char* namespacePtr, uint namespaceLength, char* namePtr, uint nameLength, WasmFuncPtr setCallback, WasmFuncPtr getCallback, int onServer, char* helpTextPtr, uint helpTextLength) @wasm("env", "CommandPrompt_registerIntValue_WASM");
extern fn void commandPrompt_registerFloatValue_WASM(char* namespacePtr, uint namespaceLength, char* namePtr, uint nameLength, WasmFuncPtr setCallback, WasmFuncPtr getCallback, int onServer, char* helpTextPtr, uint helpTextLength) @wasm("env", "CommandPrompt_registerFloatValue_WASM");
extern fn void commandPrompt_registerBoolValue_WASM(char* namespacePtr, uint namespaceLength, char* namePtr, uint nameLength, WasmFuncPtr setCallback, WasmFuncPtr getCallback, int onServer, char* helpTextPtr, uint helpTextLength) @wasm("env", "CommandPrompt_registerBoolValue_WASM");
extern fn void commandPrompt_registerFunction_WASM(char* namespacePtr, uint namespaceLength, char* namePtr, uint nameLength, WasmFuncPtr callback, char* paramTypesBytes, uint paramCount, int onServer, char* helpTextPtr, uint helpTextLength) @wasm("env", "CommandPrompt_registerFunction_WASM");
extern fn void commandPrompt_unregister_WASM(char* namespacePtr, uint namespaceLength, char* namePtr, uint nameLength) @wasm("env", "CommandPrompt_unregister_WASM");
extern fn void commandPrompt_outputLine_WASM(char* linePtr, uint lineLength) @wasm("env", "CommandPrompt_outputLine_WASM");
extern fn void commandPrompt_outputErrorLine_WASM(char* linePtr, uint lineLength) @wasm("env", "CommandPrompt_outputErrorLine_WASM");
extern fn int commandPrompt_getIntParameter_WASM() @wasm("env", "CommandPrompt_getIntParameter_WASM");
extern fn float commandPrompt_getFloatParameter_WASM() @wasm("env", "CommandPrompt_getFloatParameter_WASM");
extern fn int commandPrompt_getBoolParameter_WASM() @wasm("env", "CommandPrompt_getBoolParameter_WASM");
extern fn uint commandPrompt_getStringParameter_WASM(char* bufferPtr, uint bufferLength) @wasm("env", "CommandPrompt_getStringParameter_WASM");

// ===============================

// class PlayerController

// extern fn ulong playerController_getClient_WASM(InteropTypedPtr thisPtr) @wasm("env", "PlayerController_getClient_WASM");
// extern fn ulong playerController_getServer_WASM(InteropTypedPtr thisPtr) @wasm("env", "PlayerController_getServer_WASM");
// extern fn float playerController_getInputRange_WASM(InteropTypedPtr thisPtr, ushort inputID) @wasm("env", "PlayerController_getInputRange_WASM");
// extern fn bool playerController_getInputState_WASM(InteropTypedPtr thisPtr, ushort inputID) @wasm("env", "PlayerController_getInputState_WASM");
// extern fn bool playerController_getInputAction_WASM(InteropTypedPtr thisPtr, ushort inputID) @wasm("env", "PlayerController_getInputAction_WASM");
// extern fn void playerController_subscribeToMessageCategory_WASM(InteropTypedPtr thisPtr, int cat) @wasm("env", "PlayerController_subscribeToMessageCategory_WASM");
// extern fn ulong playerController_allocMsgParams_WASM(InteropTypedPtr thisPtr) @wasm("env", "PlayerController_allocMsgParams_WASM");
// extern fn void playerController_sendMessage_WASM(InteropTypedPtr thisPtr, int message, ulong parameters) @wasm("env", "PlayerController_sendMessage_WASM");

// ===============================

// class DebugDraw

extern fn void debugDraw_drawLine2D_WASM(char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "DebugDraw_drawLine2D_WASM");
extern fn void debugDraw_drawLine3D_WASM(char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "DebugDraw_drawLine3D_WASM");
extern fn void debugDraw_drawAxisCross_WASM(float x, float y, float z, float scale) @wasm("env", "DebugDraw_drawAxisCross_WASM");
extern fn void debugDraw_drawSphere_WASM(float cx, float cy, float cz, float radius, char cr, char cg, char cb, char ca, int pointCount) @wasm("env", "DebugDraw_drawSphere_WASM");
extern fn void debugDraw_drawTriangle3D_WASM(char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "DebugDraw_drawTriangle3D_WASM");
extern fn void debugDraw_drawString_WASM(char* textBufferPtr, uint textBufferLength, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "DebugDraw_drawString_WASM");
extern fn void debugDraw_drawStringXY_WASM(char* textBufferPtr, uint textBufferLength, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "DebugDraw_drawStringXY_WASM");

// ===============================

// class GameObject

extern fn uint gameObject_getName_WASM(CppPtr cppPtr, char* bufferPtr, uint bufferLength) @wasm("env", "GameObject_getName_WASM");
extern fn uint gameObject_getType_WASM(CppPtr cppPtr, char* bufferPtr, uint bufferLength) @wasm("env", "GameObject_getType_WASM");
extern fn IntPtr64 gameObject_getComponentPtrByShortName_WASM(CppPtr cppPtr, char* shortNameBufferPtr, uint shortNameBufferLength) @wasm("env", "GameObject_getComponentPtrByShortName_WASM");
extern fn IntPtr64 gameObject_getComponentPtrByTypeName_WASM(CppPtr cppPtr, char* typeNameBufferPtr, uint typeNameBufferLength) @wasm("env", "GameObject_getComponentPtrByTypeName_WASM");
extern fn void gameObject_addGameObjectMeshInstanceMapping_WASM(CppPtr cppPtr, CppPtr meshInstancePtr) @wasm("env", "GameObject_addGameObjectMeshInstanceMapping_WASM");
extern fn void gameObject_removeGameObjectMeshInstanceMapping_WASM(CppPtr cppPtr, CppPtr meshInstancePtr) @wasm("env", "GameObject_removeGameObjectMeshInstanceMapping_WASM");
extern fn uint gameObject_getNameHash_WASM(CppPtr cppPtr) @wasm("env", "GameObject_getNameHash_WASM");
extern fn int gameObject_getWorldTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameObject_getWorldTransform_WASM");
extern fn int gameObject_setWorldTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameObject_setWorldTransform_WASM");
// extern fn int gameObject_setWorldTransformWithVelocities_WASM(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation, InteropVec3* linVel, InteropVec3* angVel, bool teleport) @wasm("env", "GameObject_setWorldTransformWithVelocities_WASM");
extern fn int gameObject_getMeshComponentData_WASM(CppPtr cppPtr, char* componentShortNameBufferPtr, uint componentShortNameBufferLength, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameObject_getMeshComponentData_WASM");
extern fn int gameObject_getPhysicsActor_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameObject_getPhysicsActor_WASM");
extern fn void gameObject_setGameTag_WASM(CppPtr cppPtr, uint tag) @wasm("env", "GameObject_setGameTag_WASM");
extern fn uint gameObject_getGameTag_WASM(CppPtr cppPtr) @wasm("env", "GameObject_getGameTag_WASM");
extern fn CppPtr gameObject_getRenderSceneNode_WASM(CppPtr cppPtr) @wasm("env", "GameObject_getRenderSceneNode_WASM");

// ===============================

// class ComponentContext

extern fn uint componentContext_getName_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* bufferPtr, uint bufferLength) @wasm("env", "ComponentContext_getName_WASM");
extern fn bool componentContext_onClient_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_onClient_WASM");
extern fn bool componentContext_inEditor_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_inEditor_WASM");
extern fn CppPtr componentContext_getClient_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getClient_WASM");
extern fn CppPtr componentContext_getServer_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getServer_WASM");
extern fn CppPtr componentContext_getGameObject_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getGameObject_WASM");
extern fn void componentContext_subscribeToMessageCategory_WASM(CppPtr thisPtr_0, uint thisPtr_1, int cat) @wasm("env", "ComponentContext_subscribeToMessageCategory_WASM");
extern fn CppPtr componentContext_allocMsgParams_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_allocMsgParams_WASM");
extern fn void componentContext_sendMessage_WASM(CppPtr thisPtr_0, uint thisPtr_1, int message, CppPtr parameters) @wasm("env", "ComponentContext_sendMessage_WASM");
extern fn CppPtr componentContext_getPhysicsEnginePtr_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getPhysicsEnginePtr_WASM");
extern fn CppPtr componentContext_getPrimaryPhysicsScene_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getPrimaryPhysicsScene_WASM");
extern fn CppPtr componentContext_getRenderer_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getRenderer_WASM");
extern fn CppPtr componentContext_getGameSession_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getGameSession_WASM");
extern fn CppPtr componentContext_getGameState_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getGameState_WASM");
extern fn void componentContext_getPosition_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getPosition_WASM");
extern fn void componentContext_setPosition_WASM(CppPtr thisPtr_0, uint thisPtr_1, float x, float y, float z) @wasm("env", "ComponentContext_setPosition_WASM");
extern fn void componentContext_getOrientation_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getOrientation_WASM");
extern fn void componentContext_setOrientation_WASM(CppPtr thisPtr_0, uint thisPtr_1, float w, float x, float y, float z) @wasm("env", "ComponentContext_setOrientation_WASM");
extern fn void componentContext_getLinearVelocity_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getLinearVelocity_WASM");
extern fn void componentContext_getAngularVelocity_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getAngularVelocity_WASM");
extern fn void componentContext_setTransform_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_setTransform_WASM");
extern fn void componentContext_setTransformWithVelocities_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_setTransformWithVelocities_WASM");
extern fn void componentContext_getWorldMatrix_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getWorldMatrix_WASM");
extern fn CppPtr componentContext_getRenderSceneNode_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getRenderSceneNode_WASM");
extern fn bool componentContext_isClientLocalAvatar_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_isClientLocalAvatar_WASM");
extern fn int componentContext_getAvatarHostID_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getAvatarHostID_WASM");
extern fn float componentContext_getInputRange_WASM(CppPtr thisPtr_0, uint thisPtr_1, ushort inputID) @wasm("env", "ComponentContext_getInputRange_WASM");
extern fn bool componentContext_getInputState_WASM(CppPtr thisPtr_0, uint thisPtr_1, ushort inputID) @wasm("env", "ComponentContext_getInputState_WASM");
extern fn bool componentContext_getInputAction_WASM(CppPtr thisPtr_0, uint thisPtr_1, ushort inputID) @wasm("env", "ComponentContext_getInputAction_WASM");
extern fn CppPtr componentContext_getCharacterController_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getCharacterController_WASM");
extern fn int componentContext_getPhysicsActor_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "ComponentContext_getPhysicsActor_WASM");
extern fn void componentContext_flushExposedProperties_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_flushExposedProperties_WASM");
extern fn CppPtr componentContext_getParentGameObject_WASM(CppPtr thisPtr_0, uint thisPtr_1) @wasm("env", "ComponentContext_getParentGameObject_WASM");
extern fn ulong componentContext_registerPipe_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* pipeNameBufferPtr, uint pipeNameBufferLength, int direction, bool reliable) @wasm("env", "ComponentContext_registerPipe_WASM");
extern fn void componentContext_writeToPipe_WASM(CppPtr thisPtr_0, uint thisPtr_1, ulong pipe, char* data, uint dataLength) @wasm("env", "ComponentContext_writeToPipe_WASM");
extern fn void componentContext_callScriptOnTick_WASM(CppPtr thisPtr_0, uint thisPtr_1, float tickDeltaTime) @wasm("env", "ComponentContext_callScriptOnTick_WASM");
extern fn CppPtr componentContext_getScriptFunctionByDecl_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* declBufferPtr, uint declBufferLength) @wasm("env", "ComponentContext_getScriptFunctionByDecl_WASM");
extern fn CppPtr componentContext_getScriptFunctionByASFuncPtr_WASM(CppPtr thisPtr_0, uint thisPtr_1, CppPtr funcPtr) @wasm("env", "ComponentContext_getScriptFunctionByASFuncPtr_WASM");
extern fn void componentContext_setScriptGlobalHandle_WASM(CppPtr thisPtr_0, uint thisPtr_1, char* handleNameBufferPtr, uint handleNameBufferLength, CppPtr value) @wasm("env", "ComponentContext_setScriptGlobalHandle_WASM");

// ===============================

// class AngelScriptFunction

// extern fn void angelScriptFunction_prepareCall_WASM(ulong thisPtr) @wasm("env", "AngelScriptFunction_prepareCall_WASM");
// extern fn void angelScriptFunction_setBoolParam_WASM(ulong thisPtr, uint i, bool value) @wasm("env", "AngelScriptFunction_setBoolParam_WASM");
// extern fn void angelScriptFunction_setIntParam_WASM(ulong thisPtr, uint i, int value) @wasm("env", "AngelScriptFunction_setIntParam_WASM");
// extern fn void angelScriptFunction_setUintParam_WASM(ulong thisPtr, uint i, uint value) @wasm("env", "AngelScriptFunction_setUintParam_WASM");
// extern fn void angelScriptFunction_setFloatParam_WASM(ulong thisPtr, uint i, float value) @wasm("env", "AngelScriptFunction_setFloatParam_WASM");
// extern fn void angelScriptFunction_setStringParam_WASM(ulong thisPtr, uint i, InteropString* value) @wasm("env", "AngelScriptFunction_setStringParam_WASM");
// extern fn void angelScriptFunction_setGameObjectRefParam_WASM(ulong thisPtr, uint i, uint objectNameHash, ulong hostCppPtr, bool hostIsClient) @wasm("env", "AngelScriptFunction_setGameObjectRefParam_WASM");
// extern fn void angelScriptFunction_executeCall_WASM(ulong thisPtr) @wasm("env", "AngelScriptFunction_executeCall_WASM");

// ===============================

// class MessageParameters

extern fn void messageParameters_addInt_WASM(CppPtr thisPtr, int p) @wasm("env", "MessageParameters_addInt_WASM");
extern fn int messageParameters_getInt_WASM(CppPtr thisPtr) @wasm("env", "MessageParameters_getInt_WASM");
extern fn void messageParameters_addUint_WASM(CppPtr thisPtr, uint p) @wasm("env", "MessageParameters_addUint_WASM");
extern fn uint messageParameters_getUint_WASM(CppPtr thisPtr) @wasm("env", "MessageParameters_getUint_WASM");
extern fn void messageParameters_addUint64_WASM(CppPtr thisPtr, ulong p) @wasm("env", "MessageParameters_addUint64_WASM");
extern fn ulong messageParameters_getUint64_WASM(CppPtr thisPtr) @wasm("env", "MessageParameters_getUint64_WASM");
extern fn void messageParameters_addFloat_WASM(CppPtr thisPtr, float p) @wasm("env", "MessageParameters_addFloat_WASM");
extern fn float messageParameters_getFloat_WASM(CppPtr thisPtr) @wasm("env", "MessageParameters_getFloat_WASM");
extern fn void messageParameters_addVec3_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_addVec3_WASM");
extern fn void messageParameters_getVec3_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_getVec3_WASM");
extern fn void messageParameters_addVec4_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_addVec4_WASM");
extern fn void messageParameters_getVec4_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_getVec4_WASM");
extern fn void messageParameters_addQuaternion_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_addQuaternion_WASM");
extern fn void messageParameters_getQuaternion_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_getQuaternion_WASM");
extern fn void messageParameters_addString_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_addString_WASM");
extern fn uint messageParameters_getString_WASM(CppPtr thisPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "MessageParameters_getString_WASM");

// ===============================

// class MessageNode

extern fn void messageNode_destroy_WASM(CppPtr cppPtr) @wasm("env", "MessageNode_destroy_WASM");
extern fn void messageNode_subscribeToMessageCategory_WASM(CppPtr cppPtr, int cat) @wasm("env", "MessageNode_subscribeToMessageCategory_WASM");
extern fn CppPtr messageNode_allocMsgParams_WASM(CppPtr cppPtr) @wasm("env", "MessageNode_allocMsgParams_WASM");
extern fn void messageNode_sendMessage_WASM(CppPtr cppPtr, int message, CppPtr parameters) @wasm("env", "MessageNode_sendMessage_WASM");

// ===============================

// class InputManager

extern fn void inputManager_addGameInputContextToFront_WASM(char context) @wasm("env", "InputManager_addGameInputContextToFront_WASM");
extern fn void inputManager_addGameInputContextToBack_WASM(char context) @wasm("env", "InputManager_addGameInputContextToBack_WASM");
extern fn bool inputManager_isGameInputContextEnabled_WASM(char context) @wasm("env", "InputManager_isGameInputContextEnabled_WASM");
extern fn void inputManager_removeGameInputContext_WASM(char context) @wasm("env", "InputManager_removeGameInputContext_WASM");
extern fn bool inputManager_isCursorLocked_WASM() @wasm("env", "InputManager_isCursorLocked_WASM");
extern fn void inputManager_lockCursor_WASM() @wasm("env", "InputManager_lockCursor_WASM");
extern fn void inputManager_releaseCursor_WASM() @wasm("env", "InputManager_releaseCursor_WASM");
extern fn int inputManager_getGameInputMode_WASM() @wasm("env", "InputManager_getGameInputMode_WASM");
extern fn bool inputManager_isKeyPressed_WASM(uint keyCode) @wasm("env", "InputManager_isKeyPressed_WASM");
extern fn bool inputManager_isMouseButtonPressed_WASM(uint id) @wasm("env", "InputManager_isMouseButtonPressed_WASM");
extern fn bool inputManager_isGamepadButtonDown_WASM(int button) @wasm("env", "InputManager_isGamepadButtonDown_WASM");
extern fn void inputManager_setGamepadVibration_WASM(int index, float lowFrequency, float highFrequency) @wasm("env", "InputManager_setGamepadVibration_WASM");
extern fn int inputManager_getMappedKeyCode_WASM(ushort inputID, char context, int flags) @wasm("env", "InputManager_getMappedKeyCode_WASM");
extern fn int inputManager_getMappedMouseButton_WASM(ushort inputID, char context, int flags) @wasm("env", "InputManager_getMappedMouseButton_WASM");
extern fn int inputManager_getMappedGamepadButton_WASM(ushort inputID, char context, int flags) @wasm("env", "InputManager_getMappedGamepadButton_WASM");

// ===============================

// class PropagatedValue

extern fn CppPtr propagatedValue_create_WASM(CppPtr thisPtr_0, uint thisPtr_1, ulong zigPVPtr, char* namePtr, uint nameLength, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PropagatedValue_create_WASM");
extern fn void propagatedValue_set_WASM(CppPtr cppPVPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PropagatedValue_set_WASM");
extern fn CppPtr propagatedValue_createAction_WASM(CppPtr thisPtr_0, uint thisPtr_1, ulong zigPAPtr, char* namePtr, uint nameLength, bool reliablePropagation, bool immediatePropagation) @wasm("env", "PropagatedValue_createAction_WASM");
extern fn void propagatedValue_fireAction_WASM(CppPtr cppPAPtr) @wasm("env", "PropagatedValue_fireAction_WASM");

// ===============================

// class SceneNode

extern fn CppPtr sceneNode_newNode_WASM() @wasm("env", "SceneNode_newNode_WASM");
extern fn void sceneNode_deleteNode_WASM(CppPtr cppPtr) @wasm("env", "SceneNode_deleteNode_WASM");
extern fn CppPtr sceneNode_createChildNode_WASM(CppPtr cppPtr) @wasm("env", "SceneNode_createChildNode_WASM");
extern fn void sceneNode_destroyChildNode_WASM(CppPtr cppPtr, CppPtr cppChildPtr) @wasm("env", "SceneNode_destroyChildNode_WASM");
extern fn void sceneNode_detachAll_WASM(CppPtr cppPtr) @wasm("env", "SceneNode_detachAll_WASM");
extern fn void sceneNode_destroyAllChildNodes_WASM(CppPtr cppPtr) @wasm("env", "SceneNode_destroyAllChildNodes_WASM");
extern fn void sceneNode_setPosition_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_setPosition_WASM");
extern fn void sceneNode_getPosition_WASM(CppPtr cppPtr, int space, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getPosition_WASM");
extern fn void sceneNode_setOrientation_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_setOrientation_WASM");
extern fn void sceneNode_getOrientation_WASM(CppPtr cppPtr, int space, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getOrientation_WASM");
extern fn void sceneNode_setScale_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_setScale_WASM");
extern fn void sceneNode_getScale_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getScale_WASM");
extern fn void sceneNode_translate_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_translate_WASM");
extern fn void sceneNode_yaw_WASM(CppPtr cppPtr, float angle, int space, bool immediateUpdate) @wasm("env", "SceneNode_yaw_WASM");
extern fn void sceneNode_pitch_WASM(CppPtr cppPtr, float angle, int space, bool immediateUpdate) @wasm("env", "SceneNode_pitch_WASM");
extern fn void sceneNode_roll_WASM(CppPtr cppPtr, float angle, int space, bool immediateUpdate) @wasm("env", "SceneNode_roll_WASM");
extern fn void sceneNode_lookAtSceneNode_WASM(CppPtr cppPtr, CppPtr targetCppPtr, bool immediateUpdate) @wasm("env", "SceneNode_lookAtSceneNode_WASM");
extern fn void sceneNode_attachMeshInstance_WASM(CppPtr cppPtr, CppPtr meshInstanceCppPtr) @wasm("env", "SceneNode_attachMeshInstance_WASM");
extern fn void sceneNode_detachMeshInstance_WASM(CppPtr cppPtr, CppPtr meshInstanceCppPtr) @wasm("env", "SceneNode_detachMeshInstance_WASM");
extern fn int sceneNode_isMeshInstanceAttached_WASM(CppPtr cppPtr, CppPtr meshInstanceCppPtr) @wasm("env", "SceneNode_isMeshInstanceAttached_WASM");
extern fn void sceneNode_attachCamera_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "SceneNode_attachCamera_WASM");
extern fn void sceneNode_detachCamera_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "SceneNode_detachCamera_WASM");
extern fn int sceneNode_isCameraAttached_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "SceneNode_isCameraAttached_WASM");
extern fn void sceneNode_getLocalToParentTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getLocalToParentTransform_WASM");
extern fn void sceneNode_getLocalToWorldTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getLocalToWorldTransform_WASM");
extern fn void sceneNode_getLocalToAncestorTransform_WASM(CppPtr cppPtr, CppPtr ancestorCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "SceneNode_getLocalToAncestorTransform_WASM");

// ===============================

// class PhysicsScene

extern fn void physicsScene_addActor_WASM(CppPtr sceneCppPtr, CppPtr actorCppPtr) @wasm("env", "PhysicsScene_addActor_WASM");
extern fn void physicsScene_removeActor_WASM(CppPtr sceneCppPtr, CppPtr actorCppPtr) @wasm("env", "PhysicsScene_removeActor_WASM");
extern fn void physicsScene_addVehicleController_WASM(CppPtr sceneCppPtr, CppPtr vehicleControllerCppPtr) @wasm("env", "PhysicsScene_addVehicleController_WASM");
extern fn void physicsScene_removeVehicleController_WASM(CppPtr sceneCppPtr, CppPtr vehicleControllerCppPtr) @wasm("env", "PhysicsScene_removeVehicleController_WASM");
extern fn void physicsScene_addJoint_WASM(CppPtr sceneCppPtr, CppPtr jointCppPtr, uint jointType) @wasm("env", "PhysicsScene_addJoint_WASM");
extern fn void physicsScene_removeJoint_WASM(CppPtr sceneCppPtr, CppPtr jointCppPtr, uint jointType) @wasm("env", "PhysicsScene_removeJoint_WASM");
extern fn void physicsScene_applyRadialForce_WASM(CppPtr sceneCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsScene_applyRadialForce_WASM");
extern fn void physicsScene_applyRadialImpulse_WASM(CppPtr sceneCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsScene_applyRadialImpulse_WASM");
extern fn int physicsScene_sphereSweep_WASM(CppPtr sceneCppPtr, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "PhysicsScene_sphereSweep_WASM");
// extern fn uint physicsScene_sphereSweepEx_WASM(CppPtr sceneCppPtr, float sphereRadius, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* resultArray, uint resultArraySize, uint blockingActorTypes) @wasm("env", "PhysicsScene_sphereSweepEx_WASM");
// extern fn uint physicsScene_getSphereOverlapping_WASM(CppPtr sceneCppPtr, InteropVec3* center, float radius, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes) @wasm("env", "PhysicsScene_getSphereOverlapping_WASM");
// extern fn uint physicsScene_getBoxOverlapping_WASM(CppPtr sceneCppPtr, float width, float height, float depth, InteropVec3* position, InteropQuaternion* orientation, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes) @wasm("env", "PhysicsScene_getBoxOverlapping_WASM");
// extern fn uint physicsScene_getConvexMeshOverlapping_WASM(CppPtr sceneCppPtr, CppPtr convexMeshCppPtr, InteropVec3* position, InteropQuaternion* orientation, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes) @wasm("env", "PhysicsScene_getConvexMeshOverlapping_WASM");
extern fn int physicsScene_castRay_WASM(CppPtr sceneCppPtr, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "PhysicsScene_castRay_WASM");
extern fn int physicsScene_castRayEx_WASM(CppPtr sceneCppPtr, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "PhysicsScene_castRayEx_WASM");
// extern fn int physicsScene_castRayWithCallback_WASM(CppPtr sceneCppPtr, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result, uint blockingActorTypes, ulong callbackPtr, bool needsPostFilter, FP_i32_IntPtr_IntPtr64_u32 shouldReportHit, FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3 shouldReportHitPostFilter) @wasm("env", "PhysicsScene_castRayWithCallback_WASM");
// extern fn void physicsScene_setCollisionCallbacksEnabled_WASM(InteropTypedPtr zigLibCppPtr, CppPtr sceneCppPtr, int enabled) @wasm("env", "PhysicsScene_setCollisionCallbacksEnabled_WASM");

// ===============================

// class PhysicsMaterial

extern fn CppPtr physicsMaterial_getDefaultMaterial_WASM(CppPtr physicsEngineCppPtr) @wasm("env", "PhysicsMaterial_getDefaultMaterial_WASM");
extern fn CppPtr physicsMaterial_getBaseMaterial_WASM(CppPtr physicsEngineCppPtr, uint materialIndex) @wasm("env", "PhysicsMaterial_getBaseMaterial_WASM");
extern fn CppPtr physicsMaterial_createMaterial_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsMaterial_createMaterial_WASM");
extern fn uint physicsMaterial_getBasePhysicsMaterialName_WASM(CppPtr cppPtr) @wasm("env", "PhysicsMaterial_getBasePhysicsMaterialName_WASM");
extern fn void physicsMaterial_addRef_WASM(CppPtr cppPtr) @wasm("env", "PhysicsMaterial_addRef_WASM");
extern fn void physicsMaterial_release_WASM(CppPtr cppPtr) @wasm("env", "PhysicsMaterial_release_WASM");
extern fn int physicsMaterial_isDrivable_WASM(CppPtr cppPtr) @wasm("env", "PhysicsMaterial_isDrivable_WASM");

// ===============================

// class PhysicsShape

extern fn CppPtr physicsShape_createBox_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createBox_WASM");
extern fn CppPtr physicsShape_createSphere_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createSphere_WASM");
extern fn CppPtr physicsShape_createCapsule_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createCapsule_WASM");
extern fn CppPtr physicsShape_createCylinder_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createCylinder_WASM");
extern fn CppPtr physicsShape_createCylinderX_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createCylinderX_WASM");
extern fn CppPtr physicsShape_createCylinderZ_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsShape_createCylinderZ_WASM");
extern fn void physicsShape_addRef_WASM(CppPtr cppPtr) @wasm("env", "PhysicsShape_addRef_WASM");
extern fn void physicsShape_release_WASM(CppPtr cppPtr) @wasm("env", "PhysicsShape_release_WASM");

// ===============================

// class PhysicsActor

extern fn CppPtr physicsActor_createRigidBodyDynamic_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_createRigidBodyDynamic_WASM");
extern fn CppPtr physicsActor_createRigidBodyStatic_WASM(CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_createRigidBodyStatic_WASM");
extern fn CppPtr physicsActor_createBoxTrigger_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_createBoxTrigger_WASM");
extern fn CppPtr physicsActor_createSphereTrigger_WASM(CppPtr zigLibCppPtr_0, uint zigLibCppPtr_1, CppPtr physicsEngineCppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_createSphereTrigger_WASM");
extern fn void physicsActor_setWorldTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_setWorldTransform_WASM");
extern fn void physicsActor_getWorldTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_getWorldTransform_WASM");
extern fn void physicsActor_setKinematicTarget_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_setKinematicTarget_WASM");
extern fn void physicsActor_setMassData_WASM(CppPtr cppPtr, float mass, float comX, float comY, float comZ) @wasm("env", "PhysicsActor_setMassData_WASM");
extern fn float physicsActor_getMass_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_getMass_WASM");
extern fn void physicsActor_setContactReportThreshold_WASM(CppPtr cppPtr, float threshold) @wasm("env", "PhysicsActor_setContactReportThreshold_WASM");
extern fn void physicsActor_setSolverIterationCounts_WASM(CppPtr cppPtr, uint minPositionIters, uint minVelocityIters) @wasm("env", "PhysicsActor_setSolverIterationCounts_WASM");
extern fn void physicsActor_setAngularDamping_WASM(CppPtr cppPtr, float damping) @wasm("env", "PhysicsActor_setAngularDamping_WASM");
extern fn void physicsActor_setMaxAngularVelocity_WASM(CppPtr cppPtr, float maxAngVel) @wasm("env", "PhysicsActor_setMaxAngularVelocity_WASM");
extern fn void physicsActor_getWorldBounds_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_getWorldBounds_WASM");
extern fn void physicsActor_associateWithGameObject_WASM(CppPtr cppPtr, CppPtr gameObjectCppPtr) @wasm("env", "PhysicsActor_associateWithGameObject_WASM");
extern fn CppPtr physicsActor_getAssociatedGameObject_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_getAssociatedGameObject_WASM");
extern fn int physicsActor_isSleeping_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_isSleeping_WASM");
extern fn void physicsActor_wakeUp_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_wakeUp_WASM");
extern fn void physicsActor_putToSleep_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_putToSleep_WASM");
extern fn void physicsActor_setLinearVelocity_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_setLinearVelocity_WASM");
extern fn void physicsActor_getLinearVelocity_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_getLinearVelocity_WASM");
extern fn void physicsActor_setAngularVelocity_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_setAngularVelocity_WASM");
extern fn void physicsActor_getAngularVelocity_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_getAngularVelocity_WASM");
extern fn void physicsActor_addForce_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_addForce_WASM");
extern fn void physicsActor_addImpulse_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "PhysicsActor_addImpulse_WASM");
extern fn void physicsActor_addRef_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_addRef_WASM");
extern fn void physicsActor_release_WASM(CppPtr cppPtr) @wasm("env", "PhysicsActor_release_WASM");

// ===============================

// class PhysicsJoint

// extern fn ulong physicsJoint_createFixedJoint_WASM(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation) @wasm("env", "PhysicsJoint_createFixedJoint_WASM");
// extern fn ulong physicsJoint_createSphericalJoint_WASM(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation) @wasm("env", "PhysicsJoint_createSphericalJoint_WASM");
// extern fn ulong physicsJoint_createDistanceJoint_WASM(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation) @wasm("env", "PhysicsJoint_createDistanceJoint_WASM");
// extern fn ulong physicsJoint_createDof6Joint_WASM(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation) @wasm("env", "PhysicsJoint_createDof6Joint_WASM");
// extern fn ulong physicsJoint_createSphericalSpringJoint_WASM(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation, float stiffness, float damping, float forceLimit) @wasm("env", "PhysicsJoint_createSphericalSpringJoint_WASM");
// extern fn void physicsJoint_enableProjection_WASM(CppPtr cppPtr, uint jointType, bool projectToActor0, float linearTolerance, float angularTolerance) @wasm("env", "PhysicsJoint_enableProjection_WASM");
// extern fn void physicsJoint_setBreakForce_WASM(CppPtr cppPtr, uint jointType, float force, float torque) @wasm("env", "PhysicsJoint_setBreakForce_WASM");
// extern fn void physicsJoint_setDof6Motion_WASM(CppPtr cppPtr, uint axis, uint motion) @wasm("env", "PhysicsJoint_setDof6Motion_WASM");
// extern fn void physicsJoint_setDof6Drive_WASM(CppPtr cppPtr, uint drive, float driveStiffness, float driveDamping, float driveForceLimit, bool isAcceleration) @wasm("env", "PhysicsJoint_setDof6Drive_WASM");
// extern fn void physicsJoint_setDof6TwistLimit_WASM(CppPtr cppPtr, float lower, float upper) @wasm("env", "PhysicsJoint_setDof6TwistLimit_WASM");
// extern fn void physicsJoint_setDof6SwingLimit_WASM(CppPtr cppPtr, float yLimitAngle, float zLimitAngle) @wasm("env", "PhysicsJoint_setDof6SwingLimit_WASM");
// extern fn void physicsJoint_setDriveGoalPose_WASM(CppPtr cppPtr, uint jointType, InteropVec3* posePosition, InteropQuaternion* poseOrientation) @wasm("env", "PhysicsJoint_setDriveGoalPose_WASM");
// extern fn void physicsJoint_setLocalPose_WASM(CppPtr cppPtr, uint jointType, uint actorIndex, InteropVec3* posePosition, InteropQuaternion* poseOrientation) @wasm("env", "PhysicsJoint_setLocalPose_WASM");
// extern fn void physicsJoint_getConstraintForce_WASM(CppPtr cppPtr, uint jointType, InteropVec3* linear, InteropVec3* angular) @wasm("env", "PhysicsJoint_getConstraintForce_WASM");
// extern fn void physicsJoint_setInvMassScale0_WASM(CppPtr cppPtr, uint jointType, float invMassScale) @wasm("env", "PhysicsJoint_setInvMassScale0_WASM");
// extern fn void physicsJoint_setInvInertiaScale0_WASM(CppPtr cppPtr, uint jointType, float invInertiaScale) @wasm("env", "PhysicsJoint_setInvInertiaScale0_WASM");
// extern fn void physicsJoint_setInvMassScale1_WASM(CppPtr cppPtr, uint jointType, float invMassScale) @wasm("env", "PhysicsJoint_setInvMassScale1_WASM");
// extern fn void physicsJoint_setInvInertiaScale1_WASM(CppPtr cppPtr, uint jointType, float invInertiaScale) @wasm("env", "PhysicsJoint_setInvInertiaScale1_WASM");
// extern fn float physicsJoint_getInvMassScale0_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_getInvMassScale0_WASM");
// extern fn float physicsJoint_getInvInertiaScale0_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_getInvInertiaScale0_WASM");
// extern fn float physicsJoint_getInvMassScale1_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_getInvMassScale1_WASM");
// extern fn float physicsJoint_getInvInertiaScale1_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_getInvInertiaScale1_WASM");
// extern fn void physicsJoint_addRef_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_addRef_WASM");
// extern fn void physicsJoint_release_WASM(CppPtr cppPtr, uint jointType) @wasm("env", "PhysicsJoint_release_WASM");

// ===============================

// class PhysicsTriMesh

// extern fn ulong physicsTriMesh_createTriMesh_WASM(ulong physicsEngineCppPtr, InteropString* data) @wasm("env", "PhysicsTriMesh_createTriMesh_WASM");
// extern fn uint physicsTriMesh_getTriangleCount_WASM(CppPtr cppPtr) @wasm("env", "PhysicsTriMesh_getTriangleCount_WASM");
// extern fn void physicsTriMesh_getTriangleVertices_WASM(CppPtr cppPtr, uint triangle, InteropVec3* p0, InteropVec3* p1, InteropVec3* p2) @wasm("env", "PhysicsTriMesh_getTriangleVertices_WASM");
// extern fn float physicsTriMesh_pointDistance_WASM(CppPtr cppPtr, InteropVec3* point, InteropVec3* meshPosition, InteropQuaternion* meshOrientation, InteropVec3* closestPoint, uint* closestIndex) @wasm("env", "PhysicsTriMesh_pointDistance_WASM");
// extern fn void physicsTriMesh_addRef_WASM(CppPtr cppPtr) @wasm("env", "PhysicsTriMesh_addRef_WASM");
// extern fn void physicsTriMesh_release_WASM(CppPtr cppPtr) @wasm("env", "PhysicsTriMesh_release_WASM");

// ===============================

// class PhysicsConvexMesh

// extern fn CppPtr physicsConvexMesh_createConvexMesh_WASM(CppPtr physicsEngineCppPtr, InteropVec3* vertices, uint vertexCount) @wasm("env", "PhysicsConvexMesh_createConvexMesh_WASM");
// extern fn void physicsConvexMesh_addRef_WASM(CppPtr cppPtr) @wasm("env", "PhysicsConvexMesh_addRef_WASM");
// extern fn void physicsConvexMesh_release_WASM(CppPtr cppPtr) @wasm("env", "PhysicsConvexMesh_release_WASM");

// ===============================

// class CharacterController

// extern fn void characterController_setMovementVector_WASM(CppPtr cppPtr, InteropVec2* movementVector) @wasm("env", "CharacterController_setMovementVector_WASM");
// extern fn void characterController_getMovementVector_WASM(CppPtr cppPtr, InteropVec2* movementVector) @wasm("env", "CharacterController_getMovementVector_WASM");
// extern fn void characterController_getLinearVelocity_WASM(CppPtr cppPtr, InteropVec3* linearVelocity) @wasm("env", "CharacterController_getLinearVelocity_WASM");
// extern fn void characterController_addRef_WASM(CppPtr cppPtr) @wasm("env", "CharacterController_addRef_WASM");
// extern fn void characterController_release_WASM(CppPtr cppPtr) @wasm("env", "CharacterController_release_WASM");

// ===============================

// class VehicleController

// extern fn ulong vehicleController_createVehicleController_WASM(ulong physicsEngineCppPtr, InteropVehCtrlDesc* desc, int controllerType) @wasm("env", "VehicleController_createVehicleController_WASM");
// extern fn void vehicleController_reinit_WASM(CppPtr cppPtr, InteropVehCtrlDesc* desc) @wasm("env", "VehicleController_reinit_WASM");
// extern fn void vehicleController_setInputData_WASM(CppPtr cppPtr, InteropVehInputData* inputData) @wasm("env", "VehicleController_setInputData_WASM");
// extern fn void vehicleController_getInputData_WASM(CppPtr cppPtr, InteropVehInputData* inputData) @wasm("env", "VehicleController_getInputData_WASM");
// extern fn void vehicleController_startGearChange_WASM(CppPtr cppPtr, int targetGear) @wasm("env", "VehicleController_startGearChange_WASM");
// extern fn void vehicleController_forceGearChange_WASM(CppPtr cppPtr, int targetGear) @wasm("env", "VehicleController_forceGearChange_WASM");
// extern fn void vehicleController_freezeInputData_WASM(CppPtr cppPtr, int forceBrakes) @wasm("env", "VehicleController_freezeInputData_WASM");
// extern fn void vehicleController_unfreezeInputData_WASM(CppPtr cppPtr) @wasm("env", "VehicleController_unfreezeInputData_WASM");
// extern fn uint vehicleController_getWheelCount_WASM(CppPtr cppPtr) @wasm("env", "VehicleController_getWheelCount_WASM");
// extern fn void vehicleController_getWheelStateInfo_WASM(CppPtr cppPtr, uint wheelIndex, InteropVehWheelStateInfo* stateInfo) @wasm("env", "VehicleController_getWheelStateInfo_WASM");
// extern fn void vehicleController_getStateInfo_WASM(CppPtr cppPtr, InteropVehStateInfo* stateInfo) @wasm("env", "VehicleController_getStateInfo_WASM");
// extern fn void vehicleController_getDynamicState_WASM(CppPtr cppPtr, InteropVehDynamicState* state) @wasm("env", "VehicleController_getDynamicState_WASM");
// extern fn void vehicleController_setDynamicState_WASM(CppPtr cppPtr, InteropVehDynamicState* state) @wasm("env", "VehicleController_setDynamicState_WASM");
// extern fn void vehicleController_addRef_WASM(CppPtr cppPtr) @wasm("env", "VehicleController_addRef_WASM");
// extern fn void vehicleController_release_WASM(CppPtr cppPtr) @wasm("env", "VehicleController_release_WASM");

// ===============================

// class ResourceManager

extern fn CppPtr resourceManager_init_WASM() @wasm("env", "ResourceManager_init_WASM");
extern fn void resourceManager_deinit_WASM() @wasm("env", "ResourceManager_deinit_WASM");
extern fn CppPtr resourceManager_acquireResource_WASM(CppPtr cppPtr, char* resourcePathPtr, uint resourcePathLength, int resourceType) @wasm("env", "ResourceManager_acquireResource_WASM");
extern fn void resourceManager_lock_WASM(CppPtr cppPtr) @wasm("env", "ResourceManager_lock_WASM");
extern fn void resourceManager_unlock_WASM(CppPtr cppPtr) @wasm("env", "ResourceManager_unlock_WASM");
extern fn void resourceManager_registerResourceReloadedCallback_WASM(CppPtr resourceCppPtr, uint callbackID) @wasm("env", "ResourceManager_registerResourceReloadedCallback_WASM");
extern fn void resourceManager_unregisterResourceReloadedCallback_WASM(CppPtr resourceCppPtr, uint callbackID) @wasm("env", "ResourceManager_unregisterResourceReloadedCallback_WASM");
// extern fn void resourceManager_beginGetResourcesWithFileExtension_WASM(CppPtr cppPtr, InteropString* fileExtension, u32) [*c]const basis.bindings.InteropString; pub extern "env" fn ResourceManager_endGetResourcesWithFileExtension_WASM(* resourceCount) @wasm("env", "ResourceManager_beginGetResourcesWithFileExtension_WASM");
// extern fn void resourceManager_addLooseFileResourcePack_WASM(CppPtr cppPtr, InteropString* resourcePackName, InteropLooseFileMapping* mappings, uint mappingCount) @wasm("env", "ResourceManager_addLooseFileResourcePack_WASM");

// ===============================

// class Resource

extern fn CppPtr resource_getSharedMesh_WASM(CppPtr cppPtr) @wasm("env", "Resource_getSharedMesh_WASM");
extern fn int resource_hasPhysicsMesh_WASM(CppPtr cppPtr) @wasm("env", "Resource_hasPhysicsMesh_WASM");
// extern fn void resource_getPhysicsMeshData_WASM(CppPtr cppPtr, InteropString* data) @wasm("env", "Resource_getPhysicsMeshData_WASM");
extern fn CppPtr resource_getSharedMaterial_WASM(CppPtr cppPtr) @wasm("env", "Resource_getSharedMaterial_WASM");
// extern fn void resource_getRawData_WASM(CppPtr cppPtr, InteropString* data) @wasm("env", "Resource_getRawData_WASM");
extern fn float resource_getCurveYAtX_WASM(CppPtr cppPtr, float x) @wasm("env", "Resource_getCurveYAtX_WASM");
extern fn void resource_addRef_WASM(CppPtr cppPtr) @wasm("env", "Resource_addRef_WASM");
extern fn void resource_release_WASM(CppPtr cppPtr) @wasm("env", "Resource_release_WASM");

// ===============================

// class Renderer

extern fn CppPtr renderer_getPrimaryScene_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getPrimaryScene_WASM");
extern fn void renderer_addCameraToBackOfQueue_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "Renderer_addCameraToBackOfQueue_WASM");
extern fn void renderer_addCameraToFrontOfQueue_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "Renderer_addCameraToFrontOfQueue_WASM");
extern fn void renderer_removeCameraFromQueue_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "Renderer_removeCameraFromQueue_WASM");
extern fn CppPtr renderer_getMainCamera_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getMainCamera_WASM");
extern fn uint renderer_getWindowWidth_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getWindowWidth_WASM");
extern fn uint renderer_getWindowHeight_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getWindowHeight_WASM");
extern fn uint renderer_getRenderWidth_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getRenderWidth_WASM");
extern fn uint renderer_getRenderHeight_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getRenderHeight_WASM");
extern fn float renderer_getRenderScale_WASM(CppPtr cppPtr) @wasm("env", "Renderer_getRenderScale_WASM");
extern fn void renderer_setRenderScale_WASM(CppPtr cppPtr, float scale) @wasm("env", "Renderer_setRenderScale_WASM");
extern fn CppPtr renderer_createMesh_WASM(CppPtr cppPtr, CppPtr geomCppPtr, bool createImmutableGPUBuffers, char* debugNamePtr, uint debugNameLength) @wasm("env", "Renderer_createMesh_WASM");
extern fn CppPtr renderer_createMeshManual_WASM(CppPtr cppPtr, int vertexFormatType, uint vertexCount, uint indexCount, char* debugNamePtr, uint debugNameLength) @wasm("env", "Renderer_createMeshManual_WASM");
// extern fn void renderer_captureSinglePre2DFrame_WASM(CppPtr cppPtr, InteropString* outputFolderPath) @wasm("env", "Renderer_captureSinglePre2DFrame_WASM");
// extern fn void renderer_captureSingleFullEndUserFrame_WASM(CppPtr cppPtr, InteropString* outputFolderPath) @wasm("env", "Renderer_captureSingleFullEndUserFrame_WASM");
// extern fn void renderer_captureSingleFullFrame_WASM(CppPtr cppPtr, InteropString* outputFolderPath) @wasm("env", "Renderer_captureSingleFullFrame_WASM");
// extern fn void renderer_startCapturingPre2DFrames_WASM(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval) @wasm("env", "Renderer_startCapturingPre2DFrames_WASM");
// extern fn void renderer_startCapturingFullEndUserFrames_WASM(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval) @wasm("env", "Renderer_startCapturingFullEndUserFrames_WASM");
// extern fn void renderer_startCapturingFullFrames_WASM(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval) @wasm("env", "Renderer_startCapturingFullFrames_WASM");
// extern fn void renderer_stopCapturingFrames_WASM(CppPtr cppPtr) @wasm("env", "Renderer_stopCapturingFrames_WASM");

// ===============================

// class RenderScene

extern fn CppPtr renderScene_getRootSceneNode_WASM(CppPtr cppPtr) @wasm("env", "RenderScene_getRootSceneNode_WASM");
extern fn void renderScene_destroySceneNode_WASM(CppPtr cppPtr, CppPtr sceneNodeCppPtr) @wasm("env", "RenderScene_destroySceneNode_WASM");
extern fn CppPtr renderScene_createCamera_WASM(CppPtr cppPtr) @wasm("env", "RenderScene_createCamera_WASM");
extern fn void renderScene_destroyCamera_WASM(CppPtr cppPtr, CppPtr cameraCppPtr) @wasm("env", "RenderScene_destroyCamera_WASM");
extern fn CppPtr renderScene_createDynamicMeshInstance_WASM(CppPtr cppPtr, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "RenderScene_createDynamicMeshInstance_WASM");
extern fn CppPtr renderScene_createStaticMeshInstance_WASM(CppPtr cppPtr, char* parameterBufferPtr, uint parameterBufferLength, bool addToBVH) @wasm("env", "RenderScene_createStaticMeshInstance_WASM");
extern fn void renderScene_destroyMeshInstance_WASM(CppPtr cppPtr, CppPtr meshInstanceCppPtr) @wasm("env", "RenderScene_destroyMeshInstance_WASM");
extern fn int renderScene_castRay_WASM(CppPtr cppPtr, char* parameterBufferPtr, uint parameterBufferLength) @wasm("env", "RenderScene_castRay_WASM");
extern fn CppPtr renderScene_getTireTrackRenderer_WASM(CppPtr cppPtr) @wasm("env", "RenderScene_getTireTrackRenderer_WASM");

// ===============================

// class TireTrackRenderer

// extern fn void tireTrackRenderer_clear_WASM(CppPtr cppPtr) @wasm("env", "TireTrackRenderer_clear_WASM");
// extern fn uint tireTrackRenderer_registerTire_WASM(CppPtr cppPtr, float width, bool isRightSideTire, uint tireType) @wasm("env", "TireTrackRenderer_registerTire_WASM");
// extern fn void tireTrackRenderer_unregisterTire_WASM(CppPtr cppPtr, uint id) @wasm("env", "TireTrackRenderer_unregisterTire_WASM");
// extern fn void tireTrackRenderer_beginTireTrack_WASM(CppPtr cppPtr, uint id) @wasm("env", "TireTrackRenderer_beginTireTrack_WASM");
// extern fn void tireTrackRenderer_endTireTrack_WASM(CppPtr cppPtr, uint id) @wasm("env", "TireTrackRenderer_endTireTrack_WASM");
// extern fn void tireTrackRenderer_updateTireTrack_WASM(CppPtr cppPtr, uint id, InteropVec3* contactPosition, InteropVec3* movementDirection, float longitudinalSlip, float lateralSlip, InteropVec3* groundNormal) @wasm("env", "TireTrackRenderer_updateTireTrack_WASM");
// extern fn uint tireTrackRenderer_beginStaticTireTrack_WASM(CppPtr cppPtr, float width, bool isRightSideTire, uint tireType) @wasm("env", "TireTrackRenderer_beginStaticTireTrack_WASM");
// extern fn void tireTrackRenderer_addPointToStaticTireTrack_WASM(CppPtr cppPtr, uint id, InteropVec3* contactPosition, InteropVec3* movementDirection, float longitudinalSlip, float lateralSlip, InteropVec3* groundNormal, float alpha) @wasm("env", "TireTrackRenderer_addPointToStaticTireTrack_WASM");
// extern fn void tireTrackRenderer_endStaticTireTrack_WASM(CppPtr cppPtr, uint id) @wasm("env", "TireTrackRenderer_endStaticTireTrack_WASM");
// extern fn void tireTrackRenderer_removeStaticTireTrack_WASM(CppPtr cppPtr, uint id) @wasm("env", "TireTrackRenderer_removeStaticTireTrack_WASM");

// ===============================

// class MeshGeometry

// extern fn ulong meshGeometry_newGeometry_WASM() @wasm("env", "MeshGeometry_newGeometry_WASM");
// extern fn void meshGeometry_deleteGeometry_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometry_deleteGeometry_WASM");
// extern fn void meshGeometry_clear_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometry_clear_WASM");
// extern fn ulong meshGeometry_addLodLevel_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometry_addLodLevel_WASM");
// extern fn ulong meshGeometry_getLodLevel_WASM(CppPtr cppPtr, char lodLevelIndex) @wasm("env", "MeshGeometry_getLodLevel_WASM");
// extern fn char meshGeometry_getLodLevelCount_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometry_getLodLevelCount_WASM");

// ===============================

// class MeshGeometryLodLevel

// extern fn void meshGeometryLodLevel_clear_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometryLodLevel_clear_WASM");
// extern fn ulong meshGeometryLodLevel_addSubMesh_WASM(CppPtr cppPtr, int vertexFormatType) @wasm("env", "MeshGeometryLodLevel_addSubMesh_WASM");
// extern fn ulong meshGeometryLodLevel_getSubMesh_WASM(CppPtr cppPtr, char subMeshIndex) @wasm("env", "MeshGeometryLodLevel_getSubMesh_WASM");
// extern fn char meshGeometryLodLevel_getSubMeshCount_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometryLodLevel_getSubMeshCount_WASM");

// ===============================

// class MeshGeometrySubMesh

// extern fn void meshGeometrySubMesh_clear_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometrySubMesh_clear_WASM");
// extern fn void meshGeometrySubMesh_addIndex_WASM(CppPtr cppPtr, ushort index) @wasm("env", "MeshGeometrySubMesh_addIndex_WASM");
// extern fn void meshGeometrySubMesh_addFace_WASM(CppPtr cppPtr, ushort index0, ushort index1, ushort index2) @wasm("env", "MeshGeometrySubMesh_addFace_WASM");
// extern fn void meshGeometrySubMesh_addVertex_WASM(CppPtr cppPtr, char* vertex, uint vertexSize) @wasm("env", "MeshGeometrySubMesh_addVertex_WASM");
// extern fn int meshGeometrySubMesh_getVertexFormatType_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometrySubMesh_getVertexFormatType_WASM");
// extern fn uint meshGeometrySubMesh_getVertexCount_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometrySubMesh_getVertexCount_WASM");
// extern fn uint meshGeometrySubMesh_getIndexCount_WASM(CppPtr cppPtr) @wasm("env", "MeshGeometrySubMesh_getIndexCount_WASM");

// ===============================

// class Mesh

extern fn char mesh_getLodLevelCount_WASM(CppPtr cppPtr) @wasm("env", "Mesh_getLodLevelCount_WASM");
extern fn CppPtr mesh_getLodLevel_WASM(CppPtr cppPtr, char lodLevelIndex) @wasm("env", "Mesh_getLodLevel_WASM");
extern fn void mesh_addRef_WASM(CppPtr cppPtr) @wasm("env", "Mesh_addRef_WASM");
extern fn void mesh_release_WASM(CppPtr cppPtr) @wasm("env", "Mesh_release_WASM");

// ===============================

// class MeshLodLevel

// extern fn char meshLodLevel_getSubMeshCount_WASM(CppPtr cppPtr) @wasm("env", "MeshLodLevel_getSubMeshCount_WASM");
// extern fn void meshLodLevel_setSubMeshCount_WASM(CppPtr cppPtr, char count) @wasm("env", "MeshLodLevel_setSubMeshCount_WASM");
// extern fn ulong meshLodLevel_getSubMesh_WASM(CppPtr cppPtr, char subMeshIndex) @wasm("env", "MeshLodLevel_getSubMesh_WASM");
// extern fn void meshLodLevel_getBounds_WASM(CppPtr cppPtr, InteropVec3* min, InteropVec3* max) @wasm("env", "MeshLodLevel_getBounds_WASM");
// extern fn void meshLodLevel_setBounds_WASM(CppPtr cppPtr, InteropVec3* min, InteropVec3* max) @wasm("env", "MeshLodLevel_setBounds_WASM");

// ===============================

// class MeshSubMesh

// extern fn int meshSubMesh_getVertexFormatType_WASM(CppPtr cppPtr) @wasm("env", "MeshSubMesh_getVertexFormatType_WASM");
// extern fn uint meshSubMesh_getVertexCount_WASM(CppPtr cppPtr) @wasm("env", "MeshSubMesh_getVertexCount_WASM");
// extern fn void meshSubMesh_setVertexCount_WASM(CppPtr cppPtr, uint count) @wasm("env", "MeshSubMesh_setVertexCount_WASM");
// extern fn uint meshSubMesh_getIndexCount_WASM(CppPtr cppPtr) @wasm("env", "MeshSubMesh_getIndexCount_WASM");
// extern fn void meshSubMesh_setIndexCount_WASM(CppPtr cppPtr, uint count) @wasm("env", "MeshSubMesh_setIndexCount_WASM");
// extern fn char* meshSubMesh_getVertices_WASM(CppPtr cppPtr, uint* bufferSize) @wasm("env", "MeshSubMesh_getVertices_WASM");
// extern fn ushort* meshSubMesh_getIndices_WASM(CppPtr cppPtr, uint* bufferSize) @wasm("env", "MeshSubMesh_getIndices_WASM");

// ===============================

// class Material

extern fn void material_addRef_WASM(CppPtr cppPtr) @wasm("env", "Material_addRef_WASM");
extern fn void material_release_WASM(CppPtr cppPtr) @wasm("env", "Material_release_WASM");

// ===============================

// class MeshInstance

extern fn void meshInstance_setVisible_WASM(CppPtr cppPtr, bool visible) @wasm("env", "MeshInstance_setVisible_WASM");
extern fn bool meshInstance_isVisible_WASM(CppPtr cppPtr) @wasm("env", "MeshInstance_isVisible_WASM");
extern fn CppPtr meshInstance_getMaterial_WASM(CppPtr cppPtr, uint subMeshIndex) @wasm("env", "MeshInstance_getMaterial_WASM");
extern fn void meshInstance_setMaterial_WASM(CppPtr cppPtr, CppPtr materialCppPtr, uint subMeshIndex) @wasm("env", "MeshInstance_setMaterial_WASM");
extern fn int meshInstance_getFlags_WASM(CppPtr cppPtr) @wasm("env", "MeshInstance_getFlags_WASM");
extern fn int meshInstance_isFlagSet_WASM(CppPtr cppPtr, int flag) @wasm("env", "MeshInstance_isFlagSet_WASM");
extern fn void meshInstance_setFlagValue_WASM(CppPtr cppPtr, int flag, int value) @wasm("env", "MeshInstance_setFlagValue_WASM");
extern fn void meshInstance_updateLightProbeData_WASM(CppPtr cppPtr) @wasm("env", "MeshInstance_updateLightProbeData_WASM");
extern fn CppPtr meshInstance_getParentSceneNode_WASM(CppPtr cppPtr) @wasm("env", "MeshInstance_getParentSceneNode_WASM");

// ===============================

// class Camera

extern fn void camera_setPerspective_WASM(CppPtr cppPtr, float fovY, float aspectRatio, float nearClip, float farClip) @wasm("env", "Camera_setPerspective_WASM");
extern fn void camera_setOrthographic_WASM(CppPtr cppPtr, float width, float height, float nearClip, float farClip) @wasm("env", "Camera_setOrthographic_WASM");
extern fn void camera_getWorldPosition_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_getWorldPosition_WASM");
extern fn void camera_getForwardDirection_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_getForwardDirection_WASM");
extern fn float camera_getFovY_WASM(CppPtr cppPtr) @wasm("env", "Camera_getFovY_WASM");
extern fn float camera_getFovX_WASM(CppPtr cppPtr) @wasm("env", "Camera_getFovX_WASM");
extern fn float camera_getNearClip_WASM(CppPtr cppPtr) @wasm("env", "Camera_getNearClip_WASM");
extern fn float camera_getFarClip_WASM(CppPtr cppPtr) @wasm("env", "Camera_getFarClip_WASM");
extern fn void camera_getPickRay_WASM(CppPtr cppPtr, int screenX, int screenY, int space, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_getPickRay_WASM");
extern fn bool camera_worldToScreen_WASM(CppPtr cppPtr, float worldPosX, float worldPosY, float worldPosZ, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_worldToScreen_WASM");
extern fn void camera_worldToScreenUnbounded_WASM(CppPtr cppPtr, float worldPosX, float worldPosY, float worldPosZ, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_worldToScreenUnbounded_WASM");
extern fn void camera_getViewMatrix_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_getViewMatrix_WASM");
extern fn void camera_getProjectionMatrix_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "Camera_getProjectionMatrix_WASM");
extern fn CppPtr camera_getParentSceneNode_WASM(CppPtr cppPtr) @wasm("env", "Camera_getParentSceneNode_WASM");

// ===============================

// class GameSession

extern fn int gameSession_getSessionType_WASM(CppPtr cppPtr) @wasm("env", "GameSession_getSessionType_WASM");
extern fn uint gameSession_getClientCount_WASM(CppPtr cppPtr) @wasm("env", "GameSession_getClientCount_WASM");
extern fn void gameSession_getClient_WASM(CppPtr cppPtr, uint clientIndex, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameSession_getClient_WASM");
extern fn int gameSession_isPaused_WASM(CppPtr cppPtr) @wasm("env", "GameSession_isPaused_WASM");
extern fn void gameSession_requestPause_WASM(CppPtr cppPtr, int paused) @wasm("env", "GameSession_requestPause_WASM");
extern fn uint gameSession_getTickLevel_WASM(CppPtr cppPtr) @wasm("env", "GameSession_getTickLevel_WASM");
extern fn void gameSession_setTickLevel_WASM(CppPtr cppPtr, uint level) @wasm("env", "GameSession_setTickLevel_WASM");
extern fn void gameSession_requestSetTickLevel_WASM(CppPtr cppPtr, uint level) @wasm("env", "GameSession_requestSetTickLevel_WASM");
extern fn int gameSession_hasStarted_WASM(CppPtr cppPtr) @wasm("env", "GameSession_hasStarted_WASM");
extern fn int gameSession_hasEnded_WASM(CppPtr cppPtr) @wasm("env", "GameSession_hasEnded_WASM");
extern fn ulong gameSession_getLevelData_WASM(CppPtr cppPtr) @wasm("env", "GameSession_getLevelData_WASM");
extern fn int gameSession_isContinuousSession_WASM(CppPtr cppPtr) @wasm("env", "GameSession_isContinuousSession_WASM");
extern fn uint gameSession_getGameTypeName_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameSession_getGameTypeName_WASM");
extern fn int gameSession_isRestoredFromSave_WASM(CppPtr cppPtr) @wasm("env", "GameSession_isRestoredFromSave_WASM");

// ===============================

// class GameState

extern fn CppPtr gameState_getGameObject_WASM(CppPtr cppPtr, uint objectNameHash) @wasm("env", "GameState_getGameObject_WASM");
extern fn CppPtr gameState_getGameObjectFromRenderable_WASM(CppPtr cppPtr, CppPtr renderableCppPtr) @wasm("env", "GameState_getGameObjectFromRenderable_WASM");
extern fn void gameState_createGameObject_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameState_createGameObject_WASM");
extern fn void gameState_createGameObjectWithStartTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameState_createGameObjectWithStartTransform_WASM");
extern fn void gameState_createGameObjectWithSpawnPointIndex_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameState_createGameObjectWithSpawnPointIndex_WASM");
extern fn void gameState_createGameObjectWithSpawnPointName_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameState_createGameObjectWithSpawnPointName_WASM");
extern fn void gameState_createGameObjectWithParameters_WASM(CppPtr cppPtr, CppPtr paramsCppPtr, bool propagate) @wasm("env", "GameState_createGameObjectWithParameters_WASM");
extern fn void gameState_destroyGameObject_WASM(CppPtr cppPtr, uint objectNameHash, bool propagate, bool destroyImmediately) @wasm("env", "GameState_destroyGameObject_WASM");
extern fn bool gameState_hasGameObject_WASM(CppPtr cppPtr, uint objectNameHash) @wasm("env", "GameState_hasGameObject_WASM");
extern fn void gameState_setAvatarObject_WASM(CppPtr cppPtr, uint objectNameHash, int hostID) @wasm("env", "GameState_setAvatarObject_WASM");
extern fn void gameState_clearAvatarObject_WASM(CppPtr cppPtr, int hostID) @wasm("env", "GameState_clearAvatarObject_WASM");
extern fn uint gameState_getAvatarObjectByHostID_WASM(CppPtr cppPtr, int hostID) @wasm("env", "GameState_getAvatarObjectByHostID_WASM");
extern fn int gameState_getHostIDByAvatarObject_WASM(CppPtr cppPtr, uint avatarNameHash) @wasm("env", "GameState_getHostIDByAvatarObject_WASM");
extern fn void gameState_broadcastScriptMessage_WASM(CppPtr cppPtr, CppPtr senderCppPtr, char* msgBufferPtr, uint msgBufferLength) @wasm("env", "GameState_broadcastScriptMessage_WASM");
extern fn void gameState_sendScriptMessageToGameObject_WASM(CppPtr cppPtr, CppPtr senderCppPtr, char* receiverNameBufferPtr, uint receiverNameBufferLength, char* msgBufferPtr, uint msgBufferLength) @wasm("env", "GameState_sendScriptMessageToGameObject_WASM");
extern fn uint gameState_generateGameObjectName_WASM(CppPtr cppPtr, char* prefixBufferPtr, uint prefixBufferLength, int randomPartLength, char* resultBufferPtr, uint resultBufferLength) @wasm("env", "GameState_generateGameObjectName_WASM");

// ===============================

// class LevelData

// extern fn ulong levelData_getDataBlockManager_WASM(CppPtr cppPtr) @wasm("env", "LevelData_getDataBlockManager_WASM");

// ===============================

// class LevelDataBlockManager

// extern fn ulong levelDataBlockManager_getDataBlock_WASM(CppPtr cppPtr, char* namePtr, uint nameLength) @wasm("env", "LevelDataBlockManager_getDataBlock_WASM");
// extern fn ulong levelDataBlockManager_addDataBlock_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, uint bufferSize) @wasm("env", "LevelDataBlockManager_addDataBlock_WASM");
// extern fn ulong levelDataBlockManager_addDataBlockIfDoesNotExist_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, uint bufferSize) @wasm("env", "LevelDataBlockManager_addDataBlockIfDoesNotExist_WASM");
// extern fn ulong levelDataBlockManager_getMutableDataBlock_WASM(CppPtr cppPtr, char* namePtr, uint nameLength) @wasm("env", "LevelDataBlockManager_getMutableDataBlock_WASM");
// extern fn int levelDataBlockManager_hasDataBlock_WASM(CppPtr cppPtr, char* namePtr, uint nameLength) @wasm("env", "LevelDataBlockManager_hasDataBlock_WASM");

// ===============================

// class LevelDataBlock

// extern fn uint levelDataBlock_getReadBuffer_WASM(CppPtr cppPtr, u32) [*c]const u8; pub extern "env" fn LevelDataBlock_getChunkStartReadBufferPosition_WASM(cppPtr: basis.CppPtr* bufferSize, uint chunkIndex) @wasm("env", "LevelDataBlock_getReadBuffer_WASM");
// extern fn void levelDataBlock_setReadBufferPosition_WASM(CppPtr cppPtr, uint position) @wasm("env", "LevelDataBlock_setReadBufferPosition_WASM");
// extern fn char* levelDataBlock_getWriteBuffer_WASM(CppPtr cppPtr, uint* bufferSize) @wasm("env", "LevelDataBlock_getWriteBuffer_WASM");
// extern fn uint levelDataBlock_beginWritingChunk_WASM(CppPtr cppPtr) @wasm("env", "LevelDataBlock_beginWritingChunk_WASM");
// extern fn void levelDataBlock_finishWritingChunk_WASM(CppPtr cppPtr, uint position) @wasm("env", "LevelDataBlock_finishWritingChunk_WASM");
// extern fn uint levelDataBlock_getChunkCount_WASM(CppPtr cppPtr) @wasm("env", "LevelDataBlock_getChunkCount_WASM");

// ===============================

// class NavMeshRuntime

// extern fn bool navMeshRuntime_hasNavMesh_WASM(uint navMeshID) @wasm("env", "NavMeshRuntime_hasNavMesh_WASM");
// extern fn int navMeshRuntime_findPath_WASM(uint navMeshID, InteropVec3* startPoint, InteropVec3* endPoint, InteropNavMeshQueryFilter* filter, InteropVec3* pathArray, uint pathArraySize, uint* pathLength, float searchBoxSize) @wasm("env", "NavMeshRuntime_findPath_WASM");
// extern fn int navMeshRuntime_findClosestPointOnNavMesh_WASM(uint navMeshID, InteropVec3* center, InteropVec3* result, float searchBoxSize) @wasm("env", "NavMeshRuntime_findClosestPointOnNavMesh_WASM");
// extern fn int navMeshRuntime_findRandomPointAroundCircle_WASM(uint navMeshID, InteropVec3* center, float maxRadius, InteropVec3* result, float searchBoxSize) @wasm("env", "NavMeshRuntime_findRandomPointAroundCircle_WASM");
// extern fn int navMeshRuntime_overlapsNavMesh_WASM(uint navMeshID, InteropVec3* center, InteropNavMeshQueryFilter* filter, InteropVec3* searchBoxSize) @wasm("env", "NavMeshRuntime_overlapsNavMesh_WASM");
// extern fn uint navMeshRuntime_addObstacle_WASM(uint navMeshID, float radius, uint obstacleType, InteropVec3* initialPosition, InteropVec3* initialLinearVelocity) @wasm("env", "NavMeshRuntime_addObstacle_WASM");
// extern fn void navMeshRuntime_updateObstacle_WASM(uint navMeshID, uint obstacleID, InteropVec3* position, InteropVec3* linearVelocity) @wasm("env", "NavMeshRuntime_updateObstacle_WASM");
// extern fn void navMeshRuntime_removeObstacle_WASM(uint navMeshID, uint obstacleID) @wasm("env", "NavMeshRuntime_removeObstacle_WASM");

// ===============================

// class StreamingUtils

extern fn void streamingUtils_setStreamingPosition_WASM(float posX, float posY, float posZ) @wasm("env", "StreamingUtils_setStreamingPosition_WASM");
extern fn void streamingUtils_getStreamingPosition_WASM(char* valueBufferPtr, uint valueBufferLength) @wasm("env", "StreamingUtils_getStreamingPosition_WASM");
extern fn void streamingUtils_setStreamingPositionUpdateMode_WASM(int mode) @wasm("env", "StreamingUtils_setStreamingPositionUpdateMode_WASM");
extern fn int streamingUtils_getStreamingPositionUpdateMode_WASM() @wasm("env", "StreamingUtils_getStreamingPositionUpdateMode_WASM");

// ===============================

// class ScreenFade

extern fn int screenFade_isActive_WASM() @wasm("env", "ScreenFade_isActive_WASM");
extern fn void screenFade_fade_WASM(char fromR, char fromG, char fromB, char fromA, char toR, char toG, char toB, char toA, float duration) @wasm("env", "ScreenFade_fade_WASM");
extern fn void screenFade_fadeWithCallback_WASM(char fromR, char fromG, char fromB, char fromA, char toR, char toG, char toB, char toA, float duration, WasmFuncPtr callback) @wasm("env", "ScreenFade_fadeWithCallback_WASM");
extern fn void screenFade_setColor_WASM(char r, char g, char b, char a) @wasm("env", "ScreenFade_setColor_WASM");
extern fn void screenFade_clear_WASM() @wasm("env", "ScreenFade_clear_WASM");

// ===============================

// class StateMachine

extern fn void stateMachine_registerFlowState_WASM(IntPtr64 zigLibCppPtr_0, uint zigLibCppPtr_1, CppPtr cppPtr, char* namePtr, uint nameLength, IntPtr64 flowStateInterfacePtr, int flags, char* resultPtr) @wasm("env", "StateMachine_registerFlowState_WASM");
extern fn void stateMachine_setCallbacksForGroup_WASM(CppPtr cppPtr, char* groupNamePtr, uint groupNameLength, WasmFuncPtr enterCallback, WasmFuncPtr exitCallback) @wasm("env", "StateMachine_setCallbacksForGroup_WASM");
extern fn void stateMachine_clearCallbacksForGroup_WASM(CppPtr cppPtr, char* groupNamePtr, uint groupNameLength) @wasm("env", "StateMachine_clearCallbacksForGroup_WASM");

// ===============================

// class FlowState

extern fn void flowState_startTransition_WASM(IntPtr64 thisPtr_0, uint thisPtr_1, char* name, uint nameLength) @wasm("env", "FlowState_startTransition_WASM");
extern fn void flowState_subscribeToMessageCategory_WASM(IntPtr64 thisPtr_0, uint thisPtr_1, int cat) @wasm("env", "FlowState_subscribeToMessageCategory_WASM");
extern fn CppPtr flowState_allocMsgParams_WASM(IntPtr64 thisPtr_0, uint thisPtr_1) @wasm("env", "FlowState_allocMsgParams_WASM");
extern fn void flowState_sendMessage_WASM(IntPtr64 thisPtr_0, uint thisPtr_1, int message, CppPtr parameters) @wasm("env", "FlowState_sendMessage_WASM");
extern fn CppPtr flowState_getClient_WASM(IntPtr64 thisPtr_0, uint thisPtr_1) @wasm("env", "FlowState_getClient_WASM");
extern fn CppPtr flowState_getServer_WASM(IntPtr64 thisPtr_0, uint thisPtr_1) @wasm("env", "FlowState_getServer_WASM");

// ===============================

// class DebugOverlay

extern fn int debugOverlay_isVisible_WASM() @wasm("env", "DebugOverlay_isVisible_WASM");
// extern fn void debugOverlay_setImGuiMenuBarCallbackEnabled_WASM(int enabled) @wasm("env", "DebugOverlay_setImGuiMenuBarCallbackEnabled_WASM");
// extern fn void debugOverlay_setImGuiCallbackEnabled_WASM(int enabled) @wasm("env", "DebugOverlay_setImGuiCallbackEnabled_WASM");
extern fn void debugOverlay_debugTrace_WASM(char* data, uint dataLength) @wasm("env", "DebugOverlay_debugTrace_WASM");
extern fn void debugOverlay_debugWarning_WASM(char* data, uint dataLength) @wasm("env", "DebugOverlay_debugWarning_WASM");
extern fn int debugOverlay_areDebugObjectWindowKeysPressed_WASM() @wasm("env", "DebugOverlay_areDebugObjectWindowKeysPressed_WASM");
// extern fn void debugOverlay_showDebugActionAtPosition_WASM(InteropVec3* position, InteropVec3* surfaceNormal) @wasm("env", "DebugOverlay_showDebugActionAtPosition_WASM");
extern fn void debugOverlay_addDebugSpawnableObjectType_WASM(char* objectTypePtr, uint objectTypeLength, float distanceFromSurface) @wasm("env", "DebugOverlay_addDebugSpawnableObjectType_WASM");

// ===============================

// class Editor

extern fn void editor_printInfo_WASM(char* data, uint dataLength) @wasm("env", "Editor_printInfo_WASM");
extern fn void editor_printWarning_WASM(char* data, uint dataLength) @wasm("env", "Editor_printWarning_WASM");
extern fn void editor_printError_WASM(char* data, uint dataLength) @wasm("env", "Editor_printError_WASM");
extern fn CppPtr editor_getEditorCamera_WASM() @wasm("env", "Editor_getEditorCamera_WASM");

// ===============================

// class ImGui

extern fn int imGui_begin_WASM(char* namePtr, uint nameLength, int flags) @wasm("env", "ImGui_begin_WASM");
// extern fn int imGui_beginEx_WASM(InteropString* name, bool* p_open, int flags) @wasm("env", "ImGui_beginEx_WASM");
extern fn void imGui_end_WASM() @wasm("env", "ImGui_end_WASM");
extern fn int imGui_beginMenu_WASM(char* namePtr, uint nameLength, int enabled) @wasm("env", "ImGui_beginMenu_WASM");
extern fn void imGui_endMenu_WASM() @wasm("env", "ImGui_endMenu_WASM");
extern fn int imGui_menuItem_WASM(char* label, uint labelLength, int selected, int enabled) @wasm("env", "ImGui_menuItem_WASM");
extern fn void imGui_openPopup_WASM(char* idPtr, uint idLength, int popupFlags) @wasm("env", "ImGui_openPopup_WASM");
extern fn int imGui_beginPopup_WASM(char* idPtr, uint idLength, int flags) @wasm("env", "ImGui_beginPopup_WASM");
extern fn void imGui_endPopup_WASM() @wasm("env", "ImGui_endPopup_WASM");
extern fn void imGui_pushStyleColor_WASM(int idx, float r, float g, float b) @wasm("env", "ImGui_pushStyleColor_WASM");
extern fn void imGui_popStyleColor_WASM(int count) @wasm("env", "ImGui_popStyleColor_WASM");
extern fn void imGui_separator_WASM() @wasm("env", "ImGui_separator_WASM");
extern fn void imGui_text_WASM(char* textPtr, uint textLength) @wasm("env", "ImGui_text_WASM");
extern fn void imGui_textColored_WASM(float r, float g, float b, char* textPtr, uint textLength) @wasm("env", "ImGui_textColored_WASM");
extern fn void imGui_sameline_WASM(float offsetFromStartX, float spacingW) @wasm("env", "ImGui_sameline_WASM");
extern fn int imGui_collapsingHeader_WASM(char* labelPtr, uint labelLength, int flags) @wasm("env", "ImGui_collapsingHeader_WASM");
extern fn int imGui_button_WASM(char* labelPtr, uint labelLength, float sizeX, float sizeY) @wasm("env", "ImGui_button_WASM");
extern fn int imGui_isItemHovered_WASM(int flags) @wasm("env", "ImGui_isItemHovered_WASM");
extern fn void imGui_setTooltip_WASM(char* textPtr, uint textLength) @wasm("env", "ImGui_setTooltip_WASM");
extern fn void imGui_endTooltip_WASM() @wasm("env", "ImGui_endTooltip_WASM");
extern fn void imGui_setNextWindowPos_WASM(float posX, float posY, int cond, float pivotX, float pivotY) @wasm("env", "ImGui_setNextWindowPos_WASM");
extern fn void imGui_setNextWindowSize_WASM(float sizeX, float sizeY, int cond) @wasm("env", "ImGui_setNextWindowSize_WASM");
extern fn void imGui_setNextWindowBgAlpha_WASM(float alpha) @wasm("env", "ImGui_setNextWindowBgAlpha_WASM");
extern fn int imGui_beginListBox_WASM(char* labelPtr, uint labelLength, float sizeX, float sizeY) @wasm("env", "ImGui_beginListBox_WASM");
extern fn void imGui_endListBox_WASM() @wasm("env", "ImGui_endListBox_WASM");
extern fn float imGui_getScrollX_WASM() @wasm("env", "ImGui_getScrollX_WASM");
extern fn float imGui_getScrollY_WASM() @wasm("env", "ImGui_getScrollY_WASM");
extern fn void imGui_setScrollX_WASM(float scrollX) @wasm("env", "ImGui_setScrollX_WASM");
extern fn void imGui_setScrollY_WASM(float scrollY) @wasm("env", "ImGui_setScrollY_WASM");
extern fn float imGui_getScrollMaxX_WASM() @wasm("env", "ImGui_getScrollMaxX_WASM");
extern fn float imGui_getScrollMaxY_WASM() @wasm("env", "ImGui_getScrollMaxY_WASM");
extern fn void imGui_setScrollHereX_WASM(float centerXRatio) @wasm("env", "ImGui_setScrollHereX_WASM");
extern fn void imGui_setScrollHereY_WASM(float centerYRatio) @wasm("env", "ImGui_setScrollHereY_WASM");
extern fn void imGui_setScrollFromPosX_WASM(float localX, float centerXRatio) @wasm("env", "ImGui_setScrollFromPosX_WASM");
extern fn void imGui_setScrollFromPosY_WASM(float localY, float centerYRatio) @wasm("env", "ImGui_setScrollFromPosY_WASM");

// ===============================

// class GameObjectCreationParameters

extern fn CppPtr gameObjectCreationParameters_newParams_WASM() @wasm("env", "GameObjectCreationParameters_newParams_WASM");
extern fn ulong gameObjectCreationParameters_newParamsWithNameAndType_WASM(char* namePtr, uint nameLength, char* typePtr, uint typeLength) @wasm("env", "GameObjectCreationParameters_newParamsWithNameAndType_WASM");
extern fn void gameObjectCreationParameters_deleteParams_WASM(CppPtr cppPtr) @wasm("env", "GameObjectCreationParameters_deleteParams_WASM");
extern fn void gameObjectCreationParameters_setStartTransform_WASM(CppPtr cppPtr, char* valueBufferPtr, uint valueBufferLength) @wasm("env", "GameObjectCreationParameters_setStartTransform_WASM");
extern fn void gameObjectCreationParameters_setPropertyBundlePath_WASM(CppPtr cppPtr, char* pathPtr, uint pathLength) @wasm("env", "GameObjectCreationParameters_setPropertyBundlePath_WASM");

// ===============================

// class OSUtility

// extern fn int osUtility_writeStringToClipboard_WASM(InteropString* str) @wasm("env", "OSUtility_writeStringToClipboard_WASM");

// ===============================

// class ExposedPropertyLayoutReader

// extern fn void exposedPropertyLayoutReader_init_WASM(CppPtr cppPtr, int version) @wasm("env", "ExposedPropertyLayoutReader_init_WASM");
// extern fn void exposedPropertyLayoutReader_processProperty_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, int propertyType, char* serializedDefaultValue, uint serializedDefaultValueLength, int versionAdded, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processProperty_WASM");
// extern fn void exposedPropertyLayoutReader_processString_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, InteropString* defaultValue, int versionAdded, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processString_WASM");
// extern fn void exposedPropertyLayoutReader_processResourceRef_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, int resourceTypeID, InteropString* defaultValue, int versionAdded, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processResourceRef_WASM");
// extern fn void exposedPropertyLayoutReader_processButton_WASM(CppPtr cppPtr, InteropString* actionID, InteropString* actionName, InteropString* buttonText, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processButton_WASM");
// extern fn void exposedPropertyLayoutReader_processCategory_WASM(CppPtr cppPtr, InteropString* categoryName, InteropString* displayName, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processCategory_WASM");
// extern fn void exposedPropertyLayoutReader_processEnum_WASM(CppPtr cppPtr, char* namePtr, uint nameLength, uint defaultValue, InteropString* enumValueNames, uint* enumValueIntegrals, uint valueCount, int versionAdded, InteropString* options) @wasm("env", "ExposedPropertyLayoutReader_processEnum_WASM");
// extern fn void exposedPropertyLayoutReader_allPropertiesProcessed_WASM(CppPtr cppPtr) @wasm("env", "ExposedPropertyLayoutReader_allPropertiesProcessed_WASM");

// ===============================

// class ZigAngelScriptTypeRegistration

extern fn void zigAngelScriptTypeRegistration_registerEnumType_WASM(CppPtr cppPtr, char* typeNamePtr, uint typeNameLength) @wasm("env", "ZigAngelScriptTypeRegistration_registerEnumType_WASM");
extern fn void zigAngelScriptTypeRegistration_registerEnumValue_WASM(CppPtr cppPtr, char* typeNamePtr, uint typeNameLength, char* valueNamePtr, uint valueNameLength, int value) @wasm("env", "ZigAngelScriptTypeRegistration_registerEnumValue_WASM");

// ===============================

// class ZigAngelScriptComponentRegistration

extern fn void zigAngelScriptComponentRegistration_registerComponentType_WASM(CppPtr cppPtr, char* typeNamePtr, uint typeNameLength) @wasm("env", "ZigAngelScriptComponentRegistration_registerComponentType_WASM");
// extern fn void zigAngelScriptComponentRegistration_registerComponentMethod_WASM(CppPtr cppPtr, InteropString* declaration, ulong functionPtr) @wasm("env", "ZigAngelScriptComponentRegistration_registerComponentMethod_WASM");
// extern fn void zigAngelScriptComponentRegistration_registerComponentEventAutoComplete_WASM(CppPtr cppPtr, InteropString* declaration) @wasm("env", "ZigAngelScriptComponentRegistration_registerComponentEventAutoComplete_WASM");

// ===============================

// class AngelScriptUtils

// extern fn void angelScriptUtils_getStringRefConstIn_WASM(ulong p, InteropString* value) @wasm("env", "AngelScriptUtils_getStringRefConstIn_WASM");
// extern fn void angelScriptUtils_setStringRefOut_WASM(ulong p, InteropString* value) @wasm("env", "AngelScriptUtils_setStringRefOut_WASM");
// extern fn void angelScriptUtils_getGameObjectRefConstIn_WASM(ulong p, InteropString* value) @wasm("env", "AngelScriptUtils_getGameObjectRefConstIn_WASM");
// extern fn uint angelScriptUtils_getHashFromGameObjectRefConstIn_WASM(ulong p) @wasm("env", "AngelScriptUtils_getHashFromGameObjectRefConstIn_WASM");
// extern fn void angelScriptUtils_setGameObjectRefOut_WASM(ulong p, InteropString* value) @wasm("env", "AngelScriptUtils_setGameObjectRefOut_WASM");
// extern fn void angelScriptUtils_getColorRefConstIn_WASM(ulong p, InteropColor* value) @wasm("env", "AngelScriptUtils_getColorRefConstIn_WASM");
// extern fn void angelScriptUtils_setColorRefOut_WASM(ulong p, InteropColor* value) @wasm("env", "AngelScriptUtils_setColorRefOut_WASM");
// extern fn void angelScriptUtils_addRefToASFuncPtr_WASM(ulong funcPtr) @wasm("env", "AngelScriptUtils_addRefToASFuncPtr_WASM");
// extern fn void angelScriptUtils_releaseASFuncPtr_WASM(ulong funcPtr) @wasm("env", "AngelScriptUtils_releaseASFuncPtr_WASM");

// ===============================
