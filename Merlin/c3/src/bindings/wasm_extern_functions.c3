// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

// ===============================

// class MerlinManager

extern fn CppPtr merlinManager_loadEffect_WASM(char* resourcePathPtr, uint resourcePathLength) @wasm("env", "MerlinManager_loadEffect_WASM");

// ===============================

// class EffectDescription

extern fn char effectDescription_getParameterIndex_WASM(CppPtr cppPtr, char* parameterNamePtr, uint parameterNameLength) @wasm("env", "EffectDescription_getParameterIndex_WASM");
