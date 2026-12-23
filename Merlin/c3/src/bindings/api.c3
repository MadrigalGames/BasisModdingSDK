// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module merlin::bindings::api;
import basis;
import merlin::bindings @public;

// Public wrappers over the generated function pointers, which are @private.

//----------------------------------------------------

// class MerlinManager

fn CppPtr merlinManager_loadEffect(InteropString* resourcePath)
{
	$if env::WASM:
		return merlin::bindings::merlinManager_loadEffect_WASM(resourcePath.ptr, resourcePath.len);
	$else
		return (CppPtr)merlin::bindings::funcPtr_MerlinManager_loadEffect(resourcePath);
	$endif
}

//----------------------------------------------------

// class EffectDescription

fn CppPtr effectDescription_createInstance(CppPtr cppPtr, InteropMat43* worldTransform, int autoStart)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectDescription_createInstance is not implemented for wasm.");
		return 0;
	$else
		return (CppPtr)merlin::bindings::funcPtr_EffectDescription_createInstance((uptr)cppPtr, worldTransform, autoStart);
	$endif
}

fn char effectDescription_getParameterIndex(CppPtr cppPtr, InteropString* parameterName)
{
	$if env::WASM:
		return merlin::bindings::effectDescription_getParameterIndex_WASM(cppPtr, parameterName.ptr, parameterName.len);
	$else
		return merlin::bindings::funcPtr_EffectDescription_getParameterIndex((uptr)cppPtr, parameterName);
	$endif
}

//----------------------------------------------------

// class EffectInstance

fn void effectInstance_release(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_release is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_release((uptr)cppPtr);
	$endif
}

fn void effectInstance_releaseWhenFinished(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_releaseWhenFinished is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_releaseWhenFinished((uptr)cppPtr);
	$endif
}

fn void effectInstance_setTransform(CppPtr cppPtr, InteropMat43* worldTransform)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_setTransform is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_setTransform((uptr)cppPtr, worldTransform);
	$endif
}

fn uint effectInstance_getState(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_getState is not implemented for wasm.");
		return 0;
	$else
		return merlin::bindings::funcPtr_EffectInstance_getState((uptr)cppPtr);
	$endif
}

fn void effectInstance_start(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_start is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_start((uptr)cppPtr);
	$endif
}

fn void effectInstance_pause(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_pause is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_pause((uptr)cppPtr);
	$endif
}

fn void effectInstance_stop(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_stop is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_stop((uptr)cppPtr);
	$endif
}

fn void effectInstance_stopEmitting(CppPtr cppPtr)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_stopEmitting is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_stopEmitting((uptr)cppPtr);
	$endif
}

fn void effectInstance_setIntParameter(CppPtr cppPtr, char index, int parameter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_setIntParameter is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_setIntParameter((uptr)cppPtr, index, parameter);
	$endif
}

fn void effectInstance_setFloatParameter(CppPtr cppPtr, char index, float parameter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_setFloatParameter is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_setFloatParameter((uptr)cppPtr, index, parameter);
	$endif
}

fn void effectInstance_setVectorParameter(CppPtr cppPtr, char index, InteropVec4* parameter)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_setVectorParameter is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_setVectorParameter((uptr)cppPtr, index, parameter);
	$endif
}

fn void effectInstance_setTickInPartialSimulation(CppPtr cppPtr, int tickInPartial)
{
	$if env::WASM:
		basis::fatalErrorWithMessage("effectInstance_setTickInPartialSimulation is not implemented for wasm.");
	$else
		merlin::bindings::funcPtr_EffectInstance_setTickInPartialSimulation((uptr)cppPtr, tickInPartial);
	$endif
}
