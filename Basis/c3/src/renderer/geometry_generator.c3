// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::geometry_generator;
import basis;

fn void createBox(float width, float height, float depth, Color color, MeshGeometrySubMeshPtr target)
{
	target.clear();

	Vec4 linearColor = color.toLinearVec4();

	float w2 = 0.5f * width;
	float h2 = 0.5f * height;
	float d2 = 0.5f * depth;

	// Fill in the front face vertex data.
	addVertexInternal({ -w2, -h2, -d2 }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ -w2, h2, -d2 }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, h2, -d2 }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 0.0f, 0.0f }, { 1.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, -h2, -d2 }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 0.0f, 0.0f }, { 1.0f, 1.0f }, linearColor, target);

	// Fill in the back face vertex data.
	addVertexInternal({ -w2, -h2, d2 }, { 0.0f, 0.0f, 1.0f }, { -1.0f, 0.0f, 0.0f }, { 1.0f, 1.0f }, linearColor, target);
	addVertexInternal({ w2, -h2, d2 }, { 0.0f, 0.0f, 1.0f }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ w2, h2, d2 }, { 0.0f, 0.0f, 1.0f }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ -w2, h2, d2 }, { 0.0f, 0.0f, 1.0f }, { -1.0f, 0.0f, 0.0f }, { 1.0f, 0.0f }, linearColor, target);

	// Fill in the top face vertex data.
	addVertexInternal({ -w2, h2, -d2 }, { 0.0f, 1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ -w2, h2, d2 }, { 0.0f, 1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, h2, d2 }, { 0.0f, 1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 1.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, h2, -d2 }, { 0.0f, 1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 1.0f, 1.0f }, linearColor, target);

	// Fill in the bottom face vertex data.
	addVertexInternal({ -w2, -h2, -d2 }, { 0.0f, -1.0f, 0.0f }, { -1.0f, 0.0f, 0.0f }, { 1.0f, 1.0f }, linearColor, target);
	addVertexInternal({ w2, -h2, -d2 }, { 0.0f, -1.0f, 0.0f }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ w2, -h2, d2 }, { 0.0f, -1.0f, 0.0f }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ -w2, -h2, d2 }, { 0.0f, -1.0f, 0.0f }, { -1.0f, 0.0f, 0.0f }, { 1.0f, 0.0f }, linearColor, target);

	// Fill in the left face vertex data.
	addVertexInternal({ -w2, -h2, d2 }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, -1.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ -w2, h2, d2 }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, -1.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ -w2, h2, -d2 }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 0.0f }, linearColor, target);
	addVertexInternal({ -w2, -h2, -d2 }, { -1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, -1.0f }, { 1.0f, 1.0f }, linearColor, target);

	// Fill in the right face vertex data.
	addVertexInternal({ w2, -h2, -d2 }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, 1.0f }, { 0.0f, 1.0f }, linearColor, target);
	addVertexInternal({ w2, h2, -d2 }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, 1.0f }, { 0.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, h2, d2 }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, 1.0f }, { 1.0f, 0.0f }, linearColor, target);
	addVertexInternal({ w2, -h2, d2 }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f, 1.0f }, { 1.0f, 1.0f }, linearColor, target);


	// Create the indices.

	// Fill in the front face index data.
	target.addIndex(0);
	target.addIndex(1);
	target.addIndex(2);
	target.addIndex(0);
	target.addIndex(2);
	target.addIndex(3);

	// Fill in the back face index data.
	target.addIndex(4);
	target.addIndex(5);
	target.addIndex(6);
	target.addIndex(4);
	target.addIndex(6);
	target.addIndex(7);

	// Fill in the top face index data.
	target.addIndex(8);
	target.addIndex(9);
	target.addIndex(10);
	target.addIndex(8);
	target.addIndex(10);
	target.addIndex(11);

	// Fill in the bottom face index data.
	target.addIndex(12);
	target.addIndex(13);
	target.addIndex(14);
	target.addIndex(12);
	target.addIndex(14);
	target.addIndex(15);

	// Fill in the left face index data.
	target.addIndex(16);
	target.addIndex(17);
	target.addIndex(18);
	target.addIndex(16);
	target.addIndex(18);
	target.addIndex(19);

	// Fill in the right face index data.
	target.addIndex(20);
	target.addIndex(21);
	target.addIndex(22);
	target.addIndex(20);
	target.addIndex(22);
	target.addIndex(23);
}

fn void createSphere(float radius, uint sliceCount, uint stackCount, Color color, MeshGeometrySubMeshPtr target)
{
	target.clear();

	// Compute the vertices starting at the top pole and moving down the stacks.

	// Poles: note that there will be texture coordinate distortion as there is
	// not a unique point on the texture map to assign to the pole when mapping
	// a rectangular texture onto a sphere.

	Vec4 linearColor = color.toLinearVec4();

	addVertexInternal({ 0.0f, radius, 0.0f }, { 0.0f, 1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 0.0f }, linearColor, target);

	float phiStep = basis::math::PI / (float)stackCount;
	float thetaStep = basis::math::TWO_PI / (float)sliceCount;

	for (uint i = 1; i <= stackCount - 1; ++i)
	{
		float phi = (float)i * phiStep;

		for (uint j = 0; j <= sliceCount; ++j)
		{
			float theta = (float)j * thetaStep;

			float sinPhi = basis::math::sin(phi);
			float cosPhi = basis::math::cos(phi);
			float sinTheta = basis::math::sin(theta);
			float cosTheta = basis::math::cos(theta);

			// Spherical to cartesian.
			Vec3 position = { radius * sinPhi * cosTheta, radius * cosPhi, radius * sinPhi * sinTheta };

			// Partial derivative of P with respect to theta.
			Vec3 tangentDirection = { -radius * sinPhi * sinTheta, 0.0f, radius * sinPhi * cosTheta };
			Vec3 tangent = tangentDirection.normalized();

			Vec3 normal = position.normalized();

			Vec2 texcoord = { theta / basis::math::TWO_PI, phi / basis::math::PI };

			addVertexInternal(position, normal, tangent, texcoord, linearColor, target);
		}
	}

	addVertexInternal({ 0.0f, -radius, 0.0f }, { 0.0f, -1.0f, 0.0f }, { 1.0f, 0.0f, 0.0f }, { 0.0f, 1.0f }, linearColor, target);

	// Compute indices for the top stack. The top stack was written first to the
	// vertex buffer and connects the top pole to the first ring.

	for (uint i = 1; i <= sliceCount; ++i)
	{
		target.addIndexAny(0);
		target.addIndexAny(i + 1);
		target.addIndexAny(i);
	}

	// Compute indices for the inner stacks (not connected to the poles).

	// Offset the indices to the index of the first vertex in the first ring.
	// This is just skipping the top pole vertex.

	uint baseIndex = 1;
	uint ringVertexCount = sliceCount + 1;

	for (uint i = 0; i < stackCount - 2; ++i)
	{
		for (uint j = 0; j < sliceCount; ++j)
		{
			target.addIndexAny(baseIndex + i * ringVertexCount + j);
			target.addIndexAny(baseIndex + i * ringVertexCount + j + 1);
			target.addIndexAny(baseIndex + (i + 1) * ringVertexCount + j);

			target.addIndexAny(baseIndex + (i + 1) * ringVertexCount + j);
			target.addIndexAny(baseIndex + i * ringVertexCount + j + 1);
			target.addIndexAny(baseIndex + (i + 1) * ringVertexCount + j + 1);
		}
	}

	// Compute indices for the bottom stack. The bottom stack was written last to the
	// vertex buffer and connects the bottom pole to the bottom ring.

	// The south pole vertex was added last.
	uint southPoleIndex = target.getVertexCount() - 1;

	// Offset the indices to the index of the first vertex in the last ring.
	baseIndex = southPoleIndex - ringVertexCount;

	for (uint i = 0; i < sliceCount; ++i)
	{
		target.addIndexAny(southPoleIndex);
		target.addIndexAny(baseIndex + i);
		target.addIndexAny(baseIndex + i + 1);
	}
}

//----------------------------------------------------

fn void addVertexInternal(Vec3 pos, Vec3 normal, Vec3 tangent, Vec2 uv, Vec4 color, MeshGeometrySubMeshPtr target) @local
{
	switch (target.getVertexFormatType())
	{
		case VertexFormatType.POSITION_NORMAL_COLOR:
			VertexPositionNormalColor colorVertex = { .position = pos, .normal = normal, .color = color };
			target.addVertex(colorVertex);
		case VertexFormatType.POSITION_TANGENT_BINORMAL_NORMAL_TEXCOORD:
			VertexPositionTangentBinormalNormalTexcoord tangentVertex = {
				.position = pos,
				.tangent = tangent,
				.binormal = normal.cross(tangent).normalized(),
				.normal = normal,
				.texcoord = uv,
			};
			target.addVertex(tangentVertex);
		default:
			basis::@assertd(false, "Vertex type unsupported by the geometry generator.");
	}
}
