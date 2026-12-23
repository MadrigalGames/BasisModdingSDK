// MIT License

// Copyright (c) 2020 Jakub Szarkowicz (JakubSzark)

// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:

// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.

// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

// Based on https://github.com/JakubSzark/zig-string
// Modified for Basis and ported to C3.

module basis::alloc_string;
import basis;
import basis::utf8_utils;

excuse INVALID_RANGE;

// A variable length UTF-8 string owning a buffer from the allocator given to init().
// Indices are character indices, not byte indices.
struct AllocString
{
	// The internal character buffer
	char[] buffer;
	// The allocator used for managing the buffer
	Allocator allocator;
	// The number of bytes used in the buffer
	sz size;
}

//----------------------------------------------------

fn AllocString initWithContents(Allocator allocator, String contents)
{
	AllocString str;
	str.initWithContents(allocator, contents);
	return str;
}

//----------------------------------------------------

fn void AllocString.init(&self, Allocator allocator)
{
	*self = { .allocator = allocator };
}

fn void AllocString.initWithContents(&self, Allocator allocator, String contents)
{
	self.init(allocator);
	self.append(contents);
}

fn void AllocString.deinit(&self)
{
	if (self.buffer.len > 0) alloc::free(self.allocator, self.buffer.ptr);
	self.buffer = {};
	self.size = 0;
}

fn sz AllocString.capacity(&self)
{
	return self.buffer.len;
}

fn void AllocString.allocate(&self, sz bytes)
{
	if (self.buffer.len > 0)
	{
		if (bytes < self.size) self.size = bytes; // Clamp size to capacity
		self.buffer = alloc::realloc_array(self.allocator, self.buffer.ptr, char, bytes);
	}
	else
	{
		self.buffer = alloc::alloc_array(self.allocator, char, bytes);
	}
}

// Reallocates the the internal buffer to size
fn void AllocString.truncate(&self)
{
	self.allocate(self.size);
}

// Sets the string contents to a literal value
fn void AllocString.set(&self, String literal)
{
	self.clear();
	self.insert(literal, 0);
}

// Appends a string literal onto the end of the String
fn void AllocString.append(&self, String literal)
{
	self.insert(literal, self.len());
}

// Inserts a string literal into the String at an index
fn void AllocString.insert(&self, String literal, sz index)
{
	if (literal.len == 0) return;

	// Make sure buffer has enough space
	if (self.size + literal.len > self.buffer.len)
	{
		self.allocate((self.size + literal.len) * 2);
	}

	// If the index is >= len, then simply push to the end.
	// If not, then copy contents over and insert literal.
	if (index >= self.len())
	{
		for (sz i = 0; i < literal.len; ++i)
		{
			self.buffer[self.size + i] = literal[i];
		}
	}
	else
	{
		if (try k = utf8_utils::getIndex(self.buffer[:self.size], index, true))
		{
			// Move existing contents over
			sz i = self.size;
			while (i > k)
			{
				--i;
				self.buffer[i + literal.len] = self.buffer[i];
			}

			for (i = 0; i < literal.len; ++i)
			{
				self.buffer[k + i] = literal[i];
			}
		}
	}

	self.size += literal.len;
}

// Removes the last character from the String
fn String? AllocString.pop(&self)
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

// Compares this String with a string literal
fn bool AllocString.cmp(&self, String literal)
{
	return self.str() == literal;
}

// Returns the String as a string literal
fn String AllocString.str(&self)
{
	return (String)self.buffer[:self.size];
}

// Returns an owned copy of this string, allocated with the String's allocator
fn String AllocString.toOwned(&self)
{
	return self.str().copy(self.allocator);
}

// Returns a character at the specified index
fn String? AllocString.charAt(&self, sz index)
{
	sz i = utf8_utils::getIndex(self.buffer[:self.size], index, true)!;
	sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
	return (String)self.buffer[i:charSize];
}

// Returns amount of characters in the String
fn sz AllocString.len(&self)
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

// Finds the first occurrence of the string literal
fn sz? AllocString.find(&self, String literal)
{
	sz i = self.str().index_of(literal)!;
	return utf8_utils::getIndex(self.buffer[:self.size], i, false);
}

// Finds the last occurrence of the string literal
fn sz? AllocString.rfind(&self, String literal)
{
	sz i = self.str().rindex_of(literal)!;
	return utf8_utils::getIndex(self.buffer[:self.size], i, false);
}

// Removes a character at the specified index
fn void? AllocString.remove(&self, sz index)
{
	self.removeRange(index, index + 1)!;
}

// Removes a range of character from the String
// Start (inclusive) - End (Exclusive)
fn void? AllocString.removeRange(&self, sz start, sz end)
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
fn void AllocString.trimStart(&self, String whitelist)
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
fn void AllocString.trimEnd(&self, String whitelist)
{
	self.reverse();
	self.trimStart(whitelist);
	self.reverse();
}

// Trims all whitelist characters from both ends of the String
fn void AllocString.trim(&self, String whitelist)
{
	self.trimStart(whitelist);
	self.trimEnd(whitelist);
}

// Copies this String into a new one
// User is responsible for managing the new String
fn AllocString AllocString.clone(&self)
{
	return initWithContents(self.allocator, self.str());
}

// Reverses the characters in this String
fn void AllocString.reverse(&self)
{
	utf8_utils::reverseUTF8(self.buffer[:self.size]);
}

// Repeats this String n times
fn void AllocString.repeat(&self, sz n)
{
	if (self.size == 0) return;

	self.allocate(self.size * (n + 1));
	for (sz i = 1; i <= n; ++i)
	{
		for (sz j = 0; j < self.size; ++j)
		{
			self.buffer[(i * self.size) + j] = self.buffer[j];
		}
	}

	self.size *= (n + 1);
}

// Checks the String is empty
fn bool AllocString.isEmpty(&self)
{
	return self.size == 0;
}

// Splits the String into a slice, based on a delimiter and an index
fn String? AllocString.split(&self, String delimiters, sz index)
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

	if (i >= self.size - 1 && block == index)
	{
		return (String)self.buffer[start:self.size - start];
	}

	return NOT_FOUND~;
}

// Splits the String into a new string, based on delimiters and an index
// The user of this function is in charge of the memory of the new String.
fn AllocString? AllocString.splitToString(&self, String delimiters, sz index)
{
	String block = self.split(delimiters, index)!;
	return initWithContents(self.allocator, block);
}

// Clears the contents of the String but leaves the capacity
fn void AllocString.clear(&self)
{
	foreach (&c : self.buffer)
	{
		*c = 0;
	}
	self.size = 0;
}

// Converts all (ASCII) uppercase letters to lowercase
fn void AllocString.toLowercase(&self)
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
fn void AllocString.toUppercase(&self)
{
	sz i = 0;
	while (i < self.size)
	{
		sz charSize = utf8_utils::getUTF8Size(self.buffer[i]);
		if (charSize == 1) self.buffer[i] = self.buffer[i].to_upper();
		i += charSize;
	}
}

// Creates a String from a given range
// User is responsible for managing the new String
fn AllocString? AllocString.substr(&self, sz start, sz end)
{
	AllocString result;
	result.init(self.allocator);

	if (try rStart = utf8_utils::getIndex(self.buffer[:self.size], start, true))
	{
		if (try rEnd = utf8_utils::getIndex(self.buffer[:self.size], end, true))
		{
			if (rEnd < rStart || rEnd > self.size) return INVALID_RANGE~;
			result.append((String)self.buffer[rStart:rEnd - rStart]);
		}
	}

	return result;
}

fn bool AllocString.starts_with(&self, String literal)
{
	return self.str().starts_with(literal);
}

fn bool AllocString.ends_with(&self, String literal)
{
	return self.str().ends_with(literal);
}

// Replaces every occurrence of needle. Returns true if anything was replaced.
fn bool AllocString.replace(&self, String needle, String replacement)
{
	if (self.size == 0 || needle.len == 0) return false;

	bool replacedAny = false;

	@pool()
	{
		String original = self.str().tcopy();
		String replaced = original.treplace(needle, replacement);
		if (replaced != original)
		{
			self.set(replaced);
			replacedAny = true;
		}
	};

	return replacedAny;
}

// ----------------------------------------------------------------
// Iteration

struct AllocStringIterator
{
	AllocString* string;
	sz index;
}

fn String? AllocStringIterator.next(&self)
{
	if (self.index == self.string.size) return NO_MORE_ELEMENT~;
	sz i = self.index;
	self.index += utf8_utils::getUTF8Size(self.string.buffer[i]);
	return (String)self.string.buffer[i:self.index - i];
}

// Iterates over and returns the next N characters. Added for Basis.
fn String? AllocStringIterator.nextN(&self, sz n)
{
	if (self.index + n - 1 >= self.string.size) return NO_MORE_ELEMENT~;
	sz i = self.index;
	for (sz j = 0; j < n; ++j)
	{
		self.index += utf8_utils::getUTF8Size(self.string.buffer[i + j]);
	}
	return (String)self.string.buffer[i:self.index - i];
}

fn AllocStringIterator AllocString.iterator(&self)
{
	return { .string = self, .index = 0 };
}
