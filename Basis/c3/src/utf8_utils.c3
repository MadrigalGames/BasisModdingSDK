// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::utf8_utils;
import basis;

// Helpers shared by InPlaceString and AllocString. Indices passed to getIndex()
// are character indices when real is true, byte indices otherwise.

// Returns whether or not a character is whitelisted
fn bool inWhitelist(char c, String whitelist)
{
	foreach (w : whitelist)
	{
		if (w == c) return true;
	}
	return false;
}

// Returns the real index of a unicode string literal
fn sz? getIndex(char[] unicode, sz index, bool real)
{
	sz i = 0;
	sz j = 0;
	while (i < unicode.len)
	{
		if (real)
		{
			if (j == index) return i;
		}
		else
		{
			if (i == index) return j;
		}
		i += getUTF8Size(unicode[i]);
		++j;
	}
	return NOT_FOUND~;
}

// Returns the UTF-8 character's size, 1 for bytes that can't start a sequence.
fn sz getUTF8Size(char c)
{
	if (c < 0x80) return 1;
	if ((c & 0xE0) == 0xC0) return 2;
	if ((c & 0xF0) == 0xE0) return 3;
	if ((c & 0xF8) == 0xF0) return 4;
	return 1;
}

fn void reverseBytes(char[] bytes)
{
	if (bytes.len < 2) return;
	sz i = 0;
	sz j = bytes.len - 1;
	while (i < j)
	{
		char tmp = bytes[i];
		bytes[i] = bytes[j];
		bytes[j] = tmp;
		++i;
		--j;
	}
}

// Reverses the characters of a UTF-8 string in place, keeping multi-byte characters intact.
fn void reverseUTF8(char[] bytes)
{
	sz i = 0;
	while (i < bytes.len)
	{
		sz charSize = getUTF8Size(bytes[i]);
		if (charSize > 1) reverseBytes(bytes[i:charSize]);
		i += charSize;
	}
	reverseBytes(bytes);
}
