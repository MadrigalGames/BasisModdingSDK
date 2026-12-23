// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::logger;
import basis;

enum LogEntryType : char
{
	INFO,
	WARNING,
	ERROR,
}

alias LogFunc = VoidDelegate2{String, LogEntryType};

// Messages are formatted in temp memory and only when a log function is set.
struct Logger
{
	LogFunc logFunc;
}

fn void Logger.log(&self, String fmt, args...) @format(1)
{
	self.logWithType(LogEntryType.INFO, fmt, ...args);
}

fn void Logger.logWithType(&self, LogEntryType entryType, String fmt, args...) @format(2)
{
	if (!self.logFunc.isBound()) return;

	@pool()
	{
		self.logFunc.call(string::tformat(fmt, ...args), entryType);
	};
}
