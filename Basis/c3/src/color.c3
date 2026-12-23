// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::color;
import basis;
import basis::binary_stream;

typedef Color = inline char[<4>];

const Color BLACK = { 0, 0, 0, 255 };
const Color WHITE = { 255, 255, 255, 255 };
const Color RED = { 255, 0, 0, 255 };
const Color GREEN = { 0, 255, 0, 255 };
const Color BLUE = { 0, 0, 255, 255 };
const Color CYAN = { 0, 255, 255, 255 };
const Color YELLOW = { 255, 255, 0, 255 };
const Color ORANGE = { 255, 165, 0, 255 };
const Color GOLD = { 204, 164, 61, 255 };
const Color TRANSPARENT = { 0, 0, 0, 0 };

struct Hsl
{
	float h;
	float s;
	float l;
}

//----------------------------------------------------

fn Hsl Color.toHsl(self)
{
	float r = channelToFloat(self.r);
	float g = channelToFloat(self.g);
	float b = channelToFloat(self.b);

	float maxChannel = basis::math::max(r, basis::math::max(g, b));
	float minChannel = basis::math::min(r, basis::math::min(g, b));
	float l = (maxChannel + minChannel) * 0.5f;
	float delta = maxChannel - minChannel;

	if (delta == 0.0f)
	{
		Hsl gray = { .h = 0.0f, .s = 0.0f, .l = l };
		return gray;
	}

	float s = l > 0.5f ? delta / (2.0f - maxChannel - minChannel) : delta / (maxChannel + minChannel);

	// The sixth of the color wheel comes from the strongest channel.
	float sixth;
	if (maxChannel == r)
	{
		sixth = (g - b) / delta + (g < b ? 6.0f : 0.0f);
	}
	else if (maxChannel == g)
	{
		sixth = (b - r) / delta + 2.0f;
	}
	else
	{
		sixth = (r - g) / delta + 4.0f;
	}

	Hsl hsl = { .h = sixth / 6.0f, .s = s, .l = l };
	return hsl;
}

fn Color fromHsl(Hsl hsl, char a)
{
	float l = basis::math::clamp(hsl.l, 0.0f, 1.0f);
	float s = basis::math::clamp(hsl.s, 0.0f, 1.0f);

	if (s == 0.0f)
	{
		char gray = floatToChannel(l);
		return { gray, gray, gray, a };
	}

	float q = l < 0.5f ? l * (1.0f + s) : l + s - l * s;
	float p = 2.0f * l - q;

	return {
		floatToChannel(hueToChannel(p, q, hsl.h + 1.0f / 3.0f)),
		floatToChannel(hueToChannel(p, q, hsl.h)),
		floatToChannel(hueToChannel(p, q, hsl.h - 1.0f / 3.0f)),
		a,
	};
}

// Multiplies the HSL lightness, below 1 toward black and above 1 toward white. Alpha is kept.
fn Color Color.scaleLightness(self, float factor)
{
	Hsl hsl = self.toHsl();
	hsl.l *= factor;
	return fromHsl(hsl, self.a);
}

// Multiplies the alpha, clamped to the 0..255 range. The color is kept.
fn Color Color.scaleAlpha(self, float factor)
{
	return { self.r, self.g, self.b, floatToChannel(channelToFloat(self.a) * factor) };
}

// Blends every channel, alpha included, with t clamped to 0..1.
fn Color Color.lerp(self, Color other, float t)
{
	float clampedT = basis::math::clamp(t, 0.0f, 1.0f);

	return {
		lerpChannel(self.r, other.r, clampedT),
		lerpChannel(self.g, other.g, clampedT),
		lerpChannel(self.b, other.b, clampedT),
		lerpChannel(self.a, other.a, clampedT),
	};
}

//----------------------------------------------------

fn void Color.deserialize(&self, BinaryReadStream* stream)
{
	char r = stream.getInt(char);
	char g = stream.getInt(char);
	char b = stream.getInt(char);
	char a = stream.getInt(char);
	*self = { r, g, b, a };
}

fn void Color.serialize(self, BinaryWriteStream* stream)
{
	stream.putInt(char, self.r);
	stream.putInt(char, self.g);
	stream.putInt(char, self.b);
	stream.putInt(char, self.a);
}

//----------------------------------------------------

fn Vec4 Color.toVec4(self)
{
	return { channelToFloat(self.r), channelToFloat(self.g), channelToFloat(self.b), channelToFloat(self.a) };
}

fn void Color.toFloatArray(self, float[] f)
{
	f[0] = channelToFloat(self.r);
	f[1] = channelToFloat(self.g);
	f[2] = channelToFloat(self.b);
	f[3] = channelToFloat(self.a);
}

fn Vec4 Color.toLinearVec4(self)
{
	float vr = channelToFloat(self.r);
	float vg = channelToFloat(self.g);
	float vb = channelToFloat(self.b);

	return {
		vr * (vr * (vr * 0.305306011f + 0.682171111f) + 0.012522878f),
		vg * (vg * (vg * 0.305306011f + 0.682171111f) + 0.012522878f),
		vb * (vb * (vb * 0.305306011f + 0.682171111f) + 0.012522878f),
		channelToFloat(self.a),
	};
}

//----------------------------------------------------

fn float channelToFloat(char channel) @local
{
	return (float)channel / 255.0f;
}

fn char floatToChannel(float value) @local
{
	return (char)basis::math::round(basis::math::clamp(value, 0.0f, 1.0f) * 255.0f);
}

fn char lerpChannel(char a, char b, float t) @local
{
	float fa = (float)a;
	float fb = (float)b;
	return (char)basis::math::round(fa + (fb - fa) * t);
}

// One RGB channel of an HSL color, with t the hue offset for that channel.
fn float hueToChannel(float p, float q, float t) @local
{
	float hue = t;
	if (hue < 0.0f) hue += 1.0f;
	if (hue > 1.0f) hue -= 1.0f;

	if (hue < 1.0f / 6.0f) return p + (q - p) * 6.0f * hue;
	if (hue < 1.0f / 2.0f) return q;
	if (hue < 2.0f / 3.0f) return p + (q - p) * (2.0f / 3.0f - hue) * 6.0f;
	return p;
}
