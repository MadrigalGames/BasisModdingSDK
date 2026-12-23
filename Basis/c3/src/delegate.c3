// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::delegate;
import basis;

// Delegates bind either a free function or a method together with its receiver.

excuse NOT_BOUND;

// Returns a $Delegate bound to a method, eg.
// delegate::method(CollisionCallback, self, &MyComponent.onCollision).
macro method($Delegate, receiver, methodPtr)
{
	$Delegate d;
	d.initMethod(receiver, methodPtr);
	return d;
}

// Returns a $Delegate bound to a free function, eg.
// delegate::function(CollisionCallback, &onCollision).
macro function($Delegate, functionPtr)
{
	$Delegate d;
	d.initFn(functionPtr);
	return d;
}

//----------------------------------------------------

alias VoidDelegate0Fn = fn void();
alias VoidDelegate0Method = fn void(IntPtr);

struct VoidDelegate0
{
	IntPtr receiver;
	VoidDelegate0Fn funcPtr;
	VoidDelegate0Method methodPtr;
}

fn void VoidDelegate0.initFn(&self, VoidDelegate0Fn function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void VoidDelegate0.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (VoidDelegate0Method)method };
}

fn bool VoidDelegate0.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

fn void VoidDelegate0.call(&self)
{
	if (self.funcPtr)
	{
		self.funcPtr();
	}
	else if (self.methodPtr)
	{
		self.methodPtr(self.receiver);
	}
}

fn bool VoidDelegate0.eql(&self, VoidDelegate0 other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias VoidDelegate1Fn <Param0> = fn void(Param0);
alias VoidDelegate1Method <Param0> = fn void(IntPtr, Param0);

struct VoidDelegate1 <Param0>
{
	IntPtr receiver;
	VoidDelegate1Fn{Param0} funcPtr;
	VoidDelegate1Method{Param0} methodPtr;
}

fn void VoidDelegate1.initFn(&self, VoidDelegate1Fn{Param0} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void VoidDelegate1.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (VoidDelegate1Method{Param0})method };
}

fn bool VoidDelegate1.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

fn void VoidDelegate1.call(&self, Param0 p0)
{
	if (self.funcPtr)
	{
		self.funcPtr(p0);
	}
	else if (self.methodPtr)
	{
		self.methodPtr(self.receiver, p0);
	}
}

fn bool VoidDelegate1.eql(&self, VoidDelegate1{Param0} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias VoidDelegate2Fn <Param0, Param1> = fn void(Param0, Param1);
alias VoidDelegate2Method <Param0, Param1> = fn void(IntPtr, Param0, Param1);

struct VoidDelegate2 <Param0, Param1>
{
	IntPtr receiver;
	VoidDelegate2Fn{Param0, Param1} funcPtr;
	VoidDelegate2Method{Param0, Param1} methodPtr;
}

fn void VoidDelegate2.initFn(&self, VoidDelegate2Fn{Param0, Param1} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void VoidDelegate2.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (VoidDelegate2Method{Param0, Param1})method };
}

fn bool VoidDelegate2.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

fn void VoidDelegate2.call(&self, Param0 p0, Param1 p1)
{
	if (self.funcPtr)
	{
		self.funcPtr(p0, p1);
	}
	else if (self.methodPtr)
	{
		self.methodPtr(self.receiver, p0, p1);
	}
}

fn bool VoidDelegate2.eql(&self, VoidDelegate2{Param0, Param1} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias VoidDelegate3Fn <Param0, Param1, Param2> = fn void(Param0, Param1, Param2);
alias VoidDelegate3Method <Param0, Param1, Param2> = fn void(IntPtr, Param0, Param1, Param2);

struct VoidDelegate3 <Param0, Param1, Param2>
{
	IntPtr receiver;
	VoidDelegate3Fn{Param0, Param1, Param2} funcPtr;
	VoidDelegate3Method{Param0, Param1, Param2} methodPtr;
}

fn void VoidDelegate3.initFn(&self, VoidDelegate3Fn{Param0, Param1, Param2} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void VoidDelegate3.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (VoidDelegate3Method{Param0, Param1, Param2})method };
}

fn bool VoidDelegate3.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

fn void VoidDelegate3.call(&self, Param0 p0, Param1 p1, Param2 p2)
{
	if (self.funcPtr)
	{
		self.funcPtr(p0, p1, p2);
	}
	else if (self.methodPtr)
	{
		self.methodPtr(self.receiver, p0, p1, p2);
	}
}

fn bool VoidDelegate3.eql(&self, VoidDelegate3{Param0, Param1, Param2} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias VoidDelegate4Fn <Param0, Param1, Param2, Param3> = fn void(Param0, Param1, Param2, Param3);
alias VoidDelegate4Method <Param0, Param1, Param2, Param3> = fn void(IntPtr, Param0, Param1, Param2, Param3);

struct VoidDelegate4 <Param0, Param1, Param2, Param3>
{
	IntPtr receiver;
	VoidDelegate4Fn{Param0, Param1, Param2, Param3} funcPtr;
	VoidDelegate4Method{Param0, Param1, Param2, Param3} methodPtr;
}

fn void VoidDelegate4.initFn(&self, VoidDelegate4Fn{Param0, Param1, Param2, Param3} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void VoidDelegate4.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (VoidDelegate4Method{Param0, Param1, Param2, Param3})method };
}

fn bool VoidDelegate4.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

fn void VoidDelegate4.call(&self, Param0 p0, Param1 p1, Param2 p2, Param3 p3)
{
	if (self.funcPtr)
	{
		self.funcPtr(p0, p1, p2, p3);
	}
	else if (self.methodPtr)
	{
		self.methodPtr(self.receiver, p0, p1, p2, p3);
	}
}

fn bool VoidDelegate4.eql(&self, VoidDelegate4{Param0, Param1, Param2, Param3} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias RetDelegate0Fn <ReturnType> = fn ReturnType();
alias RetDelegate0Method <ReturnType> = fn ReturnType(IntPtr);

struct RetDelegate0 <ReturnType>
{
	IntPtr receiver;
	RetDelegate0Fn{ReturnType} funcPtr;
	RetDelegate0Method{ReturnType} methodPtr;
}

fn void RetDelegate0.initFn(&self, RetDelegate0Fn{ReturnType} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void RetDelegate0.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (RetDelegate0Method{ReturnType})method };
}

fn bool RetDelegate0.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

// Returns NOT_BOUND when nothing is bound.
fn ReturnType? RetDelegate0.call(&self)
{
	if (self.funcPtr) return self.funcPtr();
	if (self.methodPtr) return self.methodPtr(self.receiver);
	return NOT_BOUND~;
}

fn bool RetDelegate0.eql(&self, RetDelegate0{ReturnType} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias RetDelegate1Fn <Param0, ReturnType> = fn ReturnType(Param0);
alias RetDelegate1Method <Param0, ReturnType> = fn ReturnType(IntPtr, Param0);

struct RetDelegate1 <Param0, ReturnType>
{
	IntPtr receiver;
	RetDelegate1Fn{Param0, ReturnType} funcPtr;
	RetDelegate1Method{Param0, ReturnType} methodPtr;
}

fn void RetDelegate1.initFn(&self, RetDelegate1Fn{Param0, ReturnType} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void RetDelegate1.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (RetDelegate1Method{Param0, ReturnType})method };
}

fn bool RetDelegate1.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

// Returns NOT_BOUND when nothing is bound.
fn ReturnType? RetDelegate1.call(&self, Param0 p0)
{
	if (self.funcPtr) return self.funcPtr(p0);
	if (self.methodPtr) return self.methodPtr(self.receiver, p0);
	return NOT_BOUND~;
}

fn bool RetDelegate1.eql(&self, RetDelegate1{Param0, ReturnType} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias RetDelegate2Fn <Param0, Param1, ReturnType> = fn ReturnType(Param0, Param1);
alias RetDelegate2Method <Param0, Param1, ReturnType> = fn ReturnType(IntPtr, Param0, Param1);

struct RetDelegate2 <Param0, Param1, ReturnType>
{
	IntPtr receiver;
	RetDelegate2Fn{Param0, Param1, ReturnType} funcPtr;
	RetDelegate2Method{Param0, Param1, ReturnType} methodPtr;
}

fn void RetDelegate2.initFn(&self, RetDelegate2Fn{Param0, Param1, ReturnType} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void RetDelegate2.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (RetDelegate2Method{Param0, Param1, ReturnType})method };
}

fn bool RetDelegate2.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

// Returns NOT_BOUND when nothing is bound.
fn ReturnType? RetDelegate2.call(&self, Param0 p0, Param1 p1)
{
	if (self.funcPtr) return self.funcPtr(p0, p1);
	if (self.methodPtr) return self.methodPtr(self.receiver, p0, p1);
	return NOT_BOUND~;
}

fn bool RetDelegate2.eql(&self, RetDelegate2{Param0, Param1, ReturnType} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias RetDelegate3Fn <Param0, Param1, Param2, ReturnType> = fn ReturnType(Param0, Param1, Param2);
alias RetDelegate3Method <Param0, Param1, Param2, ReturnType> = fn ReturnType(IntPtr, Param0, Param1, Param2);

struct RetDelegate3 <Param0, Param1, Param2, ReturnType>
{
	IntPtr receiver;
	RetDelegate3Fn{Param0, Param1, Param2, ReturnType} funcPtr;
	RetDelegate3Method{Param0, Param1, Param2, ReturnType} methodPtr;
}

fn void RetDelegate3.initFn(&self, RetDelegate3Fn{Param0, Param1, Param2, ReturnType} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void RetDelegate3.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (RetDelegate3Method{Param0, Param1, Param2, ReturnType})method };
}

fn bool RetDelegate3.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

// Returns NOT_BOUND when nothing is bound.
fn ReturnType? RetDelegate3.call(&self, Param0 p0, Param1 p1, Param2 p2)
{
	if (self.funcPtr) return self.funcPtr(p0, p1, p2);
	if (self.methodPtr) return self.methodPtr(self.receiver, p0, p1, p2);
	return NOT_BOUND~;
}

fn bool RetDelegate3.eql(&self, RetDelegate3{Param0, Param1, Param2, ReturnType} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}

//----------------------------------------------------

alias RetDelegate4Fn <Param0, Param1, Param2, Param3, ReturnType> = fn ReturnType(Param0, Param1, Param2, Param3);
alias RetDelegate4Method <Param0, Param1, Param2, Param3, ReturnType> = fn ReturnType(IntPtr, Param0, Param1, Param2, Param3);

struct RetDelegate4 <Param0, Param1, Param2, Param3, ReturnType>
{
	IntPtr receiver;
	RetDelegate4Fn{Param0, Param1, Param2, Param3, ReturnType} funcPtr;
	RetDelegate4Method{Param0, Param1, Param2, Param3, ReturnType} methodPtr;
}

fn void RetDelegate4.initFn(&self, RetDelegate4Fn{Param0, Param1, Param2, Param3, ReturnType} function)
{
	*self = { .funcPtr = function };
}

// method is the address of a method whose first parameter is a pointer to the
// receiver's type, eg. &MyComponent.onValueChanged.
macro void RetDelegate4.initMethod(&self, receiver, method)
{
	*self = { .receiver = (IntPtr)receiver, .methodPtr = (RetDelegate4Method{Param0, Param1, Param2, Param3, ReturnType})method };
}

fn bool RetDelegate4.isBound(&self)
{
	return self.funcPtr != null || self.methodPtr != null;
}

// Returns NOT_BOUND when nothing is bound.
fn ReturnType? RetDelegate4.call(&self, Param0 p0, Param1 p1, Param2 p2, Param3 p3)
{
	if (self.funcPtr) return self.funcPtr(p0, p1, p2, p3);
	if (self.methodPtr) return self.methodPtr(self.receiver, p0, p1, p2, p3);
	return NOT_BOUND~;
}

fn bool RetDelegate4.eql(&self, RetDelegate4{Param0, Param1, Param2, Param3, ReturnType} other)
{
	return self.isBound() && self.receiver == other.receiver && self.funcPtr == other.funcPtr && self.methodPtr == other.methodPtr;
}
