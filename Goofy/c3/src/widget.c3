// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::widget;
import basis;
import goofy;
import goofy::bindings;

// The typed widget pointers (UIButtonPtr etc.) keep their widget type in the @Widget tag and
// have an inline UIWidgetPtr, so they convert to it and have its methods.
attrmacro @Widget(widgetType) = @tag("widget_type", widgetType);

struct UIWidgetPtr
{
	CppPtr cppPtr;
	UIWidgetType widgetType;
}

// Creates a typed widget pointer, eg. widget::fromCppPtr{UIButtonPtr}(cppPtr).
fn Widget fromCppPtr(CppPtr cppPtr) <Widget>
{
	return { .base = { .cppPtr = cppPtr, .widgetType = Widget::get_tag("widget_type") }, .cppPtr = cppPtr };
}

//----------------------------------------------------

fn bool UIWidgetPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn String UIWidgetPtr.getName(&self)
{
	InteropString str;
	api::goofyUIWidget_getName(self.cppPtr, (uint)self.widgetType, &str);
	return basis::fromInteropString(&str);
}

fn void UIWidgetPtr.setPosition(&self, Vec2 pos)
{
	api::goofyUIWidget_setPosition(self.cppPtr, (uint)self.widgetType, &pos);
}

fn Vec2 UIWidgetPtr.getPosition(&self)
{
	Vec2 pos;
	api::goofyUIWidget_getPosition(self.cppPtr, (uint)self.widgetType, &pos);
	return pos;
}

fn void UIWidgetPtr.setSize(&self, Vec2 size)
{
	api::goofyUIWidget_setSize(self.cppPtr, (uint)self.widgetType, &size);
}

fn Vec2 UIWidgetPtr.getSize(&self)
{
	Vec2 size;
	api::goofyUIWidget_getSize(self.cppPtr, (uint)self.widgetType, &size);
	return size;
}

fn void UIWidgetPtr.setVisible(&self, bool visible)
{
	api::goofyUIWidget_setVisible(self.cppPtr, (uint)self.widgetType, visible ? 1 : 0);
}

fn bool UIWidgetPtr.isVisible(&self)
{
	return api::goofyUIWidget_isVisible(self.cppPtr, (uint)self.widgetType) == 1;
}

fn void UIWidgetPtr.setEnabled(&self, bool enabled)
{
	api::goofyUIWidget_setEnabled(self.cppPtr, (uint)self.widgetType, enabled ? 1 : 0);
}

fn bool UIWidgetPtr.isEnabled(&self)
{
	return api::goofyUIWidget_isEnabled(self.cppPtr, (uint)self.widgetType) == 1;
}
