// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::skin;
import basis;
import goofy::bindings;

fn void registerSkin(String skinName)
{
	InteropString interopName = basis::toInteropString(skinName);
	api::goofySkins_registerSkin(&interopName);
}

fn void setButtonRenderCallback(String skinName, InteropButtonRenderCallback cb)
{
	InteropString interopName = basis::toInteropString(skinName);
	api::goofySkins_setButtonRenderCallback(&interopName, cb);
}

fn void setSpinBoxRenderCallback(String skinName, InteropSpinBoxRenderCallback cb)
{
	InteropString interopName = basis::toInteropString(skinName);
	api::goofySkins_setSpinBoxRenderCallback(&interopName, cb);
}
