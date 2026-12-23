// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::spin_box;
import basis;
import goofy;
import goofy::bindings;
import goofy::widget;

struct UISpinBoxPtr @Widget(UIWidgetType.SPIN_BOX)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UISpinBoxPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UISpinBoxPtr.addItem(&self, int value, String text, bool isLocalized)
{
	InteropString interopText = basis::toInteropString(text);
	api::goofyUISpinBox_addItem(self.cppPtr, value, &interopText, isLocalized ? 1 : 0);
}

fn void UISpinBoxPtr.clearItems(&self)
{
	api::goofyUISpinBox_clearItems(self.cppPtr);
}

fn void UISpinBoxPtr.setSelectedValue(&self, int value)
{
	api::goofyUISpinBox_setSelectedValue(self.cppPtr, value);
}

fn int UISpinBoxPtr.getSelectedValue(&self)
{
	return api::goofyUISpinBox_getSelectedValue(self.cppPtr);
}
