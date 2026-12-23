// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module trampoline::bindings::api;
import basis;
import trampoline::bindings @public;

// Public wrappers over the generated function pointers, which are @private.

//----------------------------------------------------

// class Localization

fn bool localization_isValidLocalizationKey(InteropString* keyName)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_isValidLocalizationKey is not implemented for wasm.");
		return false;
	$else
		return trampoline::bindings::funcPtr_Localization_isValidLocalizationKey(keyName) != 0;
	$endif
}

fn void localization_getLocalizedStringByName(InteropString* keyName, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getLocalizedStringByName is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_getLocalizedStringByName(keyName, value);
	$endif
}

fn void localization_getLocalizedStringByNameWithParams1(InteropString* keyName, InteropString* param0, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getLocalizedStringByNameWithParams1 is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_getLocalizedStringByNameWithParams1(keyName, param0, value);
	$endif
}

fn void localization_getLocalizedStringByNameWithParams2(InteropString* keyName, InteropString* param0, InteropString* param1, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getLocalizedStringByNameWithParams2 is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_getLocalizedStringByNameWithParams2(keyName, param0, param1, value);
	$endif
}

fn void localization_getLocalizedStringByNameWithParams3(InteropString* keyName, InteropString* param0, InteropString* param1, InteropString* param2, InteropString* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getLocalizedStringByNameWithParams3 is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_getLocalizedStringByNameWithParams3(keyName, param0, param1, param2, value);
	$endif
}

fn void localization_getLocalizedVec2ByName(InteropString* keyName, InteropVec2* value)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getLocalizedVec2ByName is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_getLocalizedVec2ByName(keyName, value);
	$endif
}

fn void localization_setUILanguage(int id)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_setUILanguage is not implemented for wasm.");
	$else
		trampoline::bindings::funcPtr_Localization_setUILanguage(id);
	$endif
}

fn int localization_getUILanguage()
{
	$if env::WASM:
		basis::fatalErrorWithMessage("localization_getUILanguage is not implemented for wasm.");
		return 0;
	$else
		return trampoline::bindings::funcPtr_Localization_getUILanguage();
	$endif
}

// ===============================

// class MainLib

fn ulong mainLib_callU64(ulong callID, ulong param)
{
	$if env::WASM:
		return trampoline::bindings::mainLib_callU64_WASM(callID, param);
	$else
		return trampoline::bindings::funcPtr_MainLib_MainLib_callU64(callID, param);
	$endif
}

// ===============================

// class ByProdUtils

fn void byProdUtils_loadAdditiveProject(char* data, uint dataLength)
{
	$if env::WASM:
		trampoline::bindings::byProdUtils_loadAdditiveProject_WASM(data, dataLength);
	$else
		trampoline::bindings::funcPtr_ByProdUtils_loadAdditiveProject(data, dataLength);
	$endif
}

fn float byProdUtils_getBulkAudioClipDuration(uint pathHash)
{
	$if env::WASM:
		return trampoline::bindings::byProdUtils_getBulkAudioClipDuration_WASM(pathHash);
	$else
		return trampoline::bindings::funcPtr_ByProdUtils_getBulkAudioClipDuration(pathHash);
	$endif
}

// ===============================
