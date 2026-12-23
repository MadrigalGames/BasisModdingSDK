// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::in_place_string;
import basis;
import basis::utf8_utils;

// Fixed-capacity, inline-buffer UTF-8 string with no allocator. Operations that would
// exceed CAPACITY return CAPACITY_EXCEEDED. Indices are character indices, not byte indices.

excuse INVALID_RANGE;

struct InPlaceString <CAPACITY>
{
	char[CAPACITY] buffer;
	// Number of bytes currently used in the buffer.
	sz size;
}

// ----------------------------------------------------------------
// Construction

fn void? InPlaceString.initWithContents(&self, String contents)
{
	self.size = 0;
	self.append(contents)!;
}

// ----------------------------------------------------------------
// Queries

// Returns the size of the internal buffer
fn sz InPlaceString.capacity(&self)
{
	return CAPACITY;
}

// Checks the String is empty
fn bool InPlaceString.isEmpty(&self)
{
	return self.size == 0;
}

// Returns the String as a string literal
fn String InPlaceString.str(&self)
{
	return (String)self.buffer[:self.size];
}

// Returns amount of characters in the String
fn sz InPlaceString.len(&self)
{
	sz length = 0;
	sz i = 0;
	while (i < self.size)
	{
		i += utf8_utils::getUTF8Size(self.buffer[i]);
		++length;
	}
	return length;
}

// Compares this String with a string literal
fn bool InPlaceString.cmp(&self, String literal)
{
	return self.str() == literal;
}

// Returns a character at the specified index
fn String? InPlaceString.charAt(&self, sz index)
{
	sz i = utf8_utils::getIndex(self.buffer[:self.size], index, true)!;
	sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
	return (String)self.buffer[i:charSize];
}

// Finds the first occurrence of the string literal
fn sz? InPlaceString.find(&self, String literal)
{
	sz i = self.str().index_of(literal)!;
	return utf8_utils::getIndex(self.buffer[:self.size], i, false);
}

// Finds the last occurrence of the string literal
fn sz? InPlaceString.rfind(&self, String literal)
{
	sz i = self.str().rindex_of(literal)!;
	return utf8_utils::getIndex(self.buffer[:self.size], i, false);
}

fn bool InPlaceString.starts_with(&self, String literal)
{
	sz? index = self.str().index_of(literal);
	return @ok(index) && (index ?? -1) == 0;
}

fn bool InPlaceString.ends_with(&self, String literal)
{
	if (literal.len > self.size) return false;
	sz? index = self.str().rindex_of(literal);
	return @ok(index) && (index ?? -1) == self.size - literal.len;
}

// ----------------------------------------------------------------
// Mutation

// Clears the contents of the String but leaves the capacity
fn void InPlaceString.clear(&self)
{
	self.size = 0;
}

// Sets the string contents to a literal value
fn void? InPlaceString.set(&self, String literal)
{
	self.clear();
	self.insert(literal, 0)!;
}

// Appends a character onto the end of the String
fn void? InPlaceString.append(&self, String literal)
{
	self.insert(literal, self.len())!;
}

// Inserts a string literal into the String at an index
fn void? InPlaceString.insert(&self, String literal, sz index)
{
	if (self.size + literal.len > CAPACITY)
	{
		return CAPACITY_EXCEEDED~;
	}

	if (index == self.len())
	{
		// Append at the end.
		for (sz i = 0; i < literal.len; ++i)
		{
			self.buffer[self.size + i] = literal[i];
		}
	}
	else
	{
		if (try k = utf8_utils::getIndex(self.buffer[:self.size], index, true))
		{
			// Shift existing bytes after k up by literal.len.
			sz i = self.size;
			while (i > k)
			{
				--i;
				self.buffer[i + literal.len] = self.buffer[i];
			}
			// Write the new bytes.
			for (i = 0; i < literal.len; ++i)
			{
				self.buffer[k + i] = literal[i];
			}
		}
	}

	self.size += literal.len;
}

// Removes the last character from the String
fn String? InPlaceString.pop(&self)
{
	if (self.size == 0) return NOT_FOUND~;

	sz i = 0;
	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (i + charSize >= self.size) break;
		i += charSize;
	}

	String ret = (String)self.buffer[i:self.size - i];
	self.size = i;
	return ret;
}

// Removes a character at the specified index
fn void? InPlaceString.remove(&self, sz index)
{
	self.removeRange(index, index + 1)!;
}

// Removes a range of character from the String
// Start (inclusive) - End (Exclusive)
fn void? InPlaceString.removeRange(&self, sz start, sz end)
{
	sz length = self.len();
	if (end < start || end > length) return INVALID_RANGE~;

	sz rStart = utf8_utils::getIndex(self.buffer[:self.size], start, true) ?? self.size;
	sz rEnd = utf8_utils::getIndex(self.buffer[:self.size], end, true) ?? self.size;
	sz difference = rEnd - rStart;

	for (sz i = rEnd; i < self.size; ++i)
	{
		self.buffer[i - difference] = self.buffer[i];
	}

	self.size -= difference;
}

// Trims all whitelist characters at the start of the String.
fn void InPlaceString.trimStart(&self, String whitelist)
{
	sz i = 0;
	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (charSize > 1 || !utf8_utils::inWhitelist(self.buffer[i], whitelist)) break;
		++i;
	}

	if (try k = utf8_utils::getIndex(self.buffer[:self.size], i, false))
	{
		(void)self.removeRange(0, k);
	}
}

// Trims all whitelist characters at the end of the String.
fn void InPlaceString.trimEnd(&self, String whitelist)
{
	self.reverse();
	self.trimStart(whitelist);
	self.reverse();
}

// Trims all whitelist characters from both ends of the String
fn void InPlaceString.trim(&self, String whitelist)
{
	self.trimStart(whitelist);
	self.trimEnd(whitelist);
}

// Reverses the characters in this String
fn void InPlaceString.reverse(&self)
{
	utf8_utils::reverseUTF8(self.buffer[:self.size]);
}

// Converts all (ASCII) uppercase letters to lowercase
fn void InPlaceString.toLowercase(&self)
{
	sz i = 0;
	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (charSize == 1) self.buffer[i] = self.buffer[i].to_lower();
		i += charSize;
	}
}

// Converts all (ASCII) lowercase letters to uppercase
fn void InPlaceString.toUppercase(&self)
{
	sz i = 0;
	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (charSize == 1) self.buffer[i] = self.buffer[i].to_upper();
		i += charSize;
	}
}

// ----------------------------------------------------------------
// Producing

// Copies this String into a new one
fn InPlaceString{CAPACITY} InPlaceString.clone(&self)
{
	InPlaceString{CAPACITY} copy;
	copy.buffer[:self.size] = self.buffer[:self.size];
	copy.size = self.size;
	return copy;
}

// Creates a String from a given range
fn InPlaceString{CAPACITY}? InPlaceString.substr(&self, sz start, sz end)
{
	InPlaceString{CAPACITY} result;
	if (try rStart = utf8_utils::getIndex(self.buffer[:self.size], start, true))
	{
		if (try rEnd = utf8_utils::getIndex(self.buffer[:self.size], end, true))
		{
			if (rEnd < rStart || rEnd > self.size) return INVALID_RANGE~;
			result.append((String)self.buffer[rStart:rEnd - rStart])!;
		}
	}
	return result;
}

// Splits the String into a slice, based on a delimiter and an index
fn String? InPlaceString.split(&self, String delimiters, sz index)
{
	if (self.size == 0) return NOT_FOUND~;

	sz i = 0;
	sz block = 0;
	sz start = 0;

	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (charSize == delimiters.len)
		{
			if (delimiters == (String)self.buffer[i:charSize])
			{
				if (block == index) return (String)self.buffer[start:i - start];
				start = i + charSize;
				++block;
			}
		}

		i += charSize;
	}

	if (i + 1 >= self.size && block == index)
	{
		return (String)self.buffer[start:self.size - start];
	}

	return NOT_FOUND~;
}

// ----------------------------------------------------------------
// Iteration

struct InPlaceStringIterator <CAPACITY>
{
	InPlaceString{CAPACITY}* string;
	sz index;
}

fn String? InPlaceStringIterator.next(&self)
{
	if (self.index == self.string.size) return NO_MORE_ELEMENT~;
	sz i = self.index;
	self.index += utf8_utils::getUTF8Size(self.string.buffer[i]);
	return (String)self.string.buffer[i:self.index - i];
}

// Iterates over and returns the next N characters. Added for Basis.
fn String? InPlaceStringIterator.nextN(&self, sz n)
{
	if (self.index + n - 1 >= self.string.size) return NO_MORE_ELEMENT~;
	sz i = self.index;
	for (sz j = 0; j < n; ++j)
	{
		self.index += utf8_utils::getUTF8Size(self.string.buffer[i + j]);
	}
	return (String)self.string.buffer[i:self.index - i];
}

fn InPlaceStringIterator{CAPACITY} InPlaceString.iterator(&self)
{
	return { .string = self, .index = 0 };
}
