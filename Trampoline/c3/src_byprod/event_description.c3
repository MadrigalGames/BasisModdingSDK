// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::event_description;
import basis;
import byprod;
import byprod::bindings;

const uint INVALID_PARAMETER_INDEX = 0xFFFFFFFF;

struct EventDescriptionPtr
{
	CppPtr cppPtr;
}

fn bool EventDescriptionPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn EventInstancePtr EventDescriptionPtr.createInstance(&self, bool autoPause)
{
	EventInstancePtr instance = { .cppPtr = byprod::bindings::api::eventDescription_createInstance(self.cppPtr, autoPause ? 1 : 0) };
	return instance;
}

fn EventInstancePtr EventDescriptionPtr.createInstanceWithAutoPauseTickLevel(&self, TickLevel autoPauseTickLevel)
{
	CppPtr cppPtr = byprod::bindings::api::eventDescription_createInstanceWithAutoPauseTickLevel(self.cppPtr, (uint)autoPauseTickLevel);
	EventInstancePtr instance = { .cppPtr = cppPtr };
	return instance;
}

fn uint EventDescriptionPtr.getParameterIndex(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return byprod::bindings::api::eventDescription_getParameterIndex(self.cppPtr, &interopName);
}

fn float EventDescriptionPtr.getLength(&self)
{
	return byprod::bindings::api::eventDescription_getLength(self.cppPtr);
}
