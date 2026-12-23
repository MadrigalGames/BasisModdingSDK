// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::manager;
import basis;
import basis::binary_stream;
import basis::typeinfo;
import goofy;
import goofy::bindings;
import goofy::nvg;
import goofy::view;

fn void setAspectRatio(float aspectRatio)
{
	api::goofyManager_setAspectRatio(aspectRatio);
}

fn void setFitMode(UIFitMode mode)
{
	api::goofyManager_setFitMode((uint)mode);
}

fn UIViewPtr createView(String name)
{
	InteropString interopName = basis::toInteropString(name);
	UIViewPtr view = { .cppPtr = api::goofyManager_createView(&interopName) };
	return view;
}

fn UIViewPtr createViewWithScript(String name, String script)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopScript = basis::toInteropString(script);
	UIViewPtr view = { .cppPtr = api::goofyManager_createViewWithScript(&interopName, &interopScript) };
	return view;
}

fn void destroyView(UIViewPtr view)
{
	api::goofyManager_destroyView(view.cppPtr);
}

fn void pushViewOntoStack(UIViewPtr view)
{
	api::goofyManager_pushViewOntoStack(view.cppPtr);
}

fn void pushModalViewOntoStack(UIViewPtr view)
{
	api::goofyManager_pushModalViewOntoStack(view.cppPtr);
}

fn void removeViewFromStack(UIViewPtr view)
{
	api::goofyManager_removeViewFromStack(view.cppPtr);
}

fn void clearViewStack()
{
	api::goofyManager_clearViewStack();
}

fn FontHandle createFont(String name, String ttfFile)
{
	InteropString interopName = basis::toInteropString(name);
	InteropString interopTtfFile = basis::toInteropString(ttfFile);
	return api::goofyManager_createFont(&interopName, &interopTtfFile);
}

fn void registerAction(String actionName)
{
	InteropString interopName = basis::toInteropString(actionName);
	api::goofyManager_registerAction(&interopName);
}

fn void fireAction(String actionName)
{
	InteropString interopName = basis::toInteropString(actionName);
	api::goofyManager_fireAction(&interopName);
}

fn void setActionCallback(String actionName, FP_void callback)
{
	InteropString interopName = basis::toInteropString(actionName);
	api::goofyManager_setActionCallback(&interopName, callback);
}

fn void clearActionCallback(String actionName)
{
	InteropString interopName = basis::toInteropString(actionName);
	api::goofyManager_clearActionCallback(&interopName);
}

//----------------------------------------------------

// Properties of the types numbers, bool, Vec2, Vec3, Vec4 and Color, eg. registerProperty{float}("speed", 1.0f).

fn void registerProperty(String propertyName, Type initialValue) <Type>
{
	InteropString interopName = basis::toInteropString(propertyName);

	char[32] initialValueBuffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(initialValueBuffer[..], true);
	writePropertyValue{Type}(&stream, initialValue);

	api::goofyManager_registerProperty(&interopName, (int)typeinfo::getTypeID(Type), &initialValueBuffer[0], (uint)stream.cursorPosition);
}

fn TypeID getPropertyType(String propertyName)
{
	InteropString interopName = basis::toInteropString(propertyName);
	return (TypeID)api::goofyManager_getPropertyType(&interopName);
}

fn void setPropertyValue(String propertyName, Type value) <Type>
{
	InteropString interopName = basis::toInteropString(propertyName);

	char[32] valueBuffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(valueBuffer[..], true);
	writePropertyValue{Type}(&stream, value);

	api::goofyManager_setPropertyValue(&interopName, (int)typeinfo::getTypeID(Type), &valueBuffer[0], (uint)valueBuffer.len);
}

fn Type getPropertyValue(String propertyName) <Type>
{
	InteropString interopName = basis::toInteropString(propertyName);

	char[32] valueBuffer;
	api::goofyManager_getPropertyValue(&interopName, (int)typeinfo::getTypeID(Type), &valueBuffer[0], (uint)valueBuffer.len);

	BinaryReadStream stream = binary_stream::initReadStream(valueBuffer[..], true);

	$switch:
		$case Type::kind == FLOAT:
			return stream.getFloat();
		$case Type::kind == SIGNED_INT ||| Type::kind == UNSIGNED_INT:
			return stream.getInt(Type);
		$case Type::kind == BOOL:
			return stream.getBool();
		$case Type::typeid == Vec2::typeid ||| Type::typeid == Vec3::typeid |||
			Type::typeid == Vec4::typeid ||| Type::typeid == Color::typeid:
			return stream.get(Type);
		$default:
			$error "Invalid Goofy property value type.";
	$endswitch
}

fn void writePropertyValue(BinaryWriteStream* stream, Type value) <Type> @local
{
	$switch:
		$case Type::kind == FLOAT:
			stream.putFloat(value);
		$case Type::kind == SIGNED_INT ||| Type::kind == UNSIGNED_INT:
			stream.putInt(Type, value);
		$case Type::kind == BOOL:
			stream.putBool(value);
		$case Type::typeid == Vec2::typeid ||| Type::typeid == Vec3::typeid |||
			Type::typeid == Vec4::typeid ||| Type::typeid == Color::typeid:
			stream.put(Type, value);
		$default:
			$error "Invalid Goofy property value type.";
	$endswitch
}

fn void registerStringProperty(String propertyName, String initialValue)
{
	InteropString interopName = basis::toInteropString(propertyName);
	InteropString interopInitialValue = basis::toInteropString(initialValue);
	api::goofyManager_registerStringProperty(&interopName, &interopInitialValue);
}

fn void setStringProperty(String propertyName, String value)
{
	InteropString interopName = basis::toInteropString(propertyName);
	InteropString interopValue = basis::toInteropString(value);
	api::goofyManager_setStringPropertyValue(&interopName, &interopValue);
}

//----------------------------------------------------

fn void setEventHandlingEnabled(bool enabled)
{
	api::goofyManager_setZigEventHandlingEnabled(enabled ? 1 : 0);
}

fn void setPeripheryColor(Color color, bool inFront)
{
	api::goofyManager_setPeripheryColor(&color, inFront ? 1 : 0);
}

fn void clearPeripheryColor()
{
	api::goofyManager_clearPeripheryColor();
}

fn NVGContextPtr getNVGcontext()
{
	NVGContextPtr ctxt = { .cppPtr = api::goofyManager_getNVGcontext() };
	return ctxt;
}

fn Vec2 getUIPosFromPixelPos(Vec2 pixelPos)
{
	Vec2 uiPos;
	api::goofyManager_getUIPosFromPixelPos(&pixelPos, &uiPos);
	return uiPos;
}

//----------------------------------------------------
// Event handling:

alias GoofyEventCallback = VoidDelegate4{UIEvent, UIViewPtr, CppPtr, UIEventArgs};

struct GlobalData
{
	GoofyEventCallback eventCallback;
}

fn void setEventCallback(GoofyEventCallback cb)
{
	GlobalData* g = &goofy::g.manager;

	basis::@assertd(!g.eventCallback.isBound(), "The Goofy event callback is already set. Trying to set a second time.");
	setEventHandlingEnabled(true);
	g.eventCallback = cb;
}

fn void clearEventCallback()
{
	goofy::g.manager.eventCallback = {};
}

fn void _raiseGoofyEvent(uint eventType, CppPtr viewCppPtr, CppPtr widgetCppPtr, float float0, float float1, int int0, int int1)
{
	GlobalData* g = &goofy::g.manager;

	if (g.eventCallback.isBound())
	{
		UIViewPtr view = { .cppPtr = viewCppPtr };
		UIEventArgs args = { .float0 = float0, .float1 = float1, .int0 = int0, .int1 = int1 };
		g.eventCallback.call((UIEvent)eventType, view, widgetCppPtr, args);
	}
}
