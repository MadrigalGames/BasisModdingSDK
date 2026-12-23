// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::game_object::game_object_ref;
import basis;
import basis::alloc_string;
import basis::binary_stream;

struct GameObjectRef
{
	AllocString name;
	StringHash nameHash;
}

fn void GameObjectRef.init(&self, Allocator allocator)
{
	self.name.init(allocator);
	self.nameHash = 0;
}

fn void GameObjectRef.deinit(&self)
{
	self.name.deinit();
}

//----------------------------------------------------

fn void GameObjectRef.set(&self, String name)
{
	self.name.set(name);
	self.nameHash = basis::makeStringHash(name);
}

fn String GameObjectRef.str(&self)
{
	return self.name.str();
}

//----------------------------------------------------

fn void GameObjectRef.deserialize(&self, BinaryReadStream* stream)
{
	deserializeStatic(&self.name, &self.nameHash, stream);
}

fn void GameObjectRef.serialize(self, BinaryWriteStream* stream)
{
	serializeStatic(self.name.str(), self.nameHash, stream);
}

fn void deserializeStatic(AllocString* name, StringHash* hash, BinaryReadStream* stream)
{
	stream.deserializeString(name);
	*hash = stream.getInt(StringHash);
}

fn void serializeStatic(String name, StringHash hash, BinaryWriteStream* stream)
{
	stream.putString(name);
	stream.putInt(StringHash, hash);
}
