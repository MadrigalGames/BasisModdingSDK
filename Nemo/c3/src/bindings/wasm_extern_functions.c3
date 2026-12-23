// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

// ===============================

// class Database

extern fn CppPtr database_newDatabase_WASM() @wasm("env", "Database_newDatabase_WASM");
extern fn void database_deleteDatabase_WASM(CppPtr cppPtr) @wasm("env", "Database_deleteDatabase_WASM");
extern fn void database_loadOnClient_WASM(CppPtr cppPtr, CppPtr clientCppPtr, char* fileResourcePathPtr, uint fileResourcePathLength) @wasm("env", "Database_loadOnClient_WASM");
extern fn void database_loadOnServer_WASM(CppPtr cppPtr, CppPtr serverCppPtr, char* fileResourcePathPtr, uint fileResourcePathLength) @wasm("env", "Database_loadOnServer_WASM");
extern fn void database_unload_WASM(CppPtr cppPtr) @wasm("env", "Database_unload_WASM");
extern fn void database_tick_WASM(CppPtr cppPtr, float tickDeltaTime, uint flags) @wasm("env", "Database_tick_WASM");
extern fn CppPtr database_getMissionByPath_WASM(CppPtr cppPtr, char* pathPtr, uint pathLength) @wasm("env", "Database_getMissionByPath_WASM");
extern fn CppPtr database_getMissionByPathHash_WASM(CppPtr cppPtr, uint pathHash) @wasm("env", "Database_getMissionByPathHash_WASM");
extern fn CppPtr database_getGlobalVariableSetByPath_WASM(CppPtr cppPtr, char* pathPtr, uint pathLength) @wasm("env", "Database_getGlobalVariableSetByPath_WASM");
extern fn CppPtr database_getGlobalVariableSetByPathHash_WASM(CppPtr cppPtr, uint pathHash) @wasm("env", "Database_getGlobalVariableSetByPathHash_WASM");
extern fn CppPtr database_getCharacterDataByPath_WASM(CppPtr cppPtr, char* pathPtr, uint pathLength) @wasm("env", "Database_getCharacterDataByPath_WASM");
extern fn CppPtr database_getCharacterDataByPathHash_WASM(CppPtr cppPtr, uint pathHash) @wasm("env", "Database_getCharacterDataByPathHash_WASM");
extern fn CppPtr database_getConversationByPath_WASM(CppPtr cppPtr, char* pathPtr, uint pathLength) @wasm("env", "Database_getConversationByPath_WASM");
extern fn CppPtr database_getConversationByPathHash_WASM(CppPtr cppPtr, uint pathHash) @wasm("env", "Database_getConversationByPathHash_WASM");
extern fn void database_generateScriptApi_WASM(CppPtr cppPtr) @wasm("env", "Database_generateScriptApi_WASM");
