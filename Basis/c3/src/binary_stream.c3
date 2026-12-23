// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::binary_stream;
import basis::alloc_string;
import basis::math;
import std::collections::list;
import std::core::bitorder;

struct BinaryReadStream
{
	char[] buffer;
	bool littleEndian;
	sz cursorPosition;
}

fn BinaryReadStream initReadStream(char[] buffer, bool littleEndian)
{
	BinaryReadStream stream;
	stream.init(buffer, littleEndian);
	return stream;
}

fn void BinaryReadStream.init(&self, char[] buffer, bool littleEndian)
{
	self.buffer = buffer;
	self.littleEndian = littleEndian;
	self.cursorPosition = 0;
}

macro BinaryReadStream.getInt(&self, $Type)
{
	char[] bytes = self.buffer[self.cursorPosition:$Type::size];
	self.cursorPosition += $Type::size;

	$if $Type::size == 1:
		return ($Type)bytes[0];
	$else
		return self.littleEndian ? bitorder::load_le(($Type*)bytes.ptr) : bitorder::load_be(($Type*)bytes.ptr);
	$endif
}

fn bool BinaryReadStream.getBool(&self)
{
	return self.getInt(char) == 1;
}

fn float BinaryReadStream.getFloat(&self)
{
	return bitcast(self.getInt(uint), float);
}

// $Type must have a deserialize(&self, BinaryReadStream*) method.
macro BinaryReadStream.get(&self, $Type)
{
	$Type value;
	value.deserialize(self);
	return value;
}

// Returns a slice into the stream's buffer, valid only as long as the buffer is.
fn String BinaryReadStream.getStringSlice(&self)
{
	sz length = (sz)self.getInt(uint);
	String slice = (String)self.buffer[self.cursorPosition:length];
	self.cursorPosition += length;
	return slice;
}

fn void BinaryReadStream.read(&self, char[] target)
{
	target[..] = self.buffer[self.cursorPosition:target.len];
	self.cursorPosition += target.len;
}

// Deserialize a string. This is not called "getString()" to
// make it very clear that you need to provide a fully initialized
// string. The stream is not going to construct one for you.
fn void BinaryReadStream.deserializeString(&self, AllocString* string)
{
	sz length = (sz)self.getInt(uint);

	string.clear();

	if (length > 0)
	{
		string.allocate(length);
		self.read(string.buffer[:length]);
		string.size = length;
	}
}

// Deserialize a list of strings. The list needs to be fully initialized with a valid
// allocator. New strings are initialized with the same allocator as the list.
fn void BinaryReadStream.deserializeStringList(&self, List{AllocString}* list)
{
	foreach (&s : *list)
	{
		s.deinit();
	}
	list.free();

	uint length = self.getInt(uint);

	list.reserve((sz)length);

	for (uint i = 0; i < length; ++i)
	{
		AllocString s;
		s.init(list.allocator);
		self.deserializeString(&s);
		list.push(s);
	}
}

// Deserialize into an InPlaceString of any capacity. Fails with CAPACITY_EXCEEDED
// when the string doesn't fit.
macro void? BinaryReadStream.deserializeInPlaceString(&self, string)
{
	String slice = self.getStringSlice();

	if (slice.len == 0)
	{
		string.clear();
		return;
	}

	string.set(slice)!;
}

//----------------------------------------------------

struct BinaryWriteStream
{
	char[] buffer;
	bool littleEndian;
	sz cursorPosition;
}

fn BinaryWriteStream initWriteStream(char[] buffer, bool littleEndian)
{
	BinaryWriteStream stream;
	stream.init(buffer, littleEndian);
	return stream;
}

fn void BinaryWriteStream.init(&self, char[] buffer, bool littleEndian)
{
	self.buffer = buffer;
	self.littleEndian = littleEndian;
	self.cursorPosition = 0;
}

<*
 @require types::is_int($Typeof(value)) : "value must be an integer"
*>
macro void BinaryWriteStream.putInt(&self, $Type, value)
{
	$Type typedValue = ($Type)value;
	char[] bytes = self.buffer[self.cursorPosition:$Type::size];
	self.cursorPosition += $Type::size;

	$if $Type::size == 1:
		bytes[0] = (char)typedValue;
	$else
		if (self.littleEndian)
		{
			bitorder::store_le(bytes.ptr, typedValue);
		}
		else
		{
			bitorder::store_be(bytes.ptr, typedValue);
		}
	$endif
}

fn void BinaryWriteStream.putBool(&self, bool value)
{
	self.putInt(char, (char)value);
}

fn void BinaryWriteStream.putFloat(&self, float value)
{
	self.putInt(uint, bitcast(value, uint));
}

// $Type must have a serialize(self, BinaryWriteStream*) method.
macro void BinaryWriteStream.put(&self, $Type, value)
{
	$Type typedValue = value;
	typedValue.serialize(self);
}

fn void BinaryWriteStream.putString(&self, String value)
{
	self.putInt(uint, (uint)value.len);
	self.write(value);
}

fn void BinaryWriteStream.putStringList(&self, List{AllocString}* list)
{
	self.putInt(uint, (uint)list.len());

	foreach (&s : *list)
	{
		self.putString(s.str());
	}
}

fn void BinaryWriteStream.write(&self, char[] data)
{
	self.buffer[self.cursorPosition:data.len] = data[..];
	self.cursorPosition += data.len;
}

//----------------------------------------------------
// Tests

fn void intsRoundTripInBothByteOrders() @test
{
	foreach (bool littleEndian : { true, false })
	{
		char[15] buffer;
		BinaryWriteStream writer;
		writer.init(buffer[..], littleEndian);
		writer.putInt(uint, 0x01020304);
		writer.putInt(ulong, 0x0102030405060708);
		writer.putInt(short, -2);
		writer.putBool(true);

		BinaryReadStream reader;
		reader.init(buffer[..], littleEndian);
		test::eq(reader.getInt(uint), (uint)0x01020304);
		test::eq(reader.getInt(ulong), (ulong)0x0102030405060708);
		test::eq(reader.getInt(short), (short)-2);
		test::eq(reader.getBool(), true);
		test::eq(reader.cursorPosition, buffer.len);
	}
}

fn void littleEndianByteLayout() @test
{
	char[4] buffer;
	BinaryWriteStream writer;
	writer.init(buffer[..], true);
	writer.putInt(uint, 0x01020304);

	test::eq(buffer[0], (char)0x04);
	test::eq(buffer[3], (char)0x01);
}

fn void floatsStringsAndVec3RoundTrip() @test
{
	char[32] buffer;
	BinaryWriteStream writer;
	writer.init(buffer[..], true);
	writer.putFloat(1.5f);
	writer.putString("scout");
	Vec3 written = { 1, -2, 3 };
	writer.put(Vec3, written);

	BinaryReadStream reader;
	reader.init(buffer[..], true);
	test::eq(reader.getFloat(), 1.5f);
	test::eq(reader.getStringSlice(), "scout");
	Vec3 v = reader.get(Vec3);
	test::eq(v.x, 1.0f);
	test::eq(v.y, -2.0f);
	test::eq(v.z, 3.0f);
}
