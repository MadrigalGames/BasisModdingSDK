// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::bindings::api;
import basis;
import basis::bindings @public;
import basis::binary_stream;
import basis::typeinfo;

// Public wrappers over the generated function pointers, which are @private.

const VEC3_SIZE = 3 * float::size;
const VEC4_SIZE = 4 * float::size;
const QUATERNION_SIZE = 4 * float::size;
const MAT43_SIZE = 4 * 3 * float::size;
const MAT4_SIZE = 4 * 4 * float::size;

// The callback is only used natively. Wasm modules get a dummy value and register
// through a host import.
fn void registerComponentType(
	ComponentRegCallback callback,
	InteropTypedPtr zigLibCppPtr,
	InteropString* typeName,
	uint typeNameHash,
	InteropString* contextTypeName,
	uint updateSortingKey,
	IntPtr64 factoryInterfacePtr,
	uint flags)
{
	$if env::WASM:
		basis::bindings::componentRegistrationCallback_WASM(
			zigLibCppPtr.ptr,
			zigLibCppPtr.type,
			typeName.ptr,
			typeName.len,
			typeNameHash,
			contextTypeName.ptr,
			contextTypeName.len,
			updateSortingKey,
			factoryInterfacePtr,
			flags);
	$else
		callback(zigLibCppPtr, typeName, typeNameHash, contextTypeName, updateSortingKey, factoryInterfacePtr, flags);
	$endif
}

//----------------------------------------------------

// class Core

fn bool core_isBound()
{
	$if env::WASM:
		return true;
	$else
		return basis::bindings::funcPtr_Core_showAssertDialog != null;
	$endif
}

fn int core_showAssertDialog(InteropString* message, InteropString* caption)
{
	$if env::WASM:
		return basis::bindings::core_showAssertDialog_WASM(message.ptr, message.len, caption.ptr, caption.len);
	$else
		return basis::bindings::funcPtr_Core_showAssertDialog(message, caption);
	$endif
}

fn char* core_heapAlloc(ulong len, ulong alignment)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_heapAlloc is not supported in wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_Core_heapAlloc(len, alignment);
	$endif
}

fn void core_heapFree(char* buf)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_heapFree is not supported in wasm.");
	$else
		basis::bindings::funcPtr_Core_heapFree(buf);
	$endif
}

fn void core_printOnHost(InteropString* str)
{
	$if env::WASM:
		basis::bindings::core_printOnHost_WASM(str.ptr, str.len);
	$else
		basis::bindings::funcPtr_Core_printOnHost(str);
	$endif
}

fn void core_beginProfilingSample(char* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_beginProfilingSample is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Core_beginProfilingSample(name);
	$endif
}

fn void core_endProfilingSample()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_endProfilingSample is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Core_endProfilingSample();
	$endif
}

fn void core_setProfilingCounter(char* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_setProfilingCounter is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Core_setProfilingCounter(name, value);
	$endif
}

fn void core_addProfilingCounter(char* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("core_addProfilingCounter is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Core_addProfilingCounter(name, value);
	$endif
}

fn ulong core_getRandomSeed()
{
	$if env::WASM:
		return basis::bindings::core_getRandomSeed_WASM();
	$else
		return basis::bindings::funcPtr_Core_getRandomSeed();
	$endif
}

// ===============================

// class App

fn CppPtr app_createApp(InteropTypedPtr zigLibCppPtr, IntPtr zigAppInterfacePtr)
{
	$if env::WASM:
		return basis::bindings::app_createApp_WASM(
			zigLibCppPtr.ptr,
			zigLibCppPtr.type,
			(IntPtr64)zigAppInterfacePtr,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_App_createApp(zigLibCppPtr, zigAppInterfacePtr);
	$endif
}

fn int app_getAppMode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getAppMode_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_App_getAppMode((uptr)cppPtr);
	$endif
}

fn CppPtr app_getClient(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getClient_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_App_getClient((uptr)cppPtr);
	$endif
}

fn CppPtr app_getServer(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getServer_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_App_getServer((uptr)cppPtr);
	$endif
}

fn void app_addInput(CppPtr cppPtr, ushort inputID, int inputType)
{
	$if env::WASM:
		basis::bindings::app_addInput_WASM(cppPtr, inputID, inputType);
	$else
		basis::bindings::funcPtr_App_addInput((uptr)cppPtr, inputID, inputType);
	$endif
}

fn uint app_getInputBufferSize(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getInputBufferSize_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_App_getInputBufferSize((uptr)cppPtr);
	$endif
}

fn void app_clearInputMappings(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::app_clearInputMappings_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_App_clearInputMappings((uptr)cppPtr);
	$endif
}

fn void app_mapInput(CppPtr cppPtr, ushort inputID, int source, char contextID, float valueMultiplier, int flags)
{
	$if env::WASM:
		basis::bindings::app_mapInput_WASM(cppPtr, inputID, source, contextID, valueMultiplier, flags);
	$else
		basis::bindings::funcPtr_App_mapInput((uptr)cppPtr, inputID, source, contextID, valueMultiplier, flags);
	$endif
}

fn void app_mapKeyboardInput(CppPtr cppPtr, ushort inputID, int keyCode, char contextID, int flags)
{
	$if env::WASM:
		basis::bindings::app_mapKeyboardInput_WASM(cppPtr, inputID, keyCode, contextID, flags);
	$else
		basis::bindings::funcPtr_App_mapKeyboardInput((uptr)cppPtr, inputID, keyCode, contextID, flags);
	$endif
}

fn void app_mapMouseButtonInput(CppPtr cppPtr, ushort inputID, int mouseButton, char contextID, int flags)
{
	$if env::WASM:
		basis::bindings::app_mapMouseButtonInput_WASM(cppPtr, inputID, mouseButton, contextID, flags);
	$else
		basis::bindings::funcPtr_App_mapMouseButtonInput((uptr)cppPtr, inputID, mouseButton, contextID, flags);
	$endif
}

fn void app_mapGamepadButtonInput(CppPtr cppPtr, ushort inputID, int gamepadButton, char contextID, int flags)
{
	$if env::WASM:
		basis::bindings::app_mapGamepadButtonInput_WASM(cppPtr, inputID, gamepadButton, contextID, flags);
	$else
		basis::bindings::funcPtr_App_mapGamepadButtonInput((uptr)cppPtr, inputID, gamepadButton, contextID, flags);
	$endif
}

fn void app_registerMessage(CppPtr cppPtr, int message, int category)
{
	$if env::WASM:
		basis::bindings::app_registerMessage_WASM(cppPtr, message, category);
	$else
		basis::bindings::funcPtr_App_registerMessage((uptr)cppPtr, message, category);
	$endif
}

fn CppPtr app_getClientGameFlowStateMachine(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getClientGameFlowStateMachine_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_App_getClientGameFlowStateMachine((uptr)cppPtr);
	$endif
}

fn CppPtr app_getServerGameFlowStateMachine(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::app_getServerGameFlowStateMachine_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_App_getServerGameFlowStateMachine((uptr)cppPtr);
	$endif
}

fn void app_createAndLoadSPGame(CppPtr cppPtr, InteropString* gameName, InteropString* gameTypeName, InteropString* levelPath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount, int continuous, FP_void_IntPtr64_i32 callback, IntPtr64 callbackContext)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_createAndLoadSPGame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_createAndLoadSPGame((uptr)cppPtr, gameName, gameTypeName, levelPath, layers, layerCount, (uptr*)sessionObjects, sessionObjectCount, continuous, callback, (uptr)callbackContext);
	$endif
}

fn void app_createSPGame(CppPtr cppPtr, InteropString* gameName, InteropString* gameTypeName, int continuous, FP_void_IntPtr64_i32 callback, IntPtr64 callbackContext)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_createSPGame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_createSPGame((uptr)cppPtr, gameName, gameTypeName, continuous, callback, (uptr)callbackContext);
	$endif
}

fn void app_loadSPGame(CppPtr cppPtr, InteropString* levelPath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_loadSPGame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_loadSPGame((uptr)cppPtr, levelPath, layers, layerCount, (uptr*)sessionObjects, sessionObjectCount);
	$endif
}

fn int app_saveCurrentGame(CppPtr cppPtr, InteropString* saveGameFilePath, FP_void_IntPtr64_i32 callback, IntPtr64 callbackContext)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_saveCurrentGame is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_App_saveCurrentGame((uptr)cppPtr, saveGameFilePath, callback, (uptr)callbackContext);
	$endif
}

fn void app_registerSaveGameGlobalSystem(CppPtr cppPtr, int onClient, InteropString* key, IntPtr64 zigSystemPtr, int restoreAfterLevelLoad, int captureOnClient)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_registerSaveGameGlobalSystem is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_registerSaveGameGlobalSystem((uptr)cppPtr, onClient, key, (uptr)zigSystemPtr, restoreAfterLevelLoad, captureOnClient);
	$endif
}

fn void app_unregisterSaveGameGlobalSystem(CppPtr cppPtr, int onClient, InteropString* key)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_unregisterSaveGameGlobalSystem is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_unregisterSaveGameGlobalSystem((uptr)cppPtr, onClient, key);
	$endif
}

fn int app_captureSaveGameGlobalSystem(CppPtr cppPtr, int onClient, InteropString* key, char* buffer, uint bufferLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_captureSaveGameGlobalSystem is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_App_captureSaveGameGlobalSystem((uptr)cppPtr, onClient, key, buffer, bufferLength);
	$endif
}

fn int app_restoreSaveGameGlobalSystem(CppPtr cppPtr, int onClient, InteropString* key, InteropString* text)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_restoreSaveGameGlobalSystem is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_App_restoreSaveGameGlobalSystem((uptr)cppPtr, onClient, key, text);
	$endif
}

fn void app_loadSPSaveGame(CppPtr cppPtr, InteropString* saveGameFilePath, InteropString* layers, uint layerCount, ulong* sessionObjects, uint sessionObjectCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_loadSPSaveGame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_loadSPSaveGame((uptr)cppPtr, saveGameFilePath, layers, layerCount, (uptr*)sessionObjects, sessionObjectCount);
	$endif
}

fn void app_leaveGame(CppPtr cppPtr, int alsoDisconnectFromServer, FP_void_IntPtr64_i32 callback, IntPtr64 callbackContext)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_leaveGame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_App_leaveGame((uptr)cppPtr, alsoDisconnectFromServer, callback, (uptr)callbackContext);
	$endif
}

fn int app_isLocalServerRunning()
{
	$if env::WASM:
		return basis::bindings::app_isLocalServerRunning_WASM();
	$else
		return basis::bindings::funcPtr_App_isLocalServerRunning();
	$endif
}

fn int app_isServerThreadRunning()
{
	$if env::WASM:
		return basis::bindings::app_isServerThreadRunning_WASM();
	$else
		return basis::bindings::funcPtr_App_isServerThreadRunning();
	$endif
}

fn int app_hasCommandLineParameter(InteropString* parameter)
{
	$if env::WASM:
		return basis::bindings::app_hasCommandLineParameter_WASM(parameter.ptr, parameter.len);
	$else
		return basis::bindings::funcPtr_App_hasCommandLineParameter(parameter);
	$endif
}

fn void app_getCommandLineParameter(InteropString* parameter, InteropString* value)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::app_getCommandLineParameter_WASM(parameter.ptr, parameter.len, tempMemory.ptr, (uint)tempMemory.len);
		value.ptr = tempMemory.ptr;
		value.len = length;
	$else
		basis::bindings::funcPtr_App_getCommandLineParameter(parameter, value);
	$endif
}

fn CppPtr app_getConfigOptions()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("app_getConfigOptions is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_App_getConfigOptions();
	$endif
}

// ===============================

// class ModController

fn CppPtr modController_createModController(InteropTypedPtr zigLibCppPtr, IntPtr zigModControllerInterfacePtr)
{
	$if env::WASM:
		return basis::bindings::mod_createModController_WASM(zigLibCppPtr.ptr, zigLibCppPtr.type, (IntPtr64)zigModControllerInterfacePtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_ModController_createModController(zigLibCppPtr, (uptr)zigModControllerInterfacePtr);
	$endif
}

fn int modController_getAppMode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::mod_getAppMode_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_ModController_getAppMode((uptr)cppPtr);
	$endif
}

fn CppPtr modController_getClient(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::mod_getClient_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_ModController_getClient((uptr)cppPtr);
	$endif
}

fn CppPtr modController_getServer(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::mod_getServer_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_ModController_getServer((uptr)cppPtr);
	$endif
}

fn void modController_registerMessage(CppPtr cppPtr, int message, int category)
{
	$if env::WASM:
		basis::bindings::mod_registerMessage_WASM(cppPtr, message, category);
	$else
		basis::bindings::funcPtr_ModController_registerMessage((uptr)cppPtr, message, category);
	$endif
}

// ===============================

// class Client

fn int client_getHostID(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getHostID_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Client_getHostID((uptr)cppPtr);
	$endif
}

fn CppPtr client_getRenderer(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getRenderer_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_getRenderer((uptr)cppPtr);
	$endif
}

fn CppPtr client_getGameSession(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getGameSession_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_getGameSession((uptr)cppPtr);
	$endif
}

fn CppPtr client_getGameState(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getGameState_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_getGameState((uptr)cppPtr);
	$endif
}

fn CppPtr client_getPhysicsEnginePtr(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getPhysicsEnginePtr_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_getPhysicsEnginePtr((uptr)cppPtr);
	$endif
}

fn CppPtr client_getPrimaryPhysicsScene(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getPrimaryPhysicsScene_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_getPrimaryPhysicsScene((uptr)cppPtr);
	$endif
}

fn double client_getInterpolationFactor(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_getInterpolationFactor_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Client_getInterpolationFactor((uptr)cppPtr);
	$endif
}

fn CppPtr client_createMessageNode(InteropTypedPtr zigLibCppPtr, CppPtr cppPtr, InteropString* messageNodeName, IntPtr zigNodePtr)
{
	$if env::WASM:
		return basis::bindings::client_createMessageNode_WASM(
			zigLibCppPtr.ptr,
			zigLibCppPtr.type,
			cppPtr,
			messageNodeName.ptr,
			messageNodeName.len,
			(IntPtr64)zigNodePtr,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_Client_createMessageNode(zigLibCppPtr, (uptr)cppPtr, messageNodeName, zigNodePtr);
	$endif
}

fn ulong client_addRPCListener(CppPtr cppPtr, ulong onRPCReceivedPtr, ulong userData)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("client_addRPCListener is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_Client_addRPCListener((uptr)cppPtr, (uptr)onRPCReceivedPtr, (uptr)userData);
	$endif
}

fn void client_removeRPCListener(CppPtr cppPtr, ulong listenerPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("client_removeRPCListener is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Client_removeRPCListener((uptr)cppPtr, (uptr)listenerPtr);
	$endif
}

fn void client_sendNetworkMessageToHostID(CppPtr cppPtr, char* data, uint dataLength, bool reliable, int hostID)
{
	$if env::WASM:
		basis::bindings::client_sendNetworkMessageToHostID_WASM(cppPtr, data, dataLength, reliable, hostID);
	$else
		basis::bindings::funcPtr_Client_sendNetworkMessageToHostID((uptr)cppPtr, data, dataLength, (reliable ? 1 : 0), hostID);
	$endif
}

fn void client_sendNetworkMessageToPeer(CppPtr cppPtr, char* data, uint dataLength, bool reliable, CppPtr peerCppPtr)
{
	$if env::WASM:
		basis::bindings::client_sendNetworkMessageToPeer_WASM(cppPtr, data, dataLength, reliable, peerCppPtr);
	$else
		basis::bindings::funcPtr_Client_sendNetworkMessageToPeer((uptr)cppPtr, data, dataLength, (reliable ? 1 : 0), (uptr)peerCppPtr);
	$endif
}

fn int client_isConnected(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::client_isConnected_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Client_isConnected((uptr)cppPtr);
	$endif
}

// ===============================

// class Server

fn CppPtr server_getGameSession(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::server_getGameSession_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Server_getGameSession((uptr)cppPtr);
	$endif
}

fn CppPtr server_getGameState(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::server_getGameState_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Server_getGameState((uptr)cppPtr);
	$endif
}

fn CppPtr server_getPhysicsEnginePtr(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::server_getPhysicsEnginePtr_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Server_getPhysicsEnginePtr((uptr)cppPtr);
	$endif
}

fn CppPtr server_getPrimaryPhysicsScene(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::server_getPrimaryPhysicsScene_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Server_getPrimaryPhysicsScene((uptr)cppPtr);
	$endif
}

fn CppPtr server_createMessageNode(InteropTypedPtr zigLibCppPtr, CppPtr cppPtr, InteropString* messageNodeName, IntPtr zigNodePtr)
{
	$if env::WASM:
		return basis::bindings::server_createMessageNode_WASM(
			zigLibCppPtr.ptr,
			zigLibCppPtr.type,
			cppPtr,
			messageNodeName.ptr,
			messageNodeName.len,
			(IntPtr64)zigNodePtr,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_Server_createMessageNode(zigLibCppPtr, (uptr)cppPtr, messageNodeName, zigNodePtr);
	$endif
}

fn ulong server_addRPCListener(CppPtr cppPtr, ulong onRPCReceivedPtr, ulong userData)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("server_addRPCListener is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_Server_addRPCListener((uptr)cppPtr, (uptr)onRPCReceivedPtr, (uptr)userData);
	$endif
}

fn void server_removeRPCListener(CppPtr cppPtr, ulong listenerPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("server_removeRPCListener is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Server_removeRPCListener((uptr)cppPtr, (uptr)listenerPtr);
	$endif
}

fn void server_sendNetworkMessageToHostID(CppPtr cppPtr, char* data, uint dataLength, bool reliable, int hostID)
{
	$if env::WASM:
		basis::bindings::server_sendNetworkMessageToHostID_WASM(cppPtr, data, dataLength, reliable, hostID);
	$else
		basis::bindings::funcPtr_Server_sendNetworkMessageToHostID((uptr)cppPtr, data, dataLength, (reliable ? 1 : 0), hostID);
	$endif
}

fn void server_sendNetworkMessageToPeer(CppPtr cppPtr, char* data, uint dataLength, bool reliable, CppPtr peerCppPtr)
{
	$if env::WASM:
		basis::bindings::server_sendNetworkMessageToPeer_WASM(cppPtr, data, dataLength, reliable, peerCppPtr);
	$else
		basis::bindings::funcPtr_Server_sendNetworkMessageToPeer((uptr)cppPtr, data, dataLength, (reliable ? 1 : 0), (uptr)peerCppPtr);
	$endif
}

fn void server_endGameSession(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::server_endGameSession_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Server_endGameSession((uptr)cppPtr);
	$endif
}

// ===============================

// class CommandPrompt

fn void commandPrompt_parseCommand(InteropString* command)
{
	$if env::WASM:
		basis::bindings::commandPrompt_parseCommand_WASM(command.ptr, command.len);
	$else
		basis::bindings::funcPtr_CommandPrompt_parseCommand(command);
	$endif
}

fn void commandPrompt_registerIntValue(InteropString* nameSpace, InteropString* name, FP_void_i32 setCallback, FP_i32 getCallback, int onServer, InteropString* helpText)
{
	$if env::WASM:
		IntPtr setCallbackIntPtr = (IntPtr)setCallback;
		IntPtr getCallbackIntPtr = (IntPtr)getCallback;
		basis::bindings::commandPrompt_registerIntValue_WASM(
			nameSpace.ptr,
			nameSpace.len,
			name.ptr,
			name.len,
			(WasmFuncPtr)setCallbackIntPtr,
			(WasmFuncPtr)getCallbackIntPtr,
			onServer,
			helpText.ptr,
			helpText.len,
		);
	$else
		basis::bindings::funcPtr_CommandPrompt_registerIntValue(nameSpace, name, setCallback, getCallback, onServer, helpText);
	$endif
}

fn void commandPrompt_registerFloatValue(InteropString* nameSpace, InteropString* name, FP_void_f32 setCallback, FP_f32 getCallback, int onServer, InteropString* helpText)
{
	$if env::WASM:
		IntPtr setCallbackIntPtr = (IntPtr)setCallback;
		IntPtr getCallbackIntPtr = (IntPtr)getCallback;
		basis::bindings::commandPrompt_registerFloatValue_WASM(
			nameSpace.ptr,
			nameSpace.len,
			name.ptr,
			name.len,
			(WasmFuncPtr)setCallbackIntPtr,
			(WasmFuncPtr)getCallbackIntPtr,
			onServer,
			helpText.ptr,
			helpText.len,
		);
	$else
		basis::bindings::funcPtr_CommandPrompt_registerFloatValue(nameSpace, name, setCallback, getCallback, onServer, helpText);
	$endif
}

fn void commandPrompt_registerBoolValue(InteropString* nameSpace, InteropString* name, FP_void_bool setCallback, FP_bool getCallback, int onServer, InteropString* helpText)
{
	$if env::WASM:
		IntPtr setCallbackIntPtr = (IntPtr)setCallback;
		IntPtr getCallbackIntPtr = (IntPtr)getCallback;
		basis::bindings::commandPrompt_registerBoolValue_WASM(
			nameSpace.ptr,
			nameSpace.len,
			name.ptr,
			name.len,
			(WasmFuncPtr)setCallbackIntPtr,
			(WasmFuncPtr)getCallbackIntPtr,
			onServer,
			helpText.ptr,
			helpText.len,
		);
	$else
		basis::bindings::funcPtr_CommandPrompt_registerBoolValue(nameSpace, name, setCallback, getCallback, onServer, helpText);
	$endif
}

fn void commandPrompt_registerFunction(InteropString* nameSpace, InteropString* name, FP_void callback, int* paramTypes, uint paramCount, int onServer, InteropString* helpText)
{
	$if env::WASM:
		IntPtr callbackIntPtr = (IntPtr)callback;
		char* paramTypesBytes = (char*)&paramTypes[0];

		basis::bindings::commandPrompt_registerFunction_WASM(
			nameSpace.ptr,
			nameSpace.len,
			name.ptr,
			name.len,
			(WasmFuncPtr)callbackIntPtr,
			paramTypesBytes,
			paramCount,
			onServer,
			helpText.ptr,
			helpText.len,
		);
	$else
		basis::bindings::funcPtr_CommandPrompt_registerFunction(nameSpace, name, callback, paramTypes, paramCount, onServer, helpText);
	$endif
}

fn void commandPrompt_unregister(InteropString* nameSpace, InteropString* name)
{
	$if env::WASM:
		basis::bindings::commandPrompt_unregister_WASM(nameSpace.ptr, nameSpace.len, name.ptr, name.len);
	$else
		basis::bindings::funcPtr_CommandPrompt_unregister(nameSpace, name);
	$endif
}

fn void commandPrompt_outputLine(InteropString* line)
{
	$if env::WASM:
		basis::bindings::commandPrompt_outputLine_WASM(line.ptr, line.len);
	$else
		basis::bindings::funcPtr_CommandPrompt_outputLine(line);
	$endif
}

fn void commandPrompt_outputErrorLine(InteropString* line)
{
	$if env::WASM:
		basis::bindings::commandPrompt_outputErrorLine_WASM(line.ptr, line.len);
	$else
		basis::bindings::funcPtr_CommandPrompt_outputErrorLine(line);
	$endif
}

fn int commandPrompt_getIntParameter()
{
	$if env::WASM:
		return basis::bindings::commandPrompt_getIntParameter_WASM();
	$else
		return basis::bindings::funcPtr_CommandPrompt_getIntParameter();
	$endif
}

fn float commandPrompt_getFloatParameter()
{
	$if env::WASM:
		return basis::bindings::commandPrompt_getFloatParameter_WASM();
	$else
		return basis::bindings::funcPtr_CommandPrompt_getFloatParameter();
	$endif
}

fn int commandPrompt_getBoolParameter()
{
	$if env::WASM:
		return basis::bindings::commandPrompt_getBoolParameter_WASM();
	$else
		return basis::bindings::funcPtr_CommandPrompt_getBoolParameter();
	$endif
}

fn void commandPrompt_getStringParameter(InteropString* str)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("commandPrompt_getStringParameter is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CommandPrompt_getStringParameter(str);
	$endif
}

// ===============================

// class ConfigOptions

fn void configOptions_addString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_addString is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_addString((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_addFloat(CppPtr cppPtr, InteropString* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_addFloat is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_addFloat((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_addInteger(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_addInteger is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_addInteger((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_addBool(CppPtr cppPtr, InteropString* name, bool value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_addBool is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_addBool((uptr)cppPtr, name, (value ? 1 : 0));
	$endif
}

fn void configOptions_getString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_getString is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_getString((uptr)cppPtr, name, value);
	$endif
}

fn float configOptions_getFloat(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_getFloat is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_ConfigOptions_getFloat((uptr)cppPtr, name);
	$endif
}

fn int configOptions_getInteger(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_getInteger is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ConfigOptions_getInteger((uptr)cppPtr, name);
	$endif
}

fn bool configOptions_getBool(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_getBool is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_ConfigOptions_getBool((uptr)cppPtr, name) != 0;
	$endif
}

fn void configOptions_setString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_setString is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_setString((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_setFloat(CppPtr cppPtr, InteropString* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_setFloat is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_setFloat((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_setInteger(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_setInteger is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_setInteger((uptr)cppPtr, name, value);
	$endif
}

fn void configOptions_setBool(CppPtr cppPtr, InteropString* name, bool value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_setBool is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_setBool((uptr)cppPtr, name, (value ? 1 : 0));
	$endif
}

fn bool configOptions_hasString(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_hasString is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_ConfigOptions_hasString((uptr)cppPtr, name) != 0;
	$endif
}

fn bool configOptions_hasFloat(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_hasFloat is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_ConfigOptions_hasFloat((uptr)cppPtr, name) != 0;
	$endif
}

fn bool configOptions_hasInteger(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_hasInteger is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_ConfigOptions_hasInteger((uptr)cppPtr, name) != 0;
	$endif
}

fn bool configOptions_hasBool(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_hasBool is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_ConfigOptions_hasBool((uptr)cppPtr, name) != 0;
	$endif
}

fn void configOptions_save(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("configOptions_save is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ConfigOptions_save((uptr)cppPtr);
	$endif
}

// ===============================

// class PlayerController

fn ulong playerController_getClient(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_getClient is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PlayerController_getClient(thisPtr);
	$endif
}

fn ulong playerController_getServer(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_getServer is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PlayerController_getServer(thisPtr);
	$endif
}

fn float playerController_getInputRange(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_getInputRange is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PlayerController_getInputRange(thisPtr, inputID);
	$endif
}

fn bool playerController_getInputState(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_getInputState is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_PlayerController_getInputState(thisPtr, inputID) != 0;
	$endif
}

fn bool playerController_getInputAction(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_getInputAction is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_PlayerController_getInputAction(thisPtr, inputID) != 0;
	$endif
}

fn void playerController_subscribeToMessageCategory(InteropTypedPtr thisPtr, int cat)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_subscribeToMessageCategory is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PlayerController_subscribeToMessageCategory(thisPtr, cat);
	$endif
}

fn ulong playerController_allocMsgParams(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_allocMsgParams is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PlayerController_allocMsgParams(thisPtr);
	$endif
}

fn void playerController_sendMessage(InteropTypedPtr thisPtr, int message, ulong parameters)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("playerController_sendMessage is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PlayerController_sendMessage(thisPtr, message, (uptr)parameters);
	$endif
}

// ===============================

// class DebugDraw

fn void debugDraw_drawLine2D(int x1, int y1, int x2, int y2, InteropColor* color1, InteropColor* color2)
{
	$if env::WASM:
		const SIZE = 6 * 4;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(int, x1);
		stream.putInt(int, y1);
		stream.putInt(int, x2);
		stream.putInt(int, y2);
		stream.put(Color, *color1);
		stream.put(Color, *color2);

		basis::bindings::debugDraw_drawLine2D_WASM(&buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_DebugDraw_drawLine2D(x1, y1, x2, y2, color1, color2);
	$endif
}

fn void debugDraw_drawLine3D(InteropVec3* p1, InteropVec3* p2, InteropColor* color1, InteropColor* color2)
{
	$if env::WASM:
		const SIZE = (6 * float::size) + (2 * 4);
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *p1);
		stream.put(Vec3, *p2);
		stream.put(Color, *color1);
		stream.put(Color, *color2);

		basis::bindings::debugDraw_drawLine3D_WASM(&buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_DebugDraw_drawLine3D(p1, p2, color1, color2);
	$endif
}

fn void debugDraw_drawAxisCross(InteropVec3* point, float scale)
{
	$if env::WASM:
		basis::bindings::debugDraw_drawAxisCross_WASM(point.x, point.y, point.z, scale);
	$else
		basis::bindings::funcPtr_DebugDraw_drawAxisCross(point, scale);
	$endif
}

fn void debugDraw_drawSphere(InteropVec3* center, float radius, InteropColor* color, int pointCount)
{
	$if env::WASM:
		basis::bindings::debugDraw_drawSphere_WASM(center.x, center.y, center.z, radius, color.r, color.g, color.b, color.a, pointCount);
	$else
		basis::bindings::funcPtr_DebugDraw_drawSphere(center, radius, color, pointCount);
	$endif
}

fn void debugDraw_drawTriangle3D(InteropVec3* p1, InteropVec3* p2, InteropVec3* p3, InteropColor* color1, InteropColor* color2, InteropColor* color3)
{
	$if env::WASM:
		const SIZE = (9 * float::size) + (3 * 4);
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *p1);
		stream.put(Vec3, *p2);
		stream.put(Vec3, *p3);
		stream.put(Color, *color1);
		stream.put(Color, *color2);
		stream.put(Color, *color3);

		basis::bindings::debugDraw_drawTriangle3D_WASM(&buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_DebugDraw_drawTriangle3D(p1, p2, p3, color1, color2, color3);
	$endif
}

fn void debugDraw_drawString(InteropString* text, InteropVec3* worldPosition, InteropColor* color)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + 4;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *worldPosition);
		stream.put(Color, *color);

		basis::bindings::debugDraw_drawString_WASM(
			text.ptr,
			text.len,
			&buffer[0],
			SIZE,
		);
	$else
		basis::bindings::funcPtr_DebugDraw_drawString(text, worldPosition, color);
	$endif
}

fn void debugDraw_drawStringXY(InteropString* text, int x, int y, InteropColor* color, int pivot)
{
	$if env::WASM:
		const SIZE = 16;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(int, x);
		stream.putInt(int, y);
		stream.put(Color, *color);
		stream.putInt(int, pivot);

		basis::bindings::debugDraw_drawStringXY_WASM(
			text.ptr,
			text.len,
			&buffer[0],
			SIZE,
		);
	$else
		basis::bindings::funcPtr_DebugDraw_drawStringXY(text, x, y, color, pivot);
	$endif
}

// ===============================

// class GameObject

fn void gameObject_getName(CppPtr cppPtr, InteropString* str)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::gameObject_getName_WASM(cppPtr, tempMemory.ptr, (uint)tempMemory.len);
		str.ptr = tempMemory.ptr;
		str.len = length;
	$else
		basis::bindings::funcPtr_GameObject_getName((uptr)cppPtr, str);
	$endif
}

fn void gameObject_getType(CppPtr cppPtr, InteropString* str)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::gameObject_getType_WASM(cppPtr, tempMemory.ptr, (uint)tempMemory.len);
		str.ptr = tempMemory.ptr;
		str.len = length;
	$else
		basis::bindings::funcPtr_GameObject_getType((uptr)cppPtr, str);
	$endif
}

fn IntPtr gameObject_getComponentPtrByShortName(CppPtr cppPtr, InteropString* shortName)
{
	$if env::WASM:
		IntPtr64 hostPtr = basis::bindings::gameObject_getComponentPtrByShortName_WASM(cppPtr, shortName.ptr, shortName.len);
		return (IntPtr)hostPtr;
	$else
		return basis::bindings::funcPtr_GameObject_getComponentPtrByShortName((uptr)cppPtr, shortName);
	$endif
}

fn IntPtr gameObject_getComponentPtrByTypeName(CppPtr cppPtr, InteropString* typeName)
{
	$if env::WASM:
		IntPtr64 hostPtr = basis::bindings::gameObject_getComponentPtrByTypeName_WASM(cppPtr, typeName.ptr, typeName.len);
		return (IntPtr)hostPtr;
	$else
		return basis::bindings::funcPtr_GameObject_getComponentPtrByTypeName((uptr)cppPtr, typeName);
	$endif
}

fn void gameObject_addGameObjectMeshInstanceMapping(CppPtr cppPtr, CppPtr meshInstancePtr)
{
	$if env::WASM:
		basis::bindings::gameObject_addGameObjectMeshInstanceMapping_WASM(cppPtr, meshInstancePtr);
	$else
		basis::bindings::funcPtr_GameObject_addGameObjectMeshInstanceMapping((uptr)cppPtr, (uptr)meshInstancePtr);
	$endif
}

fn void gameObject_removeGameObjectMeshInstanceMapping(CppPtr cppPtr, CppPtr meshInstancePtr)
{
	$if env::WASM:
		basis::bindings::gameObject_removeGameObjectMeshInstanceMapping_WASM(cppPtr, meshInstancePtr);
	$else
		basis::bindings::funcPtr_GameObject_removeGameObjectMeshInstanceMapping((uptr)cppPtr, (uptr)meshInstancePtr);
	$endif
}

fn uint gameObject_getNameHash(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameObject_getNameHash_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameObject_getNameHash((uptr)cppPtr);
	$endif
}

fn int gameObject_getWorldTransform(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation)
{
	$if env::WASM:
		const SIZE = 7 * float::size;
		char[SIZE] buffer;

		int ret = basis::bindings::gameObject_getWorldTransform_WASM(cppPtr, &buffer[0], SIZE);
		if (ret == 0)
		{
			return ret;
		}
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		Quaternion q = stream.get(Quaternion);
		*position = v;
		*orientation = q;
		return ret;
	$else
		return basis::bindings::funcPtr_GameObject_getWorldTransform((uptr)cppPtr, position, orientation);
	$endif
}

fn int gameObject_setWorldTransform(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation, bool teleport)
{
	$if env::WASM:
		const SIZE = 8 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);
		stream.putBool(teleport);

		return basis::bindings::gameObject_setWorldTransform_WASM(cppPtr, &buffer[0], SIZE);
	$else
		return basis::bindings::funcPtr_GameObject_setWorldTransform((uptr)cppPtr, position, orientation, (teleport ? 1 : 0));
	$endif
}

fn int gameObject_setWorldTransformWithVelocities(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation, InteropVec3* linVel, InteropVec3* angVel, bool teleport)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("gameObject_setWorldTransformWithVelocities is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_GameObject_setWorldTransformWithVelocities((uptr)cppPtr, position, orientation, linVel, angVel, (teleport ? 1 : 0));
	$endif
}

fn int gameObject_getMeshComponentData(CppPtr cppPtr, InteropString* componentShortName, ulong* sceneNodePtr, ulong* meshPtr, ulong* meshInstancePtr)
{
	$if env::WASM:
		const SIZE = 3 * CppPtr::size;
		char[SIZE] buffer;

		int ret = basis::bindings::gameObject_getMeshComponentData_WASM(
			cppPtr,
			componentShortName.ptr,
			componentShortName.len,
			&buffer[0],
			SIZE,
		);
		if (ret == 0)
		{
			return ret;
		}

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*sceneNodePtr = stream.getInt(CppPtr);
		*meshPtr = stream.getInt(CppPtr);
		*meshInstancePtr = stream.getInt(CppPtr);

		return ret;
	$else
		return basis::bindings::funcPtr_GameObject_getMeshComponentData((uptr)cppPtr, componentShortName, (uptr*)sceneNodePtr, (uptr*)meshPtr, (uptr*)meshInstancePtr);
	$endif
}

fn int gameObject_getPhysicsActor(CppPtr cppPtr, ulong* actorCppPtr, uint* actorType)
{
	$if env::WASM:
		const SIZE = CppPtr::size + uint::size;
		char[SIZE] buffer;

		int ret = basis::bindings::gameObject_getPhysicsActor_WASM(cppPtr, &buffer[0], SIZE);
		if (ret == 0)
		{
			return ret;
		}

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*actorCppPtr = stream.getInt(CppPtr);
		*actorType = stream.getInt(uint);

		return ret;
	$else
		return basis::bindings::funcPtr_GameObject_getPhysicsActor((uptr)cppPtr, (uptr*)actorCppPtr, actorType);
	$endif
}

fn void gameObject_setGameTag(CppPtr cppPtr, uint tag)
{
	$if env::WASM:
		basis::bindings::gameObject_setGameTag_WASM(cppPtr, tag);
	$else
		basis::bindings::funcPtr_GameObject_setGameTag((uptr)cppPtr, tag);
	$endif
}

fn uint gameObject_getGameTag(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameObject_getGameTag_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameObject_getGameTag((uptr)cppPtr);
	$endif
}

fn CppPtr gameObject_getRenderSceneNode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameObject_getRenderSceneNode_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_GameObject_getRenderSceneNode((uptr)cppPtr);
	$endif
}

fn uint gameObject_getNavMeshObstacleIDs(CppPtr cppPtr, uint navMeshID, uint* outIDs, uint maxCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("gameObject_getNavMeshObstacleIDs is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_GameObject_getNavMeshObstacleIDs((uptr)cppPtr, navMeshID, outIDs, maxCount);
	$endif
}

// ===============================

// class ComponentContext

// In wasm the name is copied into temp memory, see getWasmTempMemory().
fn void componentContext_getName(InteropTypedPtr thisPtr, InteropString* str)
{
	$if env::WASM:
		char[] memory = getWasmTempMemory();
		str.ptr = memory.ptr;
		str.len = basis::bindings::componentContext_getName_WASM(thisPtr.ptr, thisPtr.type, memory.ptr, (uint)memory.len);
	$else
		basis::bindings::funcPtr_ComponentContext_getName(thisPtr, str);
	$endif
}

fn bool componentContext_onClient(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_onClient_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return basis::bindings::funcPtr_ComponentContext_onClient(thisPtr) != 0;
	$endif
}

fn bool componentContext_inEditor(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_inEditor_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return basis::bindings::funcPtr_ComponentContext_inEditor(thisPtr) != 0;
	$endif
}

fn CppPtr componentContext_getClient(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getClient_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getClient(thisPtr);
	$endif
}

fn CppPtr componentContext_getServer(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getServer_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getServer(thisPtr);
	$endif
}

fn CppPtr componentContext_getGameObject(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getGameObject_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getGameObject(thisPtr);
	$endif
}

fn void componentContext_subscribeToMessageCategory(InteropTypedPtr thisPtr, int cat)
{
	$if env::WASM:
		basis::bindings::componentContext_subscribeToMessageCategory_WASM(thisPtr.ptr, thisPtr.type, cat);
	$else
		basis::bindings::funcPtr_ComponentContext_subscribeToMessageCategory(thisPtr, cat);
	$endif
}

fn CppPtr componentContext_allocMsgParams(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_allocMsgParams_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_allocMsgParams(thisPtr);
	$endif
}

fn void componentContext_sendMessage(InteropTypedPtr thisPtr, int message, CppPtr parameters)
{
	$if env::WASM:
		basis::bindings::componentContext_sendMessage_WASM(thisPtr.ptr, thisPtr.type, message, parameters);
	$else
		basis::bindings::funcPtr_ComponentContext_sendMessage(thisPtr, message, (uptr)parameters);
	$endif
}

fn CppPtr componentContext_getPhysicsEnginePtr(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getPhysicsEnginePtr_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getPhysicsEnginePtr(thisPtr);
	$endif
}

fn CppPtr componentContext_getPrimaryPhysicsScene(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getPrimaryPhysicsScene_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getPrimaryPhysicsScene(thisPtr);
	$endif
}

fn CppPtr componentContext_getRenderer(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getRenderer_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getRenderer(thisPtr);
	$endif
}

fn CppPtr componentContext_getGameSession(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getGameSession_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getGameSession(thisPtr);
	$endif
}

fn CppPtr componentContext_getGameState(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getGameState_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getGameState(thisPtr);
	$endif
}

fn void componentContext_getPosition(InteropTypedPtr thisPtr, InteropVec3* returnValue)
{
	$if env::WASM:
		char[3 * float::size] buffer;
		basis::bindings::componentContext_getPosition_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], buffer.len);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Vec3);
	$else
		basis::bindings::funcPtr_ComponentContext_getPosition(thisPtr, returnValue);
	$endif
}

fn void componentContext_setPosition(InteropTypedPtr thisPtr, InteropVec3* p)
{
	$if env::WASM:
		basis::bindings::componentContext_setPosition_WASM(thisPtr.ptr, thisPtr.type, p.x, p.y, p.z);
	$else
		basis::bindings::funcPtr_ComponentContext_setPosition(thisPtr, p);
	$endif
}

fn void componentContext_getOrientation(InteropTypedPtr thisPtr, InteropQuaternion* returnValue)
{
	$if env::WASM:
		char[4 * float::size] buffer;
		basis::bindings::componentContext_getOrientation_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], buffer.len);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Quaternion);
	$else
		basis::bindings::funcPtr_ComponentContext_getOrientation(thisPtr, returnValue);
	$endif
}

fn void componentContext_setOrientation(InteropTypedPtr thisPtr, InteropQuaternion* o)
{
	$if env::WASM:
		basis::bindings::componentContext_setOrientation_WASM(thisPtr.ptr, thisPtr.type, o.w, o.x, o.y, o.z);
	$else
		basis::bindings::funcPtr_ComponentContext_setOrientation(thisPtr, o);
	$endif
}

fn void componentContext_getLinearVelocity(InteropTypedPtr thisPtr, InteropVec3* returnValue)
{
	$if env::WASM:
		const SIZE = 3 * uint::size;
		char[SIZE] buffer;

		basis::bindings::componentContext_getLinearVelocity_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Vec3);
	$else
		basis::bindings::funcPtr_ComponentContext_getLinearVelocity(thisPtr, returnValue);
	$endif
}

fn void componentContext_getAngularVelocity(InteropTypedPtr thisPtr, InteropVec3* returnValue)
{
	$if env::WASM:
		const SIZE = 3 * uint::size;
		char[SIZE] buffer;

		basis::bindings::componentContext_getAngularVelocity_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Vec3);
	$else
		basis::bindings::funcPtr_ComponentContext_getAngularVelocity(thisPtr, returnValue);
	$endif
}

fn void componentContext_setTransform(InteropTypedPtr thisPtr, InteropVec3* position, InteropQuaternion* orientation, bool teleport)
{
	$if env::WASM:
		const SIZE = 8 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);
		stream.putBool(teleport);

		basis::bindings::componentContext_setTransform_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_ComponentContext_setTransform(thisPtr, position, orientation, (teleport ? 1 : 0));
	$endif
}

fn void componentContext_setTransformWithVelocities(InteropTypedPtr thisPtr, InteropVec3* position, InteropQuaternion* orientation, InteropVec3* linVel, InteropVec3* angVel, bool teleport)
{
	$if env::WASM:
		const SIZE = 14 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);
		stream.put(Vec3, *linVel);
		stream.put(Vec3, *angVel);
		stream.putBool(teleport);

		basis::bindings::componentContext_setTransformWithVelocities_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_ComponentContext_setTransformWithVelocities(thisPtr, position, orientation, linVel, angVel, (teleport ? 1 : 0));
	$endif
}

fn void componentContext_getWorldMatrix(InteropTypedPtr thisPtr, InteropMat43* returnValue)
{
	$if env::WASM:
		char[4 * 3 * float::size] buffer;
		basis::bindings::componentContext_getWorldMatrix_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], buffer.len);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Mat43);
	$else
		basis::bindings::funcPtr_ComponentContext_getWorldMatrix(thisPtr, returnValue);
	$endif
}

fn CppPtr componentContext_getRenderSceneNode(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getRenderSceneNode_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getRenderSceneNode(thisPtr);
	$endif
}

fn bool componentContext_isClientLocalAvatar(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_isClientLocalAvatar_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return basis::bindings::funcPtr_ComponentContext_isClientLocalAvatar(thisPtr) != 0;
	$endif
}

fn int componentContext_getAvatarHostID(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getAvatarHostID_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return basis::bindings::funcPtr_ComponentContext_getAvatarHostID(thisPtr);
	$endif
}

fn float componentContext_getInputRange(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		return basis::bindings::componentContext_getInputRange_WASM(thisPtr.ptr, thisPtr.type, inputID);
	$else
		return basis::bindings::funcPtr_ComponentContext_getInputRange(thisPtr, inputID);
	$endif
}

fn bool componentContext_getInputState(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		return basis::bindings::componentContext_getInputState_WASM(thisPtr.ptr, thisPtr.type, inputID);
	$else
		return basis::bindings::funcPtr_ComponentContext_getInputState(thisPtr, inputID) != 0;
	$endif
}

fn bool componentContext_getInputAction(InteropTypedPtr thisPtr, ushort inputID)
{
	$if env::WASM:
		return basis::bindings::componentContext_getInputAction_WASM(thisPtr.ptr, thisPtr.type, inputID);
	$else
		return basis::bindings::funcPtr_ComponentContext_getInputAction(thisPtr, inputID) != 0;
	$endif
}

fn CppPtr componentContext_getCharacterController(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getCharacterController_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getCharacterController(thisPtr);
	$endif
}

fn bool componentContext_getPhysicsActor(InteropTypedPtr thisPtr, CppPtr* actorCppPtr, uint* actorType)
{
	$if env::WASM:
		char[ulong::size + uint::size] buffer;
		if (basis::bindings::componentContext_getPhysicsActor_WASM(thisPtr.ptr, thisPtr.type, &buffer[0], buffer.len) == 0)
		{
			return false;
		}

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*actorCppPtr = stream.getInt(ulong);
		*actorType = stream.getInt(uint);
		return true;
	$else
		return basis::bindings::funcPtr_ComponentContext_getPhysicsActor(thisPtr, (uptr*)actorCppPtr, actorType) != 0;
	$endif
}

fn void componentContext_flushExposedProperties(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		basis::bindings::componentContext_flushExposedProperties_WASM(thisPtr.ptr, thisPtr.type);
	$else
		basis::bindings::funcPtr_ComponentContext_flushExposedProperties(thisPtr);
	$endif
}

fn CppPtr componentContext_getParentGameObject(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getParentGameObject_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getParentGameObject(thisPtr);
	$endif
}

fn ulong componentContext_registerPipe(InteropTypedPtr thisPtr, InteropString* pipename, int direction, bool reliable)
{
	$if env::WASM:
		return basis::bindings::componentContext_registerPipe_WASM(
			thisPtr.ptr,
			thisPtr.type,
			pipename.ptr,
			pipename.len,
			direction,
			reliable,
		);
	$else
		return basis::bindings::funcPtr_ComponentContext_registerPipe(thisPtr, pipename, direction, (reliable ? 1 : 0));
	$endif
}

fn void componentContext_writeToPipe(InteropTypedPtr thisPtr, ulong pipe, char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::componentContext_writeToPipe_WASM(thisPtr.ptr, thisPtr.type, pipe, data, dataLength);
	$else
		basis::bindings::funcPtr_ComponentContext_writeToPipe(thisPtr, pipe, data, dataLength);
	$endif
}

fn void componentContext_callScriptOnTick(InteropTypedPtr thisPtr, float tickDeltaTime)
{
	$if env::WASM:
		basis::bindings::componentContext_callScriptOnTick_WASM(thisPtr.ptr, thisPtr.type, tickDeltaTime);
	$else
		basis::bindings::funcPtr_ComponentContext_callScriptOnTick(thisPtr, tickDeltaTime);
	$endif
}

fn CppPtr componentContext_getScriptFunctionByDecl(InteropTypedPtr thisPtr, InteropString* decl)
{
	$if env::WASM:
		return basis::bindings::componentContext_getScriptFunctionByDecl_WASM(thisPtr.ptr, thisPtr.type, decl.ptr, decl.len);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getScriptFunctionByDecl(thisPtr, decl);
	$endif
}

fn CppPtr componentContext_getScriptFunctionByASFuncPtr(InteropTypedPtr thisPtr, CppPtr funcPtr)
{
	$if env::WASM:
		return basis::bindings::componentContext_getScriptFunctionByASFuncPtr_WASM(thisPtr.ptr, thisPtr.type, funcPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_ComponentContext_getScriptFunctionByASFuncPtr(thisPtr, (uptr)funcPtr);
	$endif
}

fn void componentContext_setScriptGlobalHandle(InteropTypedPtr thisPtr, InteropString* handleName, CppPtr value)
{
	$if env::WASM:
		basis::bindings::componentContext_setScriptGlobalHandle_WASM(thisPtr.ptr, thisPtr.type, handleName.ptr, handleName.len, value);
	$else
		basis::bindings::funcPtr_ComponentContext_setScriptGlobalHandle(thisPtr, handleName, (uptr)value);
	$endif
}

// ===============================

// class AngelScriptFunction

fn void angelScriptFunction_prepareCall(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_prepareCall is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_prepareCall((uptr)thisPtr);
	$endif
}

fn void angelScriptFunction_setBoolParam(ulong thisPtr, uint i, bool value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setBoolParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setBoolParam((uptr)thisPtr, i, (value ? 1 : 0));
	$endif
}

fn void angelScriptFunction_setIntParam(ulong thisPtr, uint i, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setIntParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setIntParam((uptr)thisPtr, i, value);
	$endif
}

fn void angelScriptFunction_setUintParam(ulong thisPtr, uint i, uint value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setUintParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setUintParam((uptr)thisPtr, i, value);
	$endif
}

fn void angelScriptFunction_setFloatParam(ulong thisPtr, uint i, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setFloatParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setFloatParam((uptr)thisPtr, i, value);
	$endif
}

fn void angelScriptFunction_setStringParam(ulong thisPtr, uint i, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setStringParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setStringParam((uptr)thisPtr, i, value);
	$endif
}

fn void angelScriptFunction_setGameObjectRefParam(ulong thisPtr, uint i, uint objectNameHash, ulong hostCppPtr, bool hostIsClient)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_setGameObjectRefParam is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_setGameObjectRefParam((uptr)thisPtr, i, objectNameHash, (uptr)hostCppPtr, (hostIsClient ? 1 : 0));
	$endif
}

fn int angelScriptFunction_getReturnBool(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_getReturnBool is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_AngelScriptFunction_getReturnBool((uptr)thisPtr);
	$endif
}

fn int angelScriptFunction_getReturnInt(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_getReturnInt is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_AngelScriptFunction_getReturnInt((uptr)thisPtr);
	$endif
}

fn uint angelScriptFunction_getReturnUint(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_getReturnUint is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_AngelScriptFunction_getReturnUint((uptr)thisPtr);
	$endif
}

fn float angelScriptFunction_getReturnFloat(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_getReturnFloat is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_AngelScriptFunction_getReturnFloat((uptr)thisPtr);
	$endif
}

fn void angelScriptFunction_executeCall(ulong thisPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptFunction_executeCall is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptFunction_executeCall((uptr)thisPtr);
	$endif
}

// ===============================

// class MessageParameters

fn void messageParameters_addInt(CppPtr thisPtr, int p)
{
	$if env::WASM:
		basis::bindings::messageParameters_addInt_WASM(thisPtr, p);
	$else
		basis::bindings::funcPtr_MessageParameters_addInt((uptr)thisPtr, p);
	$endif
}

fn int messageParameters_getInt(CppPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::messageParameters_getInt_WASM(thisPtr);
	$else
		return basis::bindings::funcPtr_MessageParameters_getInt((uptr)thisPtr);
	$endif
}

fn void messageParameters_addUint(CppPtr thisPtr, uint p)
{
	$if env::WASM:
		basis::bindings::messageParameters_addUint_WASM(thisPtr, p);
	$else
		basis::bindings::funcPtr_MessageParameters_addUint((uptr)thisPtr, p);
	$endif
}

fn uint messageParameters_getUint(CppPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::messageParameters_getUint_WASM(thisPtr);
	$else
		return basis::bindings::funcPtr_MessageParameters_getUint((uptr)thisPtr);
	$endif
}

fn void messageParameters_addUint64(CppPtr thisPtr, ulong p)
{
	$if env::WASM:
		basis::bindings::messageParameters_addUint64_WASM(thisPtr, p);
	$else
		basis::bindings::funcPtr_MessageParameters_addUint64((uptr)thisPtr, p);
	$endif
}

fn ulong messageParameters_getUint64(CppPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::messageParameters_getUint64_WASM(thisPtr);
	$else
		return basis::bindings::funcPtr_MessageParameters_getUint64((uptr)thisPtr);
	$endif
}

fn void messageParameters_addFloat(CppPtr thisPtr, float p)
{
	$if env::WASM:
		basis::bindings::messageParameters_addFloat_WASM(thisPtr, p);
	$else
		basis::bindings::funcPtr_MessageParameters_addFloat((uptr)thisPtr, p);
	$endif
}

fn float messageParameters_getFloat(CppPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::messageParameters_getFloat_WASM(thisPtr);
	$else
		return basis::bindings::funcPtr_MessageParameters_getFloat((uptr)thisPtr);
	$endif
}

fn void messageParameters_addVec3(CppPtr thisPtr, InteropVec3* p)
{
	$if env::WASM:
		const SIZE = 3 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *p);

		basis::bindings::messageParameters_addVec3_WASM(thisPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_MessageParameters_addVec3((uptr)thisPtr, p);
	$endif
}

fn void messageParameters_getVec3(CppPtr thisPtr, InteropVec3* returnValue)
{
	$if env::WASM:
		const SIZE = 3 * float::size;
		char[SIZE] buffer;

		basis::bindings::messageParameters_getVec3_WASM(thisPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Vec3);
	$else
		basis::bindings::funcPtr_MessageParameters_getVec3((uptr)thisPtr, returnValue);
	$endif
}

fn void messageParameters_addVec4(CppPtr thisPtr, InteropVec4* p)
{
	$if env::WASM:
		const SIZE = 4 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec4, *p);

		basis::bindings::messageParameters_addVec4_WASM(thisPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_MessageParameters_addVec4((uptr)thisPtr, p);
	$endif
}

fn void messageParameters_getVec4(CppPtr thisPtr, InteropVec4* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * float::size;
		char[SIZE] buffer;

		basis::bindings::messageParameters_getVec4_WASM(thisPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Vec4);
	$else
		basis::bindings::funcPtr_MessageParameters_getVec4((uptr)thisPtr, returnValue);
	$endif
}

fn void messageParameters_addQuaternion(CppPtr thisPtr, InteropQuaternion* p)
{
	$if env::WASM:
		const SIZE = 4 * float::size;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Quaternion, *p);

		basis::bindings::messageParameters_addQuaternion_WASM(thisPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_MessageParameters_addQuaternion((uptr)thisPtr, p);
	$endif
}

fn void messageParameters_getQuaternion(CppPtr thisPtr, InteropQuaternion* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * float::size;
		char[SIZE] buffer;

		basis::bindings::messageParameters_getQuaternion_WASM(thisPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Quaternion);
	$else
		basis::bindings::funcPtr_MessageParameters_getQuaternion((uptr)thisPtr, returnValue);
	$endif
}

fn void messageParameters_addString(CppPtr thisPtr, InteropString* p)
{
	$if env::WASM:
		basis::bindings::messageParameters_addString_WASM(thisPtr, p.ptr, p.len);
	$else
		basis::bindings::funcPtr_MessageParameters_addString((uptr)thisPtr, p);
	$endif
}

fn void messageParameters_getString(CppPtr thisPtr, InteropString* returnValue)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::messageParameters_getString_WASM(thisPtr, tempMemory.ptr, (uint)tempMemory.len);
		returnValue.ptr = tempMemory.ptr;
		returnValue.len = length;
	$else
		basis::bindings::funcPtr_MessageParameters_getString((uptr)thisPtr, returnValue);
	$endif
}

// ===============================

// class MessageNode

fn void messageNode_destroy(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::messageNode_destroy_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_MessageNode_destroy((uptr)cppPtr);
	$endif
}

fn void messageNode_subscribeToMessageCategory(CppPtr cppPtr, int cat)
{
	$if env::WASM:
		basis::bindings::messageNode_subscribeToMessageCategory_WASM(cppPtr, cat);
	$else
		basis::bindings::funcPtr_MessageNode_subscribeToMessageCategory((uptr)cppPtr, cat);
	$endif
}

fn CppPtr messageNode_allocMsgParams(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::messageNode_allocMsgParams_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_MessageNode_allocMsgParams((uptr)cppPtr);
	$endif
}

fn void messageNode_sendMessage(CppPtr cppPtr, int message, CppPtr parameters)
{
	$if env::WASM:
		basis::bindings::messageNode_sendMessage_WASM(cppPtr, message, parameters);
	$else
		basis::bindings::funcPtr_MessageNode_sendMessage((uptr)cppPtr, message, (uptr)parameters);
	$endif
}

// ===============================

// class InputManager

fn void inputManager_addGameInputContextToFront(char context)
{
	$if env::WASM:
		basis::bindings::inputManager_addGameInputContextToFront_WASM(context);
	$else
		basis::bindings::funcPtr_InputManager_addGameInputContextToFront(context);
	$endif
}

fn void inputManager_addGameInputContextToBack(char context)
{
	$if env::WASM:
		basis::bindings::inputManager_addGameInputContextToBack_WASM(context);
	$else
		basis::bindings::funcPtr_InputManager_addGameInputContextToBack(context);
	$endif
}

fn bool inputManager_isGameInputContextEnabled(char context)
{
	$if env::WASM:
		return basis::bindings::inputManager_isGameInputContextEnabled_WASM(context);
	$else
		return basis::bindings::funcPtr_InputManager_isGameInputContextEnabled(context) != 0;
	$endif
}

fn void inputManager_removeGameInputContext(char context)
{
	$if env::WASM:
		basis::bindings::inputManager_removeGameInputContext_WASM(context);
	$else
		basis::bindings::funcPtr_InputManager_removeGameInputContext(context);
	$endif
}

fn uint inputManager_getNFirstEnabledInputContexts(char* contexts, uint count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getNFirstEnabledInputContexts is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_InputManager_getNFirstEnabledInputContexts(contexts, count);
	$endif
}

fn bool inputManager_isCursorLocked()
{
	$if env::WASM:
		return basis::bindings::inputManager_isCursorLocked_WASM();
	$else
		return basis::bindings::funcPtr_InputManager_isCursorLocked() != 0;
	$endif
}

fn void inputManager_lockCursor()
{
	$if env::WASM:
		basis::bindings::inputManager_lockCursor_WASM();
	$else
		basis::bindings::funcPtr_InputManager_lockCursor();
	$endif
}

fn void inputManager_releaseCursor()
{
	$if env::WASM:
		basis::bindings::inputManager_releaseCursor_WASM();
	$else
		basis::bindings::funcPtr_InputManager_releaseCursor();
	$endif
}

fn int inputManager_getGameInputMode()
{
	$if env::WASM:
		return basis::bindings::inputManager_getGameInputMode_WASM();
	$else
		return basis::bindings::funcPtr_InputManager_getGameInputMode();
	$endif
}

fn bool inputManager_isKeyPressed(uint keyCode)
{
	$if env::WASM:
		return basis::bindings::inputManager_isKeyPressed_WASM(keyCode);
	$else
		return basis::bindings::funcPtr_InputManager_isKeyPressed(keyCode) != 0;
	$endif
}

fn bool inputManager_isMouseButtonPressed(uint id)
{
	$if env::WASM:
		return basis::bindings::inputManager_isMouseButtonPressed_WASM(id);
	$else
		return basis::bindings::funcPtr_InputManager_isMouseButtonPressed(id) != 0;
	$endif
}

fn bool inputManager_isGamepadButtonDown(int button)
{
	$if env::WASM:
		return basis::bindings::inputManager_isGamepadButtonDown_WASM(button);
	$else
		return basis::bindings::funcPtr_InputManager_isGamepadButtonDown(button) != 0;
	$endif
}

fn void inputManager_getGamepadThumbstick(int thumbstick, InteropVec2* outValue)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getGamepadThumbstick is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_InputManager_getGamepadThumbstick(thumbstick, outValue);
	$endif
}

fn void inputManager_setGamepadVibration(int index, float lowFrequency, float highFrequency)
{
	$if env::WASM:
		basis::bindings::inputManager_setGamepadVibration_WASM(index, lowFrequency, highFrequency);
	$else
		basis::bindings::funcPtr_InputManager_setGamepadVibration(index, lowFrequency, highFrequency);
	$endif
}

fn bool inputManager_getMappedKeyCode(ushort inputID, char context, int flags, int* keyCode)
{
	$if env::WASM:
		int value = basis::bindings::inputManager_getMappedKeyCode_WASM(inputID, context, flags);
		if (value == -1) return false;
		*keyCode = value;
		return true;
	$else
		return basis::bindings::funcPtr_InputManager_getMappedKeyCode(inputID, context, flags, keyCode) != 0;
	$endif
}

fn bool inputManager_getMappedMouseButton(ushort inputID, char context, int flags, int* mouseButton)
{
	$if env::WASM:
		int value = basis::bindings::inputManager_getMappedMouseButton_WASM(inputID, context, flags);
		if (value == -1) return false;
		*mouseButton = value;
		return true;
	$else
		return basis::bindings::funcPtr_InputManager_getMappedMouseButton(inputID, context, flags, mouseButton) != 0;
	$endif
}

fn bool inputManager_getMappedGamepadButton(ushort inputID, char context, int flags, int* gamepadButton)
{
	$if env::WASM:
		int value = basis::bindings::inputManager_getMappedGamepadButton_WASM(inputID, context, flags);
		if (value == -1) return false;
		*gamepadButton = value;
		return true;
	$else
		return basis::bindings::funcPtr_InputManager_getMappedGamepadButton(inputID, context, flags, gamepadButton) != 0;
	$endif
}

fn bool inputManager_getMappedInputSource(ushort inputID, char context, int flags, int gameInputMode, int* source)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getMappedInputSource is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_InputManager_getMappedInputSource(inputID, context, flags, gameInputMode, source) != 0;
	$endif
}

fn int inputManager_getFirstPressedKey()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getFirstPressedKey is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_InputManager_getFirstPressedKey();
	$endif
}

fn int inputManager_getFirstPressedMouseButton()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getFirstPressedMouseButton is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_InputManager_getFirstPressedMouseButton();
	$endif
}

fn uint inputManager_getKeyName(uint keyCode, char* buffer, uint bufferLen)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("inputManager_getKeyName is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_InputManager_getKeyName(keyCode, buffer, bufferLen);
	$endif
}

// ===============================

// class PropagatedValue

macro void putPVValue(BinaryWriteStream* stream, value)
{
	$switch $Typeof(value)::typeid:
		$case float::typeid:
			stream.putFloat(value);
		$case bool::typeid:
			stream.putBool(value);
		$case ichar::typeid:
		$case char::typeid:
		$case short::typeid:
		$case ushort::typeid:
		$case int::typeid:
		$case uint::typeid:
		$case long::typeid:
		$case ulong::typeid:
			stream.putInt($Typeof(value), value);
		$default:
			stream.put($Typeof(value), value);
	$endswitch
}

macro uint packPVCreationData(char[] buffer, bool reliablePropagation, bool immediatePropagation, initialValue)
{
	BinaryWriteStream stream = binary_stream::initWriteStream(buffer, true);

	stream.putBool(reliablePropagation);
	stream.putBool(immediatePropagation);
	stream.putInt(int, (int)basis::typeinfo::getTypeID($Typeof(initialValue)));
	putPVValue(&stream, initialValue);

	return (uint)stream.cursorPosition;
}

fn CppPtr propagatedValue_createFloat(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, float initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createFloat(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createDouble(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, double initialValue)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("propagatedValue_createDouble is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createDouble(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createInt32(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, int initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createInt32(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createUint32(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, uint initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createUint32(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createInt16(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, short initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createInt16(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createUint16(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, ushort initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createUint16(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createInt64(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, long initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createInt64(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createUint64(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, ulong initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createUint64(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createInt8(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, ichar initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createInt8(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createUint8(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, char initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createUint8(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createBool(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, bool initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createBool(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), (initialValue ? 1 : 0));
	$endif
}

fn CppPtr propagatedValue_createVec2(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, InteropVec2* initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, *initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createVec2(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createVec3(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, InteropVec3* initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, *initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createVec3(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createVec4(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, InteropVec4* initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, *initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createVec4(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createQuaternion(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, InteropQuaternion* initialValue)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVCreationData(buffer[..], reliablePropagation, immediatePropagation, *initialValue);
		return basis::bindings::propagatedValue_create_WASM(thisPtr.ptr, thisPtr.type, zigPVPtr, name.ptr, name.len, &buffer[0], dataSize);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createQuaternion(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

fn CppPtr propagatedValue_createMat43(InteropTypedPtr thisPtr, ulong zigPVPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation, InteropMat43* initialValue)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("propagatedValue_createMat43 is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createMat43(thisPtr, (uptr)zigPVPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0), initialValue);
	$endif
}

macro uint packPVData(char[] buffer, value)
{
	BinaryWriteStream stream = binary_stream::initWriteStream(buffer, true);

	stream.putInt(int, (int)basis::typeinfo::getTypeID($Typeof(value)));
	putPVValue(&stream, value);

	return (uint)stream.cursorPosition;
}

fn void propagatedValue_setFloat(CppPtr cppPVPtr, float value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setFloat((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setDouble(CppPtr cppPVPtr, double value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("propagatedValue_setDouble is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PropagatedValue_setDouble((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setInt32(CppPtr cppPVPtr, int value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setInt32((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setUint32(CppPtr cppPVPtr, uint value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setUint32((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setInt16(CppPtr cppPVPtr, short value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setInt16((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setUint16(CppPtr cppPVPtr, ushort value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setUint16((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setInt64(CppPtr cppPVPtr, long value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setInt64((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setUint64(CppPtr cppPVPtr, ulong value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setUint64((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setInt8(CppPtr cppPVPtr, ichar value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setInt8((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setUint8(CppPtr cppPVPtr, char value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setUint8((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setBool(CppPtr cppPVPtr, bool value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setBool((uptr)cppPVPtr, (value ? 1 : 0));
	$endif
}

fn void propagatedValue_setVec2(CppPtr cppPVPtr, InteropVec2* value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], *value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setVec2((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setVec3(CppPtr cppPVPtr, InteropVec3* value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], *value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setVec3((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setVec4(CppPtr cppPVPtr, InteropVec4* value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], *value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setVec4((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setQuaternion(CppPtr cppPVPtr, InteropQuaternion* value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], *value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setQuaternion((uptr)cppPVPtr, value);
	$endif
}

fn void propagatedValue_setMat43(CppPtr cppPVPtr, InteropMat43* value)
{
	$if env::WASM:
		char[64] buffer;
		uint dataSize = packPVData(buffer[..], *value);
		basis::bindings::propagatedValue_set_WASM(cppPVPtr, &buffer[0], dataSize);
	$else
		basis::bindings::funcPtr_PropagatedValue_setMat43((uptr)cppPVPtr, value);
	$endif
}

fn CppPtr propagatedValue_createAction(InteropTypedPtr thisPtr, ulong zigPAPtr, InteropString* name, bool reliablePropagation, bool immediatePropagation)
{
	$if env::WASM:
		return basis::bindings::propagatedValue_createAction_WASM(
			thisPtr.ptr,
			thisPtr.type,
			zigPAPtr,
			name.ptr,
			name.len,
			reliablePropagation,
			immediatePropagation,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_PropagatedValue_createAction(thisPtr, (uptr)zigPAPtr, name, (reliablePropagation ? 1 : 0), (immediatePropagation ? 1 : 0));
	$endif
}

fn void propagatedValue_fireAction(CppPtr cppPAPtr)
{
	$if env::WASM:
		basis::bindings::propagatedValue_fireAction_WASM(cppPAPtr);
	$else
		basis::bindings::funcPtr_PropagatedValue_fireAction((uptr)cppPAPtr);
	$endif
}

// ===============================

// class SceneNode

fn ulong sceneNode_newNode()
{
	$if env::WASM:
		return basis::bindings::sceneNode_newNode_WASM();
	$else
		return (ulong)basis::bindings::funcPtr_SceneNode_newNode();
	$endif
}

fn void sceneNode_deleteNode(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_deleteNode_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_deleteNode((uptr)cppPtr);
	$endif
}

fn ulong sceneNode_createChildNode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::sceneNode_createChildNode_WASM(cppPtr);
	$else
		return (ulong)basis::bindings::funcPtr_SceneNode_createChildNode((uptr)cppPtr);
	$endif
}

fn void sceneNode_destroyChildNode(CppPtr cppPtr, ulong cppChildPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_destroyChildNode_WASM(cppChildPtr, cppChildPtr);
	$else
		basis::bindings::funcPtr_SceneNode_destroyChildNode((uptr)cppPtr, (uptr)cppChildPtr);
	$endif
}

fn void sceneNode_detachAll(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_detachAll_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_detachAll((uptr)cppPtr);
	$endif
}

fn void sceneNode_destroyAllChildNodes(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_destroyAllChildNodes_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_destroyAllChildNodes((uptr)cppPtr);
	$endif
}

fn void sceneNode_setPosition(CppPtr cppPtr, InteropVec3* position, int space, bool immediateUpdate)
{
	$if env::WASM:
		const SIZE = (3 * float::size) + int::size + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.putInt(int, space);
		stream.putBool(immediateUpdate);

		basis::bindings::sceneNode_setPosition_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_SceneNode_setPosition((uptr)cppPtr, position, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_getPosition(CppPtr cppPtr, int space, InteropVec3* returnValue)
{
	$if env::WASM:
		const SIZE = 3 * float::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getPosition_WASM(cppPtr, space, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*returnValue = v;
	$else
		basis::bindings::funcPtr_SceneNode_getPosition((uptr)cppPtr, space, returnValue);
	$endif
}

fn void sceneNode_setOrientation(CppPtr cppPtr, InteropQuaternion* orientation, int space, bool immediateUpdate)
{
	$if env::WASM:
		const SIZE = (4 * float::size) + int::size + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Quaternion, *orientation);
		stream.putInt(int, space);
		stream.putBool(immediateUpdate);

		basis::bindings::sceneNode_setOrientation_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_SceneNode_setOrientation((uptr)cppPtr, orientation, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_getOrientation(CppPtr cppPtr, int space, InteropQuaternion* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * float::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getOrientation_WASM(cppPtr, space, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Quaternion v = stream.get(Quaternion);
		*returnValue = v;
	$else
		basis::bindings::funcPtr_SceneNode_getOrientation((uptr)cppPtr, space, returnValue);
	$endif
}

fn void sceneNode_setScale(CppPtr cppPtr, InteropVec3* scale, bool immediateUpdate)
{
	$if env::WASM:
		const SIZE = (3 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *scale);
		stream.putBool(immediateUpdate);

		basis::bindings::sceneNode_setScale_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_SceneNode_setScale((uptr)cppPtr, scale, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_getScale(CppPtr cppPtr, InteropVec3* returnValue)
{
	$if env::WASM:
		const SIZE = 3 * float::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getScale_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*returnValue = v;
	$else
		basis::bindings::funcPtr_SceneNode_getScale((uptr)cppPtr, returnValue);
	$endif
}

fn void sceneNode_translate(CppPtr cppPtr, InteropVec3* translation, int space, bool immediateUpdate)
{
	$if env::WASM:
		const SIZE = (3 * float::size) + int::size + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *translation);
		stream.putInt(int, space);
		stream.putBool(immediateUpdate);

		basis::bindings::sceneNode_translate_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_SceneNode_translate((uptr)cppPtr, translation, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_yaw(CppPtr cppPtr, float angle, int space, bool immediateUpdate)
{
	$if env::WASM:
		basis::bindings::sceneNode_yaw_WASM(cppPtr, angle, space, immediateUpdate);
	$else
		basis::bindings::funcPtr_SceneNode_yaw((uptr)cppPtr, angle, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_pitch(CppPtr cppPtr, float angle, int space, bool immediateUpdate)
{
	$if env::WASM:
		basis::bindings::sceneNode_pitch_WASM(cppPtr, angle, space, immediateUpdate);
	$else
		basis::bindings::funcPtr_SceneNode_pitch((uptr)cppPtr, angle, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_roll(CppPtr cppPtr, float angle, int space, bool immediateUpdate)
{
	$if env::WASM:
		basis::bindings::sceneNode_roll_WASM(cppPtr, angle, space, immediateUpdate);
	$else
		basis::bindings::funcPtr_SceneNode_roll((uptr)cppPtr, angle, space, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_lookAtSceneNode(CppPtr cppPtr, CppPtr targetCppPtr, bool immediateUpdate)
{
	$if env::WASM:
		basis::bindings::sceneNode_lookAtSceneNode_WASM(cppPtr, targetCppPtr, immediateUpdate);
	$else
		basis::bindings::funcPtr_SceneNode_lookAtSceneNode((uptr)cppPtr, (uptr)targetCppPtr, (immediateUpdate ? 1 : 0));
	$endif
}

fn void sceneNode_attachMeshInstance(CppPtr cppPtr, CppPtr meshInstanceCppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_attachMeshInstance_WASM(cppPtr, meshInstanceCppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_attachMeshInstance((uptr)cppPtr, (uptr)meshInstanceCppPtr);
	$endif
}

fn void sceneNode_detachMeshInstance(CppPtr cppPtr, CppPtr meshInstanceCppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_detachMeshInstance_WASM(cppPtr, meshInstanceCppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_detachMeshInstance((uptr)cppPtr, (uptr)meshInstanceCppPtr);
	$endif
}

fn int sceneNode_isMeshInstanceAttached(CppPtr cppPtr, CppPtr meshInstanceCppPtr)
{
	$if env::WASM:
		return basis::bindings::sceneNode_isMeshInstanceAttached_WASM(cppPtr, meshInstanceCppPtr);
	$else
		return basis::bindings::funcPtr_SceneNode_isMeshInstanceAttached((uptr)cppPtr, (uptr)meshInstanceCppPtr);
	$endif
}

fn void sceneNode_attachCamera(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_attachCamera_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_attachCamera((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn void sceneNode_detachCamera(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::sceneNode_detachCamera_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_SceneNode_detachCamera((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn int sceneNode_isCameraAttached(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		return basis::bindings::sceneNode_isCameraAttached_WASM(cppPtr, cameraCppPtr);
	$else
		return basis::bindings::funcPtr_SceneNode_isCameraAttached((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn void sceneNode_getLocalToParentTransform(CppPtr cppPtr, InteropMat43* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * 3 * uint::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getLocalToParentTransform_WASM(cppPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Mat43);
	$else
		basis::bindings::funcPtr_SceneNode_getLocalToParentTransform((uptr)cppPtr, returnValue);
	$endif
}

fn void sceneNode_getLocalToWorldTransform(CppPtr cppPtr, InteropMat43* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * 3 * uint::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getLocalToWorldTransform_WASM(cppPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Mat43);
	$else
		basis::bindings::funcPtr_SceneNode_getLocalToWorldTransform((uptr)cppPtr, returnValue);
	$endif
}

fn void sceneNode_getLocalToAncestorTransform(CppPtr cppPtr, ulong ancestorCppPtr, InteropMat43* returnValue)
{
	$if env::WASM:
		const SIZE = 4 * 3 * uint::size;
		char[SIZE] buffer;

		basis::bindings::sceneNode_getLocalToAncestorTransform_WASM(cppPtr, ancestorCppPtr, &buffer[0], SIZE);

		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*returnValue = stream.get(Mat43);
	$else
		basis::bindings::funcPtr_SceneNode_getLocalToAncestorTransform((uptr)cppPtr, (uptr)ancestorCppPtr, returnValue);
	$endif
}

// ===============================

// class PhysicsScene

fn void physicsScene_addActor(CppPtr sceneCppPtr, CppPtr actorCppPtr)
{
	$if env::WASM:
		basis::bindings::physicsScene_addActor_WASM(sceneCppPtr, actorCppPtr);
	$else
		basis::bindings::funcPtr_PhysicsScene_addActor((uptr)sceneCppPtr, (uptr)actorCppPtr);
	$endif
}

fn void physicsScene_removeActor(CppPtr sceneCppPtr, CppPtr actorCppPtr)
{
	$if env::WASM:
		basis::bindings::physicsScene_removeActor_WASM(sceneCppPtr, actorCppPtr);
	$else
		basis::bindings::funcPtr_PhysicsScene_removeActor((uptr)sceneCppPtr, (uptr)actorCppPtr);
	$endif
}

fn void physicsScene_addVehicleController(CppPtr sceneCppPtr, CppPtr vehicleControllerCppPtr)
{
	$if env::WASM:
		basis::bindings::physicsScene_addVehicleController_WASM(sceneCppPtr, vehicleControllerCppPtr);
	$else
		basis::bindings::funcPtr_PhysicsScene_addVehicleController((uptr)sceneCppPtr, (uptr)vehicleControllerCppPtr);
	$endif
}

fn void physicsScene_removeVehicleController(CppPtr sceneCppPtr, CppPtr vehicleControllerCppPtr)
{
	$if env::WASM:
		basis::bindings::physicsScene_removeVehicleController_WASM(sceneCppPtr, vehicleControllerCppPtr);
	$else
		basis::bindings::funcPtr_PhysicsScene_removeVehicleController((uptr)sceneCppPtr, (uptr)vehicleControllerCppPtr);
	$endif
}

fn void physicsScene_addJoint(CppPtr sceneCppPtr, CppPtr jointCppPtr, uint jointType)
{
	$if env::WASM:
		basis::bindings::physicsScene_addJoint_WASM(sceneCppPtr, jointCppPtr, jointType);
	$else
		basis::bindings::funcPtr_PhysicsScene_addJoint((uptr)sceneCppPtr, (uptr)jointCppPtr, jointType);
	$endif
}

fn void physicsScene_removeJoint(CppPtr sceneCppPtr, CppPtr jointCppPtr, uint jointType)
{
	$if env::WASM:
		basis::bindings::physicsScene_removeJoint_WASM(sceneCppPtr, jointCppPtr, jointType);
	$else
		basis::bindings::funcPtr_PhysicsScene_removeJoint((uptr)sceneCppPtr, (uptr)jointCppPtr, jointType);
	$endif
}

fn void physicsScene_applyRadialForce(CppPtr sceneCppPtr, InteropVec3* center, float radius, float strength, uint falloff, bool accelerationChange)
{
	$if env::WASM:
		const SIZE = (3 * float::size) + float::size + float::size + uint::size + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *center);
		stream.putFloat(radius);
		stream.putFloat(strength);
		stream.putInt(uint, falloff);
		stream.putBool(accelerationChange);

		basis::bindings::physicsScene_applyRadialForce_WASM(sceneCppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsScene_applyRadialForce((uptr)sceneCppPtr, center, radius, strength, falloff, (accelerationChange ? 1 : 0));
	$endif
}

fn void physicsScene_applyRadialImpulse(CppPtr sceneCppPtr, InteropVec3* center, float radius, float strength, uint falloff, bool velocityChange)
{
	$if env::WASM:
		const SIZE = (3 * float::size) + float::size + float::size + uint::size + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *center);
		stream.putFloat(radius);
		stream.putFloat(strength);
		stream.putInt(uint, falloff);
		stream.putBool(velocityChange);

		basis::bindings::physicsScene_applyRadialImpulse_WASM(sceneCppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsScene_applyRadialImpulse((uptr)sceneCppPtr, center, radius, strength, falloff, (velocityChange ? 1 : 0));
	$endif
}

fn int physicsScene_sphereSweep(CppPtr sceneCppPtr, float sphereRadius, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result)
{
	$if env::WASM:
		char[128] buffer;

		uint writePos = 0;
		{
			BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
			stream.putFloat(sphereRadius);
			stream.put(Vec3, *origin);
			stream.put(Vec3, *direction);
			stream.putFloat(maxDistance);
			writePos = (uint)stream.cursorPosition;
		}

		int ret = basis::bindings::physicsScene_sphereSweep_WASM(sceneCppPtr, &buffer[0], writePos);

		if (ret == 1)
		{
			BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);

			result.hitPoint = stream.get(Vec3);
			result.hitPointNormal = stream.get(Vec3);
			result.distance = stream.getFloat();
			result.hitGameObjectCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorType = stream.getInt(uint);
		}

		return ret;
	$else
		return basis::bindings::funcPtr_PhysicsScene_sphereSweep((uptr)sceneCppPtr, sphereRadius, origin, direction, maxDistance, result);
	$endif
}

fn uint physicsScene_sphereSweepEx(CppPtr sceneCppPtr, float sphereRadius, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* resultArray, uint resultArraySize, uint blockingActorTypes)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_sphereSweepEx is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_sphereSweepEx((uptr)sceneCppPtr, sphereRadius, origin, direction, maxDistance, resultArray, resultArraySize, blockingActorTypes);
	$endif
}

fn uint physicsScene_getSphereOverlapping(CppPtr sceneCppPtr, InteropVec3* center, float radius, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_getSphereOverlapping is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_getSphereOverlapping((uptr)sceneCppPtr, center, radius, resultArray, resultArraySize, hitActorTypes);
	$endif
}

fn uint physicsScene_getBoxOverlapping(CppPtr sceneCppPtr, float width, float height, float depth, InteropVec3* position, InteropQuaternion* orientation, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_getBoxOverlapping is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_getBoxOverlapping((uptr)sceneCppPtr, width, height, depth, position, orientation, resultArray, resultArraySize, hitActorTypes);
	$endif
}

fn uint physicsScene_getConvexMeshOverlapping(CppPtr sceneCppPtr, CppPtr convexMeshCppPtr, InteropVec3* position, InteropQuaternion* orientation, PhysicsInteropOverlapResult* resultArray, uint resultArraySize, uint hitActorTypes)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_getConvexMeshOverlapping is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_getConvexMeshOverlapping((uptr)sceneCppPtr, (uptr)convexMeshCppPtr, position, orientation, resultArray, resultArraySize, hitActorTypes);
	$endif
}

fn int physicsScene_castRay(CppPtr sceneCppPtr, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result)
{
	$if env::WASM:
		char[128] buffer;

		uint writePos = 0;
		{
			BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
			stream.put(Vec3, *origin);
			stream.put(Vec3, *direction);
			stream.putFloat(maxDistance);
			writePos = (uint)stream.cursorPosition;
		}

		int ret = basis::bindings::physicsScene_castRay_WASM(sceneCppPtr, &buffer[0], writePos);

		if (ret == 1)
		{
			BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);

			result.hitPoint = stream.get(Vec3);
			result.hitPointNormal = stream.get(Vec3);
			result.distance = stream.getFloat();
			result.hitGameObjectCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorType = stream.getInt(uint);
		}

		return ret;
	$else
		return basis::bindings::funcPtr_PhysicsScene_castRay((uptr)sceneCppPtr, origin, direction, maxDistance, result);
	$endif
}

fn int physicsScene_castRayEx(CppPtr sceneCppPtr, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result, uint blockingActorTypes)
{
	$if env::WASM:
		char[128] buffer;

		uint writePos = 0;
		{
			BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
			stream.put(Vec3, *origin);
			stream.put(Vec3, *direction);
			stream.putFloat(maxDistance);
			stream.putInt(uint, blockingActorTypes);
			writePos = (uint)stream.cursorPosition;
		}

		int ret = basis::bindings::physicsScene_castRay_WASM(sceneCppPtr, &buffer[0], writePos);

		if (ret == 1)
		{
			BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);

			result.hitPoint = stream.get(Vec3);
			result.hitPointNormal = stream.get(Vec3);
			result.distance = stream.getFloat();
			result.hitGameObjectCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorCppPtr = stream.getInt(uptr);
			result.hitPhysicsActorType = stream.getInt(uint);
		}

		return ret;
	$else
		return basis::bindings::funcPtr_PhysicsScene_castRayEx((uptr)sceneCppPtr, origin, direction, maxDistance, result, blockingActorTypes);
	$endif
}

fn int physicsScene_castRayWithCallback(CppPtr sceneCppPtr, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result, uint blockingActorTypes, ulong callbackPtr, bool needsPostFilter, FP_i32_IntPtr_IntPtr64_u32 shouldReportHit, FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3_IntPtr64 shouldReportHitPostFilter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_castRayWithCallback is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_castRayWithCallback((uptr)sceneCppPtr, origin, direction, maxDistance, result, blockingActorTypes, (uptr)callbackPtr, (needsPostFilter ? 1 : 0), shouldReportHit, shouldReportHitPostFilter);
	$endif
}

fn uint physicsScene_sphereSweepWithCallback(CppPtr sceneCppPtr, float sphereRadius, InteropVec3* origin, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* resultArray, uint resultArraySize, uint blockingActorTypes, ulong callbackPtr, bool needsPostFilter, FP_i32_IntPtr_IntPtr64_u32 shouldReportHit, FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3_IntPtr64 shouldReportHitPostFilter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_sphereSweepWithCallback is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_sphereSweepWithCallback((uptr)sceneCppPtr, sphereRadius, origin, direction, maxDistance, resultArray, resultArraySize, blockingActorTypes, (uptr)callbackPtr, (needsPostFilter ? 1 : 0), shouldReportHit, shouldReportHitPostFilter);
	$endif
}

fn int physicsScene_sweepActorWithCallback(CppPtr sceneCppPtr, CppPtr actorCppPtr, InteropVec3* direction, float maxDistance, PhysicsInteropRayCastResult* result, uint blockingActorTypes, ulong callbackPtr, bool needsPostFilter, FP_i32_IntPtr_IntPtr64_u32 shouldReportHit, FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3_IntPtr64 shouldReportHitPostFilter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_sweepActorWithCallback is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsScene_sweepActorWithCallback((uptr)sceneCppPtr, (uptr)actorCppPtr, direction, maxDistance, result, blockingActorTypes, (uptr)callbackPtr, (needsPostFilter ? 1 : 0), shouldReportHit, shouldReportHitPostFilter);
	$endif
}

fn void physicsScene_resetCollisionFiltering(CppPtr sceneCppPtr, CppPtr actorCppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_resetCollisionFiltering is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsScene_resetCollisionFiltering((uptr)sceneCppPtr, (uptr)actorCppPtr);
	$endif
}

fn void physicsScene_setCollisionCallbacksEnabled(InteropTypedPtr zigLibCppPtr, CppPtr sceneCppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsScene_setCollisionCallbacksEnabled is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsScene_setCollisionCallbacksEnabled(zigLibCppPtr, (uptr)sceneCppPtr, enabled);
	$endif
}

// ===============================

// class PhysicsMaterial

fn CppPtr physicsMaterial_getDefaultMaterial(CppPtr physicsEngineCppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsMaterial_getDefaultMaterial_WASM(physicsEngineCppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsMaterial_getDefaultMaterial((uptr)physicsEngineCppPtr);
	$endif
}

fn CppPtr physicsMaterial_getBaseMaterial(CppPtr physicsEngineCppPtr, uint materialIndex)
{
	$if env::WASM:
		return basis::bindings::physicsMaterial_getBaseMaterial_WASM(physicsEngineCppPtr, materialIndex);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsMaterial_getBaseMaterial((uptr)physicsEngineCppPtr, materialIndex);
	$endif
}

fn CppPtr physicsMaterial_createMaterial(CppPtr physicsEngineCppPtr, int materialType, float staticFriction, float dynamicFriction, float restitution, bool drivable, bool walkable)
{
	$if env::WASM:
		const SIZE = int::size + float::size + float::size + float::size + 1 + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(int, materialType);
		stream.putFloat(staticFriction);
		stream.putFloat(dynamicFriction);
		stream.putFloat(restitution);
		stream.putBool(drivable);
		stream.putBool(walkable);

		return basis::bindings::physicsMaterial_createMaterial_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsMaterial_createMaterial((uptr)physicsEngineCppPtr, materialType, staticFriction, dynamicFriction, restitution, (drivable ? 1 : 0), (walkable ? 1 : 0));
	$endif
}

fn uint physicsMaterial_getBasePhysicsMaterialName(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsMaterial_getBasePhysicsMaterialName_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_PhysicsMaterial_getBasePhysicsMaterialName((uptr)cppPtr);
	$endif
}

fn void physicsMaterial_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsMaterial_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsMaterial_addRef((uptr)cppPtr);
	$endif
}

fn void physicsMaterial_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsMaterial_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsMaterial_release((uptr)cppPtr);
	$endif
}

fn bool physicsMaterial_isDrivable(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsMaterial_isDrivable_WASM(cppPtr) != 0;
	$else
		return basis::bindings::funcPtr_PhysicsMaterial_isDrivable((uptr)cppPtr) != 0;
	$endif
}

// ===============================

// class PhysicsShape

fn CppPtr physicsShape_createBox(CppPtr physicsEngineCppPtr, float width, float height, float depth, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + float::size + float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(width);
		stream.putFloat(height);
		stream.putFloat(depth);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createBox_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createBox((uptr)physicsEngineCppPtr, width, height, depth, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn CppPtr physicsShape_createSphere(CppPtr physicsEngineCppPtr, float radius, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(radius);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createSphere_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createSphere((uptr)physicsEngineCppPtr, radius, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn CppPtr physicsShape_createCapsule(CppPtr physicsEngineCppPtr, float radius, float height, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(radius);
		stream.putFloat(height);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createCapsule_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createCapsule((uptr)physicsEngineCppPtr, radius, height, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn CppPtr physicsShape_createCylinder(CppPtr physicsEngineCppPtr, float radius, float height, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(radius);
		stream.putFloat(height);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createCylinder_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createCylinder((uptr)physicsEngineCppPtr, radius, height, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn CppPtr physicsShape_createCylinderX(CppPtr physicsEngineCppPtr, float radius, float height, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(radius);
		stream.putFloat(height);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createCylinderX_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createCylinderX((uptr)physicsEngineCppPtr, radius, height, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn CppPtr physicsShape_createCylinderZ(CppPtr physicsEngineCppPtr, float radius, float height, CppPtr material, InteropVec3* localPosition, InteropQuaternion* localOrientation, bool exclusive)
{
	$if env::WASM:
		const SIZE = float::size + float::size + CppPtr::size + (3 * float::size) + (4 * float::size) + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putFloat(radius);
		stream.putFloat(height);
		stream.putInt(CppPtr, material);
		stream.put(Vec3, *localPosition);
		stream.put(Quaternion, *localOrientation);
		stream.putBool(exclusive);

		return basis::bindings::physicsShape_createCylinderZ_WASM(physicsEngineCppPtr, &buffer[0], SIZE);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsShape_createCylinderZ((uptr)physicsEngineCppPtr, radius, height, (uptr)material, localPosition, localOrientation, (exclusive ? 1 : 0));
	$endif
}

fn void physicsShape_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsShape_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsShape_addRef((uptr)cppPtr);
	$endif
}

fn void physicsShape_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsShape_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsShape_release((uptr)cppPtr);
	$endif
}

// ===============================

// class PhysicsActor

fn CppPtr physicsActor_createRigidBodyDynamic(ulong physicsEngineCppPtr, CppPtr* shapes, uint shapeCount, float mass, InteropVec3* coM, InteropVec3* initialPosition, InteropQuaternion* initialOrientation, bool kinematic, bool useCCD)
{
	$if env::WASM:
		const SIZE = 128;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(uint, shapeCount);
		for (uint i = 0; i < shapeCount; ++i)
		{
			stream.putInt(CppPtr, shapes[i]);
		}
		stream.putFloat(mass);
		stream.put(Vec3, *coM);
		stream.put(Vec3, *initialPosition);
		stream.put(Quaternion, *initialOrientation);
		stream.putBool(kinematic);
		stream.putBool(useCCD);

		return basis::bindings::physicsActor_createRigidBodyDynamic_WASM(physicsEngineCppPtr, &buffer[0], (uint)stream.cursorPosition);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsActor_createRigidBodyDynamic((uptr)physicsEngineCppPtr, (uptr*)shapes, shapeCount, mass, coM, initialPosition, initialOrientation, (kinematic ? 1 : 0), (useCCD ? 1 : 0));
	$endif
}

fn CppPtr physicsActor_createRigidBodyStatic(CppPtr physicsEngineCppPtr, CppPtr* shapes, uint shapeCount, InteropVec3* initialPosition, InteropQuaternion* initialOrientation)
{
	$if env::WASM:
		const SIZE = 128;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(uint, shapeCount);
		for (uint i = 0; i < shapeCount; ++i)
		{
			stream.putInt(CppPtr, shapes[i]);
		}
		stream.put(Vec3, *initialPosition);
		stream.put(Quaternion, *initialOrientation);

		return basis::bindings::physicsActor_createRigidBodyStatic_WASM(physicsEngineCppPtr, &buffer[0], (uint)stream.cursorPosition);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsActor_createRigidBodyStatic((uptr)physicsEngineCppPtr, (uptr*)shapes, shapeCount, initialPosition, initialOrientation);
	$endif
}

fn CppPtr physicsActor_createBoxTrigger(InteropTypedPtr zigLibCppPtr, CppPtr physicsEngineCppPtr, float width, float height, float depth, InteropVec3* initialPosition, InteropQuaternion* initialOrientation, bool ignoreStaticObjects, bool ignoreRemovedObjects)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsActor_createBoxTrigger is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsActor_createBoxTrigger(zigLibCppPtr, (uptr)physicsEngineCppPtr, width, height, depth, initialPosition, initialOrientation, (ignoreStaticObjects ? 1 : 0), (ignoreRemovedObjects ? 1 : 0));
	$endif
}

fn CppPtr physicsActor_createSphereTrigger(InteropTypedPtr zigLibCppPtr, CppPtr physicsEngineCppPtr, float radius, InteropVec3* initialPosition, InteropQuaternion* initialOrientation, bool ignoreStaticObjects, bool ignoreRemovedObjects)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsActor_createSphereTrigger is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsActor_createSphereTrigger(zigLibCppPtr, (uptr)physicsEngineCppPtr, radius, initialPosition, initialOrientation, (ignoreStaticObjects ? 1 : 0), (ignoreRemovedObjects ? 1 : 0));
	$endif
}

fn void physicsActor_setWorldTransform(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + QUATERNION_SIZE;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);

		basis::bindings::physicsActor_setWorldTransform_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsActor_setWorldTransform((uptr)cppPtr, position, orientation);
	$endif
}

fn void physicsActor_getWorldTransform(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + QUATERNION_SIZE;
		char[SIZE] buffer;

		basis::bindings::physicsActor_getWorldTransform_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		Quaternion o = stream.get(Quaternion);
		*position = v;
		*orientation = o;
	$else
		basis::bindings::funcPtr_PhysicsActor_getWorldTransform((uptr)cppPtr, position, orientation);
	$endif
}

fn void physicsActor_setKinematicTarget(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + QUATERNION_SIZE;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);

		basis::bindings::physicsActor_setKinematicTarget_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsActor_setKinematicTarget((uptr)cppPtr, position, orientation);
	$endif
}

fn void physicsActor_setMassData(CppPtr cppPtr, float mass, InteropVec3* centerOfMass)
{
	$if env::WASM:
		basis::bindings::physicsActor_setMassData_WASM(cppPtr, mass, centerOfMass.x, centerOfMass.y, centerOfMass.z);
	$else
		basis::bindings::funcPtr_PhysicsActor_setMassData((uptr)cppPtr, mass, centerOfMass);
	$endif
}

fn float physicsActor_getMass(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsActor_getMass_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_PhysicsActor_getMass((uptr)cppPtr);
	$endif
}

fn void physicsActor_setContactReportThreshold(CppPtr cppPtr, float threshold)
{
	$if env::WASM:
		basis::bindings::physicsActor_setContactReportThreshold_WASM(cppPtr, threshold);
	$else
		basis::bindings::funcPtr_PhysicsActor_setContactReportThreshold((uptr)cppPtr, threshold);
	$endif
}

fn void physicsActor_setSolverIterationCounts(CppPtr cppPtr, uint minPositionIters, uint minVelocityIters)
{
	$if env::WASM:
		basis::bindings::physicsActor_setSolverIterationCounts_WASM(cppPtr, minPositionIters, minVelocityIters);
	$else
		basis::bindings::funcPtr_PhysicsActor_setSolverIterationCounts((uptr)cppPtr, minPositionIters, minVelocityIters);
	$endif
}

fn void physicsActor_setAngularDamping(CppPtr cppPtr, float damping)
{
	$if env::WASM:
		basis::bindings::physicsActor_setAngularDamping_WASM(cppPtr, damping);
	$else
		basis::bindings::funcPtr_PhysicsActor_setAngularDamping((uptr)cppPtr, damping);
	$endif
}

fn void physicsActor_setMaxAngularVelocity(CppPtr cppPtr, float maxAngVel)
{
	$if env::WASM:
		basis::bindings::physicsActor_setMaxAngularVelocity_WASM(cppPtr, maxAngVel);
	$else
		basis::bindings::funcPtr_PhysicsActor_setMaxAngularVelocity((uptr)cppPtr, maxAngVel);
	$endif
}

fn void physicsActor_getWorldBounds(CppPtr cppPtr, InteropVec3* boundsMin, InteropVec3* boundsMax)
{
	$if env::WASM:
		const SIZE = 2 * VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::physicsActor_getWorldBounds_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 min = stream.get(Vec3);
		Vec3 max = stream.get(Vec3);
		*boundsMin = min;
		*boundsMax = max;
	$else
		basis::bindings::funcPtr_PhysicsActor_getWorldBounds((uptr)cppPtr, boundsMin, boundsMax);
	$endif
}

fn void physicsActor_associateWithGameObject(CppPtr cppPtr, CppPtr gameObjectCppPtr)
{
	$if env::WASM:
		basis::bindings::physicsActor_associateWithGameObject_WASM(cppPtr, gameObjectCppPtr);
	$else
		basis::bindings::funcPtr_PhysicsActor_associateWithGameObject((uptr)cppPtr, (uptr)gameObjectCppPtr);
	$endif
}

fn CppPtr physicsActor_getAssociatedGameObject(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsActor_getAssociatedGameObject_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsActor_getAssociatedGameObject((uptr)cppPtr);
	$endif
}

fn int physicsActor_isSleeping(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::physicsActor_isSleeping_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_PhysicsActor_isSleeping((uptr)cppPtr);
	$endif
}

fn void physicsActor_wakeUp(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsActor_wakeUp_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsActor_wakeUp((uptr)cppPtr);
	$endif
}

fn void physicsActor_putToSleep(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsActor_putToSleep_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsActor_putToSleep((uptr)cppPtr);
	$endif
}

fn void physicsActor_setLinearVelocity(CppPtr cppPtr, InteropVec3* linVel)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *linVel);

		basis::bindings::physicsActor_setLinearVelocity_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsActor_setLinearVelocity((uptr)cppPtr, linVel);
	$endif
}

fn void physicsActor_getLinearVelocity(CppPtr cppPtr, InteropVec3* linVel)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::physicsActor_getLinearVelocity_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*linVel = v;
	$else
		basis::bindings::funcPtr_PhysicsActor_getLinearVelocity((uptr)cppPtr, linVel);
	$endif
}

fn void physicsActor_setAngularVelocity(CppPtr cppPtr, InteropVec3* angVel)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *angVel);

		basis::bindings::physicsActor_setAngularVelocity_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsActor_setAngularVelocity((uptr)cppPtr, angVel);
	$endif
}

fn void physicsActor_getAngularVelocity(CppPtr cppPtr, InteropVec3* angVel)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::physicsActor_getAngularVelocity_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*angVel = v;
	$else
		basis::bindings::funcPtr_PhysicsActor_getAngularVelocity((uptr)cppPtr, angVel);
	$endif
}

fn void physicsActor_addForce(CppPtr cppPtr, InteropVec3* force, InteropVec3* position, bool wakeUp)
{
	$if env::WASM:
		char[2 * 3 * float::size + 1] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *force);
		stream.put(Vec3, *position);
		stream.putBool(wakeUp);

		basis::bindings::physicsActor_addForce_WASM(cppPtr, &buffer[0], buffer.len);
	$else
		basis::bindings::funcPtr_PhysicsActor_addForce((uptr)cppPtr, force, position, wakeUp ? 1 : 0);
	$endif
}

fn void physicsActor_addImpulse(CppPtr cppPtr, InteropVec3* impulse, InteropVec3* position, bool wakeUp)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + VEC3_SIZE + 1;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *impulse);
		stream.put(Vec3, *position);
		stream.putBool(wakeUp);

		basis::bindings::physicsActor_addImpulse_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_PhysicsActor_addImpulse((uptr)cppPtr, impulse, position, (wakeUp ? 1 : 0));
	$endif
}

fn void physicsActor_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsActor_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsActor_addRef((uptr)cppPtr);
	$endif
}

fn void physicsActor_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::physicsActor_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_PhysicsActor_release((uptr)cppPtr);
	$endif
}

// ===============================

// class PhysicsJoint

fn ulong physicsJoint_createFixedJoint(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_createFixedJoint is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsJoint_createFixedJoint((uptr)physicsEngineCppPtr, (uptr)actorACppPtr, actorAPosition, actorAOrientation, (uptr)actorBCppPtr, actorBPosition, actorBOrientation);
	$endif
}

fn ulong physicsJoint_createSphericalJoint(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_createSphericalJoint is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsJoint_createSphericalJoint((uptr)physicsEngineCppPtr, (uptr)actorACppPtr, actorAPosition, actorAOrientation, (uptr)actorBCppPtr, actorBPosition, actorBOrientation);
	$endif
}

fn ulong physicsJoint_createDistanceJoint(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_createDistanceJoint is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsJoint_createDistanceJoint((uptr)physicsEngineCppPtr, (uptr)actorACppPtr, actorAPosition, actorAOrientation, (uptr)actorBCppPtr, actorBPosition, actorBOrientation);
	$endif
}

fn ulong physicsJoint_createDof6Joint(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_createDof6Joint is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsJoint_createDof6Joint((uptr)physicsEngineCppPtr, (uptr)actorACppPtr, actorAPosition, actorAOrientation, (uptr)actorBCppPtr, actorBPosition, actorBOrientation);
	$endif
}

fn ulong physicsJoint_createSphericalSpringJoint(ulong physicsEngineCppPtr, ulong actorACppPtr, InteropVec3* actorAPosition, InteropQuaternion* actorAOrientation, ulong actorBCppPtr, InteropVec3* actorBPosition, InteropQuaternion* actorBOrientation, float stiffness, float damping, float forceLimit)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_createSphericalSpringJoint is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsJoint_createSphericalSpringJoint((uptr)physicsEngineCppPtr, (uptr)actorACppPtr, actorAPosition, actorAOrientation, (uptr)actorBCppPtr, actorBPosition, actorBOrientation, stiffness, damping, forceLimit);
	$endif
}

fn void physicsJoint_enableProjection(CppPtr cppPtr, uint jointType, bool projectToActor0, float linearTolerance, float angularTolerance)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_enableProjection is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_enableProjection((uptr)cppPtr, jointType, (projectToActor0 ? 1 : 0), linearTolerance, angularTolerance);
	$endif
}

fn void physicsJoint_setBreakForce(CppPtr cppPtr, uint jointType, float force, float torque)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setBreakForce is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setBreakForce((uptr)cppPtr, jointType, force, torque);
	$endif
}

fn void physicsJoint_setDof6Motion(CppPtr cppPtr, uint axis, uint motion)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setDof6Motion is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setDof6Motion((uptr)cppPtr, axis, motion);
	$endif
}

fn void physicsJoint_setDof6Drive(CppPtr cppPtr, uint drive, float driveStiffness, float driveDamping, float driveForceLimit, bool isAcceleration)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setDof6Drive is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setDof6Drive((uptr)cppPtr, drive, driveStiffness, driveDamping, driveForceLimit, (isAcceleration ? 1 : 0));
	$endif
}

fn void physicsJoint_setDof6TwistLimit(CppPtr cppPtr, float lower, float upper)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setDof6TwistLimit is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setDof6TwistLimit((uptr)cppPtr, lower, upper);
	$endif
}

fn void physicsJoint_setDof6SwingLimit(CppPtr cppPtr, float yLimitAngle, float zLimitAngle)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setDof6SwingLimit is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setDof6SwingLimit((uptr)cppPtr, yLimitAngle, zLimitAngle);
	$endif
}

fn void physicsJoint_setDriveGoalPose(CppPtr cppPtr, uint jointType, InteropVec3* posePosition, InteropQuaternion* poseOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setDriveGoalPose is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setDriveGoalPose((uptr)cppPtr, jointType, posePosition, poseOrientation);
	$endif
}

fn void physicsJoint_setLocalPose(CppPtr cppPtr, uint jointType, uint actorIndex, InteropVec3* posePosition, InteropQuaternion* poseOrientation)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setLocalPose is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setLocalPose((uptr)cppPtr, jointType, actorIndex, posePosition, poseOrientation);
	$endif
}

fn void physicsJoint_getConstraintForce(CppPtr cppPtr, uint jointType, InteropVec3* linear, InteropVec3* angular)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_getConstraintForce is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_getConstraintForce((uptr)cppPtr, jointType, linear, angular);
	$endif
}

fn void physicsJoint_setInvMassScale0(CppPtr cppPtr, uint jointType, float invMassScale)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setInvMassScale0 is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setInvMassScale0((uptr)cppPtr, jointType, invMassScale);
	$endif
}

fn void physicsJoint_setInvInertiaScale0(CppPtr cppPtr, uint jointType, float invInertiaScale)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setInvInertiaScale0 is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setInvInertiaScale0((uptr)cppPtr, jointType, invInertiaScale);
	$endif
}

fn void physicsJoint_setInvMassScale1(CppPtr cppPtr, uint jointType, float invMassScale)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setInvMassScale1 is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setInvMassScale1((uptr)cppPtr, jointType, invMassScale);
	$endif
}

fn void physicsJoint_setInvInertiaScale1(CppPtr cppPtr, uint jointType, float invInertiaScale)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_setInvInertiaScale1 is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_setInvInertiaScale1((uptr)cppPtr, jointType, invInertiaScale);
	$endif
}

fn float physicsJoint_getInvMassScale0(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_getInvMassScale0 is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PhysicsJoint_getInvMassScale0((uptr)cppPtr, jointType);
	$endif
}

fn float physicsJoint_getInvInertiaScale0(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_getInvInertiaScale0 is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PhysicsJoint_getInvInertiaScale0((uptr)cppPtr, jointType);
	$endif
}

fn float physicsJoint_getInvMassScale1(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_getInvMassScale1 is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PhysicsJoint_getInvMassScale1((uptr)cppPtr, jointType);
	$endif
}

fn float physicsJoint_getInvInertiaScale1(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_getInvInertiaScale1 is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PhysicsJoint_getInvInertiaScale1((uptr)cppPtr, jointType);
	$endif
}

fn void physicsJoint_addRef(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_addRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_addRef((uptr)cppPtr, jointType);
	$endif
}

fn void physicsJoint_release(CppPtr cppPtr, uint jointType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsJoint_release is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsJoint_release((uptr)cppPtr, jointType);
	$endif
}

// ===============================

// class PhysicsTriMesh

fn ulong physicsTriMesh_createTriMesh(ulong physicsEngineCppPtr, InteropString* data)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_createTriMesh is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_PhysicsTriMesh_createTriMesh((uptr)physicsEngineCppPtr, data);
	$endif
}

fn uint physicsTriMesh_getTriangleCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_getTriangleCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_PhysicsTriMesh_getTriangleCount((uptr)cppPtr);
	$endif
}

fn void physicsTriMesh_getTriangleVertices(CppPtr cppPtr, uint triangle, InteropVec3* p0, InteropVec3* p1, InteropVec3* p2)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_getTriangleVertices is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsTriMesh_getTriangleVertices((uptr)cppPtr, triangle, p0, p1, p2);
	$endif
}

fn float physicsTriMesh_pointDistance(CppPtr cppPtr, InteropVec3* point, InteropVec3* meshPosition, InteropQuaternion* meshOrientation, InteropVec3* closestPoint, uint* closestIndex)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_pointDistance is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_PhysicsTriMesh_pointDistance((uptr)cppPtr, point, meshPosition, meshOrientation, closestPoint, closestIndex);
	$endif
}

fn void physicsTriMesh_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_addRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsTriMesh_addRef((uptr)cppPtr);
	$endif
}

fn void physicsTriMesh_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsTriMesh_release is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsTriMesh_release((uptr)cppPtr);
	$endif
}

fn CppPtr physicsConvexMesh_createConvexMesh(CppPtr physicsEngineCppPtr, InteropVec3* vertices, uint vertexCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsConvexMesh_createConvexMesh is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_PhysicsConvexMesh_createConvexMesh((uptr)physicsEngineCppPtr, vertices, vertexCount);
	$endif
}

fn void physicsConvexMesh_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsConvexMesh_addRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsConvexMesh_addRef((uptr)cppPtr);
	$endif
}

fn void physicsConvexMesh_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("physicsConvexMesh_release is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_PhysicsConvexMesh_release((uptr)cppPtr);
	$endif
}

// ===============================

// class CharacterController

fn void characterController_setMovementVector(CppPtr cppPtr, InteropVec2* movementVector)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterController_setMovementVector is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CharacterController_setMovementVector((uptr)cppPtr, movementVector);
	$endif
}

fn void characterController_getMovementVector(CppPtr cppPtr, InteropVec2* movementVector)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterController_getMovementVector is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CharacterController_getMovementVector((uptr)cppPtr, movementVector);
	$endif
}

fn void characterController_getLinearVelocity(CppPtr cppPtr, InteropVec3* linearVelocity)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterController_getLinearVelocity is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CharacterController_getLinearVelocity((uptr)cppPtr, linearVelocity);
	$endif
}

fn void characterController_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterController_addRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CharacterController_addRef((uptr)cppPtr);
	$endif
}

fn void characterController_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterController_release is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_CharacterController_release((uptr)cppPtr);
	$endif
}

// ===============================

// class VehicleController

fn ulong vehicleController_createVehicleController(ulong physicsEngineCppPtr, InteropVehCtrlDesc* desc, int controllerType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_createVehicleController is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_VehicleController_createVehicleController((uptr)physicsEngineCppPtr, desc, controllerType);
	$endif
}

fn void vehicleController_reinit(CppPtr cppPtr, InteropVehCtrlDesc* desc)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_reinit is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_reinit((uptr)cppPtr, desc);
	$endif
}

fn void vehicleController_setInputData(CppPtr cppPtr, InteropVehInputData* inputData)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_setInputData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_setInputData((uptr)cppPtr, inputData);
	$endif
}

fn void vehicleController_getInputData(CppPtr cppPtr, InteropVehInputData* inputData)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getInputData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_getInputData((uptr)cppPtr, inputData);
	$endif
}

fn void vehicleController_startGearChange(CppPtr cppPtr, int targetGear)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_startGearChange is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_startGearChange((uptr)cppPtr, targetGear);
	$endif
}

fn void vehicleController_forceGearChange(CppPtr cppPtr, int targetGear)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_forceGearChange is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_forceGearChange((uptr)cppPtr, targetGear);
	$endif
}

fn void vehicleController_freezeInputData(CppPtr cppPtr, int forceBrakes)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_freezeInputData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_freezeInputData((uptr)cppPtr, forceBrakes);
	$endif
}

fn void vehicleController_unfreezeInputData(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_unfreezeInputData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_unfreezeInputData((uptr)cppPtr);
	$endif
}

fn uint vehicleController_getWheelCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getWheelCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_VehicleController_getWheelCount((uptr)cppPtr);
	$endif
}

fn void vehicleController_getWheelStateInfo(CppPtr cppPtr, uint wheelIndex, InteropVehWheelStateInfo* stateInfo)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getWheelStateInfo is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_getWheelStateInfo((uptr)cppPtr, wheelIndex, stateInfo);
	$endif
}

fn void vehicleController_getStateInfo(CppPtr cppPtr, InteropVehStateInfo* stateInfo)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getStateInfo is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_getStateInfo((uptr)cppPtr, stateInfo);
	$endif
}

fn void vehicleController_getDynamicState(CppPtr cppPtr, InteropVehDynamicState* state)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getDynamicState is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_getDynamicState((uptr)cppPtr, state);
	$endif
}

fn void vehicleController_setDynamicState(CppPtr cppPtr, InteropVehDynamicState* state)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_setDynamicState is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_setDynamicState((uptr)cppPtr, state);
	$endif
}

fn float vehicleController_getFastestWheelRotationSpeed(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_getFastestWheelRotationSpeed is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_VehicleController_getFastestWheelRotationSpeed((uptr)cppPtr);
	$endif
}

fn void vehicleController_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_addRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_addRef((uptr)cppPtr);
	$endif
}

fn void vehicleController_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("vehicleController_release is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_VehicleController_release((uptr)cppPtr);
	$endif
}

// ===============================

// class ResourceManager

fn CppPtr resourceManager_init()
{
	$if env::WASM:
		return basis::bindings::resourceManager_init_WASM();
	$else
		return (CppPtr)basis::bindings::funcPtr_ResourceManager_init();
	$endif
}

fn void resourceManager_deinit()
{
	$if env::WASM:
		basis::bindings::resourceManager_deinit_WASM();
	$else
		basis::bindings::funcPtr_ResourceManager_deinit();
	$endif
}

fn CppPtr resourceManager_acquireResource(CppPtr cppPtr, InteropString* resourcePath, int resourceType)
{
	$if env::WASM:
		return basis::bindings::resourceManager_acquireResource_WASM(cppPtr, resourcePath.ptr, resourcePath.len, resourceType);
	$else
		return (CppPtr)basis::bindings::funcPtr_ResourceManager_acquireResource((uptr)cppPtr, resourcePath, resourceType);
	$endif
}

fn void resourceManager_lock(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::resourceManager_lock_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_ResourceManager_lock((uptr)cppPtr);
	$endif
}

fn void resourceManager_unlock(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::resourceManager_unlock_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_ResourceManager_unlock((uptr)cppPtr);
	$endif
}

fn void resourceManager_registerResourceReloadedCallback(CppPtr resourceCppPtr, uint callbackID)
{
	$if env::WASM:
		basis::bindings::resourceManager_registerResourceReloadedCallback_WASM(resourceCppPtr, callbackID);
	$else
		basis::bindings::funcPtr_ResourceManager_registerResourceReloadedCallback((uptr)resourceCppPtr, callbackID);
	$endif
}

fn void resourceManager_unregisterResourceReloadedCallback(CppPtr resourceCppPtr, uint callbackID)
{
	$if env::WASM:
		basis::bindings::resourceManager_unregisterResourceReloadedCallback_WASM(resourceCppPtr, callbackID);
	$else
		basis::bindings::funcPtr_ResourceManager_unregisterResourceReloadedCallback((uptr)resourceCppPtr, callbackID);
	$endif
}

fn InteropString* resourceManager_beginGetResourcesWithFileExtension(CppPtr cppPtr, InteropString* fileExtension, uint* resourceCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resourceManager_beginGetResourcesWithFileExtension is not implemented for wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_ResourceManager_beginGetResourcesWithFileExtension((uptr)cppPtr, fileExtension, resourceCount);
	$endif
}

fn void resourceManager_endGetResourcesWithFileExtension()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resourceManager_endGetResourcesWithFileExtension is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ResourceManager_endGetResourcesWithFileExtension();
	$endif
}

fn void resourceManager_addLooseFileResourcePack(CppPtr cppPtr, InteropString* resourcePackName, InteropLooseFileMapping* mappings, uint mappingCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resourceManager_addLooseFileResourcePack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ResourceManager_addLooseFileResourcePack((uptr)cppPtr, resourcePackName, mappings, mappingCount);
	$endif
}

fn int resourceManager_getSourceFilePathForResource(CppPtr cppPtr, InteropString* resourcePath, InteropString* sourceFilePath)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resourceManager_getSourceFilePathForResource is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ResourceManager_getSourceFilePathForResource((uptr)cppPtr, resourcePath, sourceFilePath);
	$endif
}

// ===============================

// class Resource

fn CppPtr resource_getSharedMesh(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::resource_getSharedMesh_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Resource_getSharedMesh((uptr)cppPtr);
	$endif
}

fn int resource_hasPhysicsMesh(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::resource_hasPhysicsMesh_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Resource_hasPhysicsMesh((uptr)cppPtr);
	$endif
}

fn void resource_getPhysicsMeshData(CppPtr cppPtr, InteropString* data)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resource_getPhysicsMeshData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Resource_getPhysicsMeshData((uptr)cppPtr, data);
	$endif
}

fn CppPtr resource_getSharedMaterial(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::resource_getSharedMaterial_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Resource_getSharedMaterial((uptr)cppPtr);
	$endif
}

fn void resource_getRawData(CppPtr cppPtr, InteropString* data)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("resource_getRawData is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Resource_getRawData((uptr)cppPtr, data);
	$endif
}

fn float resource_getCurveYAtX(CppPtr cppPtr, float x)
{
	$if env::WASM:
		return basis::bindings::resource_getCurveYAtX_WASM(cppPtr, x);
	$else
		return basis::bindings::funcPtr_Resource_getCurveYAtX((uptr)cppPtr, x);
	$endif
}

fn void resource_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::resource_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Resource_addRef((uptr)cppPtr);
	$endif
}

fn void resource_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::resource_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Resource_release((uptr)cppPtr);
	$endif
}

// ===============================

// class Renderer

fn CppPtr renderer_getPrimaryScene(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getPrimaryScene_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Renderer_getPrimaryScene((uptr)cppPtr);
	$endif
}

fn void renderer_addCameraToBackOfQueue(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::renderer_addCameraToBackOfQueue_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_Renderer_addCameraToBackOfQueue((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn void renderer_addCameraToFrontOfQueue(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::renderer_addCameraToFrontOfQueue_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_Renderer_addCameraToFrontOfQueue((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn void renderer_removeCameraFromQueue(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::renderer_removeCameraFromQueue_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_Renderer_removeCameraFromQueue((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn CppPtr renderer_getMainCamera(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getMainCamera_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Renderer_getMainCamera((uptr)cppPtr);
	$endif
}

fn uint renderer_getWindowWidth(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getWindowWidth_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Renderer_getWindowWidth((uptr)cppPtr);
	$endif
}

fn uint renderer_getWindowHeight(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getWindowHeight_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Renderer_getWindowHeight((uptr)cppPtr);
	$endif
}

fn uint renderer_getRenderWidth(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getRenderWidth_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Renderer_getRenderWidth((uptr)cppPtr);
	$endif
}

fn uint renderer_getRenderHeight(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getRenderHeight_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Renderer_getRenderHeight((uptr)cppPtr);
	$endif
}

fn float renderer_getRenderScale(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderer_getRenderScale_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Renderer_getRenderScale((uptr)cppPtr);
	$endif
}

fn void renderer_setRenderScale(CppPtr cppPtr, float scale)
{
	$if env::WASM:
		basis::bindings::renderer_setRenderScale_WASM(cppPtr, scale);
	$else
		basis::bindings::funcPtr_Renderer_setRenderScale((uptr)cppPtr, scale);
	$endif
}

fn void renderer_setGraphicsOption(CppPtr cppPtr, int optionId, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_setGraphicsOption is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_setGraphicsOption((uptr)cppPtr, optionId, value);
	$endif
}

fn CppPtr renderer_createMesh(CppPtr cppPtr, CppPtr geomCppPtr, bool createImmutableGPUBuffers, InteropString* debugName)
{
	$if env::WASM:
		return basis::bindings::renderer_createMesh_WASM(
			cppPtr,
			geomCppPtr,
			createImmutableGPUBuffers,
			debugName.ptr,
			debugName.len,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_Renderer_createMesh((uptr)cppPtr, (uptr)geomCppPtr, (createImmutableGPUBuffers ? 1 : 0), debugName);
	$endif
}

fn CppPtr renderer_createMeshManual(CppPtr cppPtr, int vertexFormatType, uint vertexCount, uint indexCount, InteropString* debugName)
{
	$if env::WASM:
		return basis::bindings::renderer_createMeshManual_WASM(
			cppPtr,
			vertexFormatType,
			vertexCount,
			indexCount,
			debugName.ptr,
			debugName.len,
		);
	$else
		return (CppPtr)basis::bindings::funcPtr_Renderer_createMeshManual((uptr)cppPtr, vertexFormatType, vertexCount, indexCount, debugName);
	$endif
}

fn void renderer_captureSinglePre2DFrame(CppPtr cppPtr, InteropString* outputFolderPath)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_captureSinglePre2DFrame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_captureSinglePre2DFrame((uptr)cppPtr, outputFolderPath);
	$endif
}

fn void renderer_captureSingleFullEndUserFrame(CppPtr cppPtr, InteropString* outputFolderPath)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_captureSingleFullEndUserFrame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_captureSingleFullEndUserFrame((uptr)cppPtr, outputFolderPath);
	$endif
}

fn void renderer_captureSingleFullFrame(CppPtr cppPtr, InteropString* outputFolderPath)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_captureSingleFullFrame is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_captureSingleFullFrame((uptr)cppPtr, outputFolderPath);
	$endif
}

fn void renderer_startCapturingPre2DFrames(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_startCapturingPre2DFrames is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_startCapturingPre2DFrames((uptr)cppPtr, outputFolderPath, debugDrawInfo, interval);
	$endif
}

fn void renderer_startCapturingFullEndUserFrames(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_startCapturingFullEndUserFrames is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_startCapturingFullEndUserFrames((uptr)cppPtr, outputFolderPath, debugDrawInfo, interval);
	$endif
}

fn void renderer_startCapturingFullFrames(CppPtr cppPtr, InteropString* outputFolderPath, int debugDrawInfo, uint interval)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_startCapturingFullFrames is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_startCapturingFullFrames((uptr)cppPtr, outputFolderPath, debugDrawInfo, interval);
	$endif
}

fn void renderer_stopCapturingFrames(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_stopCapturingFrames is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_stopCapturingFrames((uptr)cppPtr);
	$endif
}

fn void renderer_applyDisplayOptions(CppPtr cppPtr, int renderWindowMode, int width, int height, bool vsync, int framerateLimit)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_applyDisplayOptions is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_applyDisplayOptions((uptr)cppPtr, renderWindowMode, width, height, (vsync ? 1 : 0), framerateLimit);
	$endif
}

fn void renderer_applyVsyncAndFramerateLimit(CppPtr cppPtr, bool vsync, int framerateLimit)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_applyVsyncAndFramerateLimit is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_Renderer_applyVsyncAndFramerateLimit((uptr)cppPtr, (vsync ? 1 : 0), framerateLimit);
	$endif
}

fn int renderer_getWindowMode(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_getWindowMode is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_Renderer_getWindowMode((uptr)cppPtr);
	$endif
}

fn CppPtr renderer_getDisplacementEffectRenderer(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("renderer_getDisplacementEffectRenderer is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_Renderer_getDisplacementEffectRenderer((uptr)cppPtr);
	$endif
}

// ===============================

// class RenderScene

fn CppPtr renderScene_getRootSceneNode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderScene_getRootSceneNode_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_RenderScene_getRootSceneNode((uptr)cppPtr);
	$endif
}

fn void renderScene_destroySceneNode(CppPtr cppPtr, CppPtr sceneNodeCppPtr)
{
	$if env::WASM:
		basis::bindings::renderScene_destroySceneNode_WASM(cppPtr, sceneNodeCppPtr);
	$else
		basis::bindings::funcPtr_RenderScene_destroySceneNode((uptr)cppPtr, (uptr)sceneNodeCppPtr);
	$endif
}

fn CppPtr renderScene_createCamera(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderScene_createCamera_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_RenderScene_createCamera((uptr)cppPtr);
	$endif
}

fn void renderScene_destroyCamera(CppPtr cppPtr, CppPtr cameraCppPtr)
{
	$if env::WASM:
		basis::bindings::renderScene_destroyCamera_WASM(cppPtr, cameraCppPtr);
	$else
		basis::bindings::funcPtr_RenderScene_destroyCamera((uptr)cppPtr, (uptr)cameraCppPtr);
	$endif
}

fn CppPtr renderScene_createDynamicMeshInstance(CppPtr cppPtr, CppPtr mesh, CppPtr* materials, uint materialCount)
{
	$if env::WASM:
		char[128] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(CppPtr, mesh);
		stream.putInt(uint, materialCount);
		for (uint i = 0; i < materialCount; ++i)
		{
			stream.putInt(CppPtr, materials[i]);
		}
		return basis::bindings::renderScene_createDynamicMeshInstance_WASM(cppPtr, &buffer[0], (uint)stream.cursorPosition);
	$else
		return (CppPtr)basis::bindings::funcPtr_RenderScene_createDynamicMeshInstance((uptr)cppPtr, (uptr)mesh, (uptr*)materials, materialCount);
	$endif
}

fn CppPtr renderScene_createStaticMeshInstance(CppPtr cppPtr, CppPtr mesh, CppPtr* materials, uint materialCount, bool addToBVH)
{
	$if env::WASM:
		char[128] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.putInt(CppPtr, mesh);
		stream.putInt(uint, materialCount);
		for (uint i = 0; i < materialCount; ++i)
		{
			stream.putInt(CppPtr, materials[i]);
		}
		return basis::bindings::renderScene_createStaticMeshInstance_WASM(cppPtr, &buffer[0], (uint)stream.cursorPosition, addToBVH);
	$else
		return (CppPtr)basis::bindings::funcPtr_RenderScene_createStaticMeshInstance((uptr)cppPtr, (uptr)mesh, (uptr*)materials, materialCount, (addToBVH ? 1 : 0));
	$endif
}

fn void renderScene_destroyMeshInstance(CppPtr cppPtr, CppPtr meshInstanceCppPtr)
{
	$if env::WASM:
		basis::bindings::renderScene_destroyMeshInstance_WASM(cppPtr, meshInstanceCppPtr);
	$else
		basis::bindings::funcPtr_RenderScene_destroyMeshInstance((uptr)cppPtr, (uptr)meshInstanceCppPtr);
	$endif
}

fn int renderScene_castRay(CppPtr cppPtr, InteropVec3* rayOrigin, InteropVec3* rayDirection, RendererInteropRayCastResult* result, uint hitGroupMask, int onlyAABB)
{
	$if env::WASM:
		char[128] buffer;

		uint writePos = 0;
		{
			BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
			stream.put(Vec3, *rayOrigin);
			stream.put(Vec3, *rayDirection);
			stream.putInt(uint, hitGroupMask);
			stream.putBool(onlyAABB == 1);
			writePos = (uint)stream.cursorPosition;
		}

		int ret = basis::bindings::renderScene_castRay_WASM(cppPtr, &buffer[0], writePos);

		if (ret == 1)
		{
			BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);

			result.hitPoint = stream.get(Vec3);
			result.hitPointNormal = stream.get(Vec3);
			result.hitObject = stream.getInt(uptr);
		}

		return ret;
	$else
		return basis::bindings::funcPtr_RenderScene_castRay((uptr)cppPtr, rayOrigin, rayDirection, result, hitGroupMask, onlyAABB);
	$endif
}

fn CppPtr renderScene_getTireTrackRenderer(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::renderScene_getTireTrackRenderer_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_RenderScene_getTireTrackRenderer((uptr)cppPtr);
	$endif
}

// ===============================

// class TireTrackRenderer

fn void tireTrackRenderer_clear(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_clear is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_clear((uptr)cppPtr);
	$endif
}

fn uint tireTrackRenderer_registerTire(CppPtr cppPtr, float width, bool isRightSideTire, uint tireType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_registerTire is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_TireTrackRenderer_registerTire((uptr)cppPtr, width, (isRightSideTire ? 1 : 0), tireType);
	$endif
}

fn void tireTrackRenderer_unregisterTire(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_unregisterTire is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_unregisterTire((uptr)cppPtr, id);
	$endif
}

fn void tireTrackRenderer_beginTireTrack(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_beginTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_beginTireTrack((uptr)cppPtr, id);
	$endif
}

fn void tireTrackRenderer_endTireTrack(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_endTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_endTireTrack((uptr)cppPtr, id);
	$endif
}

fn void tireTrackRenderer_updateTireTrack(CppPtr cppPtr, uint id, InteropVec3* contactPosition, InteropVec3* movementDirection, float longitudinalSlip, float lateralSlip, InteropVec3* groundNormal)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_updateTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_updateTireTrack((uptr)cppPtr, id, contactPosition, movementDirection, longitudinalSlip, lateralSlip, groundNormal);
	$endif
}

fn uint tireTrackRenderer_beginStaticTireTrack(CppPtr cppPtr, float width, bool isRightSideTire, uint tireType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_beginStaticTireTrack is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_TireTrackRenderer_beginStaticTireTrack((uptr)cppPtr, width, (isRightSideTire ? 1 : 0), tireType);
	$endif
}

fn void tireTrackRenderer_addPointToStaticTireTrack(CppPtr cppPtr, uint id, InteropVec3* contactPosition, InteropVec3* movementDirection, float longitudinalSlip, float lateralSlip, InteropVec3* groundNormal, float alpha)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_addPointToStaticTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_addPointToStaticTireTrack((uptr)cppPtr, id, contactPosition, movementDirection, longitudinalSlip, lateralSlip, groundNormal, alpha);
	$endif
}

fn void tireTrackRenderer_endStaticTireTrack(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_endStaticTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_endStaticTireTrack((uptr)cppPtr, id);
	$endif
}

fn void tireTrackRenderer_removeStaticTireTrack(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("tireTrackRenderer_removeStaticTireTrack is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_TireTrackRenderer_removeStaticTireTrack((uptr)cppPtr, id);
	$endif
}

// ===============================

// class MeshGeometry

fn ulong meshGeometry_newGeometry()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_newGeometry is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshGeometry_newGeometry();
	$endif
}

fn void meshGeometry_deleteGeometry(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_deleteGeometry is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometry_deleteGeometry((uptr)cppPtr);
	$endif
}

fn void meshGeometry_clear(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_clear is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometry_clear((uptr)cppPtr);
	$endif
}

fn ulong meshGeometry_addLodLevel(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_addLodLevel is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshGeometry_addLodLevel((uptr)cppPtr);
	$endif
}

fn ulong meshGeometry_getLodLevel(CppPtr cppPtr, char lodLevelIndex)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_getLodLevel is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshGeometry_getLodLevel((uptr)cppPtr, lodLevelIndex);
	$endif
}

fn char meshGeometry_getLodLevelCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometry_getLodLevelCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshGeometry_getLodLevelCount((uptr)cppPtr);
	$endif
}

// ===============================

// class MeshGeometryLodLevel

fn void meshGeometryLodLevel_clear(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometryLodLevel_clear is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometryLodLevel_clear((uptr)cppPtr);
	$endif
}

fn ulong meshGeometryLodLevel_addSubMesh(CppPtr cppPtr, int vertexFormatType)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometryLodLevel_addSubMesh is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshGeometryLodLevel_addSubMesh((uptr)cppPtr, vertexFormatType);
	$endif
}

fn ulong meshGeometryLodLevel_getSubMesh(CppPtr cppPtr, char subMeshIndex)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometryLodLevel_getSubMesh is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshGeometryLodLevel_getSubMesh((uptr)cppPtr, subMeshIndex);
	$endif
}

fn char meshGeometryLodLevel_getSubMeshCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometryLodLevel_getSubMeshCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshGeometryLodLevel_getSubMeshCount((uptr)cppPtr);
	$endif
}

// ===============================

// class MeshGeometrySubMesh

fn void meshGeometrySubMesh_clear(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_clear is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometrySubMesh_clear((uptr)cppPtr);
	$endif
}

fn void meshGeometrySubMesh_addIndex(CppPtr cppPtr, ushort index)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_addIndex is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometrySubMesh_addIndex((uptr)cppPtr, index);
	$endif
}

fn void meshGeometrySubMesh_addFace(CppPtr cppPtr, ushort index0, ushort index1, ushort index2)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_addFace is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometrySubMesh_addFace((uptr)cppPtr, index0, index1, index2);
	$endif
}

fn void meshGeometrySubMesh_addVertex(CppPtr cppPtr, char* vertex, uint vertexSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_addVertex is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshGeometrySubMesh_addVertex((uptr)cppPtr, vertex, vertexSize);
	$endif
}

fn int meshGeometrySubMesh_getVertexFormatType(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_getVertexFormatType is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshGeometrySubMesh_getVertexFormatType((uptr)cppPtr);
	$endif
}

fn uint meshGeometrySubMesh_getVertexCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_getVertexCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshGeometrySubMesh_getVertexCount((uptr)cppPtr);
	$endif
}

fn uint meshGeometrySubMesh_getIndexCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshGeometrySubMesh_getIndexCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshGeometrySubMesh_getIndexCount((uptr)cppPtr);
	$endif
}

// ===============================

// class Mesh

fn char mesh_getLodLevelCount(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::mesh_getLodLevelCount_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Mesh_getLodLevelCount((uptr)cppPtr);
	$endif
}

fn CppPtr mesh_getLodLevel(CppPtr cppPtr, char lodLevelIndex)
{
	$if env::WASM:
		return basis::bindings::mesh_getLodLevel_WASM(cppPtr, lodLevelIndex);
	$else
		return (CppPtr)basis::bindings::funcPtr_Mesh_getLodLevel((uptr)cppPtr, lodLevelIndex);
	$endif
}

fn void mesh_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::mesh_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Mesh_addRef((uptr)cppPtr);
	$endif
}

fn void mesh_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::mesh_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Mesh_release((uptr)cppPtr);
	$endif
}

// ===============================

// class MeshLodLevel

fn char meshLodLevel_getSubMeshCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshLodLevel_getSubMeshCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshLodLevel_getSubMeshCount((uptr)cppPtr);
	$endif
}

fn void meshLodLevel_setSubMeshCount(CppPtr cppPtr, char count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshLodLevel_setSubMeshCount is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshLodLevel_setSubMeshCount((uptr)cppPtr, count);
	$endif
}

fn ulong meshLodLevel_getSubMesh(CppPtr cppPtr, char subMeshIndex)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshLodLevel_getSubMesh is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_MeshLodLevel_getSubMesh((uptr)cppPtr, subMeshIndex);
	$endif
}

fn void meshLodLevel_getBounds(CppPtr cppPtr, InteropVec3* min, InteropVec3* max)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshLodLevel_getBounds is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshLodLevel_getBounds((uptr)cppPtr, min, max);
	$endif
}

fn void meshLodLevel_setBounds(CppPtr cppPtr, InteropVec3* min, InteropVec3* max)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshLodLevel_setBounds is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshLodLevel_setBounds((uptr)cppPtr, min, max);
	$endif
}

// ===============================

// class MeshSubMesh

fn int meshSubMesh_getVertexFormatType(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_getVertexFormatType is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshSubMesh_getVertexFormatType((uptr)cppPtr);
	$endif
}

fn uint meshSubMesh_getVertexCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_getVertexCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshSubMesh_getVertexCount((uptr)cppPtr);
	$endif
}

fn void meshSubMesh_setVertexCount(CppPtr cppPtr, uint count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_setVertexCount is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshSubMesh_setVertexCount((uptr)cppPtr, count);
	$endif
}

fn uint meshSubMesh_getIndexCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_getIndexCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_MeshSubMesh_getIndexCount((uptr)cppPtr);
	$endif
}

fn void meshSubMesh_setIndexCount(CppPtr cppPtr, uint count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_setIndexCount is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshSubMesh_setIndexCount((uptr)cppPtr, count);
	$endif
}

fn char* meshSubMesh_getVertices(CppPtr cppPtr, uint* bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_getVertices is not implemented for wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_MeshSubMesh_getVertices((uptr)cppPtr, bufferSize);
	$endif
}

fn ushort* meshSubMesh_getIndices(CppPtr cppPtr, uint* bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshSubMesh_getIndices is not implemented for wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_MeshSubMesh_getIndices((uptr)cppPtr, bufferSize);
	$endif
}

// ===============================

// class Material

fn void material_addRef(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::material_addRef_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Material_addRef((uptr)cppPtr);
	$endif
}

fn void material_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::material_release_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_Material_release((uptr)cppPtr);
	$endif
}

// ===============================

// class MeshInstance

fn void meshInstance_setVisible(CppPtr cppPtr, bool visible)
{
	$if env::WASM:
		basis::bindings::meshInstance_setVisible_WASM(cppPtr, visible);
	$else
		basis::bindings::funcPtr_MeshInstance_setVisible((uptr)cppPtr, (visible ? 1 : 0));
	$endif
}

fn bool meshInstance_isVisible(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::meshInstance_isVisible_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_MeshInstance_isVisible((uptr)cppPtr) != 0;
	$endif
}

fn CppPtr meshInstance_getMaterial(CppPtr cppPtr, uint subMeshIndex)
{
	$if env::WASM:
		return basis::bindings::meshInstance_getMaterial_WASM(cppPtr, subMeshIndex);
	$else
		return (CppPtr)basis::bindings::funcPtr_MeshInstance_getMaterial((uptr)cppPtr, subMeshIndex);
	$endif
}

fn void meshInstance_setMaterial(CppPtr cppPtr, CppPtr materialCppPtr, uint subMeshIndex)
{
	$if env::WASM:
		basis::bindings::meshInstance_setMaterial_WASM(cppPtr, materialCppPtr, subMeshIndex);
	$else
		basis::bindings::funcPtr_MeshInstance_setMaterial((uptr)cppPtr, (uptr)materialCppPtr, subMeshIndex);
	$endif
}

fn int meshInstance_getFlags(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::meshInstance_getFlags_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_MeshInstance_getFlags((uptr)cppPtr);
	$endif
}

fn int meshInstance_isFlagSet(CppPtr cppPtr, int flag)
{
	$if env::WASM:
		return basis::bindings::meshInstance_isFlagSet_WASM(cppPtr, flag);
	$else
		return basis::bindings::funcPtr_MeshInstance_isFlagSet((uptr)cppPtr, flag);
	$endif
}

fn void meshInstance_setFlagValue(CppPtr cppPtr, int flag, int value)
{
	$if env::WASM:
		basis::bindings::meshInstance_setFlagValue_WASM(cppPtr, flag, value);
	$else
		basis::bindings::funcPtr_MeshInstance_setFlagValue((uptr)cppPtr, flag, value);
	$endif
}

fn void meshInstance_updateLightProbeData(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::meshInstance_updateLightProbeData_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_MeshInstance_updateLightProbeData((uptr)cppPtr);
	$endif
}

fn CppPtr meshInstance_getParentSceneNode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::meshInstance_getParentSceneNode_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_MeshInstance_getParentSceneNode((uptr)cppPtr);
	$endif
}

fn void meshInstance_setCullDistanceMultiplier(CppPtr cppPtr, float multiplier)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshInstance_setCullDistanceMultiplier is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_MeshInstance_setCullDistanceMultiplier((uptr)cppPtr, multiplier);
	$endif
}

fn float meshInstance_getCullDistanceMultiplier(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("meshInstance_getCullDistanceMultiplier is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_MeshInstance_getCullDistanceMultiplier((uptr)cppPtr);
	$endif
}

// ===============================

// class Camera

fn void camera_setPerspective(CppPtr cppPtr, float fovY, float aspectRatio, float nearClip, float farClip)
{
	$if env::WASM:
		basis::bindings::camera_setPerspective_WASM(cppPtr, fovY, aspectRatio, nearClip, farClip);
	$else
		basis::bindings::funcPtr_Camera_setPerspective((uptr)cppPtr, fovY, aspectRatio, nearClip, farClip);
	$endif
}

fn void camera_setOrthographic(CppPtr cppPtr, float width, float height, float nearClip, float farClip)
{
	$if env::WASM:
		basis::bindings::camera_setOrthographic_WASM(cppPtr, width, height, nearClip, farClip);
	$else
		basis::bindings::funcPtr_Camera_setOrthographic((uptr)cppPtr, width, height, nearClip, farClip);
	$endif
}

fn void camera_getWorldPosition(CppPtr cppPtr, InteropVec3* worldPosition)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::camera_getWorldPosition_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*worldPosition = v;
	$else
		basis::bindings::funcPtr_Camera_getWorldPosition((uptr)cppPtr, worldPosition);
	$endif
}

fn void camera_getForwardDirection(CppPtr cppPtr, InteropVec3* forwardDirection)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::camera_getForwardDirection_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*forwardDirection = v;
	$else
		basis::bindings::funcPtr_Camera_getForwardDirection((uptr)cppPtr, forwardDirection);
	$endif
}

fn float camera_getFovY(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::camera_getFovY_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Camera_getFovY((uptr)cppPtr);
	$endif
}

fn float camera_getFovX(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::camera_getFovX_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Camera_getFovX((uptr)cppPtr);
	$endif
}

fn float camera_getNearClip(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::camera_getNearClip_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Camera_getNearClip((uptr)cppPtr);
	$endif
}

fn float camera_getFarClip(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::camera_getFarClip_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_Camera_getFarClip((uptr)cppPtr);
	$endif
}

fn void camera_getPickRay(CppPtr cppPtr, int screenX, int screenY, int space, InteropVec3* rayOrigin, InteropVec3* rayDirection)
{
	$if env::WASM:
		const SIZE = 2 * VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::camera_getPickRay_WASM(cppPtr, screenX, screenY, space, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 o = stream.get(Vec3);
		Vec3 d = stream.get(Vec3);
		*rayOrigin = o;
		*rayDirection = d;
	$else
		basis::bindings::funcPtr_Camera_getPickRay((uptr)cppPtr, screenX, screenY, space, rayOrigin, rayDirection);
	$endif
}

fn bool camera_worldToScreen(CppPtr cppPtr, InteropVec3* worldPos, float* x, float* y)
{
	$if env::WASM:
		const SIZE = 2 * float::size;
		char[SIZE] buffer;

		bool ret = basis::bindings::camera_worldToScreen_WASM(cppPtr, worldPos.x, worldPos.y, worldPos.z, &buffer[0], SIZE);
		if (!ret) return false;
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*x = stream.getFloat();
		*y = stream.getFloat();
		return true;
	$else
		return basis::bindings::funcPtr_Camera_worldToScreen((uptr)cppPtr, worldPos, x, y) != 0;
	$endif
}

fn void camera_worldToScreenUnbounded(CppPtr cppPtr, InteropVec3* worldPos, float* x, float* y)
{
	$if env::WASM:
		const SIZE = 2 * float::size;
		char[SIZE] buffer;

		basis::bindings::camera_worldToScreenUnbounded_WASM(cppPtr, worldPos.x, worldPos.y, worldPos.z, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		*x = stream.getFloat();
		*y = stream.getFloat();
	$else
		basis::bindings::funcPtr_Camera_worldToScreenUnbounded((uptr)cppPtr, worldPos, x, y);
	$endif
}

fn void camera_getViewMatrix(CppPtr cppPtr, InteropMat43* returnValue)
{
	$if env::WASM:
		const SIZE = MAT43_SIZE;
		char[SIZE] buffer;

		basis::bindings::camera_getViewMatrix_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Mat43 m = stream.get(Mat43);
		*returnValue = m;
	$else
		basis::bindings::funcPtr_Camera_getViewMatrix((uptr)cppPtr, returnValue);
	$endif
}

fn void camera_getProjectionMatrix(CppPtr cppPtr, InteropMat4* returnValue)
{
	$if env::WASM:
		const SIZE = MAT43_SIZE;
		char[SIZE] buffer;

		basis::bindings::camera_getProjectionMatrix_WASM(cppPtr, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Mat4 m = stream.get(Mat4);
		*returnValue = m;
	$else
		basis::bindings::funcPtr_Camera_getProjectionMatrix((uptr)cppPtr, returnValue);
	$endif
}

fn CppPtr camera_getParentSceneNode(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::camera_getParentSceneNode_WASM(cppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_Camera_getParentSceneNode((uptr)cppPtr);
	$endif
}

// ===============================

// class DisplacementEffectRenderer

fn uint displacementEffectRenderer_createShockwaveEffect(CppPtr cppPtr, InteropVec3* position, float radius, float duration)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_createShockwaveEffect is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_DisplacementEffectRenderer_createShockwaveEffect((uptr)cppPtr, position, radius, duration);
	$endif
}

fn uint displacementEffectRenderer_createForceFieldEffect(CppPtr cppPtr, InteropVec3* position, float radius, float animationSpeed)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_createForceFieldEffect is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_DisplacementEffectRenderer_createForceFieldEffect((uptr)cppPtr, position, radius, animationSpeed);
	$endif
}

fn uint displacementEffectRenderer_createGravityCraneEffect(CppPtr cppPtr, InteropVec3* position, float radius, float animationSpeed)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_createGravityCraneEffect is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_DisplacementEffectRenderer_createGravityCraneEffect((uptr)cppPtr, position, radius, animationSpeed);
	$endif
}

fn void displacementEffectRenderer_setEffectCutoffDistance(CppPtr cppPtr, uint id, float cutoffDistance)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_setEffectCutoffDistance is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_setEffectCutoffDistance((uptr)cppPtr, id, cutoffDistance);
	$endif
}

fn void displacementEffectRenderer_setEffectPosition(CppPtr cppPtr, uint id, InteropVec3* position)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_setEffectPosition is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_setEffectPosition((uptr)cppPtr, id, position);
	$endif
}

fn void displacementEffectRenderer_setEffectStrength(CppPtr cppPtr, uint id, float strength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_setEffectStrength is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_setEffectStrength((uptr)cppPtr, id, strength);
	$endif
}

fn void displacementEffectRenderer_stopEffect(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_stopEffect is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_stopEffect((uptr)cppPtr, id);
	$endif
}

fn void displacementEffectRenderer_killEffect(CppPtr cppPtr, uint id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_killEffect is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_killEffect((uptr)cppPtr, id);
	$endif
}

fn void displacementEffectRenderer_killAllEffects(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("displacementEffectRenderer_killAllEffects is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DisplacementEffectRenderer_killAllEffects((uptr)cppPtr);
	$endif
}

// ===============================

// class GameSession

fn int gameSession_getSessionType(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_getSessionType_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_getSessionType((uptr)cppPtr);
	$endif
}

fn uint gameSession_getClientCount(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_getClientCount_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_getClientCount((uptr)cppPtr);
	$endif
}

fn void gameSession_getClient(CppPtr cppPtr, uint clientIndex, InteropClientProxy* client)
{
	$if env::WASM:
		const SIZE = int::size;
		char[SIZE] buffer;

		basis::bindings::gameSession_getClient_WASM(cppPtr, clientIndex, &buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		client.hostID = stream.getInt(int);
	$else
		basis::bindings::funcPtr_GameSession_getClient((uptr)cppPtr, clientIndex, client);
	$endif
}

fn int gameSession_isPaused(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_isPaused_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_isPaused((uptr)cppPtr);
	$endif
}

fn void gameSession_requestPause(CppPtr cppPtr, int paused)
{
	$if env::WASM:
		basis::bindings::gameSession_requestPause_WASM(cppPtr, paused);
	$else
		basis::bindings::funcPtr_GameSession_requestPause((uptr)cppPtr, paused);
	$endif
}

fn uint gameSession_getTickLevel(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_getTickLevel_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_getTickLevel((uptr)cppPtr);
	$endif
}

fn void gameSession_setTickLevel(CppPtr cppPtr, uint level)
{
	$if env::WASM:
		basis::bindings::gameSession_setTickLevel_WASM(cppPtr, level);
	$else
		basis::bindings::funcPtr_GameSession_setTickLevel((uptr)cppPtr, level);
	$endif
}

fn void gameSession_requestSetTickLevel(CppPtr cppPtr, uint level)
{
	$if env::WASM:
		basis::bindings::gameSession_requestSetTickLevel_WASM(cppPtr, level);
	$else
		basis::bindings::funcPtr_GameSession_requestSetTickLevel((uptr)cppPtr, level);
	$endif
}

fn int gameSession_hasStarted(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_hasStarted_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_hasStarted((uptr)cppPtr);
	$endif
}

fn int gameSession_hasEnded(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_hasEnded_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_hasEnded((uptr)cppPtr);
	$endif
}

fn ulong gameSession_getLevelData(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_getLevelData_WASM(cppPtr);
	$else
		return (ulong)basis::bindings::funcPtr_GameSession_getLevelData((uptr)cppPtr);
	$endif
}

fn int gameSession_isContinuousSession(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_isContinuousSession_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_isContinuousSession((uptr)cppPtr);
	$endif
}

fn void gameSession_getGameTypeName(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::gameSession_getGameTypeName_WASM(cppPtr, tempMemory.ptr, (uint)tempMemory.len);
		value.ptr = tempMemory.ptr;
		value.len = length;
	$else
		basis::bindings::funcPtr_GameSession_getGameTypeName((uptr)cppPtr, value);
	$endif
}

fn int gameSession_isRestoredFromSave(CppPtr cppPtr)
{
	$if env::WASM:
		return basis::bindings::gameSession_isRestoredFromSave_WASM(cppPtr);
	$else
		return basis::bindings::funcPtr_GameSession_isRestoredFromSave((uptr)cppPtr);
	$endif
}

// ===============================

// class GameState

fn CppPtr gameState_getGameObject(CppPtr cppPtr, uint objectNameHash)
{
	$if env::WASM:
		return basis::bindings::gameState_getGameObject_WASM(cppPtr, objectNameHash);
	$else
		return (CppPtr)basis::bindings::funcPtr_GameState_getGameObject((uptr)cppPtr, objectNameHash);
	$endif
}

fn CppPtr gameState_getGameObjectFromRenderable(CppPtr cppPtr, CppPtr renderableCppPtr)
{
	$if env::WASM:
		return basis::bindings::gameState_getGameObjectFromRenderable_WASM(cppPtr, renderableCppPtr);
	$else
		return (CppPtr)basis::bindings::funcPtr_GameState_getGameObjectFromRenderable((uptr)cppPtr, (uptr)renderableCppPtr);
	$endif
}

fn void gameState_createGameObject(CppPtr cppPtr, InteropString* objectName, InteropString* objectType, bool propagate)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();

		BinaryWriteStream stream = binary_stream::initWriteStream(tempMemory[..], true);
		stream.putString(basis::fromInteropString(objectName));
		stream.putString(basis::fromInteropString(objectType));
		stream.putBool(propagate);

		basis::bindings::gameState_createGameObject_WASM(cppPtr, tempMemory.ptr, (uint)stream.cursorPosition);
	$else
		basis::bindings::funcPtr_GameState_createGameObject((uptr)cppPtr, objectName, objectType, (propagate ? 1 : 0));
	$endif
}

fn void gameState_createGameObjectWithStartTransform(CppPtr cppPtr, InteropString* objectName, InteropString* objectType, InteropVec3* pos, InteropQuaternion* ori, bool propagate)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();

		BinaryWriteStream stream = binary_stream::initWriteStream(tempMemory[..], true);
		stream.putString(basis::fromInteropString(objectName));
		stream.putString(basis::fromInteropString(objectType));
		stream.put(Vec3, *pos);
		stream.put(Quaternion, *ori);
		stream.putBool(propagate);

		basis::bindings::gameState_createGameObjectWithStartTransform_WASM(cppPtr, tempMemory.ptr, (uint)stream.cursorPosition);
	$else
		basis::bindings::funcPtr_GameState_createGameObjectWithStartTransform((uptr)cppPtr, objectName, objectType, pos, ori, (propagate ? 1 : 0));
	$endif
}

fn void gameState_createGameObjectWithSpawnPointIndex(CppPtr cppPtr, InteropString* objectName, InteropString* objectType, uint spawnPointIndex, bool propagate)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();

		BinaryWriteStream stream = binary_stream::initWriteStream(tempMemory[..], true);
		stream.putString(basis::fromInteropString(objectName));
		stream.putString(basis::fromInteropString(objectType));
		stream.putInt(uint, spawnPointIndex);
		stream.putBool(propagate);

		basis::bindings::gameState_createGameObjectWithSpawnPointIndex_WASM(cppPtr, tempMemory.ptr, (uint)stream.cursorPosition);
	$else
		basis::bindings::funcPtr_GameState_createGameObjectWithSpawnPointIndex((uptr)cppPtr, objectName, objectType, spawnPointIndex, (propagate ? 1 : 0));
	$endif
}

fn void gameState_createGameObjectWithSpawnPointName(CppPtr cppPtr, InteropString* objectName, InteropString* objectType, InteropString* spawnPointName, bool propagate)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();

		BinaryWriteStream stream = binary_stream::initWriteStream(tempMemory[..], true);
		stream.putString(basis::fromInteropString(objectName));
		stream.putString(basis::fromInteropString(objectType));
		stream.putString(basis::fromInteropString(spawnPointName));
		stream.putBool(propagate);

		basis::bindings::gameState_createGameObjectWithSpawnPointName_WASM(cppPtr, tempMemory.ptr, (uint)stream.cursorPosition);
	$else
		basis::bindings::funcPtr_GameState_createGameObjectWithSpawnPointName((uptr)cppPtr, objectName, objectType, spawnPointName, (propagate ? 1 : 0));
	$endif
}

fn void gameState_createGameObjectWithParameters(CppPtr cppPtr, ulong paramsCppPtr, bool propagate)
{
	$if env::WASM:
		basis::bindings::gameState_createGameObjectWithParameters_WASM(cppPtr, paramsCppPtr, propagate);
	$else
		basis::bindings::funcPtr_GameState_createGameObjectWithParameters((uptr)cppPtr, (uptr)paramsCppPtr, (propagate ? 1 : 0));
	$endif
}

fn void gameState_destroyGameObject(CppPtr cppPtr, uint objectNameHash, bool propagate, bool destroyImmediately)
{
	$if env::WASM:
		basis::bindings::gameState_destroyGameObject_WASM(cppPtr, objectNameHash, propagate, destroyImmediately);
	$else
		basis::bindings::funcPtr_GameState_destroyGameObject((uptr)cppPtr, objectNameHash, (propagate ? 1 : 0), (destroyImmediately ? 1 : 0));
	$endif
}

fn bool gameState_hasGameObject(CppPtr cppPtr, uint objectNameHash)
{
	$if env::WASM:
		return basis::bindings::gameState_hasGameObject_WASM(cppPtr, objectNameHash);
	$else
		return basis::bindings::funcPtr_GameState_hasGameObject((uptr)cppPtr, objectNameHash) != 0;
	$endif
}

fn void gameState_setAvatarObject(CppPtr cppPtr, uint objectNameHash, int hostID)
{
	$if env::WASM:
		basis::bindings::gameState_setAvatarObject_WASM(cppPtr, objectNameHash, hostID);
	$else
		basis::bindings::funcPtr_GameState_setAvatarObject((uptr)cppPtr, objectNameHash, hostID);
	$endif
}

fn void gameState_clearAvatarObject(CppPtr cppPtr, int hostID)
{
	$if env::WASM:
		basis::bindings::gameState_clearAvatarObject_WASM(cppPtr, hostID);
	$else
		basis::bindings::funcPtr_GameState_clearAvatarObject((uptr)cppPtr, hostID);
	$endif
}

fn uint gameState_getAvatarObjectByHostID(CppPtr cppPtr, int hostID)
{
	$if env::WASM:
		return basis::bindings::gameState_getAvatarObjectByHostID_WASM(cppPtr, hostID);
	$else
		return basis::bindings::funcPtr_GameState_getAvatarObjectByHostID((uptr)cppPtr, hostID);
	$endif
}

fn int gameState_getHostIDByAvatarObject(CppPtr cppPtr, uint avatarNameHash)
{
	$if env::WASM:
		return basis::bindings::gameState_getHostIDByAvatarObject_WASM(cppPtr, avatarNameHash);
	$else
		return basis::bindings::funcPtr_GameState_getHostIDByAvatarObject((uptr)cppPtr, avatarNameHash);
	$endif
}

fn void gameState_broadcastScriptMessage(CppPtr cppPtr, CppPtr senderCppPtr, InteropString* message)
{
	$if env::WASM:
		basis::bindings::gameState_broadcastScriptMessage_WASM(cppPtr, senderCppPtr, message.ptr, message.len);
	$else
		basis::bindings::funcPtr_GameState_broadcastScriptMessage((uptr)cppPtr, (uptr)senderCppPtr, message);
	$endif
}

fn void gameState_sendScriptMessageToGameObject(CppPtr cppPtr, CppPtr senderCppPtr, InteropString* receiverName, InteropString* message)
{
	$if env::WASM:
		basis::bindings::gameState_sendScriptMessageToGameObject_WASM(cppPtr, senderCppPtr, receiverName.ptr, receiverName.len, message.ptr, message.len);
	$else
		basis::bindings::funcPtr_GameState_sendScriptMessageToGameObject((uptr)cppPtr, (uptr)senderCppPtr, receiverName, message);
	$endif
}

fn void gameState_generateGameObjectName(CppPtr cppPtr, InteropString* prefix, int randomPartLength, InteropString* result)
{
	$if env::WASM:
		char[] tempMemory = getWasmTempMemory();
		uint length = basis::bindings::gameState_generateGameObjectName_WASM(cppPtr, prefix.ptr, prefix.len, randomPartLength, tempMemory.ptr, (uint)tempMemory.len);
		result.ptr = tempMemory.ptr;
		result.len = length;
	$else
		basis::bindings::funcPtr_GameState_generateGameObjectName((uptr)cppPtr, prefix, randomPartLength, result);
	$endif
}

// ===============================

// class LevelData

fn ulong levelData_getDataBlockManager(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelData_getDataBlockManager is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_LevelData_getDataBlockManager((uptr)cppPtr);
	$endif
}

// ===============================

// class LevelDataBlockManager

fn ulong levelDataBlockManager_getDataBlock(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlockManager_getDataBlock is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_LevelDataBlockManager_getDataBlock((uptr)cppPtr, name);
	$endif
}

fn ulong levelDataBlockManager_addDataBlock(CppPtr cppPtr, InteropString* name, uint bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlockManager_addDataBlock is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_LevelDataBlockManager_addDataBlock((uptr)cppPtr, name, bufferSize);
	$endif
}

fn ulong levelDataBlockManager_addDataBlockIfDoesNotExist(CppPtr cppPtr, InteropString* name, uint bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlockManager_addDataBlockIfDoesNotExist is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_LevelDataBlockManager_addDataBlockIfDoesNotExist((uptr)cppPtr, name, bufferSize);
	$endif
}

fn ulong levelDataBlockManager_getMutableDataBlock(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlockManager_getMutableDataBlock is not implemented for wasm.");
		return 0;
	$else
		return (ulong)basis::bindings::funcPtr_LevelDataBlockManager_getMutableDataBlock((uptr)cppPtr, name);
	$endif
}

fn int levelDataBlockManager_hasDataBlock(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlockManager_hasDataBlock is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_LevelDataBlockManager_hasDataBlock((uptr)cppPtr, name);
	$endif
}

// ===============================

// class LevelDataBlock

fn char* levelDataBlock_getReadBuffer(CppPtr cppPtr, uint* bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_getReadBuffer is not implemented for wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_LevelDataBlock_getReadBuffer((uptr)cppPtr, bufferSize);
	$endif
}

fn uint levelDataBlock_getChunkStartReadBufferPosition(CppPtr cppPtr, uint chunkIndex)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_getChunkStartReadBufferPosition is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_LevelDataBlock_getChunkStartReadBufferPosition((uptr)cppPtr, chunkIndex);
	$endif
}

fn void levelDataBlock_setReadBufferPosition(CppPtr cppPtr, uint position)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_setReadBufferPosition is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_LevelDataBlock_setReadBufferPosition((uptr)cppPtr, position);
	$endif
}

fn char* levelDataBlock_getWriteBuffer(CppPtr cppPtr, uint* bufferSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_getWriteBuffer is not implemented for wasm.");
		return null;
	$else
		return basis::bindings::funcPtr_LevelDataBlock_getWriteBuffer((uptr)cppPtr, bufferSize);
	$endif
}

fn uint levelDataBlock_beginWritingChunk(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_beginWritingChunk is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_LevelDataBlock_beginWritingChunk((uptr)cppPtr);
	$endif
}

fn void levelDataBlock_finishWritingChunk(CppPtr cppPtr, uint position)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_finishWritingChunk is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_LevelDataBlock_finishWritingChunk((uptr)cppPtr, position);
	$endif
}

fn uint levelDataBlock_getChunkCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("levelDataBlock_getChunkCount is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_LevelDataBlock_getChunkCount((uptr)cppPtr);
	$endif
}

// ===============================

// class NavMeshRuntime

fn bool navMeshRuntime_hasNavMesh(uint navMeshID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_hasNavMesh is not implemented for wasm.");
		return false;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_hasNavMesh(navMeshID) != 0;
	$endif
}

fn int navMeshRuntime_findPath(uint navMeshID, InteropVec3* startPoint, InteropVec3* endPoint, InteropNavMeshQueryFilter* filter, InteropVec3* pathArray, uint pathArraySize, uint* pathLength, float searchBoxSize, uint* ignoredSoftObstacles, uint ignoredSoftObstacleCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_findPath is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_findPath(navMeshID, startPoint, endPoint, filter, pathArray, pathArraySize, pathLength, searchBoxSize, ignoredSoftObstacles, ignoredSoftObstacleCount);
	$endif
}

fn int navMeshRuntime_findClosestPointOnNavMesh(uint navMeshID, InteropVec3* center, InteropVec3* result, float searchBoxSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_findClosestPointOnNavMesh is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_findClosestPointOnNavMesh(navMeshID, center, result, searchBoxSize);
	$endif
}

fn int navMeshRuntime_findRandomPointAroundCircle(uint navMeshID, InteropVec3* center, float maxRadius, InteropVec3* result, float searchBoxSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_findRandomPointAroundCircle is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_findRandomPointAroundCircle(navMeshID, center, maxRadius, result, searchBoxSize);
	$endif
}

fn int navMeshRuntime_overlapsNavMesh(uint navMeshID, InteropVec3* center, InteropNavMeshQueryFilter* filter, InteropVec3* searchBoxSize)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_overlapsNavMesh is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_overlapsNavMesh(navMeshID, center, filter, searchBoxSize);
	$endif
}

fn uint navMeshRuntime_addObstacle(uint navMeshID, float radius, uint obstacleType, InteropVec3* initialPosition, InteropVec3* initialLinearVelocity)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_addObstacle is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_NavMeshRuntime_addObstacle(navMeshID, radius, obstacleType, initialPosition, initialLinearVelocity);
	$endif
}

fn void navMeshRuntime_updateObstacle(uint navMeshID, uint obstacleID, InteropVec3* position, InteropVec3* linearVelocity)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_updateObstacle is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_NavMeshRuntime_updateObstacle(navMeshID, obstacleID, position, linearVelocity);
	$endif
}

fn void navMeshRuntime_removeObstacle(uint navMeshID, uint obstacleID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("navMeshRuntime_removeObstacle is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_NavMeshRuntime_removeObstacle(navMeshID, obstacleID);
	$endif
}

// ===============================

// class StreamingUtils

fn void streamingUtils_setStreamingPosition(InteropVec3* pos)
{
	$if env::WASM:
		basis::bindings::streamingUtils_setStreamingPosition_WASM(pos.x, pos.y, pos.z);
	$else
		basis::bindings::funcPtr_StreamingUtils_setStreamingPosition(pos);
	$endif
}

fn void streamingUtils_getStreamingPosition(InteropVec3* pos)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE;
		char[SIZE] buffer;

		basis::bindings::streamingUtils_getStreamingPosition_WASM(&buffer[0], SIZE);
		BinaryReadStream stream = binary_stream::initReadStream(buffer[..], true);
		Vec3 v = stream.get(Vec3);
		*pos = v;
	$else
		basis::bindings::funcPtr_StreamingUtils_getStreamingPosition(pos);
	$endif
}

fn void streamingUtils_setStreamingPositionUpdateMode(int mode)
{
	$if env::WASM:
		basis::bindings::streamingUtils_setStreamingPositionUpdateMode_WASM(mode);
	$else
		basis::bindings::funcPtr_StreamingUtils_setStreamingPositionUpdateMode(mode);
	$endif
}

fn int streamingUtils_getStreamingPositionUpdateMode()
{
	$if env::WASM:
		return basis::bindings::streamingUtils_getStreamingPositionUpdateMode_WASM();
	$else
		return basis::bindings::funcPtr_StreamingUtils_getStreamingPositionUpdateMode();
	$endif
}

// ===============================

// class ScreenFade

fn int screenFade_isActive()
{
	$if env::WASM:
		return basis::bindings::screenFade_isActive_WASM();
	$else
		return basis::bindings::funcPtr_ScreenFade_isActive();
	$endif
}

fn void screenFade_fade(InteropColor* from, InteropColor* to, float duration)
{
	$if env::WASM:
		basis::bindings::screenFade_fade_WASM(
			from.r,
			from.g,
			from.b,
			from.a,
			to.r,
			to.g,
			to.b,
			to.a,
			duration,
		);
	$else
		basis::bindings::funcPtr_ScreenFade_fade(from, to, duration);
	$endif
}

fn void screenFade_fadeWithCallback(InteropColor* from, InteropColor* to, float duration, FP_void callback)
{
	$if env::WASM:
		IntPtr callbackIntPtr = (IntPtr)callback;
		basis::bindings::screenFade_fadeWithCallback_WASM(
			from.r,
			from.g,
			from.b,
			from.a,
			to.r,
			to.g,
			to.b,
			to.a,
			duration,
			callbackIntPtr,
		);
	$else
		basis::bindings::funcPtr_ScreenFade_fadeWithCallback(from, to, duration, callback);
	$endif
}

fn void screenFade_setColor(InteropColor* color)
{
	$if env::WASM:
		basis::bindings::screenFade_setColor_WASM(
			color.r,
			color.g,
			color.b,
			color.a,
		);
	$else
		basis::bindings::funcPtr_ScreenFade_setColor(color);
	$endif
}

fn void screenFade_clear()
{
	$if env::WASM:
		basis::bindings::screenFade_clear_WASM();
	$else
		basis::bindings::funcPtr_ScreenFade_clear();
	$endif
}

// ===============================

// class StateMachine

fn void stateMachine_registerFlowState(InteropTypedPtr zigLibCppPtr, CppPtr cppPtr, InteropString* name, IntPtr flowStateInterfacePtr, int flags, InteropTypedPtr* resultPtr)
{
	$if env::WASM:
		char* resultBuffer = (char*)resultPtr;

		basis::bindings::stateMachine_registerFlowState_WASM(
			zigLibCppPtr.ptr,
			zigLibCppPtr.type,
			cppPtr,
			name.ptr,
			name.len,
			(IntPtr64)flowStateInterfacePtr,
			flags,
			resultBuffer,
		);
	$else
		basis::bindings::funcPtr_StateMachine_registerFlowState(zigLibCppPtr, (uptr)cppPtr, name, flowStateInterfacePtr, flags, resultPtr);
	$endif
}

fn void stateMachine_setCallbacksForGroup(CppPtr cppPtr, InteropString* groupName, FP_void enterCallback, FP_void exitCallback)
{
	$if env::WASM:
		IntPtr enterCallbackIntPtr = (IntPtr)enterCallback;
		IntPtr exitCallbackIntPtr = (IntPtr)exitCallback;
		basis::bindings::stateMachine_setCallbacksForGroup_WASM(
			cppPtr,
			groupName.ptr,
			groupName.len,
			(WasmFuncPtr)enterCallbackIntPtr,
			(WasmFuncPtr)exitCallbackIntPtr,
		);
	$else
		basis::bindings::funcPtr_StateMachine_setCallbacksForGroup((uptr)cppPtr, groupName, enterCallback, exitCallback);
	$endif
}

fn void stateMachine_clearCallbacksForGroup(CppPtr cppPtr, InteropString* groupName)
{
	$if env::WASM:
		basis::bindings::stateMachine_clearCallbacksForGroup_WASM(cppPtr, groupName.ptr, groupName.len);
	$else
		basis::bindings::funcPtr_StateMachine_clearCallbacksForGroup((uptr)cppPtr, groupName);
	$endif
}

// ===============================

// class FlowState

fn void flowState_startTransition(InteropTypedPtr thisPtr, char* name, uint nameLength)
{
	$if env::WASM:
		basis::bindings::flowState_startTransition_WASM(thisPtr.ptr, thisPtr.type, name, nameLength);
	$else
		basis::bindings::funcPtr_FlowState_startTransition(thisPtr, name, nameLength);
	$endif
}

fn void flowState_subscribeToMessageCategory(InteropTypedPtr thisPtr, int cat)
{
	$if env::WASM:
		basis::bindings::flowState_subscribeToMessageCategory_WASM(thisPtr.ptr, thisPtr.type, cat);
	$else
		basis::bindings::funcPtr_FlowState_subscribeToMessageCategory(thisPtr, cat);
	$endif
}

fn CppPtr flowState_allocMsgParams(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::flowState_allocMsgParams_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_FlowState_allocMsgParams(thisPtr);
	$endif
}

fn void flowState_sendMessage(InteropTypedPtr thisPtr, int message, CppPtr parameters)
{
	$if env::WASM:
		basis::bindings::flowState_sendMessage_WASM(thisPtr.ptr, thisPtr.type, message, parameters);
	$else
		basis::bindings::funcPtr_FlowState_sendMessage(thisPtr, message, (uptr)parameters);
	$endif
}

fn CppPtr flowState_getClient(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::flowState_getClient_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_FlowState_getClient(thisPtr);
	$endif
}

fn CppPtr flowState_getServer(InteropTypedPtr thisPtr)
{
	$if env::WASM:
		return basis::bindings::flowState_getServer_WASM(thisPtr.ptr, thisPtr.type);
	$else
		return (CppPtr)basis::bindings::funcPtr_FlowState_getServer(thisPtr);
	$endif
}

// ===============================

// class DebugOverlay

fn int debugOverlay_isVisible()
{
	$if env::WASM:
		return basis::bindings::debugOverlay_isVisible_WASM();
	$else
		return basis::bindings::funcPtr_DebugOverlay_isVisible();
	$endif
}

fn void debugOverlay_setImGuiMenuBarCallbackEnabled(InteropTypedPtr zigLibCppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("debugOverlay_setImGuiMenuBarCallbackEnabled is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DebugOverlay_setImGuiMenuBarCallbackEnabled(zigLibCppPtr, enabled);
	$endif
}

fn void debugOverlay_setImGuiCallbackEnabled(InteropTypedPtr zigLibCppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("debugOverlay_setImGuiCallbackEnabled is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DebugOverlay_setImGuiCallbackEnabled(zigLibCppPtr, enabled);
	$endif
}

fn void debugOverlay_debugTrace(char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::debugOverlay_debugTrace_WASM(data, dataLength);
	$else
		basis::bindings::funcPtr_DebugOverlay_debugTrace(data, dataLength);
	$endif
}

fn void debugOverlay_debugWarning(char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::debugOverlay_debugWarning_WASM(data, dataLength);
	$else
		basis::bindings::funcPtr_DebugOverlay_debugWarning(data, dataLength);
	$endif
}

fn int debugOverlay_areDebugObjectWindowKeysPressed()
{
	$if env::WASM:
		return basis::bindings::debugOverlay_areDebugObjectWindowKeysPressed_WASM();
	$else
		return basis::bindings::funcPtr_DebugOverlay_areDebugObjectWindowKeysPressed();
	$endif
}

fn void debugOverlay_showDebugActionAtPosition(InteropVec3* position, InteropVec3* surfaceNormal)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("debugOverlay_showDebugActionAtPosition is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_DebugOverlay_showDebugActionAtPosition(position, surfaceNormal);
	$endif
}

fn void debugOverlay_addDebugSpawnableObjectType(InteropString* objectType, float distanceFromSurface)
{
	$if env::WASM:
		basis::bindings::debugOverlay_addDebugSpawnableObjectType_WASM(objectType.ptr, objectType.len, distanceFromSurface);
	$else
		basis::bindings::funcPtr_DebugOverlay_addDebugSpawnableObjectType(objectType, distanceFromSurface);
	$endif
}

// ===============================

// class Editor

fn void editor_printInfo(char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::editor_printInfo_WASM(data, dataLength);
	$else
		basis::bindings::funcPtr_Editor_printInfo(data, dataLength);
	$endif
}

fn void editor_printWarning(char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::editor_printWarning_WASM(data, dataLength);
	$else
		basis::bindings::funcPtr_Editor_printWarning(data, dataLength);
	$endif
}

fn void editor_printError(char* data, uint dataLength)
{
	$if env::WASM:
		basis::bindings::editor_printError_WASM(data, dataLength);
	$else
		basis::bindings::funcPtr_Editor_printError(data, dataLength);
	$endif
}

fn CppPtr editor_getEditorCamera()
{
	$if env::WASM:
		return basis::bindings::editor_getEditorCamera_WASM();
	$else
		return (CppPtr)basis::bindings::funcPtr_Editor_getEditorCamera();
	$endif
}

fn CppPtr editor_getParentObject(CppPtr gameObject)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("editor_getParentObject is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)basis::bindings::funcPtr_Editor_getParentObject((uptr)gameObject);
	$endif
}

fn uint editor_getDirectChildGameObjects(CppPtr gameObject, CppPtr* buffer, uint bufferLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("editor_getDirectChildGameObjects is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_Editor_getDirectChildGameObjects((uptr)gameObject, (uptr*)buffer, bufferLength);
	$endif
}

fn uint editor_getAllChildGameObjects(CppPtr gameObject, CppPtr* buffer, uint bufferLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("editor_getAllChildGameObjects is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_Editor_getAllChildGameObjects((uptr)gameObject, (uptr*)buffer, bufferLength);
	$endif
}

fn int editor_getIntFlag(int flag)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("editor_getIntFlag is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_Editor_getIntFlag(flag);
	$endif
}

fn float editor_getFloatFlag(int flag)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("editor_getFloatFlag is not implemented for wasm.");
		return 0.0f;
	$else
		return basis::bindings::funcPtr_Editor_getFloatFlag(flag);
	$endif
}

// ===============================

// class ImGui

fn int imGui_begin(InteropString* name, int flags)
{
	$if env::WASM:
		return basis::bindings::imGui_begin_WASM(name.ptr, name.len, flags);
	$else
		return basis::bindings::funcPtr_ImGui_begin(name, flags);
	$endif
}

fn int imGui_beginEx(InteropString* name, bool* p_open, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_beginEx is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_beginEx(name, p_open, flags);
	$endif
}

fn void imGui_end()
{
	$if env::WASM:
		basis::bindings::imGui_end_WASM();
	$else
		basis::bindings::funcPtr_ImGui_end();
	$endif
}

fn int imGui_beginMenu(InteropString* name, int enabled)
{
	$if env::WASM:
		return basis::bindings::imGui_beginMenu_WASM(name.ptr, name.len, enabled);
	$else
		return basis::bindings::funcPtr_ImGui_beginMenu(name, enabled);
	$endif
}

fn void imGui_endMenu()
{
	$if env::WASM:
		basis::bindings::imGui_endMenu_WASM();
	$else
		basis::bindings::funcPtr_ImGui_endMenu();
	$endif
}

fn int imGui_menuItem(InteropString* label, int selected, int enabled)
{
	$if env::WASM:
		return basis::bindings::imGui_menuItem_WASM(label.ptr, label.len, selected, enabled);
	$else
		return basis::bindings::funcPtr_ImGui_menuItem(label, selected, enabled);
	$endif
}

fn void imGui_openPopup(InteropString* id, int popupFlags)
{
	$if env::WASM:
		basis::bindings::imGui_openPopup_WASM(id.ptr, id.len, popupFlags);
	$else
		basis::bindings::funcPtr_ImGui_openPopup(id, popupFlags);
	$endif
}

fn int imGui_beginPopup(InteropString* id, int flags)
{
	$if env::WASM:
		return basis::bindings::imGui_beginPopup_WASM(id.ptr, id.len, flags);
	$else
		return basis::bindings::funcPtr_ImGui_beginPopup(id, flags);
	$endif
}

fn void imGui_endPopup()
{
	$if env::WASM:
		basis::bindings::imGui_endPopup_WASM();
	$else
		basis::bindings::funcPtr_ImGui_endPopup();
	$endif
}

fn int imGui_beginPopupModal(InteropString* name, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_beginPopupModal is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_beginPopupModal(name, flags);
	$endif
}

fn void imGui_closeCurrentPopup()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_closeCurrentPopup is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_closeCurrentPopup();
	$endif
}

fn void imGui_setItemDefaultFocus()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_setItemDefaultFocus is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_setItemDefaultFocus();
	$endif
}

fn void imGui_dummy(InteropVec2* size)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_dummy is not implemented for wasm.");
	$else
		return basis::bindings::funcPtr_ImGui_dummy(size);
	$endif
}

fn void imGui_getMainViewportCenter(InteropVec2* center)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_getMainViewportCenter is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_getMainViewportCenter(center);
	$endif
}

fn void imGui_pushStyleColor(int idx, InteropColor* col)
{
	$if env::WASM:
		float r = (float)col.r / 255.0f;
		float g = (float)col.g / 255.0f;
		float b = (float)col.b / 255.0f;
		basis::bindings::imGui_pushStyleColor_WASM(idx, r, g, b);
	$else
		basis::bindings::funcPtr_ImGui_pushStyleColor(idx, col);
	$endif
}

fn void imGui_popStyleColor(int count)
{
	$if env::WASM:
		basis::bindings::imGui_popStyleColor_WASM(count);
	$else
		basis::bindings::funcPtr_ImGui_popStyleColor(count);
	$endif
}

fn void imGui_separator()
{
	$if env::WASM:
		basis::bindings::imGui_separator_WASM();
	$else
		basis::bindings::funcPtr_ImGui_separator();
	$endif
}

fn void imGui_text(InteropString* text)
{
	$if env::WASM:
		basis::bindings::imGui_text_WASM(text.ptr, text.len);
	$else
		basis::bindings::funcPtr_ImGui_text(text);
	$endif
}

fn void imGui_textColored(InteropColor* col, InteropString* text)
{
	$if env::WASM:
		float r = (float)col.r / 255.0f;
		float g = (float)col.g / 255.0f;
		float b = (float)col.b / 255.0f;
		basis::bindings::imGui_textColored_WASM(r, g, b, text.ptr, text.len);
	$else
		basis::bindings::funcPtr_ImGui_textColored(col, text);
	$endif
}

fn void imGui_sameline(float offsetFromStartX, float spacingW)
{
	$if env::WASM:
		basis::bindings::imGui_sameline_WASM(offsetFromStartX, spacingW);
	$else
		basis::bindings::funcPtr_ImGui_sameline(offsetFromStartX, spacingW);
	$endif
}

fn int imGui_collapsingHeader(InteropString* label, int flags)
{
	$if env::WASM:
		return basis::bindings::imGui_collapsingHeader_WASM(label.ptr, label.len, flags);
	$else
		return basis::bindings::funcPtr_ImGui_collapsingHeader(label, flags);
	$endif
}

fn int imGui_button(InteropString* label, InteropVec2* size)
{
	$if env::WASM:
		return basis::bindings::imGui_button_WASM(label.ptr, label.len, size.x, size.y);
	$else
		return basis::bindings::funcPtr_ImGui_button(label, size);
	$endif
}

fn int imGui_isItemHovered(int flags)
{
	$if env::WASM:
		return basis::bindings::imGui_isItemHovered_WASM(flags);
	$else
		return basis::bindings::funcPtr_ImGui_isItemHovered(flags);
	$endif
}

fn void imGui_setTooltip(InteropString* text)
{
	$if env::WASM:
		basis::bindings::imGui_setTooltip_WASM(text.ptr, text.len);
	$else
		basis::bindings::funcPtr_ImGui_setTooltip(text);
	$endif
}

fn void imGui_endTooltip()
{
	$if env::WASM:
		basis::bindings::imGui_endTooltip_WASM();
	$else
		basis::bindings::funcPtr_ImGui_endTooltip();
	$endif
}

fn void imGui_setNextWindowPos(InteropVec2* pos, int cond, InteropVec2* pivot)
{
	$if env::WASM:
		basis::bindings::imGui_setNextWindowPos_WASM(pos.x, pos.y, cond, pivot.x, pivot.y);
	$else
		basis::bindings::funcPtr_ImGui_setNextWindowPos(pos, cond, pivot);
	$endif
}

fn void imGui_setNextWindowSize(InteropVec2* size, int cond)
{
	$if env::WASM:
		basis::bindings::imGui_setNextWindowSize_WASM(size.x, size.y, cond);
	$else
		basis::bindings::funcPtr_ImGui_setNextWindowSize(size, cond);
	$endif
}

fn void imGui_setNextWindowBgAlpha(float alpha)
{
	$if env::WASM:
		basis::bindings::imGui_setNextWindowBgAlpha_WASM(alpha);
	$else
		basis::bindings::funcPtr_ImGui_setNextWindowBgAlpha(alpha);
	$endif
}

fn int imGui_beginListBox(InteropString* label, InteropVec2* size)
{
	$if env::WASM:
		return basis::bindings::imGui_beginListBox_WASM(label.ptr, label.len, size.x, size.y);
	$else
		return basis::bindings::funcPtr_ImGui_beginListBox(label, size);
	$endif
}

fn void imGui_endListBox()
{
	$if env::WASM:
		basis::bindings::imGui_endListBox_WASM();
	$else
		basis::bindings::funcPtr_ImGui_endListBox();
	$endif
}

fn int imGui_radioButton(InteropString* label, int* v, int v_button)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_radioButton is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_radioButton(label, v, v_button);
	$endif
}

fn float imGui_getScrollX()
{
	$if env::WASM:
		return basis::bindings::imGui_getScrollX_WASM();
	$else
		return basis::bindings::funcPtr_ImGui_getScrollX();
	$endif
}

fn float imGui_getScrollY()
{
	$if env::WASM:
		return basis::bindings::imGui_getScrollY_WASM();
	$else
		return basis::bindings::funcPtr_ImGui_getScrollY();
	$endif
}

fn void imGui_setScrollX(float scrollX)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollX_WASM(scrollX);
	$else
		basis::bindings::funcPtr_ImGui_setScrollX(scrollX);
	$endif
}

fn void imGui_setScrollY(float scrollY)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollY_WASM(scrollY);
	$else
		basis::bindings::funcPtr_ImGui_setScrollY(scrollY);
	$endif
}

fn float imGui_getScrollMaxX()
{
	$if env::WASM:
		return basis::bindings::imGui_getScrollMaxX_WASM();
	$else
		return basis::bindings::funcPtr_ImGui_getScrollMaxX();
	$endif
}

fn float imGui_getScrollMaxY()
{
	$if env::WASM:
		return basis::bindings::imGui_getScrollMaxY_WASM();
	$else
		return basis::bindings::funcPtr_ImGui_getScrollMaxY();
	$endif
}

fn void imGui_setScrollHereX(float centerXRatio)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollHereX_WASM(centerXRatio);
	$else
		basis::bindings::funcPtr_ImGui_setScrollHereX(centerXRatio);
	$endif
}

fn void imGui_setScrollHereY(float centerYRatio)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollHereY_WASM(centerYRatio);
	$else
		basis::bindings::funcPtr_ImGui_setScrollHereY(centerYRatio);
	$endif
}

fn void imGui_setScrollFromPosX(float localX, float centerXRatio)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollFromPosX_WASM(localX, centerXRatio);
	$else
		basis::bindings::funcPtr_ImGui_setScrollFromPosX(localX, centerXRatio);
	$endif
}

fn void imGui_setScrollFromPosY(float localY, float centerYRatio)
{
	$if env::WASM:
		basis::bindings::imGui_setScrollFromPosY_WASM(localY, centerYRatio);
	$else
		basis::bindings::funcPtr_ImGui_setScrollFromPosY(localY, centerYRatio);
	$endif
}

fn int imGui_dragFloat(InteropString* label, float* v, float v_speed, float v_min, float v_max, InteropString* format, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_dragFloat is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_dragFloat(label, v, v_speed, v_min, v_max, format, flags);
	$endif
}

fn int imGui_dragInt(InteropString* label, int* v, float v_speed, int v_min, int v_max, InteropString* format, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_dragInt is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_dragInt(label, v, v_speed, v_min, v_max, format, flags);
	$endif
}

fn int imGui_sliderFloat(InteropString* label, float* v, float v_min, float v_max, InteropString* format, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_sliderFloat is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_sliderFloat(label, v, v_min, v_max, format, flags);
	$endif
}

fn int imGui_sliderInt(InteropString* label, int* v, int v_min, int v_max, InteropString* format, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_sliderInt is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImGui_sliderInt(label, v, v_min, v_max, format, flags);
	$endif
}

fn void imGui_plotMultiLines(char* data, uint dataLength, ImguiPlotMultiLinesGetter getter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_plotMultiLines is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_plotMultiLines(data, dataLength, getter);
	$endif
}

fn void imGui_getContentRegionAvail(InteropVec2* region)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_getContentRegionAvail is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_getContentRegionAvail(region);
	$endif
}

fn void imGui_pushID(int int_id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_pushID is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_pushID(int_id);
	$endif
}

fn void imGui_pushIDPtr(IntPtr64 ptr_id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_pushIDPtr is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_pushIDPtr((uptr)ptr_id);
	$endif
}

fn void imGui_popID()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imGui_popID is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImGui_popID();
	$endif
}

// ===============================

// class ImPlot

fn int imPlot_beginPlot(InteropString* title_id, InteropVec2* size, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_beginPlot is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImPlot_beginPlot(title_id, size, flags);
	$endif
}

fn void imPlot_endPlot()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_endPlot is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_endPlot();
	$endif
}

fn void imPlot_setupAxis(int axis, InteropString* label, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_setupAxis is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_setupAxis(axis, label, flags);
	$endif
}

fn void imPlot_setupAxisLimits(int axis, float v_min, float v_max, int cond)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_setupAxisLimits is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_setupAxisLimits(axis, v_min, v_max, cond);
	$endif
}

fn void imPlot_setupLegend(int location, int flags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_setupLegend is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_setupLegend(location, flags);
	$endif
}

fn void imPlot_plotLine(InteropString* label_id, float* xs, float* ys, int count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_plotLine is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_plotLine(label_id, xs, ys, count);
	$endif
}

fn void imPlot_plotLineEx(InteropString* label_id, float* xs, float* ys, int count, char* specData, uint specDataLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_plotLineEx is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_plotLineEx(label_id, xs, ys, count, specData, specDataLength);
	$endif
}

fn void imPlot_plotScatter(InteropString* label_id, float* xs, float* ys, int count)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_plotScatter is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_plotScatter(label_id, xs, ys, count);
	$endif
}

fn void imPlot_plotScatterEx(InteropString* label_id, float* xs, float* ys, int count, char* specData, uint specDataLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_plotScatterEx is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ImPlot_plotScatterEx(label_id, xs, ys, count, specData, specDataLength);
	$endif
}

fn int imPlot_dragPoint(int id, double* x, double* y, InteropColor* col, float size, int flags, bool* out_clicked, bool* out_hovered, bool* out_held)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("imPlot_dragPoint is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_ImPlot_dragPoint(id, x, y, col, size, flags, out_clicked, out_hovered, out_held);
	$endif
}

// ===============================

// class GameObjectCreationParameters

fn CppPtr gameObjectCreationParameters_newParams()
{
	$if env::WASM:
		return basis::bindings::gameObjectCreationParameters_newParams_WASM();
	$else
		return (CppPtr)basis::bindings::funcPtr_GameObjectCreationParameters_newParams();
	$endif
}

fn ulong gameObjectCreationParameters_newParamsWithNameAndType(InteropString* objectName, InteropString* objectType)
{
	$if env::WASM:
		return basis::bindings::gameObjectCreationParameters_newParamsWithNameAndType_WASM(objectName.ptr, objectName.len, objectType.ptr, objectType.len);
	$else
		return (ulong)basis::bindings::funcPtr_GameObjectCreationParameters_newParamsWithNameAndType(objectName, objectType);
	$endif
}

fn void gameObjectCreationParameters_deleteParams(CppPtr cppPtr)
{
	$if env::WASM:
		basis::bindings::gameObjectCreationParameters_deleteParams_WASM(cppPtr);
	$else
		basis::bindings::funcPtr_GameObjectCreationParameters_deleteParams((uptr)cppPtr);
	$endif
}

fn void gameObjectCreationParameters_setStartTransform(CppPtr cppPtr, InteropVec3* position, InteropQuaternion* orientation)
{
	$if env::WASM:
		const SIZE = VEC3_SIZE + QUATERNION_SIZE;
		char[SIZE] buffer;

		BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);
		stream.put(Vec3, *position);
		stream.put(Quaternion, *orientation);

		basis::bindings::gameObjectCreationParameters_setStartTransform_WASM(cppPtr, &buffer[0], SIZE);
	$else
		basis::bindings::funcPtr_GameObjectCreationParameters_setStartTransform((uptr)cppPtr, position, orientation);
	$endif
}

fn void gameObjectCreationParameters_setPropertyBundlePath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::bindings::gameObjectCreationParameters_setPropertyBundlePath_WASM(cppPtr, path.ptr, path.len);
	$else
		basis::bindings::funcPtr_GameObjectCreationParameters_setPropertyBundlePath((uptr)cppPtr, path);
	$endif
}

// ===============================

// class OSUtility

fn int osUtility_writeStringToClipboard(InteropString* str)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("osUtility_writeStringToClipboard is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_OSUtility_writeStringToClipboard(str);
	$endif
}

fn int osUtility_readStringFromClipboard(InteropString* str)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("osUtility_readStringFromClipboard is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_OSUtility_readStringFromClipboard(str);
	$endif
}

// ===============================

// class ExposedPropertyLayoutReader

fn void exposedPropertyLayoutReader_init(CppPtr cppPtr, int version)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_init is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_init((uptr)cppPtr, version);
	$endif
}

fn void exposedPropertyLayoutReader_processProperty(CppPtr cppPtr, InteropString* name, int propertyType, char* serializedDefaultValue, uint serializedDefaultValueLength, int versionAdded, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processProperty is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processProperty((uptr)cppPtr, name, propertyType, serializedDefaultValue, serializedDefaultValueLength, versionAdded, options);
	$endif
}

fn void exposedPropertyLayoutReader_processString(CppPtr cppPtr, InteropString* name, InteropString* defaultValue, int versionAdded, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processString is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processString((uptr)cppPtr, name, defaultValue, versionAdded, options);
	$endif
}

fn void exposedPropertyLayoutReader_processResourceRef(CppPtr cppPtr, InteropString* name, int resourceTypeID, InteropString* defaultValue, int versionAdded, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processResourceRef is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processResourceRef((uptr)cppPtr, name, resourceTypeID, defaultValue, versionAdded, options);
	$endif
}

fn void exposedPropertyLayoutReader_processButton(CppPtr cppPtr, InteropString* actionID, InteropString* actionName, InteropString* buttonText, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processButton is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processButton((uptr)cppPtr, actionID, actionName, buttonText, options);
	$endif
}

fn void exposedPropertyLayoutReader_processCategory(CppPtr cppPtr, InteropString* categoryName, InteropString* displayName, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processCategory is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processCategory((uptr)cppPtr, categoryName, displayName, options);
	$endif
}

fn void exposedPropertyLayoutReader_processEnum(CppPtr cppPtr, InteropString* name, uint defaultValue, InteropString* enumValueNames, uint* enumValueIntegrals, uint valueCount, int versionAdded, InteropString* options)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_processEnum is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_processEnum((uptr)cppPtr, name, defaultValue, enumValueNames, enumValueIntegrals, valueCount, versionAdded, options);
	$endif
}

fn void exposedPropertyLayoutReader_allPropertiesProcessed(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("exposedPropertyLayoutReader_allPropertiesProcessed is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ExposedPropertyLayoutReader_allPropertiesProcessed((uptr)cppPtr);
	$endif
}

// ===============================

// class ZigAngelScriptTypeRegistration

fn void zigAngelScriptTypeRegistration_registerEnumType(CppPtr cppPtr, InteropString* typeName)
{
	$if env::WASM:
		basis::bindings::zigAngelScriptTypeRegistration_registerEnumType_WASM(cppPtr, typeName.ptr, typeName.len);
	$else
		basis::bindings::funcPtr_ZigAngelScriptTypeRegistration_registerEnumType((uptr)cppPtr, typeName);
	$endif
}

fn void zigAngelScriptTypeRegistration_registerEnumValue(CppPtr cppPtr, InteropString* typeName, InteropString* valueName, int value)
{
	$if env::WASM:
		basis::bindings::zigAngelScriptTypeRegistration_registerEnumValue_WASM(cppPtr, typeName.ptr, typeName.len, valueName.ptr, valueName.len, value);
	$else
		basis::bindings::funcPtr_ZigAngelScriptTypeRegistration_registerEnumValue((uptr)cppPtr, typeName, valueName, value);
	$endif
}

// ===============================

// class ZigAngelScriptComponentRegistration

fn void zigAngelScriptComponentRegistration_registerComponentType(CppPtr cppPtr, InteropString* typeName)
{
	$if env::WASM:
		basis::bindings::zigAngelScriptComponentRegistration_registerComponentType_WASM(cppPtr, typeName.ptr, typeName.len);
	$else
		basis::bindings::funcPtr_ZigAngelScriptComponentRegistration_registerComponentType((uptr)cppPtr, typeName);
	$endif
}

fn void zigAngelScriptComponentRegistration_registerComponentMethod(CppPtr cppPtr, InteropString* declaration, ulong functionPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("zigAngelScriptComponentRegistration_registerComponentMethod is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ZigAngelScriptComponentRegistration_registerComponentMethod((uptr)cppPtr, declaration, (uptr)functionPtr);
	$endif
}

fn void zigAngelScriptComponentRegistration_registerComponentEventAutoComplete(CppPtr cppPtr, InteropString* declaration)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("zigAngelScriptComponentRegistration_registerComponentEventAutoComplete is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_ZigAngelScriptComponentRegistration_registerComponentEventAutoComplete((uptr)cppPtr, declaration);
	$endif
}

// ===============================

// class AngelScriptUtils

fn void angelScriptUtils_getStringRefConstIn(ulong p, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_getStringRefConstIn is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_getStringRefConstIn((uptr)p, value);
	$endif
}

fn void angelScriptUtils_setStringRefOut(ulong p, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_setStringRefOut is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_setStringRefOut((uptr)p, value);
	$endif
}

fn void angelScriptUtils_getGameObjectRefConstIn(ulong p, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_getGameObjectRefConstIn is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_getGameObjectRefConstIn((uptr)p, value);
	$endif
}

fn uint angelScriptUtils_getHashFromGameObjectRefConstIn(ulong p)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_getHashFromGameObjectRefConstIn is not implemented for wasm.");
		return 0;
	$else
		return basis::bindings::funcPtr_AngelScriptUtils_getHashFromGameObjectRefConstIn((uptr)p);
	$endif
}

fn void angelScriptUtils_setGameObjectRefOut(ulong p, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_setGameObjectRefOut is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_setGameObjectRefOut((uptr)p, value);
	$endif
}

fn void angelScriptUtils_getColorRefConstIn(ulong p, InteropColor* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_getColorRefConstIn is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_getColorRefConstIn((uptr)p, value);
	$endif
}

fn void angelScriptUtils_setColorRefOut(ulong p, InteropColor* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_setColorRefOut is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_setColorRefOut((uptr)p, value);
	$endif
}

fn void angelScriptUtils_addRefToASFuncPtr(ulong funcPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_addRefToASFuncPtr is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_addRefToASFuncPtr((uptr)funcPtr);
	$endif
}

fn void angelScriptUtils_releaseASFuncPtr(ulong funcPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("angelScriptUtils_releaseASFuncPtr is not implemented for wasm.");
	$else
		basis::bindings::funcPtr_AngelScriptUtils_releaseASFuncPtr((uptr)funcPtr);
	$endif
}

// ===============================

//----------------------------------------------------

module basis::bindings::api @feat(WASM) @private;

// Host functions that natively return pointers into C++ memory copy into these buffers in
// wasm. A buffer stays valid until the ring comes back around to it. The client and server
// run separate wasm instances, so each has its own ring.
const uint WASM_TEMP_MEMORY_SIZE = 2048;
const uint WASM_TEMP_MEMORY_COUNT = 32;

char[WASM_TEMP_MEMORY_SIZE][WASM_TEMP_MEMORY_COUNT] wasmTempMemory;
uint wasmTempMemoryIndex;

fn char[] getWasmTempMemory()
{
	char[] memory = wasmTempMemory[wasmTempMemoryIndex][..];
	wasmTempMemoryIndex = (wasmTempMemoryIndex + 1) % WASM_TEMP_MEMORY_COUNT;
	return memory;
}
