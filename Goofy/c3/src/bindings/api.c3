// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::bindings::api;
import basis;
import goofy::bindings @public;

// Public wrappers over the generated function pointers, which are @private.

//----------------------------------------------------

// class GoofyManager

fn void goofyManager_setAspectRatio(float aspectRatio)
{
	$if env::WASM:
		goofy::bindings::goofyManager_setAspectRatio_WASM(aspectRatio);
	$else
		goofy::bindings::funcPtr_GoofyManager_setAspectRatio(aspectRatio);
	$endif
}

fn void goofyManager_setFitMode(uint fitMode)
{
	$if env::WASM:
		goofy::bindings::goofyManager_setFitMode_WASM(fitMode);
	$else
		goofy::bindings::funcPtr_GoofyManager_setFitMode(fitMode);
	$endif
}

fn CppPtr goofyManager_createView(InteropString* name)
{
	$if env::WASM:
		return goofy::bindings::goofyManager_createView_WASM(name.ptr, name.len);
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofyManager_createView(name);
	$endif
}

fn CppPtr goofyManager_createViewWithScript(InteropString* name, InteropString* script)
{
	$if env::WASM:
		return goofy::bindings::goofyManager_createViewWithScript_WASM(name.ptr, name.len, script.ptr, script.len);
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofyManager_createViewWithScript(name, script);
	$endif
}

fn void goofyManager_destroyView(CppPtr viewCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyManager_destroyView_WASM(viewCppPtr);
	$else
		goofy::bindings::funcPtr_GoofyManager_destroyView((uptr)viewCppPtr);
	$endif
}

fn void goofyManager_pushViewOntoStack(CppPtr viewCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyManager_pushViewOntoStack_WASM(viewCppPtr);
	$else
		goofy::bindings::funcPtr_GoofyManager_pushViewOntoStack((uptr)viewCppPtr);
	$endif
}

fn void goofyManager_pushModalViewOntoStack(CppPtr viewCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyManager_pushModalViewOntoStack_WASM(viewCppPtr);
	$else
		goofy::bindings::funcPtr_GoofyManager_pushModalViewOntoStack((uptr)viewCppPtr);
	$endif
}

fn void goofyManager_removeViewFromStack(CppPtr viewCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyManager_removeViewFromStack_WASM(viewCppPtr);
	$else
		goofy::bindings::funcPtr_GoofyManager_removeViewFromStack((uptr)viewCppPtr);
	$endif
}

fn void goofyManager_clearViewStack()
{
	$if env::WASM:
		goofy::bindings::goofyManager_clearViewStack_WASM();
	$else
		goofy::bindings::funcPtr_GoofyManager_clearViewStack();
	$endif
}

fn int goofyManager_createFont(InteropString* name, InteropString* ttfFile)
{
	$if env::WASM:
		return goofy::bindings::goofyManager_createFont_WASM(name.ptr, name.len, ttfFile.ptr, ttfFile.len);
	$else
		return goofy::bindings::funcPtr_GoofyManager_createFont(name, ttfFile);
	$endif
}

fn void goofyManager_registerAction(InteropString* actionName)
{
	$if env::WASM:
		goofy::bindings::goofyManager_registerAction_WASM(actionName.ptr, actionName.len);
	$else
		goofy::bindings::funcPtr_GoofyManager_registerAction(actionName);
	$endif
}

fn void goofyManager_fireAction(InteropString* actionName)
{
	$if env::WASM:
		goofy::bindings::goofyManager_fireAction_WASM(actionName.ptr, actionName.len);
	$else
		goofy::bindings::funcPtr_GoofyManager_fireAction(actionName);
	$endif
}

fn void goofyManager_setActionCallback(InteropString* actionName, FP_void callback)
{
	$if env::WASM:
		IntPtr callbackIntPtr = (IntPtr)callback;
		goofy::bindings::goofyManager_setActionCallback_WASM(actionName.ptr, actionName.len, (WasmFuncPtr)callbackIntPtr);
	$else
		goofy::bindings::funcPtr_GoofyManager_setActionCallback(actionName, callback);
	$endif
}

fn void goofyManager_clearActionCallback(InteropString* actionName)
{
	$if env::WASM:
		goofy::bindings::goofyManager_clearActionCallback_WASM(actionName.ptr, actionName.len);
	$else
		goofy::bindings::funcPtr_GoofyManager_clearActionCallback(actionName);
	$endif
}

fn void goofyManager_registerProperty(InteropString* propertyName, int valueType, char* initialValueBuffer, uint initialValueBufferLength)
{
	$if env::WASM:
		goofy::bindings::goofyManager_registerProperty_WASM(propertyName.ptr, propertyName.len, valueType, initialValueBuffer, initialValueBufferLength);
	$else
		goofy::bindings::funcPtr_GoofyManager_registerProperty(propertyName, valueType, initialValueBuffer, initialValueBufferLength);
	$endif
}

fn int goofyManager_getPropertyType(InteropString* propertyName)
{
	$if env::WASM:
		return goofy::bindings::goofyManager_getPropertyType_WASM(propertyName.ptr, propertyName.len);
	$else
		return goofy::bindings::funcPtr_GoofyManager_getPropertyType(propertyName);
	$endif
}

fn void goofyManager_getPropertyValue(InteropString* propertyName, int valueType, char* valueBuffer, uint valueBufferLength)
{
	$if env::WASM:
		goofy::bindings::goofyManager_getPropertyValue_WASM(propertyName.ptr, propertyName.len, valueType, valueBuffer, valueBufferLength);
	$else
		goofy::bindings::funcPtr_GoofyManager_getPropertyValue(propertyName, valueType, valueBuffer, valueBufferLength);
	$endif
}

fn void goofyManager_setPropertyValue(InteropString* propertyName, int valueType, char* valueBuffer, uint valueBufferLength)
{
	$if env::WASM:
		goofy::bindings::goofyManager_setPropertyValue_WASM(propertyName.ptr, propertyName.len, valueType, valueBuffer, valueBufferLength);
	$else
		goofy::bindings::funcPtr_GoofyManager_setPropertyValue(propertyName, valueType, valueBuffer, valueBufferLength);
	$endif
}

fn void goofyManager_registerStringProperty(InteropString* propertyName, InteropString* initialValue)
{
	$if env::WASM:
		goofy::bindings::goofyManager_registerStringProperty_WASM(propertyName.ptr, propertyName.len, initialValue.ptr, initialValue.len);
	$else
		goofy::bindings::funcPtr_GoofyManager_registerStringProperty(propertyName, initialValue);
	$endif
}

fn void goofyManager_getStringPropertyValue(InteropString* propertyName, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_getStringPropertyValue is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyManager_getStringPropertyValue(propertyName, value);
	$endif
}

fn void goofyManager_setStringPropertyValue(InteropString* propertyName, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_setStringPropertyValue is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyManager_setStringPropertyValue(propertyName, value);
	$endif
}

fn void goofyManager_setZigEventHandlingEnabled(int enabled)
{
	$if env::WASM:
		goofy::bindings::goofyManager_setZigEventHandlingEnabled_WASM(enabled);
	$else
		goofy::bindings::funcPtr_GoofyManager_setZigEventHandlingEnabled(enabled);
	$endif
}

fn void goofyManager_setPeripheryColor(InteropColor* color, int inFront)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_setPeripheryColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyManager_setPeripheryColor(color, inFront);
	$endif
}

fn void goofyManager_clearPeripheryColor()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_clearPeripheryColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyManager_clearPeripheryColor();
	$endif
}

fn CppPtr goofyManager_getNVGcontext()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_getNVGcontext is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofyManager_getNVGcontext();
	$endif
}

fn void goofyManager_getUIPosFromPixelPos(InteropVec2* pixelPos, InteropVec2* uiPos)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyManager_getUIPosFromPixelPos is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyManager_getUIPosFromPixelPos(pixelPos, uiPos);
	$endif
}

//----------------------------------------------------

// class GoofySkins

fn void goofySkins_registerSkin(InteropString* skinName)
{
	$if env::WASM:
		goofy::bindings::goofySkins_registerSkin_WASM(skinName.ptr, skinName.len);
	$else
		goofy::bindings::funcPtr_GoofySkins_registerSkin(skinName);
	$endif
}

fn void goofySkins_setButtonRenderCallback(InteropString* skinName, InteropButtonRenderCallback callback)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofySkins_setButtonRenderCallback is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofySkins_setButtonRenderCallback(skinName, callback);
	$endif
}

fn void goofySkins_setSpinBoxRenderCallback(InteropString* skinName, InteropSpinBoxRenderCallback callback)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofySkins_setSpinBoxRenderCallback is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofySkins_setSpinBoxRenderCallback(skinName, callback);
	$endif
}

//----------------------------------------------------

// class NanoVG

fn void nanoVG_nvgSave(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgSave is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgSave((uptr)ctx);
	$endif
}

fn void nanoVG_nvgRestore(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgRestore is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgRestore((uptr)ctx);
	$endif
}

fn void nanoVG_nvgReset(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgReset is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgReset((uptr)ctx);
	$endif
}

fn void nanoVG_nvgShapeAntiAlias(CppPtr ctx, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgShapeAntiAlias is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgShapeAntiAlias((uptr)ctx, enabled);
	$endif
}

fn void nanoVG_nvgStrokeColor(CppPtr ctx, InteropColor* color)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgStrokeColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgStrokeColor((uptr)ctx, color);
	$endif
}

fn void nanoVG_nvgStrokePaint(CppPtr ctx, InteropPaint* paint)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgStrokePaint is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgStrokePaint((uptr)ctx, paint);
	$endif
}

fn void nanoVG_nvgFillColor(CppPtr ctx, InteropColor* color)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFillColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFillColor((uptr)ctx, color);
	$endif
}

fn void nanoVG_nvgFillPaint(CppPtr ctx, InteropPaint* paint)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFillPaint is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFillPaint((uptr)ctx, paint);
	$endif
}

fn void nanoVG_nvgMiterLimit(CppPtr ctx, float limit)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgMiterLimit is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgMiterLimit((uptr)ctx, limit);
	$endif
}

fn void nanoVG_nvgStrokeWidth(CppPtr ctx, float size)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgStrokeWidth is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgStrokeWidth((uptr)ctx, size);
	$endif
}

fn void nanoVG_nvgLineCap(CppPtr ctx, int cap)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgLineCap is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgLineCap((uptr)ctx, cap);
	$endif
}

fn void nanoVG_nvgLineJoin(CppPtr ctx, int join)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgLineJoin is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgLineJoin((uptr)ctx, join);
	$endif
}

fn void nanoVG_nvgGlobalAlpha(CppPtr ctx, float alpha)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgGlobalAlpha is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgGlobalAlpha((uptr)ctx, alpha);
	$endif
}

fn void nanoVG_nvgResetTransform(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgResetTransform is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgResetTransform((uptr)ctx);
	$endif
}

fn void nanoVG_nvgTransform(CppPtr ctx, float a, float b, float c, float d, float e, float f)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTransform is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTransform((uptr)ctx, a, b, c, d, e, f);
	$endif
}

fn void nanoVG_nvgTranslate(CppPtr ctx, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTranslate is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTranslate((uptr)ctx, x, y);
	$endif
}

fn void nanoVG_nvgRotate(CppPtr ctx, float angle)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgRotate is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgRotate((uptr)ctx, angle);
	$endif
}

fn void nanoVG_nvgSkewX(CppPtr ctx, float angle)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgSkewX is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgSkewX((uptr)ctx, angle);
	$endif
}

fn void nanoVG_nvgSkewY(CppPtr ctx, float angle)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgSkewY is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgSkewY((uptr)ctx, angle);
	$endif
}

fn void nanoVG_nvgScale(CppPtr ctx, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgScale is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgScale((uptr)ctx, x, y);
	$endif
}

fn void nanoVG_nvgCurrentTransform(CppPtr ctx, float* xform)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgCurrentTransform is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgCurrentTransform((uptr)ctx, xform);
	$endif
}

fn void nanoVG_nvgScissor(CppPtr ctx, float x, float y, float w, float h)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgScissor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgScissor((uptr)ctx, x, y, w, h);
	$endif
}

fn void nanoVG_nvgIntersectScissor(CppPtr ctx, float x, float y, float w, float h)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgIntersectScissor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgIntersectScissor((uptr)ctx, x, y, w, h);
	$endif
}

fn void nanoVG_nvgResetScissor(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgResetScissor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgResetScissor((uptr)ctx);
	$endif
}

fn void nanoVG_nvgBeginPath(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgBeginPath is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgBeginPath((uptr)ctx);
	$endif
}

fn void nanoVG_nvgMoveTo(CppPtr ctx, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgMoveTo is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgMoveTo((uptr)ctx, x, y);
	$endif
}

fn void nanoVG_nvgLineTo(CppPtr ctx, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgLineTo is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgLineTo((uptr)ctx, x, y);
	$endif
}

fn void nanoVG_nvgBezierTo(CppPtr ctx, float c1x, float c1y, float c2x, float c2y, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgBezierTo is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgBezierTo((uptr)ctx, c1x, c1y, c2x, c2y, x, y);
	$endif
}

fn void nanoVG_nvgQuadTo(CppPtr ctx, float cx, float cy, float x, float y)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgQuadTo is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgQuadTo((uptr)ctx, cx, cy, x, y);
	$endif
}

fn void nanoVG_nvgArcTo(CppPtr ctx, float x1, float y1, float x2, float y2, float radius)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgArcTo is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgArcTo((uptr)ctx, x1, y1, x2, y2, radius);
	$endif
}

fn void nanoVG_nvgClosePath(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgClosePath is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgClosePath((uptr)ctx);
	$endif
}

fn void nanoVG_nvgPathWinding(CppPtr ctx, int dir)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgPathWinding is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgPathWinding((uptr)ctx, dir);
	$endif
}

fn void nanoVG_nvgArc(CppPtr ctx, float cx, float cy, float r, float a0, float a1, int dir)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgArc is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgArc((uptr)ctx, cx, cy, r, a0, a1, dir);
	$endif
}

fn void nanoVG_nvgRect(CppPtr ctx, float x, float y, float w, float h)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgRect is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgRect((uptr)ctx, x, y, w, h);
	$endif
}

fn void nanoVG_nvgRoundedRect(CppPtr ctx, float x, float y, float w, float h, float r)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgRoundedRect is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgRoundedRect((uptr)ctx, x, y, w, h, r);
	$endif
}

fn void nanoVG_nvgRoundedRectVarying(CppPtr ctx, float x, float y, float w, float h, float radTopLeft, float radTopRight, float radBottomRight, float radBottomLeft)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgRoundedRectVarying is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgRoundedRectVarying((uptr)ctx, x, y, w, h, radTopLeft, radTopRight, radBottomRight, radBottomLeft);
	$endif
}

fn void nanoVG_nvgEllipse(CppPtr ctx, float cx, float cy, float rx, float ry)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgEllipse is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgEllipse((uptr)ctx, cx, cy, rx, ry);
	$endif
}

fn void nanoVG_nvgCircle(CppPtr ctx, float cx, float cy, float r)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgCircle is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgCircle((uptr)ctx, cx, cy, r);
	$endif
}

fn void nanoVG_nvgFill(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFill is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFill((uptr)ctx);
	$endif
}

fn void nanoVG_nvgStroke(CppPtr ctx)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgStroke is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgStroke((uptr)ctx);
	$endif
}

fn int nanoVG_nvgFindFont(CppPtr ctx, InteropString* name)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFindFont is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgFindFont((uptr)ctx, name);
	$endif
}

fn void nanoVG_nvgFontSize(CppPtr ctx, float size)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFontSize is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFontSize((uptr)ctx, size);
	$endif
}

fn void nanoVG_nvgFontBlur(CppPtr ctx, float blur)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFontBlur is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFontBlur((uptr)ctx, blur);
	$endif
}

fn void nanoVG_nvgTextLetterSpacing(CppPtr ctx, float spacing)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextLetterSpacing is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextLetterSpacing((uptr)ctx, spacing);
	$endif
}

fn void nanoVG_nvgTextLineHeight(CppPtr ctx, float lineHeight)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextLineHeight is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextLineHeight((uptr)ctx, lineHeight);
	$endif
}

fn void nanoVG_nvgTextAlign(CppPtr ctx, int alignment)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextAlign is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextAlign((uptr)ctx, alignment);
	$endif
}

fn void nanoVG_nvgFontFaceId(CppPtr ctx, int font)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFontFaceId is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFontFaceId((uptr)ctx, font);
	$endif
}

fn void nanoVG_nvgFontFace(CppPtr ctx, InteropString* font)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgFontFace is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgFontFace((uptr)ctx, font);
	$endif
}

fn float nanoVG_nvgText(CppPtr ctx, float x, float y, InteropString* string)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgText is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgText((uptr)ctx, x, y, string);
	$endif
}

fn void nanoVG_nvgTextBox(CppPtr ctx, float x, float y, float breakRowWidth, InteropString* string)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextBox is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextBox((uptr)ctx, x, y, breakRowWidth, string);
	$endif
}

fn float nanoVG_nvgTextBounds(CppPtr ctx, float x, float y, InteropString* string, float* bounds)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextBounds is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgTextBounds((uptr)ctx, x, y, string, bounds);
	$endif
}

fn void nanoVG_nvgTextBoxBounds(CppPtr ctx, float x, float y, float breakRowWidth, InteropString* string, float* bounds)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextBoxBounds is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextBoxBounds((uptr)ctx, x, y, breakRowWidth, string, bounds);
	$endif
}

fn void nanoVG_nvgTextMetrics(CppPtr ctx, float* ascender, float* descender, float* lineh)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextMetrics is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextMetrics((uptr)ctx, ascender, descender, lineh);
	$endif
}

fn float nanoVG_nvgTextSubset(CppPtr ctx, float x, float y, InteropString* string, int charStart, int charCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextSubset is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgTextSubset((uptr)ctx, x, y, string, charStart, charCount);
	$endif
}

fn void nanoVG_nvgTextBoxSubset(CppPtr ctx, float x, float y, float breakRowWidth, InteropString* string, int charStart, int charCount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextBoxSubset is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgTextBoxSubset((uptr)ctx, x, y, breakRowWidth, string, charStart, charCount);
	$endif
}

fn int nanoVG_nvgTextCountRows(CppPtr ctx, InteropString* string, float breakRowWidth)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgTextCountRows is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgTextCountRows((uptr)ctx, string, breakRowWidth);
	$endif
}

fn int nanoVG_nvgCreateImageFromTextureResource(CppPtr ctx, CppPtr textureResourceCppPtr, int imageFlags)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgCreateImageFromTextureResource is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgCreateImageFromTextureResource((uptr)ctx, (uptr)textureResourceCppPtr, imageFlags);
	$endif
}

fn void nanoVG_nvgImageSize(CppPtr ctx, int image, int* w, int* h)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgImageSize is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgImageSize((uptr)ctx, image, w, h);
	$endif
}

fn void nanoVG_nvgDeleteImage(CppPtr ctx, int image)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgDeleteImage is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_NanoVG_nvgDeleteImage((uptr)ctx, image);
	$endif
}

fn float nanoVG_nvgSetIGNAmount(CppPtr ctx, float amount)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("nanoVG_nvgSetIGNAmount is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_NanoVG_nvgSetIGNAmount((uptr)ctx, amount);
	$endif
}

//----------------------------------------------------

// class GoofyUIView

fn CppPtr goofyUIView_getWidget(CppPtr cppPtr, InteropString* name)
{
	$if env::WASM:
		return goofy::bindings::goofyUIView_getWidget_WASM(cppPtr, name.ptr, name.len);
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofyUIView_getWidget((uptr)cppPtr, name);
	$endif
}

fn void goofyUIView_requestFocusChange(CppPtr cppPtr, CppPtr widgetCppPtr, uint widgetType)
{
	$if env::WASM:
		goofy::bindings::goofyUIView_requestFocusChange_WASM(cppPtr, widgetCppPtr, widgetType);
	$else
		goofy::bindings::funcPtr_GoofyUIView_requestFocusChange((uptr)cppPtr, (uptr)widgetCppPtr, widgetType);
	$endif
}

fn void goofyUIView_setRecreationCallbackEnabled(CppPtr cppPtr, int enabled)
{
	$if env::WASM:
		goofy::bindings::goofyUIView_setRecreationCallbackEnabled_WASM(cppPtr, enabled);
	$else
		goofy::bindings::funcPtr_GoofyUIView_setRecreationCallbackEnabled((uptr)cppPtr, enabled);
	$endif
}

fn void goofyUIView_setRaiseNavDirEvents(CppPtr cppPtr, int raiseEvents)
{
	$if env::WASM:
		goofy::bindings::goofyUIView_setRaiseNavDirEvents_WASM(cppPtr, raiseEvents);
	$else
		goofy::bindings::funcPtr_GoofyUIView_setRaiseNavDirEvents((uptr)cppPtr, raiseEvents);
	$endif
}

fn void goofyUIView_setRaiseMouseEvents(CppPtr cppPtr, int raiseEvents)
{
	$if env::WASM:
		goofy::bindings::goofyUIView_setRaiseMouseEvents_WASM(cppPtr, raiseEvents);
	$else
		goofy::bindings::funcPtr_GoofyUIView_setRaiseMouseEvents((uptr)cppPtr, raiseEvents);
	$endif
}

//----------------------------------------------------

// class GoofyUIWidget

fn void goofyUIWidget_getName(CppPtr cppPtr, uint widgetType, InteropString* str)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIWidget_getName is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_getName((uptr)cppPtr, widgetType, str);
	$endif
}

fn void goofyUIWidget_setPosition(CppPtr cppPtr, uint widgetType, InteropVec2* pos)
{
	$if env::WASM:
		goofy::bindings::goofyUIWidget_setPosition_WASM(cppPtr, widgetType, pos.x, pos.y);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_setPosition((uptr)cppPtr, widgetType, pos);
	$endif
}

fn void goofyUIWidget_getPosition(CppPtr cppPtr, uint widgetType, InteropVec2* pos)
{
	$if env::WASM:
		pos.x = goofy::bindings::goofyUIWidget_getPosX_WASM(cppPtr, widgetType);
		pos.y = goofy::bindings::goofyUIWidget_getPosY_WASM(cppPtr, widgetType);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_getPosition((uptr)cppPtr, widgetType, pos);
	$endif
}

fn void goofyUIWidget_setSize(CppPtr cppPtr, uint widgetType, InteropVec2* size)
{
	$if env::WASM:
		goofy::bindings::goofyUIWidget_setSize_WASM(cppPtr, widgetType, size.x, size.y);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_setSize((uptr)cppPtr, widgetType, size);
	$endif
}

fn void goofyUIWidget_getSize(CppPtr cppPtr, uint widgetType, InteropVec2* size)
{
	$if env::WASM:
		size.x = goofy::bindings::goofyUIWidget_getWidth_WASM(cppPtr, widgetType);
		size.y = goofy::bindings::goofyUIWidget_getHeight_WASM(cppPtr, widgetType);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_getSize((uptr)cppPtr, widgetType, size);
	$endif
}

fn void goofyUIWidget_setVisible(CppPtr cppPtr, uint widgetType, int visible)
{
	$if env::WASM:
		goofy::bindings::goofyUIWidget_setVisible_WASM(cppPtr, widgetType, visible != 0);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_setVisible((uptr)cppPtr, widgetType, visible);
	$endif
}

fn int goofyUIWidget_isVisible(CppPtr cppPtr, uint widgetType)
{
	$if env::WASM:
		return goofy::bindings::goofyUIWidget_isVisible_WASM(cppPtr, widgetType);
	$else
		return goofy::bindings::funcPtr_GoofyUIWidget_isVisible((uptr)cppPtr, widgetType);
	$endif
}

fn void goofyUIWidget_setEnabled(CppPtr cppPtr, uint widgetType, int enabled)
{
	$if env::WASM:
		goofy::bindings::goofyUIWidget_setEnabled_WASM(cppPtr, widgetType, enabled != 0);
	$else
		goofy::bindings::funcPtr_GoofyUIWidget_setEnabled((uptr)cppPtr, widgetType, enabled);
	$endif
}

fn int goofyUIWidget_isEnabled(CppPtr cppPtr, uint widgetType)
{
	$if env::WASM:
		return goofy::bindings::goofyUIWidget_isEnabled_WASM(cppPtr, widgetType);
	$else
		return goofy::bindings::funcPtr_GoofyUIWidget_isEnabled((uptr)cppPtr, widgetType);
	$endif
}

//----------------------------------------------------

// class GoofyUILabel

fn void goofyUILabel_setRawText(CppPtr cppPtr, InteropString* text)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUILabel_setRawText is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUILabel_setRawText((uptr)cppPtr, text);
	$endif
}

fn void goofyUILabel_setLocalizedText(CppPtr cppPtr, InteropString* locID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUILabel_setLocalizedText is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUILabel_setLocalizedText((uptr)cppPtr, locID);
	$endif
}

fn void goofyUILabel_setColor(CppPtr cppPtr, InteropColor* color)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUILabel_setColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUILabel_setColor((uptr)cppPtr, color);
	$endif
}

fn void goofyUILabel_getColor(CppPtr cppPtr, InteropColor* color)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUILabel_getColor is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUILabel_getColor((uptr)cppPtr, color);
	$endif
}

//----------------------------------------------------

// class GoofyUIButton

fn void goofyUIButton_setRawText(CppPtr cppPtr, InteropString* text)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIButton_setRawText is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIButton_setRawText((uptr)cppPtr, text);
	$endif
}

fn void goofyUIButton_setLocalizedText(CppPtr cppPtr, InteropString* locID)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIButton_setLocalizedText is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIButton_setLocalizedText((uptr)cppPtr, locID);
	$endif
}

//----------------------------------------------------

// class GoofyUICanvas

fn void goofyUICanvas_setRenderCallbackEnabled(CppPtr cppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUICanvas_setRenderCallbackEnabled is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUICanvas_setRenderCallbackEnabled((uptr)cppPtr, enabled);
	$endif
}

fn void goofyUICanvas_getUserData(CppPtr cppPtr, InteropVec4* data)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUICanvas_getUserData is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUICanvas_getUserData((uptr)cppPtr, data);
	$endif
}

//----------------------------------------------------

// class GoofyUIImageBox

fn void goofyUIImageBox_play(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyUIImageBox_play_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofyUIImageBox_play((uptr)cppPtr);
	$endif
}

fn void goofyUIImageBox_pause(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyUIImageBox_pause_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofyUIImageBox_pause((uptr)cppPtr);
	$endif
}

fn void goofyUIImageBox_stop(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyUIImageBox_stop_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofyUIImageBox_stop((uptr)cppPtr);
	$endif
}

fn void goofyUIImageBox_jumpToEnd(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofyUIImageBox_jumpToEnd_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofyUIImageBox_jumpToEnd((uptr)cppPtr);
	$endif
}

//----------------------------------------------------

// class GoofyUISpinBox

fn void goofyUISpinBox_addItem(CppPtr cppPtr, int value, InteropString* text, int isLocalized)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUISpinBox_addItem is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUISpinBox_addItem((uptr)cppPtr, value, text, isLocalized);
	$endif
}

fn void goofyUISpinBox_clearItems(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUISpinBox_clearItems is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUISpinBox_clearItems((uptr)cppPtr);
	$endif
}

fn void goofyUISpinBox_setSelectedValue(CppPtr cppPtr, int value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUISpinBox_setSelectedValue is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUISpinBox_setSelectedValue((uptr)cppPtr, value);
	$endif
}

fn int goofyUISpinBox_getSelectedValue(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUISpinBox_getSelectedValue is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_GoofyUISpinBox_getSelectedValue((uptr)cppPtr);
	$endif
}

//----------------------------------------------------

// class GoofyUIUserWidget

fn void goofyUIUserWidget_setRenderCallbackEnabled(CppPtr cppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIUserWidget_setRenderCallbackEnabled is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIUserWidget_setRenderCallbackEnabled((uptr)cppPtr, enabled);
	$endif
}

fn void goofyUIUserWidget_setEventCallbackEnabled(CppPtr cppPtr, int enabled)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIUserWidget_setEventCallbackEnabled is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIUserWidget_setEventCallbackEnabled((uptr)cppPtr, enabled);
	$endif
}

fn void goofyUIUserWidget_getUserData(CppPtr cppPtr, InteropVec4* data)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyUIUserWidget_getUserData is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyUIUserWidget_getUserData((uptr)cppPtr, data);
	$endif
}

//----------------------------------------------------

// class GoofySVGImage

fn CppPtr goofySVGImage_newImage()
{
	$if env::WASM:
		return goofy::bindings::goofySVGImage_newImage_WASM();
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofySVGImage_newImage();
	$endif
}

fn void goofySVGImage_deleteImage(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGImage_deleteImage_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGImage_deleteImage((uptr)cppPtr);
	$endif
}

fn float goofySVGImage_getWidth(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGImage_getWidth_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGImage_getWidth((uptr)cppPtr);
	$endif
}

fn float goofySVGImage_getHeight(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGImage_getHeight_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGImage_getHeight((uptr)cppPtr);
	$endif
}

fn void goofySVGImage_loadImage(CppPtr cppPtr, CppPtr rawDataFileCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGImage_loadImage_WASM(cppPtr, rawDataFileCppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGImage_loadImage((uptr)cppPtr, (uptr)rawDataFileCppPtr);
	$endif
}

fn void goofySVGImage_render(CppPtr cppPtr, InteropUIRenderContext* ctxt, InteropVec2* rectMin, InteropVec2* rectMax)
{
	$if env::WASM:
		goofy::bindings::goofySVGImage_render_WASM(cppPtr, ctxt.nvgCppCtxt, ctxt.screenWidth, ctxt.screenHeight, ctxt.pixelRectMinX, ctxt.pixelRectMinY, ctxt.pixelRectMaxX, ctxt.pixelRectMaxY, rectMin.x, rectMin.y, rectMax.x, rectMax.y);
	$else
		goofy::bindings::funcPtr_GoofySVGImage_render((uptr)cppPtr, ctxt, rectMin, rectMax);
	$endif
}

fn void goofySVGImage_renderUnstretched(CppPtr cppPtr, InteropUIRenderContext* ctxt, InteropVec2* position, float width, uint pivot)
{
	$if env::WASM:
		goofy::bindings::goofySVGImage_renderUnstretched_WASM(cppPtr, ctxt.nvgCppCtxt, ctxt.screenWidth, ctxt.screenHeight, ctxt.pixelRectMinX, ctxt.pixelRectMinY, ctxt.pixelRectMaxX, ctxt.pixelRectMaxY, position.x, position.y, width, pivot);
	$else
		goofy::bindings::funcPtr_GoofySVGImage_renderUnstretched((uptr)cppPtr, ctxt, position, width, pivot);
	$endif
}

fn void goofySVGImage_renderInPixelRect(CppPtr cppPtr, InteropUIRenderContext* ctxt, InteropVec2* rectMin, InteropVec2* rectMax)
{
	$if env::WASM:
		goofy::bindings::goofySVGImage_renderInPixelRect_WASM(cppPtr, ctxt.nvgCppCtxt, ctxt.screenWidth, ctxt.screenHeight, ctxt.pixelRectMinX, ctxt.pixelRectMinY, ctxt.pixelRectMaxX, ctxt.pixelRectMaxY, rectMin.x, rectMin.y, rectMax.x, rectMax.y);
	$else
		goofy::bindings::funcPtr_GoofySVGImage_renderInPixelRect((uptr)cppPtr, ctxt, rectMin, rectMax);
	$endif
}

//----------------------------------------------------

// class GoofySVGAnimationPlayer

fn CppPtr goofySVGAnimationPlayer_newPlayer()
{
	$if env::WASM:
		return goofy::bindings::goofySVGAnimationPlayer_newPlayer_WASM();
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofySVGAnimationPlayer_newPlayer();
	$endif
}

fn void goofySVGAnimationPlayer_deletePlayer(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_deletePlayer_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_deletePlayer((uptr)cppPtr);
	$endif
}

fn float goofySVGAnimationPlayer_getWidth(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGAnimationPlayer_getWidth_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGAnimationPlayer_getWidth((uptr)cppPtr);
	$endif
}

fn float goofySVGAnimationPlayer_getHeight(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGAnimationPlayer_getHeight_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGAnimationPlayer_getHeight((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_setDeltaTimeLimitEnabled(CppPtr cppPtr, int enabled)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_setDeltaTimeLimitEnabled_WASM(cppPtr, enabled != 0);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_setDeltaTimeLimitEnabled((uptr)cppPtr, enabled);
	$endif
}

fn void goofySVGAnimationPlayer_loadAnimation(CppPtr cppPtr, CppPtr rawDataFileCppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_loadAnimation_WASM(cppPtr, rawDataFileCppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_loadAnimation((uptr)cppPtr, (uptr)rawDataFileCppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_render(CppPtr cppPtr, InteropUIRenderContext* ctxt, InteropVec2* rectMin, InteropVec2* rectMax)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_render_WASM(cppPtr, ctxt.nvgCppCtxt, ctxt.screenWidth, ctxt.screenHeight, ctxt.pixelRectMinX, ctxt.pixelRectMinY, ctxt.pixelRectMaxX, ctxt.pixelRectMaxY, rectMin.x, rectMin.y, rectMax.x, rectMax.y);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_render((uptr)cppPtr, ctxt, rectMin, rectMax);
	$endif
}

fn void goofySVGAnimationPlayer_renderUnstretched(CppPtr cppPtr, InteropUIRenderContext* ctxt, InteropVec2* position, float width, uint pivot)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_renderUnstretched_WASM(cppPtr, ctxt.nvgCppCtxt, ctxt.screenWidth, ctxt.screenHeight, ctxt.pixelRectMinX, ctxt.pixelRectMinY, ctxt.pixelRectMaxX, ctxt.pixelRectMaxY, position.x, position.y, width, pivot);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_renderUnstretched((uptr)cppPtr, ctxt, position, width, pivot);
	$endif
}

fn void goofySVGAnimationPlayer_play(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_play_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_play((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_pause(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_pause_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_pause((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_stop(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_stop_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_stop((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_jumpToEnd(CppPtr cppPtr)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_jumpToEnd_WASM(cppPtr);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_jumpToEnd((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_setLooping(CppPtr cppPtr, int looping)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_setLooping_WASM(cppPtr, looping != 0);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_setLooping((uptr)cppPtr, looping);
	$endif
}

fn void goofySVGAnimationPlayer_update(CppPtr cppPtr, float deltaTime)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_update_WASM(cppPtr, deltaTime);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_update((uptr)cppPtr, deltaTime);
	$endif
}

fn uint goofySVGAnimationPlayer_getState(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGAnimationPlayer_getState_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGAnimationPlayer_getState((uptr)cppPtr);
	$endif
}

fn float goofySVGAnimationPlayer_getCurrentTime(CppPtr cppPtr)
{
	$if env::WASM:
		return goofy::bindings::goofySVGAnimationPlayer_getCurrentTime_WASM(cppPtr);
	$else
		return goofy::bindings::funcPtr_GoofySVGAnimationPlayer_getCurrentTime((uptr)cppPtr);
	$endif
}

fn void goofySVGAnimationPlayer_setCurrentTime(CppPtr cppPtr, float time)
{
	$if env::WASM:
		goofy::bindings::goofySVGAnimationPlayer_setCurrentTime_WASM(cppPtr, time);
	$else
		goofy::bindings::funcPtr_GoofySVGAnimationPlayer_setCurrentTime((uptr)cppPtr, time);
	$endif
}

//----------------------------------------------------

// class GoofyVideoImage

fn CppPtr goofyVideoImage_newVideoImage()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_newVideoImage is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)goofy::bindings::funcPtr_GoofyVideoImage_newVideoImage();
	$endif
}

fn void goofyVideoImage_deleteVideoImage(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_deleteVideoImage is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_deleteVideoImage((uptr)cppPtr);
	$endif
}

fn int goofyVideoImage_open(CppPtr cppPtr, CppPtr ctx, InteropString* relativePath)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_open is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_GoofyVideoImage_open((uptr)cppPtr, (uptr)ctx, relativePath);
	$endif
}

fn void goofyVideoImage_close(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_close is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_close((uptr)cppPtr);
	$endif
}

fn void goofyVideoImage_play(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_play is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_play((uptr)cppPtr);
	$endif
}

fn void goofyVideoImage_pause(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_pause is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_pause((uptr)cppPtr);
	$endif
}

fn void goofyVideoImage_stop(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_stop is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_stop((uptr)cppPtr);
	$endif
}

fn void goofyVideoImage_setLooping(CppPtr cppPtr, int looping)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_setLooping is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_setLooping((uptr)cppPtr, looping);
	$endif
}

fn void goofyVideoImage_update(CppPtr cppPtr, float deltaTime)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_update is not implemented for wasm.");
	$else
		goofy::bindings::funcPtr_GoofyVideoImage_update((uptr)cppPtr, deltaTime);
	$endif
}

fn int goofyVideoImage_getImage(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_getImage is not implemented for wasm.");
		return 0;
	$else
		return goofy::bindings::funcPtr_GoofyVideoImage_getImage((uptr)cppPtr);
	$endif
}

fn float goofyVideoImage_getWidth(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_getWidth is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_GoofyVideoImage_getWidth((uptr)cppPtr);
	$endif
}

fn float goofyVideoImage_getHeight(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("goofyVideoImage_getHeight is not implemented for wasm.");
		return 0.0f;
	$else
		return goofy::bindings::funcPtr_GoofyVideoImage_getHeight((uptr)cppPtr);
	$endif
}
