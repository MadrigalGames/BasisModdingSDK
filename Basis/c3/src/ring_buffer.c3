// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::ring_buffer;
import basis;

// A fixed size ring buffer. Pushing to a full buffer overwrites the oldest element.
// The front is the oldest element, the back the newest.
struct RingBuffer <Type, SIZE>
{
	Type[SIZE] buffer;
	sz currentFrontIndex;
	sz currentBackIndex;
	sz elementCount;
}

fn void RingBuffer.init(&self)
{
	self.clear();
}

//----------------------------------------------------

fn void RingBuffer.clear(&self)
{
	self.currentFrontIndex = 0;
	self.currentBackIndex = 0;
	self.elementCount = 0;
}

fn void RingBuffer.pushBack(&self, Type item)
{
	if (self.elementCount == 0)
	{
		// The first element is added.
		self.currentFrontIndex = 0;
		self.currentBackIndex = 0;
		self.elementCount = 1;
	}
	else if (self.elementCount < (sz)SIZE)
	{
		// An element is added while there is still empty space in the buffer.
		self.currentFrontIndex = 0;
		++self.currentBackIndex;
		++self.elementCount;
	}
	else
	{
		// An element is added while there is no empty space in the buffer.
		++self.currentFrontIndex;
		if (self.currentFrontIndex >= (sz)SIZE)
		{
			self.currentFrontIndex = 0;
		}

		++self.currentBackIndex;
		if (self.currentBackIndex >= (sz)SIZE)
		{
			self.currentBackIndex = 0;
		}
	}

	self.buffer[self.currentBackIndex] = item;
}

fn void RingBuffer.popBack(&self)
{
	if (self.elementCount == 0)
	{
		return;
	}

	// Reset the buffer positions. If the buffer isn't full, which it won't be if we
	// pop the last element, we assume that the front sits at index 0.
	self.resetBufferPositions();
	--self.currentBackIndex;
	--self.elementCount;
}

//----------------------------------------------------

// Get the front element of the list, ie. the oldest element added to the list.
fn Type RingBuffer.getFront(&self)
{
	basis::@assert(self.elementCount > 0);
	return self.buffer[self.currentFrontIndex];
}

// Get a pointer the front element of the list, ie. the oldest element added to the list.
fn Type* RingBuffer.getFrontPtr(&self)
{
	basis::@assert(self.elementCount > 0);
	return &self.buffer[self.currentFrontIndex];
}

// Get an element offset elements from the front element. The offset is towards the back.
fn Type RingBuffer.getFrontOffset(&self, sz offset)
{
	return self.buffer[self.frontOffsetIndex(offset)];
}

// Get a pointer to an element offset elements from the front element. The offset is towards the back.
fn Type* RingBuffer.getFrontOffsetPtr(&self, sz offset)
{
	return &self.buffer[self.frontOffsetIndex(offset)];
}

//----------------------------------------------------

// Get the back element of the list, ie. the newest element added to the list.
fn Type RingBuffer.getBack(&self)
{
	basis::@assert(self.elementCount > 0);
	return self.buffer[self.currentBackIndex];
}

// Get a pointer the back element of the list, ie. the newest element added to the list.
fn Type* RingBuffer.getBackPtr(&self)
{
	basis::@assert(self.elementCount > 0);
	return &self.buffer[self.currentBackIndex];
}

// Get an element offset elements from the back element. The offset is towards the front.
fn Type RingBuffer.getBackOffset(&self, sz offset)
{
	return self.buffer[self.backOffsetIndex(offset)];
}

// Get a pointer to an element offset elements from the back element. The offset is towards the front.
fn Type* RingBuffer.getBackOffsetPtr(&self, sz offset)
{
	return &self.buffer[self.backOffsetIndex(offset)];
}

//----------------------------------------------------

fn sz RingBuffer.getCount(&self)
{
	return self.elementCount;
}

fn bool RingBuffer.isFull(&self)
{
	return self.elementCount == (sz)SIZE;
}

//----------------------------------------------------

fn sz RingBuffer.frontOffsetIndex(&self, sz offset)
{
	sz index = self.currentFrontIndex + offset;

	while (index >= self.elementCount)
	{
		index -= self.elementCount;
	}

	return index;
}

fn sz RingBuffer.backOffsetIndex(&self, sz offset)
{
	sz index = self.currentBackIndex - offset;

	while (index < 0)
	{
		index += self.elementCount;
	}

	return index;
}

fn void RingBuffer.resetBufferPositions(&self)
{
	// We shift the elements left so that the front sits at index 0.
	while (self.currentFrontIndex > 0)
	{
		Type temp = self.buffer[0];
		for (sz i = 0; i < (sz)SIZE - 1; ++i)
		{
			self.buffer[i] = self.buffer[i + 1];
		}
		self.buffer[(sz)SIZE - 1] = temp;

		--self.currentFrontIndex;
		--self.currentBackIndex;
		if (self.currentBackIndex < 0)
		{
			self.currentBackIndex = (sz)SIZE - 1;
		}
	}
}

//----------------------------------------------------

fn void ringBufferOverwritesOldest() @test
{
	RingBuffer{int, 3} rb;
	rb.init();

	rb.pushBack(1);
	rb.pushBack(2);
	rb.pushBack(3);
	assert(rb.isFull());
	assert(rb.getFront() == 1 && rb.getBack() == 3);

	rb.pushBack(4);
	assert(rb.getCount() == 3);
	assert(rb.getFront() == 2 && rb.getBack() == 4);
	assert(rb.getFrontOffset(1) == 3 && rb.getBackOffset(2) == 2);

	rb.popBack();
	assert(rb.getCount() == 2);
	assert(rb.getFront() == 2 && rb.getBack() == 3);
}
