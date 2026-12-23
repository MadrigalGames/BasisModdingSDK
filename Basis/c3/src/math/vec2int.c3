// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::vec2int;

typedef Vec2Int = inline int[<2>];

const Vec2Int ZERO = { 0, 0 };
const Vec2Int ONE = { 1, 1 };
const Vec2Int UNIT_X = { 1, 0 };
const Vec2Int UNIT_Y = { 0, 1 };

fn Vec2Int fromSlice(int[] slice)
{
	return { slice[0], slice[1] };
}
