// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::canvas;
import basis;
import goofy;
import goofy::bindings;
import goofy::render_context;
import goofy::widget;
import std::collections::map;

struct UICanvasPtr @Widget(UIWidgetType.CANVAS)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UICanvasPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UICanvasPtr.setRenderCallback(&self, CanvasRenderCallback callback)
{
	goofy::g.canvas.callbackMap.set(self.cppPtr, callback);
	api::goofyUICanvas_setRenderCallbackEnabled(self.cppPtr, 1);
}

fn Vec4 UICanvasPtr.getUserData(&self)
{
	Vec4 data;
	api::goofyUICanvas_getUserData(self.cppPtr, &data);
	return data;
}

// The parameters after the canvas are the pixel position and the pixel size.
alias CanvasRenderCallback = VoidDelegate4{UIRenderContext, UICanvasPtr, Vec2, Vec2};

//----------------------------------------------------

// Logic and data for handling render callback calls coming from the C++ side.

struct GlobalData
{
	HashMap{CppPtr, CanvasRenderCallback} callbackMap;
}

fn void init()
{
	goofy::g.canvas.callbackMap.init(goofy::g.allocator);
}

fn void deinit()
{
	goofy::g.canvas.callbackMap.free();
}

// Execute the render callback. Called from the C++ side.
fn void runRenderCallback(InteropUIRenderContext* renderCtxt, CppPtr canvasCppPtr, InteropVec2* pixelPos, InteropVec2* pixelSize)
{
	if (try cb = goofy::g.canvas.callbackMap.get(canvasCppPtr))
	{
		UIRenderContext ctxt = render_context::fromInterop(renderCtxt);
		cb.call(ctxt, widget::fromCppPtr{UICanvasPtr}(canvasCppPtr), *pixelPos, *pixelSize);
	}
}

// Remove a render callback. Called from the C++ side when the canvas is destroyed.
fn void removeRenderCallback(CppPtr canvasCppPtr)
{
	goofy::g.canvas.callbackMap.remove(canvasCppPtr);
}
