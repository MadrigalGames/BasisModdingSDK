// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis;
import basis::bindings;
import basis::global_data;

const uint API_VERSION_NUMBER = 5;

alias IntPtr = uptr;
alias IntPtr64 = ulong;
alias CppPtr = ulong;
alias WasmFuncPtr = uint;

LibraryGlobalData* g;

fn void printf(String fmt, args...) @format(0)
{
	@pool()
	{
		String str = string::tformat(fmt, ...args);
		InteropString is = { str, str.len };
		api::core_printOnHost(&is);
	}; // Temp allocator reset
}
