// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::button;
import basis;
import goofy;
import goofy::bindings;
import goofy::widget;

struct UIButtonPtr @Widget(UIWidgetType.BUTTON)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UIButtonPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UIButtonPtr.setRawText(&self, String text)
{
	InteropString t = basis::toInteropString(text);
	api::goofyUIButton_setRawText(self.cppPtr, &t);
}

fn void UIButtonPtr.setLocalizedText(&self, String locID)
{
	InteropString t = basis::toInteropString(locID);
	api::goofyUIButton_setLocalizedText(self.cppPtr, &t);
}
