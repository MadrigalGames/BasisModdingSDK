// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::memory;
import basis;
import basis::bindings;
import std::core::mem::allocators;

// Allocates from the engine heap. The engine has no realloc, so the size of each
// allocation is kept in a header in front of it.
typedef HeapAllocator (Allocator) = uptr;

fn void*? HeapAllocator.acquire(&self, sz size, AllocInitType init_type, sz alignment) @dynamic
{
	void* data = allocators::@aligned_alloc(engineAlloc, size, minAlignment(alignment))!;
	if (init_type == ZERO) mem::clear(data, size);
	return data;
}

fn void*? HeapAllocator.resize(&self, void* ptr, sz new_size, sz alignment) @dynamic
{
	return allocators::@aligned_realloc(engineAlloc, engineFree, ptr, new_size, minAlignment(alignment));
}

fn void HeapAllocator.release(&self, void* ptr, bool aligned) @dynamic
{
	allocators::@aligned_free(engineFree, ptr)!!;
}

fn sz minAlignment(sz alignment) @local
{
	return alignment > mem::DEFAULT_MEM_ALIGNMENT ? alignment : mem::DEFAULT_MEM_ALIGNMENT;
}

fn void* engineAlloc(sz size) @local
{
	return basis::bindings::api::core_heapAlloc((ulong)size, (ulong)mem::DEFAULT_MEM_ALIGNMENT);
}

fn void engineFree(void* ptr) @local
{
	basis::bindings::api::core_heapFree((char*)ptr);
}
