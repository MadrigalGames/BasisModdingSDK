// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics;

// Note! Keep in sync with the C++ side.
constset Easing : uint
{
	NONE = 0,
	LINEAR = 1,
	SMOOTH_STEP = 2,
	EASE_OUT_QUART = 3,
}
