// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::mission;
import basis;
import nemo;
import nemo::bindings;

struct MissionPtr
{
	CppPtr cppPtr;
}

fn bool MissionPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn String MissionPtr.getPath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::mission_getPath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn MissionState MissionPtr.getState(&self)
{
	return (MissionState)nemo::bindings::api::mission_getState(self.cppPtr);
}

fn void MissionPtr.start(&self)
{
	nemo::bindings::api::mission_start(self.cppPtr);
}

fn void MissionPtr.abort(&self)
{
	nemo::bindings::api::mission_abort(self.cppPtr);
}

fn void MissionPtr.sendSignal(&self, String signalName)
{
	InteropString interopSignalName = basis::toInteropString(signalName);
	nemo::bindings::api::mission_sendSignal(self.cppPtr, &interopSignalName);
}
