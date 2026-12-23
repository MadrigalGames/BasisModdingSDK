// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::nvg;
import basis;
import goofy;
import goofy::bindings;
import goofy::paint;

// The functions take an NVGContextPtr, which a UIRenderContext converts to, so either can be passed.
struct NVGContextPtr
{
	CppPtr cppPtr;
}

//----------------------------------------------------

constset LineCap : int
{
	BUTT = 0,
	ROUND = 1,
	SQUARE = 2,
}

constset LineJoin : int
{
	MITER = 4,
	ROUND = 1,
	BEVEL = 3,
}

constset Winding : int
{
	CCW = 1, // Winding for solid shapes
	CW = 2, // Winding for holes
}

constset Align : inline int
{
	// Horizontal align
	LEFT = (1 << 0), // Default, align text horizontally to left.
	CENTER = (1 << 1), // Align text horizontally to center.
	RIGHT = (1 << 2), // Align text horizontally to right.
	// Vertical align
	TOP = (1 << 3), // Align text vertically to top.
	MIDDLE = (1 << 4), // Align text vertically to middle.
	BOTTOM = (1 << 5), // Align text vertically to bottom.
	BASELINE = (1 << 6), // Default, align text vertically to baseline.
}

constset ImageFlags : inline int
{
	GENERATE_MIP_MAPS = (1 << 0),
	REPEAT_X = (1 << 1),
	REPEAT_Y = (1 << 2),
	FLIP_Y = (1 << 3),
	PREMULTIPLIED = (1 << 4),
	NEAREST = (1 << 5),
	BW = (1 << 6), // Added for Basis. Render the image in black/white (grayscale).
}

//----------------------------------------------------

// State Handling:

fn void save(NVGContextPtr ctxt)
{
	api::nanoVG_nvgSave(ctxt.cppPtr);
}

fn void restore(NVGContextPtr ctxt)
{
	api::nanoVG_nvgRestore(ctxt.cppPtr);
}

fn void reset(NVGContextPtr ctxt)
{
	api::nanoVG_nvgReset(ctxt.cppPtr);
}

// Render styles:

fn void shapeAntiAlias(NVGContextPtr ctxt, bool enabled)
{
	api::nanoVG_nvgShapeAntiAlias(ctxt.cppPtr, enabled ? 1 : 0);
}

fn void strokeColor(NVGContextPtr ctxt, Color color)
{
	api::nanoVG_nvgStrokeColor(ctxt.cppPtr, &color);
}

fn void strokePaint(NVGContextPtr ctxt, Paint paint)
{
	InteropPaint interopPaint = paint.toInterop();
	api::nanoVG_nvgStrokePaint(ctxt.cppPtr, &interopPaint);
}

fn void fillColor(NVGContextPtr ctxt, Color color)
{
	api::nanoVG_nvgFillColor(ctxt.cppPtr, &color);
}

fn void fillPaint(NVGContextPtr ctxt, Paint paint)
{
	InteropPaint interopPaint = paint.toInterop();
	api::nanoVG_nvgFillPaint(ctxt.cppPtr, &interopPaint);
}

fn void miterLimit(NVGContextPtr ctxt, float limit)
{
	api::nanoVG_nvgMiterLimit(ctxt.cppPtr, limit);
}

fn void strokeWidth(NVGContextPtr ctxt, float width)
{
	api::nanoVG_nvgStrokeWidth(ctxt.cppPtr, width);
}

fn void lineCap(NVGContextPtr ctxt, LineCap cap)
{
	api::nanoVG_nvgLineCap(ctxt.cppPtr, (int)cap);
}

fn void lineJoin(NVGContextPtr ctxt, LineJoin join)
{
	api::nanoVG_nvgLineJoin(ctxt.cppPtr, (int)join);
}

fn void globalAlpha(NVGContextPtr ctxt, float alpha)
{
	api::nanoVG_nvgGlobalAlpha(ctxt.cppPtr, alpha);
}

// Transforms:

fn void resetTransform(NVGContextPtr ctxt)
{
	api::nanoVG_nvgResetTransform(ctxt.cppPtr);
}

fn void transform(NVGContextPtr ctxt, float a, float b, float c, float d, float e, float f)
{
	api::nanoVG_nvgTransform(ctxt.cppPtr, a, b, c, d, e, f);
}

fn void translate(NVGContextPtr ctxt, float x, float y)
{
	api::nanoVG_nvgTranslate(ctxt.cppPtr, x, y);
}

fn void rotate(NVGContextPtr ctxt, float angle)
{
	api::nanoVG_nvgRotate(ctxt.cppPtr, angle);
}

fn void skewX(NVGContextPtr ctxt, float angle)
{
	api::nanoVG_nvgSkewX(ctxt.cppPtr, angle);
}

fn void skewY(NVGContextPtr ctxt, float angle)
{
	api::nanoVG_nvgSkewY(ctxt.cppPtr, angle);
}

fn void scale(NVGContextPtr ctxt, float x, float y)
{
	api::nanoVG_nvgScale(ctxt.cppPtr, x, y);
}

fn void currentTransform(NVGContextPtr ctxt, float[] xform)
{
	float[6] tempXform;
	api::nanoVG_nvgCurrentTransform(ctxt.cppPtr, &tempXform[0]);
	xform[:6] = tempXform[..];
}

// Paints:

// Not needed. The Paint type has init functions for creating paints.

// Scissoring:

fn void scissor(NVGContextPtr ctxt, float x, float y, float w, float h)
{
	api::nanoVG_nvgScissor(ctxt.cppPtr, x, y, w, h);
}

fn void intersectScissor(NVGContextPtr ctxt, float x, float y, float w, float h)
{
	api::nanoVG_nvgIntersectScissor(ctxt.cppPtr, x, y, w, h);
}

fn void resetScissor(NVGContextPtr ctxt)
{
	api::nanoVG_nvgResetScissor(ctxt.cppPtr);
}

// Paths:

fn void beginPath(NVGContextPtr ctxt)
{
	api::nanoVG_nvgBeginPath(ctxt.cppPtr);
}

fn void moveTo(NVGContextPtr ctxt, float x, float y)
{
	api::nanoVG_nvgMoveTo(ctxt.cppPtr, x, y);
}

fn void lineTo(NVGContextPtr ctxt, float x, float y)
{
	api::nanoVG_nvgLineTo(ctxt.cppPtr, x, y);
}

fn void bezierTo(NVGContextPtr ctxt, float c1x, float c1y, float c2x, float c2y, float x, float y)
{
	api::nanoVG_nvgBezierTo(ctxt.cppPtr, c1x, c1y, c2x, c2y, x, y);
}

fn void quadTo(NVGContextPtr ctxt, float cx, float cy, float x, float y)
{
	api::nanoVG_nvgQuadTo(ctxt.cppPtr, cx, cy, x, y);
}

fn void arcTo(NVGContextPtr ctxt, float x1, float y1, float x2, float y2, float radius)
{
	api::nanoVG_nvgArcTo(ctxt.cppPtr, x1, y1, x2, y2, radius);
}

fn void closePath(NVGContextPtr ctxt)
{
	api::nanoVG_nvgClosePath(ctxt.cppPtr);
}

fn void pathWinding(NVGContextPtr ctxt, Winding winding)
{
	api::nanoVG_nvgPathWinding(ctxt.cppPtr, (int)winding);
}

fn void arc(NVGContextPtr ctxt, float cx, float cy, float r, float a0, float a1, int dir)
{
	api::nanoVG_nvgArc(ctxt.cppPtr, cx, cy, r, a0, a1, dir);
}

fn void rect(NVGContextPtr ctxt, float x, float y, float w, float h)
{
	api::nanoVG_nvgRect(ctxt.cppPtr, x, y, w, h);
}

fn void roundedRect(NVGContextPtr ctxt, float x, float y, float w, float h, float r)
{
	api::nanoVG_nvgRoundedRect(ctxt.cppPtr, x, y, w, h, r);
}

fn void roundedRectVarying(NVGContextPtr ctxt, float x, float y, float w, float h,
	float radTopLeft, float radTopRight, float radBottomRight, float radBottomLeft)
{
	api::nanoVG_nvgRoundedRectVarying(ctxt.cppPtr, x, y, w, h, radTopLeft, radTopRight, radBottomRight, radBottomLeft);
}

fn void ellipse(NVGContextPtr ctxt, float cx, float cy, float rx, float ry)
{
	api::nanoVG_nvgEllipse(ctxt.cppPtr, cx, cy, rx, ry);
}

fn void circle(NVGContextPtr ctxt, float cx, float cy, float r)
{
	api::nanoVG_nvgCircle(ctxt.cppPtr, cx, cy, r);
}

fn void fill(NVGContextPtr ctxt)
{
	api::nanoVG_nvgFill(ctxt.cppPtr);
}

fn void stroke(NVGContextPtr ctxt)
{
	api::nanoVG_nvgStroke(ctxt.cppPtr);
}

// Text:

fn int findFont(NVGContextPtr ctxt, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::nanoVG_nvgFindFont(ctxt.cppPtr, &interopName);
}

fn void fontSize(NVGContextPtr ctxt, float size)
{
	api::nanoVG_nvgFontSize(ctxt.cppPtr, size);
}

fn void fontBlur(NVGContextPtr ctxt, float blur)
{
	api::nanoVG_nvgFontBlur(ctxt.cppPtr, blur);
}

fn void textLetterSpacing(NVGContextPtr ctxt, float spacing)
{
	api::nanoVG_nvgTextLetterSpacing(ctxt.cppPtr, spacing);
}

fn void textLineHeight(NVGContextPtr ctxt, float lineHeight)
{
	api::nanoVG_nvgTextLineHeight(ctxt.cppPtr, lineHeight);
}

fn void textAlign(NVGContextPtr ctxt, int a)
{
	api::nanoVG_nvgTextAlign(ctxt.cppPtr, a);
}

fn void fontFaceId(NVGContextPtr ctxt, int font)
{
	api::nanoVG_nvgFontFaceId(ctxt.cppPtr, font);
}

fn void fontFace(NVGContextPtr ctxt, String name)
{
	InteropString interopName = basis::toInteropString(name);
	api::nanoVG_nvgFontFace(ctxt.cppPtr, &interopName);
}

fn float text(NVGContextPtr ctxt, float x, float y, String string)
{
	InteropString interopString = basis::toInteropString(string);
	return api::nanoVG_nvgText(ctxt.cppPtr, x, y, &interopString);
}

fn void textBox(NVGContextPtr ctxt, float x, float y, float breakRowWidth, String string)
{
	InteropString interopString = basis::toInteropString(string);
	api::nanoVG_nvgTextBox(ctxt.cppPtr, x, y, breakRowWidth, &interopString);
}

fn float textBounds(NVGContextPtr ctxt, float x, float y, String string, float[] bounds)
{
	InteropString interopString = basis::toInteropString(string);
	float[4] tempBounds;
	float horizAdvance = api::nanoVG_nvgTextBounds(ctxt.cppPtr, x, y, &interopString, &tempBounds[0]);
	bounds[:4] = tempBounds[..];
	return horizAdvance;
}

fn void textBoxBounds(NVGContextPtr ctxt, float x, float y, float breakRowWidth, String string, float[] bounds)
{
	InteropString interopString = basis::toInteropString(string);
	float[4] tempBounds;
	api::nanoVG_nvgTextBoxBounds(ctxt.cppPtr, x, y, breakRowWidth, &interopString, &tempBounds[0]);
	bounds[:4] = tempBounds[..];
}

// Any of the out pointers may be null.
fn void textMetrics(NVGContextPtr ctxt, float* ascender, float* descender, float* lineh)
{
	float tempAscender = 0.0f;
	float tempDescender = 0.0f;
	float tempLineh = 0.0f;

	api::nanoVG_nvgTextMetrics(ctxt.cppPtr, &tempAscender, &tempDescender, &tempLineh);

	if (ascender) *ascender = tempAscender;
	if (descender) *descender = tempDescender;
	if (lineh) *lineh = tempLineh;
}

fn float textSubset(NVGContextPtr ctxt, float x, float y, String string, int charStart, int charCount)
{
	InteropString interopString = basis::toInteropString(string);
	return api::nanoVG_nvgTextSubset(ctxt.cppPtr, x, y, &interopString, charStart, charCount);
}

fn void textBoxSubset(NVGContextPtr ctxt, float x, float y, float breakRowWidth, String string, int charStart, int charCount)
{
	InteropString interopString = basis::toInteropString(string);
	api::nanoVG_nvgTextBoxSubset(ctxt.cppPtr, x, y, breakRowWidth, &interopString, charStart, charCount);
}

fn sz nvgTextCountRows(NVGContextPtr ctxt, String string, float breakRowWidth)
{
	InteropString interopString = basis::toInteropString(string);
	return (sz)api::nanoVG_nvgTextCountRows(ctxt.cppPtr, &interopString, breakRowWidth);
}

fn int createImageFromTextureResource(NVGContextPtr ctxt, TextureResourcePtr textureResource, int imageFlags)
{
	return api::nanoVG_nvgCreateImageFromTextureResource(ctxt.cppPtr, textureResource.cppPtr, imageFlags);
}

fn void nvgImageSize(NVGContextPtr ctxt, int image, int* w, int* h)
{
	api::nanoVG_nvgImageSize(ctxt.cppPtr, image, w, h);
}

fn void deleteImage(NVGContextPtr ctxt, int image)
{
	api::nanoVG_nvgDeleteImage(ctxt.cppPtr, image);
}

fn float nvgSetIGNAmount(NVGContextPtr ctxt, float amount)
{
	return api::nanoVG_nvgSetIGNAmount(ctxt.cppPtr, amount);
}
