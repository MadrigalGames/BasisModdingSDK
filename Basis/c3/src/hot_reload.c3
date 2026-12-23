// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::hot_reload;
import basis;
import basis::global_data;

// For now, we put the global data on the heap, so the only thing we need to
// store/restore is the pointer value.

fn void storeState(BinaryWriteStream* stream)
{
	stream.putInt(IntPtr, (IntPtr)basis::g);
}

fn void restoreState(BinaryReadStream* stream, Allocator allocator)
{
	basis::g = (LibraryGlobalData*)stream.getInt(IntPtr);
	basis::g.allocator = allocator;
}
