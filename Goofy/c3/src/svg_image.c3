// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::svg_image;
import basis;
import basis::math::aabb2d;
import goofy;
import goofy::bindings;
import goofy::render_context;

struct SVGImagePtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

fn SVGImagePtr newImage()
{
	return { .cppPtr = api::goofySVGImage_newImage(), .ownsMemory = true };
}

fn void SVGImagePtr.deinit(&self)
{
	if (self.ownsMemory)
	{
		api::goofySVGImage_deleteImage(self.cppPtr);
	}

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool SVGImagePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn float SVGImagePtr.getWidth(&self)
{
	return api::goofySVGImage_getWidth(self.cppPtr);
}

fn float SVGImagePtr.getHeight(&self)
{
	return api::goofySVGImage_getHeight(self.cppPtr);
}

fn void SVGImagePtr.loadImage(&self, RawDataFilePtr dataFile)
{
	api::goofySVGImage_loadImage(self.cppPtr, dataFile.cppPtr);
}

fn void SVGImagePtr.render(&self, UIRenderContext ctxt, Aabb2d rect)
{
	InteropUIRenderContext interopCtxt = ctxt.toInterop();
	api::goofySVGImage_render(self.cppPtr, &interopCtxt, &rect.min, &rect.max);
}

fn void SVGImagePtr.renderUnstretched(&self, UIRenderContext ctxt, Vec2 position, float width, UIPivot pivot)
{
	InteropUIRenderContext interopCtxt = ctxt.toInterop();
	api::goofySVGImage_renderUnstretched(self.cppPtr, &interopCtxt, &position, width, (uint)pivot);
}

fn void SVGImagePtr.renderInPixelRect(&self, UIRenderContext ctxt, Aabb2d pixelRect)
{
	InteropUIRenderContext interopCtxt = ctxt.toInterop();
	api::goofySVGImage_renderInPixelRect(self.cppPtr, &interopCtxt, &pixelRect.min, &pixelRect.max);
}
