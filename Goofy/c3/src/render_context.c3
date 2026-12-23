// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::render_context;
import basis;
import basis::math::aabb2d;
import goofy;
import goofy::bindings;
import goofy::nvg;

// Converts to NVGContextPtr, so it can be passed straight to the nvg functions.
struct UIRenderContext
{
	inline NVGContextPtr nvgCtxt;
	float screenWidth;
	float screenHeight;
	Aabb2d pixelRect;
	float aspectRatio;
}

fn UIRenderContext init(NVGContextPtr nvgCtxt, float screenWidth, float screenHeight, Aabb2d pixelRect)
{
	return {
		.nvgCtxt = nvgCtxt,
		.screenWidth = screenWidth,
		.screenHeight = screenHeight,
		.pixelRect = pixelRect,
		.aspectRatio = pixelRect.getXSize() / pixelRect.getYSize(),
	};
}

fn UIRenderContext fromInterop(InteropUIRenderContext* interop)
{
	Aabb2d pixelRect = aabb2d::init(interop.pixelRectMinX, interop.pixelRectMinY, interop.pixelRectMaxX, interop.pixelRectMaxY);
	return init({ .cppPtr = interop.nvgCppCtxt }, interop.screenWidth, interop.screenHeight, pixelRect);
}

//----------------------------------------------------

fn Vec2 UIRenderContext.getPixelPosFromUIPos(&self, Vec2 uiPos)
{
	float x = basis::math::lerp(uiPos.x, self.pixelRect.min.x, self.pixelRect.max.x);
	float y = basis::math::lerp(uiPos.y, self.pixelRect.min.y, self.pixelRect.max.y);
	return { x, y };
}

fn float UIRenderContext.getPixelSizeXFromUISize(&self, float uiSize)
{
	return self.pixelRect.getXSize() * uiSize;
}

fn float UIRenderContext.getPixelSizeYFromUISize(&self, float uiSize)
{
	return self.pixelRect.getYSize() * uiSize;
}

fn Vec2 UIRenderContext.getPixelSizeFromUISizeVec2(&self, Vec2 uiSize)
{
	float x = basis::math::lerp(uiSize.x, 0.0f, self.pixelRect.getXSize());
	float y = basis::math::lerp(uiSize.y, 0.0f, self.pixelRect.getYSize());
	return { x, y };
}

fn InteropUIRenderContext UIRenderContext.toInterop(&self)
{
	return {
		.nvgCppCtxt = self.nvgCtxt.cppPtr,
		.screenWidth = self.screenWidth,
		.screenHeight = self.screenHeight,
		.pixelRectMinX = self.pixelRect.min.x,
		.pixelRectMinY = self.pixelRect.min.y,
		.pixelRectMaxX = self.pixelRect.max.x,
		.pixelRectMaxY = self.pixelRect.max.y,
	};
}
