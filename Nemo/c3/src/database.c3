// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::database;
import basis;
import nemo;
import nemo::bindings;

struct DatabasePtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

//----------------------------------------------------

fn DatabasePtr newDatabase()
{
	return { .cppPtr = nemo::bindings::api::database_newDatabase(), .ownsMemory = true };
}

fn void DatabasePtr.deinit(&self)
{
	if (self.ownsMemory)
	{
		nemo::bindings::api::database_deleteDatabase(self.cppPtr);
	}

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool DatabasePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void DatabasePtr.loadOnClient(&self, ClientPtr client, String fileResourcePath)
{
	InteropString interopPath = basis::toInteropString(fileResourcePath);
	nemo::bindings::api::database_loadOnClient(self.cppPtr, client.cppPtr, &interopPath);
}

fn void DatabasePtr.loadOnServer(&self, ServerPtr server, String fileResourcePath)
{
	InteropString interopPath = basis::toInteropString(fileResourcePath);
	nemo::bindings::api::database_loadOnServer(self.cppPtr, server.cppPtr, &interopPath);
}

fn void DatabasePtr.unload(&self)
{
	nemo::bindings::api::database_unload(self.cppPtr);
}

fn void DatabasePtr.tick(&self, float tickDeltaTime, DatabaseTickFlags flags)
{
	nemo::bindings::api::database_tick(self.cppPtr, tickDeltaTime, (uint)flags);
}

fn void DatabasePtr.setLanguageCode(&self, String languageCode)
{
	InteropString interopCode = basis::toInteropString(languageCode);
	nemo::bindings::api::database_setLanguageCode(self.cppPtr, &interopCode);
}

fn String DatabasePtr.getLanguageCode(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::database_getLanguageCode(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void DatabasePtr.setVoiceLanguageCode(&self, String voiceLanguageCode)
{
	InteropString interopCode = basis::toInteropString(voiceLanguageCode);
	nemo::bindings::api::database_setVoiceLanguageCode(self.cppPtr, &interopCode);
}

fn String DatabasePtr.getVoiceLanguageCode(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::database_getVoiceLanguageCode(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void DatabasePtr.setVoiceClipDurationCallback(&self, FP_f32_u32 callback)
{
	nemo::bindings::api::database_setVoiceClipDurationCallback(self.cppPtr, callback);
}

//----------------------------------------------------

fn MissionPtr DatabasePtr.getMissionByPath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	MissionPtr mission = { .cppPtr = nemo::bindings::api::database_getMissionByPath(self.cppPtr, &interopPath) };
	return mission;
}

fn MissionPtr DatabasePtr.getMissionByPathHash(&self, StringHash pathHash)
{
	MissionPtr mission = { .cppPtr = nemo::bindings::api::database_getMissionByPathHash(self.cppPtr, pathHash) };
	return mission;
}

fn GlobalVariableSetPtr DatabasePtr.getGlobalVariableSetByPath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	GlobalVariableSetPtr set = { .cppPtr = nemo::bindings::api::database_getGlobalVariableSetByPath(self.cppPtr, &interopPath) };
	return set;
}

fn GlobalVariableSetPtr DatabasePtr.getGlobalVariableSetByPathHash(&self, StringHash pathHash)
{
	GlobalVariableSetPtr set = { .cppPtr = nemo::bindings::api::database_getGlobalVariableSetByPathHash(self.cppPtr, pathHash) };
	return set;
}

fn CharacterDataPtr DatabasePtr.getCharacterDataByPath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	CharacterDataPtr character = { .cppPtr = nemo::bindings::api::database_getCharacterDataByPath(self.cppPtr, &interopPath) };
	return character;
}

fn CharacterDataPtr DatabasePtr.getCharacterDataByPathHash(&self, StringHash pathHash)
{
	CharacterDataPtr character = { .cppPtr = nemo::bindings::api::database_getCharacterDataByPathHash(self.cppPtr, pathHash) };
	return character;
}

fn ConversationPtr DatabasePtr.getConversationByPath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	ConversationPtr conversation = { .cppPtr = nemo::bindings::api::database_getConversationByPath(self.cppPtr, &interopPath) };
	return conversation;
}

fn ConversationPtr DatabasePtr.getConversationByPathHash(&self, StringHash pathHash)
{
	ConversationPtr conversation = { .cppPtr = nemo::bindings::api::database_getConversationByPathHash(self.cppPtr, pathHash) };
	return conversation;
}

// The text of a Dink line in the current language, from the ink of any mission or
// conversation. NOT_FOUND when no loaded ink has the ID. The text is owned by the database.
fn String? DatabasePtr.findDinkLineText(&self, String lineID)
{
	InteropString interopLineID = basis::toInteropString(lineID);
	InteropString textInteropString;
	nemo::bindings::api::database_findDinkLineText(self.cppPtr, &interopLineID, &textInteropString);

	if (textInteropString.len == 0) return NOT_FOUND~;

	return basis::fromInteropString(&textInteropString);
}

//----------------------------------------------------

fn ItemPtr DatabasePtr.getItemByPath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	ItemPtr item = { .cppPtr = nemo::bindings::api::database_getItemByPath(self.cppPtr, &interopPath) };
	return item;
}

fn ItemPtr DatabasePtr.getItemByPathHash(&self, StringHash pathHash)
{
	ItemPtr item = { .cppPtr = nemo::bindings::api::database_getItemByPathHash(self.cppPtr, pathHash) };
	return item;
}

// Items are indexed in hierarchy order, both overall and per tag.
fn uint DatabasePtr.getItemCount(&self)
{
	return nemo::bindings::api::database_getItemCount(self.cppPtr);
}

fn ItemPtr DatabasePtr.getItemByIndex(&self, uint index)
{
	ItemPtr item = { .cppPtr = nemo::bindings::api::database_getItemByIndex(self.cppPtr, index) };
	return item;
}

fn uint DatabasePtr.getItemCountByTag(&self, String tag)
{
	InteropString interopTag = basis::toInteropString(tag);
	return nemo::bindings::api::database_getItemCountByTag(self.cppPtr, &interopTag);
}

fn ItemPtr DatabasePtr.getItemByTagAndIndex(&self, String tag, uint index)
{
	InteropString interopTag = basis::toInteropString(tag);
	ItemPtr item = { .cppPtr = nemo::bindings::api::database_getItemByTagAndIndex(self.cppPtr, &interopTag, index) };
	return item;
}

//----------------------------------------------------

fn void DatabasePtr.generateScriptApi(&self)
{
	nemo::bindings::api::database_generateScriptApi(self.cppPtr);
}

fn void DatabasePtr.getScriptPreface(&self, InteropBuffer* outBuffer)
{
	nemo::bindings::api::database_getScriptPreface(self.cppPtr, outBuffer);
}

fn void DatabasePtr.appendAutoCompleteList(&self, IntPtr vectorPtr)
{
	nemo::bindings::api::database_appendAutoCompleteList(self.cppPtr, (CppPtr)vectorPtr);
}
