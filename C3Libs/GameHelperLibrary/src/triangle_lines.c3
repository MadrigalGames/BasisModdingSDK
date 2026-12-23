// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::triangle_lines;
import basis;
import basis::binary_stream;
import basis::math::aabb;

const VertexFormatType VERTEX_FORMAT_TYPE = VertexFormatType.POSITION_NORMAL_COLOR;
alias VertexFormat = VertexPositionNormalColor;

struct TriangleLinePoint
{
	Vec3 position;
	Vec3 normal;
	float width;
	Color color;

	// If hasTwoColors is false, only color is used. If it is true, color is used for the left
	// side and color2 for the right side of the quad.
	bool hasTwoColors;
	Color color2;
}

const TriangleLinePoint DEFAULT_TRIANGLE_LINE_POINT = {
	.position = vec3::ZERO,
	.normal = vec3::UNIT_Y,
	.width = 1.0f,
	.color = color::WHITE,
	.hasTwoColors = false,
	.color2 = color::BLACK,
};

//----------------------------------------------------

fn void TriangleLinePoint.deserialize(&self, BinaryReadStream* stream)
{
	self.position = stream.get(Vec3);
	self.normal = stream.get(Vec3);
	self.width = stream.getFloat();
	self.color = stream.get(Color);
	self.hasTwoColors = stream.getBool();
	self.color2 = stream.get(Color);
}

fn void TriangleLinePoint.serialize(&self, BinaryWriteStream* stream)
{
	stream.put(Vec3, self.position);
	stream.put(Vec3, self.normal);
	stream.putFloat(self.width);
	stream.put(Color, self.color);
	stream.putBool(self.hasTwoColors);
	stream.put(Color, self.color2);
}

//----------------------------------------------------

fn void addLine(MeshPtr mesh, TriangleLinePoint* p0, TriangleLinePoint* p1)
{
	LodLevelPtr lodLevel = mesh.getLodLevel(0);
	SubMeshPtr subMesh = lodLevel.getSubMesh(0);

	BinaryWriteStream stream = binary_stream::initWriteStream(subMesh.getVertices(), true);
	stream.cursorPosition = vertexSerializedSize() * (sz)subMesh.getVertexCount();

	// The direction the line is going in this quad.
	Vec3 lineVector = (p1.position - p0.position).normalized();

	Vec3 startEdgeVector = lineVector.cross(p0.normal).normalized();
	Vec3 endEdgeVector = lineVector.cross(p1.normal).normalized();

	addQuad(lodLevel, subMesh, &stream, p0, p1, startEdgeVector, endEdgeVector);
}

fn void addMultiPointLine(MeshPtr mesh, TriangleLinePoint[] points, bool closedLoop)
{
	if (points.len == 2)
	{
		addLine(mesh, &points[0], &points[1]);
		return;
	}

	LodLevelPtr lodLevel = mesh.getLodLevel(0);
	SubMeshPtr subMesh = lodLevel.getSubMesh(0);

	BinaryWriteStream stream = binary_stream::initWriteStream(subMesh.getVertices(), true);
	stream.cursorPosition = vertexSerializedSize() * (sz)subMesh.getVertexCount();

	sz newQuadCount = points.len - 1;

	Vec3 firstEdgeVector = vec3::ZERO;
	Vec3 prevEdgeVector = vec3::ZERO;

	for (sz i = 0; i < newQuadCount; ++i)
	{
		TriangleLinePoint* p0 = &points[i];
		TriangleLinePoint* p1 = &points[i + 1];

		basis::@assert(math::floatsAlmostEqual(p0.normal.squaredLength(), 1.0f));
		basis::@assert(math::floatsAlmostEqual(p1.normal.squaredLength(), 1.0f));

		// The direction the line is going in this quad.
		Vec3 lineVector = (p1.position - p0.position).normalized();

		// Two vectors to hold the directions of the start and end edges of the quad.
		// For the first quad, start edge is perpendicular to the line vector. The same goes
		// for the end edge of the last quad (unless closedLoop is true, in which
		// case the first and last edge are made parallel). For all edges in between, they
		// are averaged between the adjacent quads (ie. made parallel).
		Vec3 startEdgeVector = vec3::ZERO;
		Vec3 endEdgeVector = vec3::ZERO;

		if (i == 0)
		{
			// First quad.

			startEdgeVector = lineVector.cross(p0.normal).normalized();

			if (closedLoop)
			{
				TriangleLinePoint* lastPoint = &points[points.len - 1];
				TriangleLinePoint* nextToLastPoint = &points[points.len - 2];

				Vec3 lastLineVector = (lastPoint.position - nextToLastPoint.position).normalized();
				Vec3 lastEdgeVector = lastLineVector.cross(lastPoint.normal).normalized();

				startEdgeVector = (startEdgeVector + lastEdgeVector) * 0.5f;
				firstEdgeVector = startEdgeVector;
			}

			endEdgeVector = averagedEndEdgeVector(lineVector, p1, &points[i + 2]);
			prevEdgeVector = endEdgeVector;
		}
		else if (i == newQuadCount - 1)
		{
			// Last quad.

			startEdgeVector = prevEdgeVector;
			endEdgeVector = closedLoop ? firstEdgeVector : lineVector.cross(p1.normal).normalized();
		}
		else
		{
			startEdgeVector = prevEdgeVector;
			endEdgeVector = averagedEndEdgeVector(lineVector, p1, &points[i + 2]);
			prevEdgeVector = endEdgeVector;
		}

		addQuad(lodLevel, subMesh, &stream, p0, p1, startEdgeVector, endEdgeVector);
	}
}

//----------------------------------------------------

// Looks ahead to the next point, p2.
fn Vec3 averagedEndEdgeVector(Vec3 lineVector, TriangleLinePoint* p1, TriangleLinePoint* p2) @local
{
	Vec3 nextLineVector = (p2.position - p1.position).normalized();
	Vec3 unaveragedEndEdgeVector = lineVector.cross(p1.normal).normalized();
	Vec3 nextStartEdgeVector = nextLineVector.cross(p2.normal).normalized();

	return (unaveragedEndEdgeVector + nextStartEdgeVector) * 0.5f;
}

fn void addQuad(
	LodLevelPtr lodLevel,
	SubMeshPtr subMesh,
	BinaryWriteStream* stream,
	TriangleLinePoint* p0,
	TriangleLinePoint* p1,
	Vec3 startEdgeVector,
	Vec3 endEdgeVector) @local
{
	VertexFormat v0 = {
		.position = p0.position + startEdgeVector * (p0.width * 0.5f),
		.normal = p0.normal,
		.color = p0.color.toLinearVec4(),
	};

	VertexFormat v1 = {
		.position = p1.position + endEdgeVector * (p1.width * 0.5f),
		.normal = p1.normal,
		.color = p1.color.toLinearVec4(),
	};

	VertexFormat v2 = {
		.position = p0.position - startEdgeVector * (p0.width * 0.5f),
		.normal = p0.normal,
		.color = p0.hasTwoColors ? p0.color2.toLinearVec4() : v0.color,
	};

	VertexFormat v3 = {
		.position = p1.position - endEdgeVector * (p1.width * 0.5f),
		.normal = p1.normal,
		.color = p1.hasTwoColors ? p1.color2.toLinearVec4() : v1.color,
	};

	Aabb bounds = aabb::initEmpty();
	bounds.addAabb(lodLevel.getBounds());
	bounds.addPoint(v0.position);
	bounds.addPoint(v1.position);
	bounds.addPoint(v2.position);
	bounds.addPoint(v3.position);
	lodLevel.setBounds(bounds);

	stream.put(VertexFormat, v0);
	stream.put(VertexFormat, v1);
	stream.put(VertexFormat, v2);

	stream.put(VertexFormat, v2);
	stream.put(VertexFormat, v1);
	stream.put(VertexFormat, v3);

	subMesh.setVertexCount(subMesh.getVertexCount() + 6);
}

fn sz vertexSerializedSize() @local
{
	char[128] buffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(&buffer, true);

	VertexFormat v;
	stream.put(VertexFormat, v);
	return stream.cursorPosition;
}
