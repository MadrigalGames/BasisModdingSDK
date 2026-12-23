// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::displacement_effect_renderer;
import basis;
import basis::bindings;

alias DisplacementEffectID = uint;

struct DisplacementEffectRendererPtr
{
	CppPtr cppPtr;
}

fn DisplacementEffectID DisplacementEffectRendererPtr.createShockwaveEffect(&self, Vec3 position, float radius, float duration)
{
	return api::displacementEffectRenderer_createShockwaveEffect(self.cppPtr, &position, radius, duration);
}

fn DisplacementEffectID DisplacementEffectRendererPtr.createForceFieldEffect(&self, Vec3 position, float radius, float animationSpeed)
{
	return api::displacementEffectRenderer_createForceFieldEffect(self.cppPtr, &position, radius, animationSpeed);
}

fn DisplacementEffectID DisplacementEffectRendererPtr.createGravityCraneEffect(&self, Vec3 position, float radius, float animationSpeed)
{
	return api::displacementEffectRenderer_createGravityCraneEffect(self.cppPtr, &position, radius, animationSpeed);
}

fn void DisplacementEffectRendererPtr.setEffectCutoffDistance(&self, DisplacementEffectID id, float cutoffDistance)
{
	api::displacementEffectRenderer_setEffectCutoffDistance(self.cppPtr, id, cutoffDistance);
}

fn void DisplacementEffectRendererPtr.setEffectPosition(&self, DisplacementEffectID id, Vec3 position)
{
	api::displacementEffectRenderer_setEffectPosition(self.cppPtr, id, &position);
}

fn void DisplacementEffectRendererPtr.setEffectStrength(&self, DisplacementEffectID id, float strength)
{
	api::displacementEffectRenderer_setEffectStrength(self.cppPtr, id, strength);
}

fn void DisplacementEffectRendererPtr.stopEffect(&self, DisplacementEffectID id)
{
	api::displacementEffectRenderer_stopEffect(self.cppPtr, id);
}

fn void DisplacementEffectRendererPtr.killEffect(&self, DisplacementEffectID id)
{
	api::displacementEffectRenderer_killEffect(self.cppPtr, id);
}

fn void DisplacementEffectRendererPtr.killAllEffects(&self)
{
	api::displacementEffectRenderer_killAllEffects(self.cppPtr);
}
