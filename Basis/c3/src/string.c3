// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis;
import basis::bindings;
import std::hash::murmur3;

alias StringHash = uint;

fn InteropString toInteropString(String str)
{
	return { str, str.len };
}

fn String fromInteropString(InteropString* interop)
{
	return (String)interop.ptr[:interop.len];
}

// This needs to match the seed used on the C++/C# side.
const uint HASH_SEED = 0;

fn StringHash makeStringHash(String str)
{
	return murmur3::hash32(str, HASH_SEED);
}

fn void copyToInteropBuffer(InteropBuffer* buf, String str)
{
	basis::@assertd(str.len < (sz)buf.capacity, "Error copying string to interop buffer. Buffer to small.");
	buf.ptr[:str.len] = str[..];
	buf.len = (uint)str.len;
}
