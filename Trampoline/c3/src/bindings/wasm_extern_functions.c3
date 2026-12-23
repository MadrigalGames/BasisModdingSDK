// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module trampoline::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

// ===============================

// class MainLib

extern fn ulong mainLib_callU64_WASM(ulong callID, ulong param) @wasm("env", "MainLib_callU64_WASM");

// ===============================

// class ByProdUtils

extern fn void byProdUtils_loadAdditiveProject_WASM(char* data, uint dataLength) @wasm("env", "ByProdUtils_loadAdditiveProject_WASM");
extern fn float byProdUtils_getBulkAudioClipDuration_WASM(uint pathHash) @wasm("env", "ByProdUtils_getBulkAudioClipDuration_WASM");

// ===============================
