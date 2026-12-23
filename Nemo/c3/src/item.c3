// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::item;
import basis;
import nemo;
import nemo::bindings;

struct ItemPtr
{
	CppPtr cppPtr;
}

fn bool ItemPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn String ItemPtr.getPath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getPath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String ItemPtr.getTitle(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getTitle(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String ItemPtr.getDescription(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getDescription(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String ItemPtr.getImagePath(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getImagePath(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn String ItemPtr.getTag(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getTag(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

//----------------------------------------------------

fn ItemStatus ItemPtr.getStatus(&self)
{
	return (ItemStatus)nemo::bindings::api::item_getStatus(self.cppPtr);
}

fn void ItemPtr.setStatus(&self, ItemStatus status)
{
	nemo::bindings::api::item_setStatus(self.cppPtr, (uint)status);
}

fn String ItemPtr.getLocation(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getLocation(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void ItemPtr.setLocation(&self, String location)
{
	InteropString interopLocation = basis::toInteropString(location);
	nemo::bindings::api::item_setLocation(self.cppPtr, &interopLocation);
}

fn String ItemPtr.getData(&self)
{
	InteropString valueInteropString;
	nemo::bindings::api::item_getData(self.cppPtr, &valueInteropString);
	return basis::fromInteropString(&valueInteropString);
}

fn void ItemPtr.setData(&self, String data)
{
	InteropString interopData = basis::toInteropString(data);
	nemo::bindings::api::item_setData(self.cppPtr, &interopData);
}

fn int ItemPtr.getIntData(&self)
{
	return nemo::bindings::api::item_getIntData(self.cppPtr);
}

fn void ItemPtr.setIntData(&self, int value)
{
	nemo::bindings::api::item_setIntData(self.cppPtr, value);
}

fn float ItemPtr.getFloatData(&self)
{
	return nemo::bindings::api::item_getFloatData(self.cppPtr);
}

fn void ItemPtr.setFloatData(&self, float value)
{
	nemo::bindings::api::item_setFloatData(self.cppPtr, value);
}
