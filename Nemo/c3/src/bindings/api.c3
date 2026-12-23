// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::bindings::api;
import basis;
import nemo::bindings @public;

// Public wrappers over the generated function pointers, which are @private.

//----------------------------------------------------

// class Database

fn CppPtr database_newDatabase()
{
	$if env::WASM:
		return nemo::bindings::database_newDatabase_WASM();
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_newDatabase();
	$endif
}

fn void database_deleteDatabase(CppPtr cppPtr)
{
	$if env::WASM:
		nemo::bindings::database_deleteDatabase_WASM(cppPtr);
	$else
		nemo::bindings::funcPtr_Database_deleteDatabase((uptr)cppPtr);
	$endif
}

fn void database_loadOnClient(CppPtr cppPtr, CppPtr clientCppPtr, InteropString* fileResourcePath)
{
	$if env::WASM:
		nemo::bindings::database_loadOnClient_WASM(cppPtr, clientCppPtr, fileResourcePath.ptr, fileResourcePath.len);
	$else
		nemo::bindings::funcPtr_Database_loadOnClient((uptr)cppPtr, (uptr)clientCppPtr, fileResourcePath);
	$endif
}

fn void database_loadOnServer(CppPtr cppPtr, CppPtr serverCppPtr, InteropString* fileResourcePath)
{
	$if env::WASM:
		nemo::bindings::database_loadOnServer_WASM(cppPtr, serverCppPtr, fileResourcePath.ptr, fileResourcePath.len);
	$else
		nemo::bindings::funcPtr_Database_loadOnServer((uptr)cppPtr, (uptr)serverCppPtr, fileResourcePath);
	$endif
}

fn void database_unload(CppPtr cppPtr)
{
	$if env::WASM:
		nemo::bindings::database_unload_WASM(cppPtr);
	$else
		nemo::bindings::funcPtr_Database_unload((uptr)cppPtr);
	$endif
}

fn void database_tick(CppPtr cppPtr, float tickDeltaTime, uint flags)
{
	$if env::WASM:
		nemo::bindings::database_tick_WASM(cppPtr, tickDeltaTime, flags);
	$else
		nemo::bindings::funcPtr_Database_tick((uptr)cppPtr, tickDeltaTime, flags);
	$endif
}

fn void database_setLanguageCode(CppPtr cppPtr, InteropString* languageCode)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_setLanguageCode is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_setLanguageCode((uptr)cppPtr, languageCode);
	$endif
}

fn void database_getLanguageCode(CppPtr cppPtr, InteropString* outLanguageCode)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getLanguageCode is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_getLanguageCode((uptr)cppPtr, outLanguageCode);
	$endif
}

fn void database_setVoiceLanguageCode(CppPtr cppPtr, InteropString* voiceLanguageCode)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_setVoiceLanguageCode is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_setVoiceLanguageCode((uptr)cppPtr, voiceLanguageCode);
	$endif
}

fn void database_getVoiceLanguageCode(CppPtr cppPtr, InteropString* outVoiceLanguageCode)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getVoiceLanguageCode is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_getVoiceLanguageCode((uptr)cppPtr, outVoiceLanguageCode);
	$endif
}

fn void database_setVoiceClipDurationCallback(CppPtr cppPtr, FP_f32_u32 callback)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_setVoiceClipDurationCallback is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_setVoiceClipDurationCallback((uptr)cppPtr, callback);
	$endif
}

fn CppPtr database_getMissionByPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		return nemo::bindings::database_getMissionByPath_WASM(cppPtr, path.ptr, path.len);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getMissionByPath((uptr)cppPtr, path);
	$endif
}

fn CppPtr database_getMissionByPathHash(CppPtr cppPtr, uint pathHash)
{
	$if env::WASM:
		return nemo::bindings::database_getMissionByPathHash_WASM(cppPtr, pathHash);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getMissionByPathHash((uptr)cppPtr, pathHash);
	$endif
}

fn CppPtr database_getGlobalVariableSetByPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		return nemo::bindings::database_getGlobalVariableSetByPath_WASM(cppPtr, path.ptr, path.len);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getGlobalVariableSetByPath((uptr)cppPtr, path);
	$endif
}

fn CppPtr database_getGlobalVariableSetByPathHash(CppPtr cppPtr, uint pathHash)
{
	$if env::WASM:
		return nemo::bindings::database_getGlobalVariableSetByPathHash_WASM(cppPtr, pathHash);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getGlobalVariableSetByPathHash((uptr)cppPtr, pathHash);
	$endif
}

fn CppPtr database_getCharacterDataByPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		return nemo::bindings::database_getCharacterDataByPath_WASM(cppPtr, path.ptr, path.len);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getCharacterDataByPath((uptr)cppPtr, path);
	$endif
}

fn CppPtr database_getCharacterDataByPathHash(CppPtr cppPtr, uint pathHash)
{
	$if env::WASM:
		return nemo::bindings::database_getCharacterDataByPathHash_WASM(cppPtr, pathHash);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getCharacterDataByPathHash((uptr)cppPtr, pathHash);
	$endif
}

fn CppPtr database_getConversationByPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		return nemo::bindings::database_getConversationByPath_WASM(cppPtr, path.ptr, path.len);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getConversationByPath((uptr)cppPtr, path);
	$endif
}

fn CppPtr database_getConversationByPathHash(CppPtr cppPtr, uint pathHash)
{
	$if env::WASM:
		return nemo::bindings::database_getConversationByPathHash_WASM(cppPtr, pathHash);
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getConversationByPathHash((uptr)cppPtr, pathHash);
	$endif
}

fn void database_findDinkLineText(CppPtr cppPtr, InteropString* lineID, InteropString* outText)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_findDinkLineText is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_findDinkLineText((uptr)cppPtr, lineID, outText);
	$endif
}

fn void database_generateScriptApi(CppPtr cppPtr)
{
	$if env::WASM:
		nemo::bindings::database_generateScriptApi_WASM(cppPtr);
	$else
		nemo::bindings::funcPtr_Database_generateScriptApi((uptr)cppPtr);
	$endif
}

fn void database_getScriptPreface(CppPtr cppPtr, InteropBuffer* outBuffer)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getScriptPreface is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_getScriptPreface((uptr)cppPtr, outBuffer);
	$endif
}

fn void database_appendAutoCompleteList(CppPtr cppPtr, CppPtr vectorPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_appendAutoCompleteList is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Database_appendAutoCompleteList((uptr)cppPtr, (uptr)vectorPtr);
	$endif
}

fn CppPtr database_getItemByPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemByPath is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getItemByPath((uptr)cppPtr, path);
	$endif
}

fn CppPtr database_getItemByPathHash(CppPtr cppPtr, uint pathHash)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemByPathHash is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getItemByPathHash((uptr)cppPtr, pathHash);
	$endif
}

fn uint database_getItemCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemCount is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Database_getItemCount((uptr)cppPtr);
	$endif
}

fn CppPtr database_getItemByIndex(CppPtr cppPtr, uint index)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemByIndex is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getItemByIndex((uptr)cppPtr, index);
	$endif
}

fn uint database_getItemCountByTag(CppPtr cppPtr, InteropString* tag)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemCountByTag is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Database_getItemCountByTag((uptr)cppPtr, tag);
	$endif
}

fn CppPtr database_getItemByTagAndIndex(CppPtr cppPtr, InteropString* tag, uint index)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("database_getItemByTagAndIndex is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)nemo::bindings::funcPtr_Database_getItemByTagAndIndex((uptr)cppPtr, tag, index);
	$endif
}

//----------------------------------------------------

// class Mission

fn void mission_getPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("mission_getPath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Mission_getPath((uptr)cppPtr, path);
	$endif
}

fn uint mission_getState(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("mission_getState is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Mission_getState((uptr)cppPtr);
	$endif
}

fn void mission_start(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("mission_start is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Mission_start((uptr)cppPtr);
	$endif
}

fn void mission_abort(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("mission_abort is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Mission_abort((uptr)cppPtr);
	$endif
}

fn void mission_sendSignal(CppPtr cppPtr, InteropString* signalName)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("mission_sendSignal is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Mission_sendSignal((uptr)cppPtr, signalName);
	$endif
}

//----------------------------------------------------

// class Conversation

fn void conversation_getPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getPath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_getPath((uptr)cppPtr, path);
	$endif
}

fn uint conversation_getState(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getState is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Conversation_getState((uptr)cppPtr);
	$endif
}

fn void conversation_start(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_start is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_start((uptr)cppPtr);
	$endif
}

fn void conversation_end(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_end is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_end((uptr)cppPtr);
	$endif
}

fn int conversation_advance(CppPtr cppPtr, char* buffer, uint bufferLength)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_advance is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Conversation_advance((uptr)cppPtr, buffer, bufferLength);
	$endif
}

fn void conversation_selectResponse(CppPtr cppPtr, uint index)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_selectResponse is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_selectResponse((uptr)cppPtr, index);
	$endif
}

fn int conversation_getInkInt(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getInkInt is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Conversation_getInkInt((uptr)cppPtr, name);
	$endif
}

fn void conversation_setInkInt(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_setInkInt is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_setInkInt((uptr)cppPtr, name, value);
	$endif
}

fn float conversation_getInkFloat(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getInkFloat is not implemented for wasm.");
		return 0.0f;
	$else
		return nemo::bindings::funcPtr_Conversation_getInkFloat((uptr)cppPtr, name);
	$endif
}

fn void conversation_setInkFloat(CppPtr cppPtr, InteropString* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_setInkFloat is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_setInkFloat((uptr)cppPtr, name, value);
	$endif
}

fn int conversation_getInkBool(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getInkBool is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Conversation_getInkBool((uptr)cppPtr, name);
	$endif
}

fn void conversation_setInkBool(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_setInkBool is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_setInkBool((uptr)cppPtr, name, value);
	$endif
}

fn void conversation_getInkString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_getInkString is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_getInkString((uptr)cppPtr, name, value);
	$endif
}

fn void conversation_setInkString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("conversation_setInkString is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Conversation_setInkString((uptr)cppPtr, name, value);
	$endif
}

//----------------------------------------------------

// class GlobalVariableSet

fn void globalVariableSet_getPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_getPath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_getPath((uptr)cppPtr, path);
	$endif
}

fn float globalVariableSet_readFloat(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_readFloat is not implemented for wasm.");
		return 0.0f;
	$else
		return nemo::bindings::funcPtr_GlobalVariableSet_readFloat((uptr)cppPtr, name);
	$endif
}

fn void globalVariableSet_writeFloat(CppPtr cppPtr, InteropString* name, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_writeFloat is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_writeFloat((uptr)cppPtr, name, value);
	$endif
}

fn int globalVariableSet_readInt(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_readInt is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_GlobalVariableSet_readInt((uptr)cppPtr, name);
	$endif
}

fn void globalVariableSet_writeInt(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_writeInt is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_writeInt((uptr)cppPtr, name, value);
	$endif
}

fn int globalVariableSet_readBool(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_readBool is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_GlobalVariableSet_readBool((uptr)cppPtr, name);
	$endif
}

fn void globalVariableSet_writeBool(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_writeBool is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_writeBool((uptr)cppPtr, name, value);
	$endif
}

fn void globalVariableSet_readString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_readString is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_readString((uptr)cppPtr, name, value);
	$endif
}

fn void globalVariableSet_writeString(CppPtr cppPtr, InteropString* name, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_writeString is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_writeString((uptr)cppPtr, name, value);
	$endif
}

fn void globalVariableSet_setDefaultInt(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_setDefaultInt is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_setDefaultInt((uptr)cppPtr, name, value);
	$endif
}

fn void globalVariableSet_setDefaultBool(CppPtr cppPtr, InteropString* name, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("globalVariableSet_setDefaultBool is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_GlobalVariableSet_setDefaultBool((uptr)cppPtr, name, value);
	$endif
}

//----------------------------------------------------

// class CharacterData

fn void characterData_getPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getPath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_CharacterData_getPath((uptr)cppPtr, path);
	$endif
}

fn void characterData_getFirstName(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getFirstName is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_CharacterData_getFirstName((uptr)cppPtr, value);
	$endif
}

fn void characterData_getLastName(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getLastName is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_CharacterData_getLastName((uptr)cppPtr, value);
	$endif
}

fn void characterData_getShortName(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getShortName is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_CharacterData_getShortName((uptr)cppPtr, value);
	$endif
}

fn void characterData_getUIColor(CppPtr cppPtr, InteropColor* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getUIColor is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_CharacterData_getUIColor((uptr)cppPtr, value);
	$endif
}

fn uint characterData_getVoiceTemplateCount(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getVoiceTemplateCount is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_CharacterData_getVoiceTemplateCount((uptr)cppPtr);
	$endif
}

fn int characterData_getVoiceTemplate(CppPtr cppPtr, uint index, InteropString* path, float* durationOffset)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("characterData_getVoiceTemplate is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_CharacterData_getVoiceTemplate((uptr)cppPtr, index, path, durationOffset);
	$endif
}

//----------------------------------------------------

// class Item

fn void item_getPath(CppPtr cppPtr, InteropString* path)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getPath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getPath((uptr)cppPtr, path);
	$endif
}

fn void item_getTitle(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getTitle is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getTitle((uptr)cppPtr, value);
	$endif
}

fn void item_getDescription(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getDescription is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getDescription((uptr)cppPtr, value);
	$endif
}

fn void item_getImagePath(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getImagePath is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getImagePath((uptr)cppPtr, value);
	$endif
}

fn void item_getTag(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getTag is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getTag((uptr)cppPtr, value);
	$endif
}

fn uint item_getStatus(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getStatus is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Item_getStatus((uptr)cppPtr);
	$endif
}

fn void item_setStatus(CppPtr cppPtr, uint status)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_setStatus is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_setStatus((uptr)cppPtr, status);
	$endif
}

fn void item_getLocation(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getLocation is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getLocation((uptr)cppPtr, value);
	$endif
}

fn void item_setLocation(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_setLocation is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_setLocation((uptr)cppPtr, value);
	$endif
}

fn void item_getData(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getData is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_getData((uptr)cppPtr, value);
	$endif
}

fn void item_setData(CppPtr cppPtr, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_setData is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_setData((uptr)cppPtr, value);
	$endif
}

fn int item_getIntData(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getIntData is not implemented for wasm.");
		return 0;
	$else
		return nemo::bindings::funcPtr_Item_getIntData((uptr)cppPtr);
	$endif
}

fn void item_setIntData(CppPtr cppPtr, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_setIntData is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_setIntData((uptr)cppPtr, value);
	$endif
}

fn float item_getFloatData(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_getFloatData is not implemented for wasm.");
		return 0.0f;
	$else
		return nemo::bindings::funcPtr_Item_getFloatData((uptr)cppPtr);
	$endif
}

fn void item_setFloatData(CppPtr cppPtr, float value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("item_setFloatData is not implemented for wasm.");
	$else
		nemo::bindings::funcPtr_Item_setFloatData((uptr)cppPtr, value);
	$endif
}
