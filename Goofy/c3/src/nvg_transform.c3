// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::nvg_transform;
import std::math;

// Versions of NanoVG transform functions. Functions are
// ported as needed. See nanovg.c for the implementations.

fn void transformIdentity(float[] t)
{
	t[0] = 1.0f;
	t[1] = 0.0f;
	t[2] = 0.0f;
	t[3] = 1.0f;
	t[4] = 0.0f;
	t[5] = 0.0f;
}

fn void transformTranslate(float[] t, float tx, float ty)
{
	t[0] = 1.0f;
	t[1] = 0.0f;
	t[2] = 0.0f;
	t[3] = 1.0f;
	t[4] = tx;
	t[5] = ty;
}

fn void transformScale(float[] t, float sx, float sy)
{
	t[0] = sx;
	t[1] = 0.0f;
	t[2] = 0.0f;
	t[3] = sy;
	t[4] = 0.0f;
	t[5] = 0.0f;
}

fn void transformRotate(float[] t, float a)
{
	float cs = math::cos(a);
	float sn = math::sin(a);
	t[0] = cs;
	t[1] = sn;
	t[2] = -sn;
	t[3] = cs;
	t[4] = 0.0f;
	t[5] = 0.0f;
}
