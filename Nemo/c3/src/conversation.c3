// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::conversation;
import basis;
import basis::binary_stream;
import nemo;
import nemo::bindings;
import std::collections::fixedlist;

const sz MAX_CONVERSATION_LINE_COUNT = 8;

constset ConversationItemType : uint
{
	LINE = 0,
	RESPONSE = 1,
	CUSTOM_SYSTEM_COMMAND = 2,
	DELAY = 3,
}

// A line spoken by an NPC, or a single response option for the player.
struct ConversationLine
{
	StringHash characterPathHash;
	String text;
	String lineID;
	DialogueMood mood;

	// Voice fields. voiceTemplateIndex == -1 means the line is a TG line,
	// in which case the audio paths are empty.
	int voiceTemplateIndex;
	String audioClipPath;
	String audioEventPath;
	float duration;

	// TG fields (used when voiceTemplateIndex == -1).
	float charsPerSecond;
	uint flags;
}

// One unit of conversation flow, produced by advance().
// type == LINE:                  a single line spoken by an NPC.
// type == RESPONSE:              the set of response options the player can pick from.
// type == CUSTOM_SYSTEM_COMMAND: a game-specific command (verb + optional text payload).
struct ConversationItem
{
	ConversationItemType type;
	FixedList{ConversationLine, MAX_CONVERSATION_LINE_COUNT} lines;
	String verb;
	String text;
	float delayDuration;
}

struct ConversationPtr
{
	CppPtr cppPtr;
}

fn bool ConversationPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn String ConversationPtr.getPath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::conversation_getPath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn ConversationState ConversationPtr.getState(&self)
{
	return (ConversationState)nemo::bindings::api::conversation_getState(self.cppPtr);
}

fn void ConversationPtr.start(&self)
{
	nemo::bindings::api::conversation_start(self.cppPtr);
}

fn void ConversationPtr.end(&self)
{
	nemo::bindings::api::conversation_end(self.cppPtr);
}

// Advances the runner to the next item.
// Returns NO_MORE_ELEMENT if the runner has no more content (the conversation self-ends in that case).
// Strings in the returned item point into the caller-provided scratchBuffer and are
// valid only until the buffer is reused (typically: the next advance call).
fn ConversationItem? ConversationPtr.advance(&self, char[] scratchBuffer)
{
	int bytesWritten = nemo::bindings::api::conversation_advance(self.cppPtr, scratchBuffer.ptr, (uint)scratchBuffer.len);
	if (bytesWritten == 0) return NO_MORE_ELEMENT~;

	BinaryReadStream stream = binary_stream::initReadStream(scratchBuffer[:bytesWritten], true);

	ConversationItem item = { .type = (ConversationItemType)stream.getInt(uint) };

	uint lineCount = stream.getInt(uint);
	for (uint i = 0; i < lineCount; ++i)
	{
		ConversationLine line;
		line.characterPathHash = stream.getInt(uint);
		line.text = stream.getStringSlice();
		line.lineID = stream.getStringSlice();
		line.mood = (DialogueMood)stream.getInt(uint);
		line.voiceTemplateIndex = stream.getInt(int);
		line.audioClipPath = stream.getStringSlice();
		line.audioEventPath = stream.getStringSlice();
		line.duration = stream.getFloat();
		line.charsPerSecond = stream.getFloat();
		line.flags = stream.getInt(uint);
		item.lines.push(line);
	}

	if (item.type == ConversationItemType.CUSTOM_SYSTEM_COMMAND)
	{
		item.verb = stream.getStringSlice();
		item.text = stream.getStringSlice();
	}

	if (item.type == ConversationItemType.DELAY)
	{
		item.delayDuration = stream.getFloat();
	}

	return item;
}

// Picks one of the options from the current RESPONSE item. Caller is
// expected to follow up with advance() to fetch the next item.
fn void ConversationPtr.selectResponse(&self, uint index)
{
	nemo::bindings::api::conversation_selectResponse(self.cppPtr, index);
}

fn int ConversationPtr.getInkInt(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::conversation_getInkInt(self.cppPtr, &interopName);
}

fn void ConversationPtr.setInkInt(&self, String name, int value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::conversation_setInkInt(self.cppPtr, &interopName, value);
}

fn float ConversationPtr.getInkFloat(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::conversation_getInkFloat(self.cppPtr, &interopName);
}

fn void ConversationPtr.setInkFloat(&self, String name, float value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::conversation_setInkFloat(self.cppPtr, &interopName, value);
}

fn bool ConversationPtr.getInkBool(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return nemo::bindings::api::conversation_getInkBool(self.cppPtr, &interopName) == 1;
}

fn void ConversationPtr.setInkBool(&self, String name, bool value)
{
	InteropString interopName = basis::toInteropString(name);
	nemo::bindings::api::conversation_setInkBool(self.cppPtr, &interopName, value ? 1 : 0);
}

fn String ConversationPtr.getInkString(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString valueInteropString;
	nemo::bindings::api::conversation_getInkString(self.cppPtr, &interopName, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void ConversationPtr.setInkString(&self, String name, String value)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopValue = basis::toInteropString(value);
	nemo::bindings::api::conversation_setInkString(self.cppPtr, &interopName, &interopValue);
}
