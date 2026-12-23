// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::imagebox;
import basis;
import goofy;
import goofy::bindings;
import goofy::widget;

struct UIImageBoxPtr @Widget(UIWidgetType.IMAGE_BOX)
{
	inline UIWidgetPtr base;
	CppPtr cppPtr;
}

fn bool UIImageBoxPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void UIImageBoxPtr.play(&self)
{
	api::goofyUIImageBox_play(self.cppPtr);
}

fn void UIImageBoxPtr.pause(&self)
{
	api::goofyUIImageBox_pause(self.cppPtr);
}

fn void UIImageBoxPtr.stop(&self)
{
	api::goofyUIImageBox_stop(self.cppPtr);
}

fn void UIImageBoxPtr.jumpToEnd(&self)
{
	api::goofyUIImageBox_jumpToEnd(self.cppPtr);
}
