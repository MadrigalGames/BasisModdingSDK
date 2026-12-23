// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::serializable_blob;
import basis;
import basis::binary_stream;

struct SerializableBlob
{
	Allocator allocator;
	char[] buffer;
	bool internalCopy;
}

//----------------------------------------------------

fn void SerializableBlob.initWithBuffer(&self, Allocator allocator, char[] buffer, bool createInternalCopy)
{
	self.allocator = allocator;
	self.internalCopy = createInternalCopy;
	self.buffer = createInternalCopy ? copyBuffer(allocator, buffer) : buffer;
}

fn void SerializableBlob.init(&self, Allocator allocator)
{
	self.allocator = allocator;
	self.buffer = {};
	self.internalCopy = true;
}

fn void SerializableBlob.initCopy(&self, SerializableBlob* other)
{
	self.allocator = other.allocator;
	self.internalCopy = other.internalCopy;
	self.buffer = other.internalCopy ? copyBuffer(other.allocator, other.buffer) : other.buffer;
}

fn void SerializableBlob.deinit(&self)
{
	if (self.internalCopy && self.buffer.len > 0)
	{
		alloc::free(self.allocator, self.buffer.ptr);
		self.buffer = {};
	}
}

//----------------------------------------------------

fn void SerializableBlob.deserialize(&self, BinaryReadStream* stream)
{
	sz oldBufferSize = self.buffer.len;

	if (self.internalCopy && self.buffer.len > 0)
	{
		alloc::free(self.allocator, self.buffer.ptr);
		self.buffer = {};
	}

	sz newBufferSize = (sz)stream.getInt(int);

	if (newBufferSize > 0)
	{
		if (self.internalCopy)
		{
			self.buffer = alloc::alloc_array(self.allocator, char, newBufferSize);
		}
		else
		{
			// If we don't allocate a buffer of the correct size,
			// make sure the buffer we have is large enough to hold the data.
			basis::@assertd(oldBufferSize >= newBufferSize, "SerializableBlob trying to deserialize into a buffer which is too small.");

			self.buffer = self.buffer[:newBufferSize];
		}

		stream.read(self.buffer);
	}
}

fn void SerializableBlob.serialize(self, BinaryWriteStream* stream)
{
	// See C++ version for why we use int here...
	stream.putInt(int, (int)self.buffer.len);

	if (self.buffer.len > 0)
	{
		stream.write(self.buffer);
	}
}

//----------------------------------------------------

fn char[] copyBuffer(Allocator allocator, char[] buffer) @local
{
	if (buffer.len == 0) return {};

	char[] copy = alloc::alloc_array(allocator, char, buffer.len);
	copy[..] = buffer[..];
	return copy;
}
