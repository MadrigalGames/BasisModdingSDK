// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::group_bus;
import basis;
import byprod;
import byprod::bindings;

struct GroupBusPtr
{
	CppPtr cppPtr;
}

fn bool GroupBusPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn float GroupBusPtr.getVolume(&self)
{
	return byprod::bindings::api::groupBus_getVolume(self.cppPtr);
}

fn void GroupBusPtr.setVolume(&self, float volume)
{
	byprod::bindings::api::groupBus_setVolume(self.cppPtr, volume);
}
