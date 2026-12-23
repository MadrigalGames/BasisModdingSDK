// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::bindings;
import basis;

struct InteropUIRenderContext
{
	CppPtr nvgCppCtxt;
	float screenWidth;
	float screenHeight;
	float pixelRectMinX;
	float pixelRectMinY;
	float pixelRectMaxX;
	float pixelRectMaxY;
}

struct InteropPaint
{
	float[6] xform;
	float[2] extent;
	float radius;
	float feather;
	float[4] innerColor;
	float[4] outerColor;
	int image;
}

// Render callback types:

alias InteropButtonRenderCallback = fn void(
	InteropUIRenderContext* renderCtxt,
	InteropVec4* rect, // Top left X, Top left Y, Width, Height
	InteropString* text,
	int fontHandle,
	uint widgetStateFlags);

alias InteropSpinBoxRenderCallback = fn void(
	InteropUIRenderContext* renderCtxt,
	InteropVec4* rect, // Top left X, Top left Y, Width, Height
	InteropVec4* ratios, // Title width ratio, button width ratio, unused, unused
	InteropString* titleText,
	InteropString* valueText,
	int fontHandle,
	uint widgetStateFlags);
