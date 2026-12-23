// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::label;
import basis;
import goofy;
import goofy::bindings;
import goofy::widget;

struct UILabelPtr @Widget(UIWidgetType.LABEL)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UILabelPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UILabelPtr.setRawText(&self, String text)
{
	InteropString t = basis::toInteropString(text);
	api::goofyUILabel_setRawText(self.cppPtr, &t);
}

fn void UILabelPtr.setLocalizedText(&self, String locID)
{
	InteropString t = basis::toInteropString(locID);
	api::goofyUILabel_setLocalizedText(self.cppPtr, &t);
}

fn void UILabelPtr.setColor(&self, Color color)
{
	api::goofyUILabel_setColor(self.cppPtr, &color);
}

fn Color UILabelPtr.getColor(&self)
{
	Color c;
	api::goofyUILabel_getColor(self.cppPtr, &c);
	return c;
}

fn void UILabelPtr.setColorAlpha(&self, char alpha)
{
	Color c = self.getColor();
	c.a = alpha;
	self.setColor(c);
}
