// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::screen_fade;
import basis;
import basis::bindings;
import basis::delegate;

alias ScreenFadeCallback = VoidDelegate0;

struct GlobalData
{
	ScreenFadeCallback callback;
}

fn bool isActive()
{
	return api::screenFade_isActive() == 1;
}

fn void fade(Color from, Color to, float duration)
{
	api::screenFade_fade(&from, &to, duration);
}

fn void fadeWithCallback(Color from, Color to, float duration, ScreenFadeCallback callback)
{
	basis::g.screen_fade.callback = callback;
	api::screenFade_fadeWithCallback(&from, &to, duration, &callbackWrapper);
}

fn void setColor(Color color)
{
	api::screenFade_setColor(&color);
}

fn void clear()
{
	api::screenFade_clear();
}

fn void callbackWrapper() @local
{
	basis::g.screen_fade.callback.call();
}
