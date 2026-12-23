// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis;
import basis::bindings;
import std::io @norecurse;

$featdef BASIS_ASSERTS_ENABLED;

// Engine asserts, only compiled in with BASIS_ASSERTS_ENABLED (including the condition which is lazily evaluated).

macro void @assert(#exp)
{
	$if $feat(BASIS_ASSERTS_ENABLED):
		if (!(#exp)) showAssertMessage("Assert failed.", $$FILE, $$FUNC, $$LINE);
	$endif
}

macro void @assertd(#exp, #message)
{
	$if $feat(BASIS_ASSERTS_ENABLED):
		if (!(#exp)) showAssertMessage(#message, $$FILE, $$FUNC, $$LINE);
	$endif
}

macro void @assertf(#exp, String fmt, ...)
{
	$if $feat(BASIS_ASSERTS_ENABLED):
		if (!(#exp))
		{
			char[1024] buffer;
			showAssertMessage(formatTruncated(buffer[..], fmt, ...$vaarg), $$FILE, $$FUNC, $$LINE);
		}
	$endif
}

//----------------------------------------------------

fn void showAssertMessage(String message, String file, String function, int line)
{
	char[2048] buffer;
	String text = formatTruncated(buffer[..], "Assertion failed: '%s'\r\n\r\nFile: %s:%d\r\n\r\nFunction: %s", message, file, line, function);

	// Without an engine, eg. when running `c3c test`, there is no dialog to show.
	if (!basis::bindings::api::core_isBound())
	{
		abort("%s", text);
	}

	InteropString interopMessage = basis::toInteropString(text);
	InteropString interopCaption = basis::toInteropString("Assert failed");
	int returnCode = basis::bindings::api::core_showAssertDialog(&interopMessage, &interopCaption);

	// 1 = Exit, 2 = Break, 3 = Continue, 4 = Ignore.
	// Exit never gets here, since it is handled on the C++ side.
	if (returnCode == 2) breakpoint();
}

//----------------------------------------------------

struct TruncatingOutput @local
{
	char[] buffer;
	sz len;
	bool truncated;
}

// Formats into buffer without allocating. Text that does not fit is cut off and the
// end of the buffer is replaced with "...", so the assert path can never fail itself.
fn String formatTruncated(char[] buffer, String fmt, args...) @format(1)
{
	TruncatingOutput output = { .buffer = buffer };

	Formatter formatter;
	formatter.init(fn void?(void* data, char c) {
		TruncatingOutput* out = data;
		if (out.len < out.buffer.len)
		{
			out.buffer[out.len] = c;
			out.len++;
		}
		else
		{
			out.truncated = true;
		}
	}, &output);

	(void)formatter.vprintf(fmt, args);

	if (output.truncated && buffer.len >= 3)
	{
		for (sz i = buffer.len - 3; i < buffer.len; ++i) buffer[i] = '.';
	}

	return (String)buffer[:output.len];
}
