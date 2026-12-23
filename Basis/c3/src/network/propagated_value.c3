// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::network::propagated_value;
import basis;
import basis::bindings;
import basis::component_contexts;
import basis::delegate;

// Supported value types: float, double, int, uint, short, ushort, long, ulong, ichar, char,
// bool, Vec2, Vec3, Vec4, Quaternion and Mat43.

// The C++ PV keeps a pointer to this struct, so it must stay at the same address from
// init() to deinit(). The typical use case is as a member of a game object component.
struct PropagatedValue <Type>
{
	CppPtr pvCppPtr;
	Type value;
	VoidDelegate3{Type, bool, double} onValueChanged;
}

fn void PropagatedValue.init(&self, GameObjectComponent* context, String name, bool reliablePropagation, bool immediatePropagation, Type initialValue)
{
	self.value = initialValue;
	self.onValueChanged = {};

	InteropString interopName = basis::toInteropString(name);
	ulong c3PVPtr = (ulong)(IntPtr)self;
	InteropTypedPtr cppPtr = context.cppPtr;

	$switch Type::typeid:
		$case float::typeid: self.pvCppPtr = api::propagatedValue_createFloat(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case double::typeid: self.pvCppPtr = api::propagatedValue_createDouble(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case ichar::typeid: self.pvCppPtr = api::propagatedValue_createInt8(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case char::typeid: self.pvCppPtr = api::propagatedValue_createUint8(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case short::typeid: self.pvCppPtr = api::propagatedValue_createInt16(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case ushort::typeid: self.pvCppPtr = api::propagatedValue_createUint16(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case int::typeid: self.pvCppPtr = api::propagatedValue_createInt32(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case uint::typeid: self.pvCppPtr = api::propagatedValue_createUint32(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case long::typeid: self.pvCppPtr = api::propagatedValue_createInt64(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case ulong::typeid: self.pvCppPtr = api::propagatedValue_createUint64(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case bool::typeid: self.pvCppPtr = api::propagatedValue_createBool(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, initialValue);
		$case Vec2::typeid: self.pvCppPtr = api::propagatedValue_createVec2(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, &initialValue);
		$case Vec3::typeid: self.pvCppPtr = api::propagatedValue_createVec3(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, &initialValue);
		$case Vec4::typeid: self.pvCppPtr = api::propagatedValue_createVec4(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, &initialValue);
		$case Quaternion::typeid: self.pvCppPtr = api::propagatedValue_createQuaternion(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, &initialValue);
		$case Mat43::typeid: self.pvCppPtr = api::propagatedValue_createMat43(cppPtr, c3PVPtr, &interopName, reliablePropagation, immediatePropagation, &initialValue);
		$default: $error "Unsupported type in PropagatedValue.";
	$endswitch
}

// The C++ PV is owned by the component's context and destroyed with it.
fn void PropagatedValue.deinit(&self)
{
	self.onValueChanged = {};
	self.pvCppPtr = 0;
}

// The value is updated through setPropagated(), which the C++ side calls right away.
fn void PropagatedValue.set(&self, Type value)
{
	setInCpp(self.pvCppPtr, value);
}

fn void PropagatedValue.setDontPropagate(&self, Type value)
{
	self.value = value;
}

fn void PropagatedValue.propagate(&self)
{
	setInCpp(self.pvCppPtr, self.value);
}

fn Type PropagatedValue.get(&self)
{
	return self.value;
}

// method is the address of a method taking (Receiver*, Type value, bool localChange, double valueTime).
macro void PropagatedValue.setValueChangedCallback(&self, receiver, method)
{
	self.onValueChanged.initMethod(receiver, method);
}

fn void PropagatedValue.clearValueChangedCallback(&self)
{
	self.onValueChanged = {};
}

// Called from the PV_update exports.
fn void PropagatedValue.setPropagated(&self, Type value, bool localChange, double valueTime)
{
	self.value = value;
	self.onValueChanged.call(value, localChange, valueTime);
}

macro void setInCpp(CppPtr pvCppPtr, value) @local
{
	$switch $Typeof(value)::typeid:
		$case float::typeid: api::propagatedValue_setFloat(pvCppPtr, value);
		$case double::typeid: api::propagatedValue_setDouble(pvCppPtr, value);
		$case ichar::typeid: api::propagatedValue_setInt8(pvCppPtr, value);
		$case char::typeid: api::propagatedValue_setUint8(pvCppPtr, value);
		$case short::typeid: api::propagatedValue_setInt16(pvCppPtr, value);
		$case ushort::typeid: api::propagatedValue_setUint16(pvCppPtr, value);
		$case int::typeid: api::propagatedValue_setInt32(pvCppPtr, value);
		$case uint::typeid: api::propagatedValue_setUint32(pvCppPtr, value);
		$case long::typeid: api::propagatedValue_setInt64(pvCppPtr, value);
		$case ulong::typeid: api::propagatedValue_setUint64(pvCppPtr, value);
		$case bool::typeid: api::propagatedValue_setBool(pvCppPtr, value);
		$case Vec2::typeid: api::propagatedValue_setVec2(pvCppPtr, &value);
		$case Vec3::typeid: api::propagatedValue_setVec3(pvCppPtr, &value);
		$case Vec4::typeid: api::propagatedValue_setVec4(pvCppPtr, &value);
		$case Quaternion::typeid: api::propagatedValue_setQuaternion(pvCppPtr, &value);
		$case Mat43::typeid: api::propagatedValue_setMat43(pvCppPtr, &value);
		$default: $error "Unsupported type in PropagatedValue.";
	$endswitch
}

//----------------------------------------------------

// Same address rule as PropagatedValue.
struct PropagatedAction
{
	CppPtr paCppPtr;
	VoidDelegate2{bool, double} onActionFired;
}

fn void PropagatedAction.init(&self, GameObjectComponent* context, String name, bool reliablePropagation, bool immediatePropagation)
{
	self.onActionFired = {};

	InteropString interopName = basis::toInteropString(name);
	self.paCppPtr = api::propagatedValue_createAction(context.cppPtr, (ulong)(IntPtr)self, &interopName, reliablePropagation, immediatePropagation);
}

fn void PropagatedAction.deinit(&self)
{
	self.onActionFired = {};
	self.paCppPtr = 0;
}

fn void PropagatedAction.fire(&self)
{
	api::propagatedValue_fireAction(self.paCppPtr);
}

// method is the address of a method taking (Receiver*, bool localChange, double valueTime).
macro void PropagatedAction.setActionFiredCallback(&self, receiver, method)
{
	self.onActionFired.initMethod(receiver, method);
}

fn void PropagatedAction.clearActionFiredCallback(&self)
{
	self.onActionFired = {};
}

// Called from the PA_fire export.
fn void PropagatedAction.firePropagated(&self, bool localChange, double valueTime)
{
	self.onActionFired.call(localChange, valueTime);
}
