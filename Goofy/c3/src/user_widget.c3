// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::user_widget;
import basis;
import goofy;
import goofy::bindings;
import goofy::render_context;
import goofy::widget;
import std::collections::map;

constset UserWidgetEventType : uint
{
	PRESSED = 0,
	RELEASED = 1,
	CLICKED = 2,
	NAV_DIRECTIONAL_INPUT = 3,
	MOUSE_MOVED_ON_WIDGET = 4,
	MOUSE_WHEEL_MOVED = 5,
	BECAME_FOCUSED = 6,
	BECAME_UNFOCUSED = 7,
}

struct UIUserWidgetPtr @Widget(UIWidgetType.USER_WIDGET)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UIUserWidgetPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UIUserWidgetPtr.setRenderCallback(&self, UserWidgetRenderCallback callback)
{
	goofy::g.user_widget.renderCallbackMap.set(self.cppPtr, callback);
	api::goofyUIUserWidget_setRenderCallbackEnabled(self.cppPtr, 1);
}

fn void UIUserWidgetPtr.setEventCallback(&self, UserWidgetEventCallback callback)
{
	goofy::g.user_widget.eventCallbackMap.set(self.cppPtr, callback);
	api::goofyUIUserWidget_setEventCallbackEnabled(self.cppPtr, 1);
}

fn Vec4 UIUserWidgetPtr.getUserData(&self)
{
	Vec4 data;
	api::goofyUIUserWidget_getUserData(self.cppPtr, &data);
	return data;
}

// The parameters after the widget are the pixel position and the pixel size.
alias UserWidgetRenderCallback = VoidDelegate4{UIRenderContext, UIUserWidgetPtr, Vec2, Vec2};

// The parameters after the event type are the float data and the uint data.
alias UserWidgetEventCallback = VoidDelegate4{UIUserWidgetPtr, UserWidgetEventType, Vec4, uint};

//----------------------------------------------------

// Logic and data for handling render/event callback calls coming from the C++ side.

struct GlobalData
{
	HashMap{CppPtr, UserWidgetRenderCallback} renderCallbackMap;
	HashMap{CppPtr, UserWidgetEventCallback} eventCallbackMap;
}

fn void init()
{
	goofy::g.user_widget.renderCallbackMap.init(goofy::g.allocator);
	goofy::g.user_widget.eventCallbackMap.init(goofy::g.allocator);
}

fn void deinit()
{
	goofy::g.user_widget.renderCallbackMap.free();
	goofy::g.user_widget.eventCallbackMap.free();
}

// Execute the render callback. Called from the C++ side.
fn void runRenderCallback(InteropUIRenderContext* renderCtxt, CppPtr userWidgetCppPtr, InteropVec2* pixelPos, InteropVec2* pixelSize)
{
	if (try cb = goofy::g.user_widget.renderCallbackMap.get(userWidgetCppPtr))
	{
		UIRenderContext ctxt = render_context::fromInterop(renderCtxt);
		cb.call(ctxt, widget::fromCppPtr{UIUserWidgetPtr}(userWidgetCppPtr), *pixelPos, *pixelSize);
	}
}

// Remove a render callback. Called from the C++ side when the user widget is destroyed.
fn void removeRenderCallback(CppPtr userWidgetCppPtr)
{
	goofy::g.user_widget.renderCallbackMap.remove(userWidgetCppPtr);
}

fn void runEventCallback(CppPtr userWidgetCppPtr, uint eventType, InteropVec4* floatData, uint uintData)
{
	if (try cb = goofy::g.user_widget.eventCallbackMap.get(userWidgetCppPtr))
	{
		cb.call(widget::fromCppPtr{UIUserWidgetPtr}(userWidgetCppPtr), (UserWidgetEventType)eventType, *floatData, uintData);
	}
}

// Remove an event callback. Called from the C++ side when the user widget is destroyed.
fn void removeEventCallback(CppPtr userWidgetCppPtr)
{
	goofy::g.user_widget.eventCallbackMap.remove(userWidgetCppPtr);
}
