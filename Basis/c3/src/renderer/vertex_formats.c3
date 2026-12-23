// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::vertex_formats;
import basis;
import basis::binary_stream;

// Matches the vertex format type enum on the C++ side.
constset VertexFormatType : int
{
	UNKNOWN = 0,
	POSITION = 1,
	POSITION_COLOR = 2,
	POSITION_COLOR_TEXCOORD = 3,
	POSITION_NORMAL_COLOR = 4,
	POSITION_NORMAL_COLOR_TEXCOORD = 5,
	POSITION_NORMAL_COLOR_TEXCOORDS2 = 6,
	POSITION_NORMAL_COLOR_TEXCOORDS3 = 7,
	POSITION_NORMAL_TEXCOORD = 8,
	POSITION_NORMAL_TEXCOORDS2 = 9,
	POSITION_NORMAL_TEXCOORDS3 = 10,
	POSITION_TANGENT_BINORMAL_NORMAL_TEXCOORD = 11,
	POSITION_TANGENT_BINORMAL_NORMAL_TEXCOORDS2 = 12,
	POSITION_TANGENT_BINORMAL_NORMAL_TEXCOORDS3 = 13,
	POSITION_TEXTURE_BOUNDS_Y = 14,
	POSITION_NORMAL = 15,
	COUNT = 16,
}

//----------------------------------------------------

struct VertexPosition
{
	Vec3 position;
}

fn void VertexPosition.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
}

fn void VertexPosition.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
}

//----------------------------------------------------

struct VertexPositionColor
{
	Vec3 position;
	Vec4 color;
}

fn void VertexPositionColor.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.color = stream.get(Vec4);
}

fn void VertexPositionColor.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec4, self.color);
}

//----------------------------------------------------

struct VertexPositionColorTexcoord
{
	Vec3 position;
	Vec4 color;
	Vec2 texcoord;
}

fn void VertexPositionColorTexcoord.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.color = stream.get(Vec4);
	self.texcoord = stream.get(Vec2);
}

fn void VertexPositionColorTexcoord.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec4, self.color);
	stream.put(Vec2, self.texcoord);
}

//----------------------------------------------------

struct VertexPositionNormalColor
{
	Vec3 position;
	Vec3 normal;
	Vec4 color;
}

fn void VertexPositionNormalColor.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.color = stream.get(Vec4);
}

fn void VertexPositionNormalColor.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec4, self.color);
}

//----------------------------------------------------

struct VertexPositionNormalColorTexcoord
{
	Vec3 position;
	Vec3 normal;
	Vec4 color;
	Vec2 texcoord;
}

fn void VertexPositionNormalColorTexcoord.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.color = stream.get(Vec4);
	self.texcoord = stream.get(Vec2);
}

fn void VertexPositionNormalColorTexcoord.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec4, self.color);
	stream.put(Vec2, self.texcoord);
}

//----------------------------------------------------

struct VertexPositionNormalColorTexcoords2
{
	Vec3 position;
	Vec3 normal;
	Vec4 color;
	Vec2 texcoord0;
	Vec2 texcoord1;
}

fn void VertexPositionNormalColorTexcoords2.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.color = stream.get(Vec4);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
}

fn void VertexPositionNormalColorTexcoords2.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec4, self.color);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
}

//----------------------------------------------------

struct VertexPositionNormalColorTexcoords3
{
	Vec3 position;
	Vec3 normal;
	Vec4 color;
	Vec2 texcoord0;
	Vec2 texcoord1;
	Vec2 texcoord2;
}

fn void VertexPositionNormalColorTexcoords3.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.color = stream.get(Vec4);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
	self.texcoord2 = stream.get(Vec2);
}

fn void VertexPositionNormalColorTexcoords3.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec4, self.color);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
	stream.put(Vec2, self.texcoord2);
}

//----------------------------------------------------

struct VertexPositionNormalTexcoord
{
	Vec3 position;
	Vec3 normal;
	Vec2 texcoord;
}

fn void VertexPositionNormalTexcoord.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord = stream.get(Vec2);
}

fn void VertexPositionNormalTexcoord.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord);
}

//----------------------------------------------------

struct VertexPositionNormalTexcoords2
{
	Vec3 position;
	Vec3 normal;
	Vec2 texcoord0;
	Vec2 texcoord1;
}

fn void VertexPositionNormalTexcoords2.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
}

fn void VertexPositionNormalTexcoords2.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
}

//----------------------------------------------------

struct VertexPositionNormalTexcoords3
{
	Vec3 position;
	Vec3 normal;
	Vec2 texcoord0;
	Vec2 texcoord1;
	Vec2 texcoord2;
}

fn void VertexPositionNormalTexcoords3.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
	self.texcoord2 = stream.get(Vec2);
}

fn void VertexPositionNormalTexcoords3.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
	stream.put(Vec2, self.texcoord2);
}

//----------------------------------------------------

struct VertexPositionTangentBinormalNormalTexcoord
{
	Vec3 position;
	Vec3 tangent;
	Vec3 binormal;
	Vec3 normal;
	Vec2 texcoord;
}

fn void VertexPositionTangentBinormalNormalTexcoord.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.tangent = stream.get(Vec3);
	self.binormal = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord = stream.get(Vec2);
}

fn void VertexPositionTangentBinormalNormalTexcoord.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.tangent);
	stream.put(Vec3, self.binormal);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord);
}

//----------------------------------------------------

struct VertexPositionTangentBinormalNormalTexcoords2
{
	Vec3 position;
	Vec3 tangent;
	Vec3 binormal;
	Vec3 normal;
	Vec2 texcoord0;
	Vec2 texcoord1;
}

fn void VertexPositionTangentBinormalNormalTexcoords2.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.tangent = stream.get(Vec3);
	self.binormal = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
}

fn void VertexPositionTangentBinormalNormalTexcoords2.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.tangent);
	stream.put(Vec3, self.binormal);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
}

//----------------------------------------------------

struct VertexPositionTangentBinormalNormalTexcoords3
{
	Vec3 position;
	Vec3 tangent;
	Vec3 binormal;
	Vec3 normal;
	Vec2 texcoord0;
	Vec2 texcoord1;
	Vec2 texcoord2;
}

fn void VertexPositionTangentBinormalNormalTexcoords3.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.tangent = stream.get(Vec3);
	self.binormal = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.texcoord0 = stream.get(Vec2);
	self.texcoord1 = stream.get(Vec2);
	self.texcoord2 = stream.get(Vec2);
}

fn void VertexPositionTangentBinormalNormalTexcoords3.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.tangent);
	stream.put(Vec3, self.binormal);
	stream.put(Vec3, self.normal);
	stream.put(Vec2, self.texcoord0);
	stream.put(Vec2, self.texcoord1);
	stream.put(Vec2, self.texcoord2);
}

//----------------------------------------------------

struct VertexPositionTextureBoundsY
{
	Vec3 position;
	Vec2 texcoord;
	Vec2 boundsY;
}

fn void VertexPositionTextureBoundsY.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.texcoord = stream.get(Vec2);
	self.boundsY = stream.get(Vec2);
}

fn void VertexPositionTextureBoundsY.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec2, self.texcoord);
	stream.put(Vec2, self.boundsY);
}

//----------------------------------------------------

struct VertexPositionNormal
{
	Vec3 position;
	Vec3 normal;
}

fn void VertexPositionNormal.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
}

fn void VertexPositionNormal.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
}
