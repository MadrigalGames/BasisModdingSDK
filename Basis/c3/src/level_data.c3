// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::level_data;
import basis;
import basis::bindings;
import basis::binary_stream;

struct LevelDataPtr
{
	CppPtr cppPtr;
}

// Get the pointer to the const level data block manager which is part of the level data.
// A writable data block manager is only accessible through the exportLevel() method of
// game object components.
fn LevelDataBlockManagerPtr LevelDataPtr.getDataBlockManager(&self)
{
	LevelDataBlockManagerPtr manager = {
		.cppPtr = api::levelData_getDataBlockManager(self.cppPtr),
		.constPtr = true, // Always const.
	};
	return manager;
}

//----------------------------------------------------

struct LevelDataBlockManagerPtr
{
	CppPtr cppPtr;
	bool constPtr;
}

fn LevelDataBlockPtr LevelDataBlockManagerPtr.getDataBlock(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	LevelDataBlockPtr block = {
		.cppPtr = api::levelDataBlockManager_getDataBlock(self.cppPtr, &interopName),
		.constPtr = true,
	};
	return block;
}

fn LevelDataBlockPtr LevelDataBlockManagerPtr.addDataBlock(&self, String name, uint bufferSize)
{
	basis::@assertd(!self.constPtr, "Trying to add a new data block to a const level data block manager object.");
	InteropString interopName = basis::toInteropString(name);
	LevelDataBlockPtr block = {
		.cppPtr = api::levelDataBlockManager_addDataBlock(self.cppPtr, &interopName, bufferSize),
		.constPtr = false,
	};
	return block;
}

fn LevelDataBlockPtr LevelDataBlockManagerPtr.addDataBlockIfDoesNotExist(&self, String name, uint bufferSize)
{
	basis::@assertd(!self.constPtr, "Trying to add a new data block to a const level data block manager object.");
	InteropString interopName = basis::toInteropString(name);
	LevelDataBlockPtr block = {
		.cppPtr = api::levelDataBlockManager_addDataBlockIfDoesNotExist(self.cppPtr, &interopName, bufferSize),
		.constPtr = false,
	};
	return block;
}

fn LevelDataBlockPtr LevelDataBlockManagerPtr.getMutableDataBlock(&self, String name)
{
	basis::@assertd(!self.constPtr, "Trying to access a mutable data block from a const level data block manager object.");
	InteropString interopName = basis::toInteropString(name);
	LevelDataBlockPtr block = {
		.cppPtr = api::levelDataBlockManager_getMutableDataBlock(self.cppPtr, &interopName),
		.constPtr = false,
	};
	return block;
}

fn bool LevelDataBlockManagerPtr.hasDataBlock(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return api::levelDataBlockManager_hasDataBlock(self.cppPtr, &interopName) == 1;
}

//----------------------------------------------------

const uint CHUNK_MARKER @local = 0x1337c0de;

struct LevelDataBlockPtr
{
	CppPtr cppPtr;
	bool constPtr;
}

// Integers, floats and bools are written as is, other types need a serialize(self, BinaryWriteStream*) method.
macro void LevelDataBlockPtr.addChunk(&self, chunk)
{
	var $Type = $Typeof(chunk);

	basis::@assertd(!self.constPtr, "Cannot add a chunk to a const level data block.");
	uint bufferSize = 0;
	char* bufferAddress = api::levelDataBlock_getWriteBuffer(self.cppPtr, &bufferSize);
	sz cursorPosition = (sz)api::levelDataBlock_beginWritingChunk(self.cppPtr);

	BinaryWriteStream stream = binary_stream::initWriteStream(bufferAddress[:bufferSize], true);
	stream.cursorPosition = cursorPosition;

	$switch $Type::kind:
		$case SIGNED_INT:
		$case UNSIGNED_INT:
			stream.putInt($Type, chunk);
		$case FLOAT:
			stream.putFloat(chunk);
		$case BOOL:
			stream.putBool(chunk);
		$default:
			stream.put($Type, chunk);
	$endswitch

	stream.putInt(uint, CHUNK_MARKER);

	api::levelDataBlock_finishWritingChunk(self.cppPtr, (uint)stream.cursorPosition);
}

// Integers, floats and bools are read as is, other types need a deserialize(&self, BinaryReadStream*) method.
// The chunk is deserialized in place, since complex objects may need allocators set up before reading.
macro void LevelDataBlockPtr.getChunk(&self, uint index, chunk)
{
	var $Type = $Typeof(*chunk);

	uint bufferSize = 0;
	char* bufferAddress = api::levelDataBlock_getReadBuffer(self.cppPtr, &bufferSize);
	sz cursorPosition = (sz)api::levelDataBlock_getChunkStartReadBufferPosition(self.cppPtr, index);

	BinaryReadStream stream = binary_stream::initReadStream(bufferAddress[:bufferSize], true);
	stream.cursorPosition = cursorPosition;

	$switch $Type::kind:
		$case SIGNED_INT:
		$case UNSIGNED_INT:
			*chunk = stream.getInt($Type);
		$case FLOAT:
			*chunk = stream.getFloat();
		$case BOOL:
			*chunk = stream.getBool();
		$default:
			chunk.deserialize(&stream);
	$endswitch

	uint markerTest = stream.getInt(uint);
	basis::@assertd(
		markerTest == CHUNK_MARKER,
		"Level data block read did not pass chunk marker test. Most likely the data was written in another format than it was read in.");

	api::levelDataBlock_setReadBufferPosition(self.cppPtr, (uint)stream.cursorPosition);
}

// The chunk type needs a tryDeserialize(&self, BinaryReadStream*) method returning void?.
macro void? LevelDataBlockPtr.tryGetChunk(&self, uint index, chunk)
{
	uint bufferSize = 0;
	char* bufferAddress = api::levelDataBlock_getReadBuffer(self.cppPtr, &bufferSize);
	sz cursorPosition = (sz)api::levelDataBlock_getChunkStartReadBufferPosition(self.cppPtr, index);

	BinaryReadStream stream = binary_stream::initReadStream(bufferAddress[:bufferSize], true);
	stream.cursorPosition = cursorPosition;

	chunk.tryDeserialize(&stream)!;

	api::levelDataBlock_setReadBufferPosition(self.cppPtr, (uint)stream.cursorPosition);
}

fn uint LevelDataBlockPtr.getChunkCount(&self)
{
	return api::levelDataBlock_getChunkCount(self.cppPtr);
}
