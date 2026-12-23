// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module trampoline::host_allocator;

import basis;

// The heap allocator of the C3 host library in Trampoline.exe, bound at startup if the host
// has one. It lives in the Trampoline so it stays alives across hot-reload operations and
// the interfaces stay usable.
Allocator heapAllocator @feat(!WASM);
bool heapAllocatorBound @feat(!WASM);

fn void bindHostAllocator(Allocator allocator) @export("bindHostAllocator") @feat(!WASM)
{
	heapAllocator = allocator;
	heapAllocatorBound = true;

	any a = (any)allocator;
	//basis::printf("Game library received allocator: ptr 0x%x, typeid 0x%x\n", (uptr)a.ptr, (uptr)a.type);
}
