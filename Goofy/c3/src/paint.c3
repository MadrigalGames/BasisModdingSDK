// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::paint;
import basis;
import goofy::bindings;
import goofy::nvg_transform;
import std::math;

struct Paint
{
	float[6] xform;
	float[2] extent;
	float radius;
	float feather;
	float[4] innerColor;
	float[4] outerColor;
	int image;
}

//----------------------------------------------------

fn Paint initLinearGradient(float sx, float sy, float ex, float ey, Color icol, Color ocol)
{
	// This is a port of the C-function nvgLinearGradient(). The NanoVG context
	// parameter in the C-version isn't used, so we don't include it here.

	Paint p;

	const float LARGE = 1e5f;

	// Calculate transform aligned to the line
	float dx = ex - sx;
	float dy = ey - sy;
	float d = math::sqrt(dx * dx + dy * dy);
	if (d > 0.0001f)
	{
		dx /= d;
		dy /= d;
	}
	else
	{
		dx = 0.0f;
		dy = 1.0f;
	}

	p.xform[0] = dy;
	p.xform[1] = -dx;
	p.xform[2] = dx;
	p.xform[3] = dy;
	p.xform[4] = sx - dx * LARGE;
	p.xform[5] = sy - dy * LARGE;

	p.extent[0] = LARGE;
	p.extent[1] = LARGE + d * 0.5f;

	p.radius = 0.0f;

	p.feather = math::max(1.0f, d);

	icol.toFloatArray(&p.innerColor);
	ocol.toFloatArray(&p.outerColor);

	return p;
}

fn Paint initRadialGradient(float cx, float cy, float inr, float outr, Color icol, Color ocol)
{
	// This is a port of the C-function nvgRadialGradient(). The NanoVG context
	// parameter in the C-version isn't used, so we don't include it here.

	Paint p;

	float r = (inr + outr) * 0.5f;
	float f = outr - inr;

	nvg_transform::transformIdentity(&p.xform);
	p.xform[4] = cx;
	p.xform[5] = cy;

	p.extent[0] = r;
	p.extent[1] = r;

	p.radius = r;

	p.feather = math::max(1.0f, f);

	icol.toFloatArray(&p.innerColor);
	ocol.toFloatArray(&p.outerColor);

	return p;
}

fn Paint initBoxGradient(float x, float y, float w, float h, float r, float f, Color icol, Color ocol)
{
	// This is a port of the C-function nvgBoxGradient(). The NanoVG context
	// parameter in the C-version isn't used, so we don't include it here.

	Paint p;

	nvg_transform::transformIdentity(&p.xform);
	p.xform[4] = x + w * 0.5f;
	p.xform[5] = y + h * 0.5f;

	p.extent[0] = w * 0.5f;
	p.extent[1] = h * 0.5f;

	p.radius = r;

	p.feather = math::max(1.0f, f);

	icol.toFloatArray(&p.innerColor);
	ocol.toFloatArray(&p.outerColor);

	return p;
}

fn Paint initImagePattern(float ox, float oy, float ex, float ey, float angle, int image, float alpha)
{
	// This is a port of the C-function nvgImagePattern(). The NanoVG context
	// parameter in the C-version isn't used, so we don't include it here.

	Paint p;

	nvg_transform::transformRotate(&p.xform, angle);
	p.xform[4] = ox;
	p.xform[5] = oy;

	p.extent[0] = ex;
	p.extent[1] = ey;

	p.image = image;

	p.innerColor = { 1.0f, 1.0f, 1.0f, alpha };
	p.outerColor = { 1.0f, 1.0f, 1.0f, alpha };

	return p;
}

//----------------------------------------------------

fn InteropPaint Paint.toInterop(&self)
{
	return {
		.xform = self.xform,
		.extent = self.extent,
		.radius = self.radius,
		.feather = self.feather,
		.innerColor = self.innerColor,
		.outerColor = self.outerColor,
		.image = self.image,
	};
}

fn Paint fromInterop(InteropPaint* interop)
{
	return {
		.xform = interop.xform,
		.extent = interop.extent,
		.radius = interop.radius,
		.feather = interop.feather,
		.innerColor = interop.innerColor,
		.outerColor = interop.outerColor,
		.image = interop.image,
	};
}
