// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::effect_description;
import basis;
import merlin;
import merlin::bindings;

struct EffectDescriptionPtr
{
	CppPtr cppPtr;
}

fn bool EffectDescriptionPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn EffectInstancePtr EffectDescriptionPtr.createInstance(&self, Mat43 worldTransform, bool autoStart)
{
	EffectInstancePtr instance = {
		.cppPtr = merlin::bindings::api::effectDescription_createInstance(self.cppPtr, &worldTransform, autoStart ? 1 : 0)
	};
	return instance;
}

fn ParameterIndex EffectDescriptionPtr.getParameterIndex(&self, String name)
{
	InteropString interopName = basis::toInteropString(name);
	return merlin::bindings::api::effectDescription_getParameterIndex(self.cppPtr, &interopName);
}
