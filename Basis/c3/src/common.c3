// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::common;
import basis;
import basis::delegate;

constset ResultCode : int
{
	NONE = -1,
	DEFAULT = 0,
	SUCCESS = 1,
	ERROR_NETWORK = 2,
	ERROR_CREATING_HOST = 3,
	ERROR_CONNECTING = 4,
	ERROR_THREADING = 5,
	ERROR_NOT_FOUND = 6,
	ERROR_GENERIC = 7,
	ERROR_PASSWORD = 8,
	ERROR_ALREADY_EXISTS = 9,
	ERROR_NAT_PUNCH_THROUGH = 10,
	ERROR_SERVER_FULL = 11,
	ERROR_SCRIPT_COMPILATION = 12,
	ERROR_IO_READ = 13,
	ERROR_IO_WRITE = 14,
	USER_CANCELLED = 15,
}

alias CompletionCallback = VoidDelegate1{ResultCode};
