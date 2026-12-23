// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::video_image;
import basis;
import goofy;
import goofy::bindings;
import goofy::nvg;

struct VideoImagePtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

fn VideoImagePtr newVideoImage()
{
	return { .cppPtr = api::goofyVideoImage_newVideoImage(), .ownsMemory = true };
}

fn void VideoImagePtr.deinit(&self)
{
	if (self.ownsMemory)
	{
		api::goofyVideoImage_deleteVideoImage(self.cppPtr);
	}

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool VideoImagePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn bool VideoImagePtr.open(&self, NVGContextPtr ctxt, String relativePath)
{
	InteropString interopPath = basis::toInteropString(relativePath);
	return api::goofyVideoImage_open(self.cppPtr, ctxt.cppPtr, &interopPath) == 1;
}

fn void VideoImagePtr.close(&self)
{
	api::goofyVideoImage_close(self.cppPtr);
}

fn void VideoImagePtr.play(&self)
{
	api::goofyVideoImage_play(self.cppPtr);
}

fn void VideoImagePtr.pause(&self)
{
	api::goofyVideoImage_pause(self.cppPtr);
}

fn void VideoImagePtr.stop(&self)
{
	api::goofyVideoImage_stop(self.cppPtr);
}

fn void VideoImagePtr.setLooping(&self, bool looping)
{
	api::goofyVideoImage_setLooping(self.cppPtr, looping ? 1 : 0);
}

fn void VideoImagePtr.update(&self, float deltaTime)
{
	api::goofyVideoImage_update(self.cppPtr, deltaTime);
}

fn int VideoImagePtr.getImage(&self)
{
	return api::goofyVideoImage_getImage(self.cppPtr);
}

fn float VideoImagePtr.getWidth(&self)
{
	return api::goofyVideoImage_getWidth(self.cppPtr);
}

fn float VideoImagePtr.getHeight(&self)
{
	return api::goofyVideoImage_getHeight(self.cppPtr);
}
