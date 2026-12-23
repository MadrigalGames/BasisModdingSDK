// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::profiling;
import basis;
import basis::bindings;

// TODO: Move this somewhere it can be controlled per build type, eg. remove from final builds.
const bool PROFILING_ENABLED @local = false;

fn void beginSample(ZString name)
{
	$if PROFILING_ENABLED:
		api::core_beginProfilingSample(name);
	$endif
}

fn void endSample()
{
	$if PROFILING_ENABLED:
		api::core_endProfilingSample();
	$endif
}

// Counters are matched by name pointer, so pass string literals.
fn void setCounter(ZString name, float value)
{
	$if PROFILING_ENABLED:
		api::core_setProfilingCounter(name, value);
	$endif
}

fn void addToCounter(ZString name, float value)
{
	$if PROFILING_ENABLED:
		api::core_addProfilingCounter(name, value);
	$endif
}
