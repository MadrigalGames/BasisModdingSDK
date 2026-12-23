// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::streaming_utils;
import basis;
import basis::bindings;

constset UpdateMode : int
{
	// In this mode the engine sets the streaming position to the position of the
	// main camera every update, as long as there is a main camera.
	MAIN_CAMERA = 0,
	// In this mode the engine does not set the streaming position automatically
	// and it is up to the game to set it.
	MANUAL = 1,
}

fn void setStreamingPosition(Vec3 pos)
{
	api::streamingUtils_setStreamingPosition(&pos);
}

fn Vec3 getStreamingPosition()
{
	Vec3 pos;
	api::streamingUtils_getStreamingPosition(&pos);
	return pos;
}

fn void setStreamingPositionUpdateMode(UpdateMode mode)
{
	api::streamingUtils_setStreamingPositionUpdateMode((int)mode);
}

fn UpdateMode getStreamingPositionUpdateMode()
{
	return (UpdateMode)api::streamingUtils_getStreamingPositionUpdateMode();
}
