// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::vec3int;

typedef Vec3Int = inline int[<3>];

const Vec3Int ZERO = { 0, 0, 0 };
const Vec3Int ONE = { 1, 1, 1 };
const Vec3Int UNIT_X = { 1, 0, 0 };
const Vec3Int UNIT_Y = { 0, 1, 0 };
const Vec3Int UNIT_Z = { 0, 0, 1 };

fn Vec3Int fromSlice(int[] slice)
{
	return { slice[0], slice[1], slice[2] };
}
