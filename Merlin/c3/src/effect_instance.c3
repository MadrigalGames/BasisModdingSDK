// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::effect_instance;
import basis;
import merlin;
import merlin::bindings;

struct EffectInstancePtr
{
	CppPtr cppPtr;
}

fn bool EffectInstancePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void EffectInstancePtr.release(&self)
{
	merlin::bindings::api::effectInstance_release(self.cppPtr);
}

fn void EffectInstancePtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

fn void EffectInstancePtr.releaseWhenFinished(&self)
{
	merlin::bindings::api::effectInstance_releaseWhenFinished(self.cppPtr);
}

fn void EffectInstancePtr.releaseWhenFinishedAndZero(&self)
{
	merlin::bindings::api::effectInstance_releaseWhenFinished(self.cppPtr);
	self.cppPtr = 0;
}

fn void EffectInstancePtr.setTransform(&self, Mat43 worldTransform)
{
	merlin::bindings::api::effectInstance_setTransform(self.cppPtr, &worldTransform);
}

fn EffectInstanceState EffectInstancePtr.getState(&self)
{
	return (EffectInstanceState)merlin::bindings::api::effectInstance_getState(self.cppPtr);
}

fn void EffectInstancePtr.start(&self)
{
	merlin::bindings::api::effectInstance_start(self.cppPtr);
}

fn void EffectInstancePtr.pause(&self)
{
	merlin::bindings::api::effectInstance_pause(self.cppPtr);
}

fn void EffectInstancePtr.stop(&self)
{
	merlin::bindings::api::effectInstance_stop(self.cppPtr);
}

fn void EffectInstancePtr.stopEmitting(&self)
{
	merlin::bindings::api::effectInstance_stopEmitting(self.cppPtr);
}

fn void EffectInstancePtr.setIntParameter(&self, ParameterIndex index, int value)
{
	merlin::bindings::api::effectInstance_setIntParameter(self.cppPtr, index, value);
}

fn void EffectInstancePtr.setFloatParameter(&self, ParameterIndex index, float value)
{
	merlin::bindings::api::effectInstance_setFloatParameter(self.cppPtr, index, value);
}

fn void EffectInstancePtr.setVectorParameter(&self, ParameterIndex index, Vec4 value)
{
	merlin::bindings::api::effectInstance_setVectorParameter(self.cppPtr, index, &value);
}

fn void EffectInstancePtr.setTickInPartialSimulation(&self, bool tickInPartial)
{
	merlin::bindings::api::effectInstance_setTickInPartialSimulation(self.cppPtr, tickInPartial ? 1 : 0);
}
