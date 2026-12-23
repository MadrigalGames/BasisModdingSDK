// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::network;
import basis;

const int SINGLE_PLAYER_HOST_ID = 1;
const int SERVER_HOST_ID = 0;
const int UNSET_HOST_ID = -1;
const int ALL_JOINED_CLIENTS_HOST_ID = -2;
const int LOBBY_SERVER_HOST_ID = -3;

alias RPCFunctionID = int;
alias RPCCallCounter = char;
alias RPCChannelID = ushort;

// The first RPC channel which is available for the game to use.
const RPCChannelID FIRST_GAME_RPC_CHANNEL = 1000;

alias PipeID = ulong;

alias RPCResult = void; // The return type of an RPC with out parameters.
alias RPCVoid = void; // The return type of an RPC without out parameters.

constset NetworkMessageType : char
{
	NONE = 0,
	RPC = 1,
	INPUT = 2,
	PIPE = 3,
}

constset PipeDirection : int
{
	SERVER_TO_CLIENT = 0,
	// TODO: Some day we will support these too...
	// CLIENT_TO_SERVER,
	// BIDIRECTIONAL,
}

alias OnRPCReceivedFn = fn void(char* data, usz dataLength, CppPtr peerCppPtr, IntPtr userData);
