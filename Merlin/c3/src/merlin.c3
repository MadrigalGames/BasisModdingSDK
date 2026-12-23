// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin;
import basis;
import merlin::bindings;

alias ParameterIndex = char;

const ParameterIndex INVALID_PARAMETER_INDEX_ID = 0xFF;

//----------------------------------------------------

constset EffectInstanceState : uint
{
	INVALID = 0,
	STOPPED = 1,
	PLAYING = 2,
	PAUSED = 3,
	FINISHED = 4,
}

//----------------------------------------------------

fn EffectDescriptionPtr loadEffect(String resourcePath)
{
	InteropString interopPath = basis::toInteropString(resourcePath);
	EffectDescriptionPtr desc = { .cppPtr = merlin::bindings::api::merlinManager_loadEffect(&interopPath) };
	return desc;
}
