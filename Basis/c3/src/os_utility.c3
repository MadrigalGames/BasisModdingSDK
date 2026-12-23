// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::os_utility;
import basis;
import basis::bindings;

fn bool writeStringToClipboard(String str)
{
	InteropString interopStr = basis::toInteropString(str);
	return api::osUtility_writeStringToClipboard(&interopStr) == 1;
}

// In wasm the string lives in temp memory, so copy it if it needs to stay around.
fn String? readStringFromClipboard()
{
	InteropString interopStr;
	if (api::osUtility_readStringFromClipboard(&interopStr) == 0)
	{
		return NOT_FOUND~;
	}

	return basis::fromInteropString(&interopStr);
}
