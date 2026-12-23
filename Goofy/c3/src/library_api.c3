// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::library_api;
import basis;
import goofy;
import goofy::bindings;
import goofy::canvas;
import goofy::manager;
import goofy::user_widget;
import goofy::view;

fn void raiseGoofyEvent(uint eventType, CppPtr viewCppPtr, CppPtr widgetCppPtr, float float0, float float1, int int0, int int1)
	@export("raiseGoofyEvent")
{
	manager::_raiseGoofyEvent(eventType, viewCppPtr, widgetCppPtr, float0, float1, int0, int1);
}

//----------------------------------------------------

fn void runCanvasRenderCallback(InteropUIRenderContext* renderCtxt, CppPtr canvasCppPtr, InteropVec2* pixelPos, InteropVec2* pixelSize)
	@export("runCanvasRenderCallback")
{
	canvas::runRenderCallback(renderCtxt, canvasCppPtr, pixelPos, pixelSize);
}

fn void removeCanvasRenderCallback(CppPtr canvasCppPtr) @export("removeCanvasRenderCallback")
{
	canvas::removeRenderCallback(canvasCppPtr);
}

//----------------------------------------------------

fn void runUserWidgetRenderCallback(InteropUIRenderContext* renderCtxt, CppPtr userWidgetCppPtr,
	InteropVec2* pixelPos, InteropVec2* pixelSize) @export("runUserWidgetRenderCallback")
{
	user_widget::runRenderCallback(renderCtxt, userWidgetCppPtr, pixelPos, pixelSize);
}

fn void removeUserWidgetRenderCallback(CppPtr userWidgetCppPtr) @export("removeUserWidgetRenderCallback")
{
	user_widget::removeRenderCallback(userWidgetCppPtr);
}

//----------------------------------------------------

fn void runUserWidgetEventCallback(CppPtr userWidgetCppPtr, uint eventType, InteropVec4* floatData, uint uintData)
	@export("runUserWidgetEventCallback")
{
	user_widget::runEventCallback(userWidgetCppPtr, eventType, floatData, uintData);
}

fn void removeUserWidgetEventCallback(CppPtr userWidgetCppPtr) @export("removeUserWidgetEventCallback")
{
	user_widget::removeEventCallback(userWidgetCppPtr);
}

//----------------------------------------------------

fn void runViewRecreationCallback(CppPtr viewCppPtr, bool success) @export("runViewRecreationCallback")
{
	view::runRecreationCallback(viewCppPtr, success);
}

fn void removeViewRecreationCallback(CppPtr viewCppPtr) @export("removeViewRecreationCallback")
{
	view::removeRecreationCallback(viewCppPtr);
}
