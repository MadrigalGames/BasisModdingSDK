// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis;

// Unrecoverable errors. Unlike the asserts these stay in final builds.

macro void fatalError()
{
	showAssertMessage("Fatal error.", $$FILE, $$FUNC, $$LINE);
}

macro void fatalErrorWithMessage(String message)
{
	showAssertMessage(message, $$FILE, $$FUNC, $$LINE);
}

macro void fatalErrorWithFormat(String fmt, ...)
{
	char[1024] buffer;
	showAssertMessage(formatTruncated(buffer[..], fmt, ...$vaarg), $$FILE, $$FUNC, $$LINE);
}
