// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::hot_reload;
import basis;
import goofy;
import goofy::global_data;

// For now, we put the global data on the heap, so the only thing we need to
// store/restore is the pointer value.

fn void storeState(BinaryWriteStream* stream)
{
	stream.putInt(IntPtr, (IntPtr)goofy::g);
}

fn void restoreState(BinaryReadStream* stream, Allocator allocator)
{
	goofy::g = (goofy::global_data::LibraryGlobalData*)stream.getInt(IntPtr);
	goofy::g.allocator = allocator;
}
