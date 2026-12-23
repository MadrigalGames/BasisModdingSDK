// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::utils::conversions;

// Speed conversions. The macros take compile-time values, so constants can use them.

fn float mpsToKmh(float val)
{
	return val * 3.6f;
}

fn float kmhToMps(float val)
{
	return val / 3.6f;
}

macro float @mpsToKmh($val) => $val * 3.6f;

macro float @kmhToMps($val) => $val / 3.6f;
