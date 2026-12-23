// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::view;
import basis;
import goofy;
import goofy::bindings;
import goofy::widget;
import std::collections::map;

struct UIViewPtr
{
	CppPtr cppPtr;
}

fn bool UIViewPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UIViewPtr.setRecreationCallback(&self, ViewRecreationCallback callback)
{
	$if env::WASM:
		return; // Not yet supported on wasm.
	$else
		goofy::g.view.callbackMap.set(self.cppPtr, callback);
		api::goofyUIView_setRecreationCallbackEnabled(self.cppPtr, 1);
	$endif
}

//----------------------------------------------------

// Looks up a widget by name as a typed widget pointer, eg. view.tryGetWidget(UIButtonPtr, "okButton").
// NOT_FOUND when the view has no widget with the name.
macro UIViewPtr.tryGetWidget(&self, $Widget, String name)
{
	InteropString interopName = basis::toInteropString(name);
	CppPtr widgetCppPtr = api::goofyUIView_getWidget(self.cppPtr, &interopName);

	$Widget? result = widget::fromCppPtr{$Widget}(widgetCppPtr);
	if (widgetCppPtr == 0) result = NOT_FOUND~;
	return result;
}

macro UIViewPtr.getWidget(&self, $Widget, String name)
{
	InteropString interopName = basis::toInteropString(name);
	CppPtr widgetCppPtr = api::goofyUIView_getWidget(self.cppPtr, &interopName);

	basis::@assertf(widgetCppPtr != 0, "Could not find widget with name \"%s\".", name);

	return widget::fromCppPtr{$Widget}(widgetCppPtr);
}

fn void UIViewPtr.requestFocusChange(&self, UIWidgetPtr widget)
{
	api::goofyUIView_requestFocusChange(self.cppPtr, widget.cppPtr, (uint)widget.widgetType);
}

fn void UIViewPtr.setRaiseNavDirEvents(&self, bool raiseEvents)
{
	api::goofyUIView_setRaiseNavDirEvents(self.cppPtr, raiseEvents ? 1 : 0);
}

fn void UIViewPtr.setRaiseMouseEvents(&self, bool raiseEvents)
{
	api::goofyUIView_setRaiseMouseEvents(self.cppPtr, raiseEvents ? 1 : 0);
}

alias ViewRecreationCallback = VoidDelegate1{bool};

//----------------------------------------------------

// Logic and data for handling recreation callback calls coming from the C++ side.

struct GlobalData
{
	HashMap{CppPtr, ViewRecreationCallback} callbackMap;
}

fn void init()
{
	goofy::g.view.callbackMap.init(goofy::g.allocator);
}

fn void deinit()
{
	goofy::g.view.callbackMap.free();
}

// Execute the recreation callback. Called from the C++ side.
fn void runRecreationCallback(CppPtr viewCppPtr, bool success)
{
	if (try cb = goofy::g.view.callbackMap.get(viewCppPtr))
	{
		cb.call(success);
	}
}

// Remove a recreation callback. Called from the C++ side when the view is destroyed.
fn void removeRecreationCallback(CppPtr viewCppPtr)
{
	goofy::g.view.callbackMap.remove(viewCppPtr);
}
