// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::character_data;
import basis;
import nemo;
import nemo::bindings;

struct CharacterDataPtr
{
	CppPtr cppPtr;
}

struct VoiceTemplate
{
	String path;
	float durationOffset;
}

fn bool CharacterDataPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn String CharacterDataPtr.getPath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::characterData_getPath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String CharacterDataPtr.getFirstName(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::characterData_getFirstName(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String CharacterDataPtr.getShortName(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::characterData_getShortName(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String CharacterDataPtr.getLastName(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::characterData_getLastName(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn Color CharacterDataPtr.getUIColor(&self)
{
	Color color;
	nemo::bindings::api::characterData_getUIColor(self.cppPtr, &color);
	return color;
}

fn uint CharacterDataPtr.getVoiceTemplateCount(&self)
{
	return nemo::bindings::api::characterData_getVoiceTemplateCount(self.cppPtr);
}

fn VoiceTemplate? CharacterDataPtr.getVoiceTemplate(&self, uint index)
{
	InteropString pathInteropString;
	float durationOffset = 0.0f;

	if (nemo::bindings::api::characterData_getVoiceTemplate(self.cppPtr, index, &pathInteropString, &durationOffset) == 0)
	{
		return NOT_FOUND~;
	}

	VoiceTemplate voiceTemplate = { .path = basis::fromInteropString(&pathInteropString), .durationOffset = durationOffset };
	return voiceTemplate;
}
