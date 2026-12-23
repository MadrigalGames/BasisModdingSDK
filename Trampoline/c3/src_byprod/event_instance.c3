// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::event_instance;
import basis;
import byprod;
import byprod::bindings;

struct EventInstancePtr
{
	CppPtr cppPtr;
}

fn bool EventInstancePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void EventInstancePtr.release(&self)
{
	byprod::bindings::api::eventInstance_release(self.cppPtr);
}

fn void EventInstancePtr.releaseAndZero(&self)
{
	byprod::bindings::api::eventInstance_release(self.cppPtr);
	self.cppPtr = 0;
}

fn void EventInstancePtr.releaseWhenFinished(&self)
{
	byprod::bindings::api::eventInstance_releaseWhenFinished(self.cppPtr);
}

fn void EventInstancePtr.releaseAfterFadeOut(&self, float fadeOutDuration)
{
	byprod::bindings::api::eventInstance_releaseAfterFadeOut(self.cppPtr, fadeOutDuration);
}

fn PlaybackState EventInstancePtr.getState(&self)
{
	return (PlaybackState)byprod::bindings::api::eventInstance_getState(self.cppPtr);
}

fn void EventInstancePtr.start(&self)
{
	byprod::bindings::api::eventInstance_start(self.cppPtr);
}

fn void EventInstancePtr.pause(&self)
{
	byprod::bindings::api::eventInstance_pause(self.cppPtr);
}

fn void EventInstancePtr.unpause(&self)
{
	byprod::bindings::api::eventInstance_unpause(self.cppPtr);
}

fn void EventInstancePtr.stop(&self)
{
	byprod::bindings::api::eventInstance_stop(self.cppPtr);
}

fn void EventInstancePtr.setParameterByName(&self, String name, float value)
{
	InteropString interopName = basis::toInteropString(name);
	byprod::bindings::api::eventInstance_setParameterByName(self.cppPtr, &interopName, value);
}

fn void EventInstancePtr.setParameterByIndex(&self, uint index, float value)
{
	byprod::bindings::api::eventInstance_setParameterByIndex(self.cppPtr, index, value);
}

fn void EventInstancePtr.setWaveAssetRefParameterByName(&self, String name, uint waveAssetID)
{
	InteropString interopName = basis::toInteropString(name);
	byprod::bindings::api::eventInstance_setWaveAssetRefParameterByName(self.cppPtr, &interopName, waveAssetID);
}

fn void EventInstancePtr.setWaveAssetRefParameterByIndex(&self, uint index, uint waveAssetID)
{
	byprod::bindings::api::eventInstance_setWaveAssetRefParameterByIndex(self.cppPtr, index, waveAssetID);
}

fn void EventInstancePtr.set3DParameters(&self, Vec3 position, Vec3 linearVelocity)
{
	byprod::bindings::api::eventInstance_set3DParameters(self.cppPtr, &position, &linearVelocity);
}

fn void EventInstancePtr.sendSignal(&self, String signal)
{
	InteropString interopSignal = basis::toInteropString(signal);
	byprod::bindings::api::eventInstance_sendSignal(self.cppPtr, &interopSignal);
}

fn void EventInstancePtr.fadeIn(&self, float fadeInDuration)
{
	byprod::bindings::api::eventInstance_fadeIn(self.cppPtr, fadeInDuration);
}

fn float EventInstancePtr.getVolumeMultiplier(&self)
{
	return byprod::bindings::api::eventInstance_getVolumeMultiplier(self.cppPtr);
}

fn void EventInstancePtr.setVolumeMultiplier(&self, float volume)
{
	byprod::bindings::api::eventInstance_setVolumeMultiplier(self.cppPtr, volume);
}
