// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::angelscript::script_code;
import basis;
import basis::alloc_string;
import basis::binary_stream;
import std::collections::list;

struct FunctionMetadata
{
	uint index;
	AllocString label;
	int flags;
}

constset Template : int
{
	SCRIPT = 0,
	TRIGGER = 1,
}

struct ScriptCode
{
	Allocator allocator;

	List{AllocString} sourceCode;

	char[] byteCodeData;

	List{FunctionMetadata} functionMetadata;
}

//----------------------------------------------------

fn void ScriptCode.init(&self, Allocator allocator)
{
	self.allocator = allocator;
	self.sourceCode.init(allocator);
	self.byteCodeData = {};
	self.functionMetadata.init(allocator);
}

fn void ScriptCode.initTemplate(&self, Allocator allocator, Template template)
{
	self.init(allocator);
	self.setupTemplate(template);
}

fn void ScriptCode.deinit(&self)
{
	self.clear();
	self.sourceCode.free();
	self.functionMetadata.free();
}

fn void ScriptCode.clear(&self)
{
	foreach (&e : self.sourceCode)
	{
		e.deinit();
	}
	self.sourceCode.free();

	if (self.byteCodeData.len > 0)
	{
		alloc::free(self.allocator, self.byteCodeData.ptr);
	}
	self.byteCodeData = {};

	foreach (&e : self.functionMetadata)
	{
		e.label.deinit();
	}
	self.functionMetadata.free();
}

//----------------------------------------------------

fn void? ScriptCode.tryDeserialize(&self, BinaryReadStream* stream)
{
	self.clear();

	stream.deserializeStringList(&self.sourceCode);

	sz byteCodeSize = (sz)stream.getInt(ulong);

	if (byteCodeSize > 0)
	{
		self.byteCodeData = alloc::alloc_array(self.allocator, char, byteCodeSize);
		stream.read(self.byteCodeData);
	}

	uint functionMetadataCount = stream.getInt(uint);

	self.functionMetadata.reserve((sz)functionMetadataCount);

	for (uint i = 0; i < functionMetadataCount; ++i)
	{
		FunctionMetadata metadata;
		metadata.index = stream.getInt(uint);
		metadata.label.init(self.allocator);
		stream.deserializeString(&metadata.label);
		metadata.flags = stream.getInt(int);

		self.functionMetadata.push(metadata);
	}
}

fn void ScriptCode.serialize(self, BinaryWriteStream* stream)
{
	stream.putStringList(&self.sourceCode);

	stream.putInt(ulong, (ulong)self.byteCodeData.len);
	if (self.byteCodeData.len > 0)
	{
		stream.write(self.byteCodeData);
	}

	stream.putInt(uint, (uint)self.functionMetadata.len());

	foreach (&e : self.functionMetadata)
	{
		stream.putInt(uint, e.index);
		stream.putString(e.label.str());
		stream.putInt(int, e.flags);
	}
}

//----------------------------------------------------

const String[] SCRIPT_TEMPLATE_LINES @local = {
	"void onCreate()",
	"{",
	"    // Will get called when the object is created.",
	"}",
	"",
	"void onMessage(const gameobject &in sender, const string &in message, const messageparameters &in params)",
	"{",
	"    // Will get called when a script message arrives.",
	"}",
	"",
	"void onDestroy()",
	"{",
	"    // Will get called when the object is destroyed.",
	"}",
	"",
};

const String[] TRIGGER_TEMPLATE_LINES @local = {
	"void onCreate()",
	"{",
	"    // Will get called when the object is created.",
	"}",
	"",
	"void onObjectEntered(const gameobject &in object)",
	"{",
	"    // Will get called when a game object enters the trigger volume.",
	"}",
	"",
	"void onObjectExited(const gameobject &in object)",
	"{",
	"    // Will get called when a game object exits the trigger volume.",
	"}",
	"",
};

fn void ScriptCode.setupTemplate(&self, Template template)
{
	self.clear();

	String[] lines = template == Template.TRIGGER ? TRIGGER_TEMPLATE_LINES : SCRIPT_TEMPLATE_LINES;

	self.sourceCode.reserve(lines.len);

	foreach (line : lines)
	{
		self.sourceCode.push(alloc_string::initWithContents(self.allocator, line));
	}
}
