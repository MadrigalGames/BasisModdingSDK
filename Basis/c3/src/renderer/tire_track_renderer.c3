// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::tire_track_renderer;
import basis;
import basis::bindings;

alias TireID = uint;
alias StaticTireTrackID = uint;

struct TireTrackRendererPtr
{
	CppPtr cppPtr;
}

fn void TireTrackRendererPtr.clear(&self)
{
	api::tireTrackRenderer_clear(self.cppPtr);
}

//----------------------------------------------------
// Dynamic tracks

fn TireID TireTrackRendererPtr.registerTire(&self, float width, bool isRightSideTire, uint tireType)
{
	return api::tireTrackRenderer_registerTire(self.cppPtr, width, isRightSideTire, tireType);
}

fn void TireTrackRendererPtr.unregisterTire(&self, TireID id)
{
	api::tireTrackRenderer_unregisterTire(self.cppPtr, id);
}

fn void TireTrackRendererPtr.beginTireTrack(&self, TireID id)
{
	api::tireTrackRenderer_beginTireTrack(self.cppPtr, id);
}

fn void TireTrackRendererPtr.endTireTrack(&self, TireID id)
{
	api::tireTrackRenderer_endTireTrack(self.cppPtr, id);
}

fn void TireTrackRendererPtr.updateTireTrack(&self, TireID id, Vec3 contactPosition, Vec3 movementDirection, float longitudinalSlip, float lateralSlip, Vec3 groundNormal)
{
	api::tireTrackRenderer_updateTireTrack(self.cppPtr, id, &contactPosition, &movementDirection, longitudinalSlip, lateralSlip, &groundNormal);
}

//----------------------------------------------------
// Static tracks

fn StaticTireTrackID TireTrackRendererPtr.beginStaticTireTrack(&self, float width, bool isRightSideTire, uint tireType)
{
	return api::tireTrackRenderer_beginStaticTireTrack(self.cppPtr, width, isRightSideTire, tireType);
}

fn void TireTrackRendererPtr.addPointToStaticTireTrack(&self, StaticTireTrackID id, Vec3 contactPosition, Vec3 movementDirection, float longitudinalSlip, float lateralSlip, Vec3 groundNormal, float alpha)
{
	api::tireTrackRenderer_addPointToStaticTireTrack(self.cppPtr, id, &contactPosition, &movementDirection, longitudinalSlip, lateralSlip, &groundNormal, alpha);
}

fn void TireTrackRendererPtr.endStaticTireTrack(&self, StaticTireTrackID id)
{
	api::tireTrackRenderer_endStaticTireTrack(self.cppPtr, id);
}

fn void TireTrackRendererPtr.removeStaticTireTrack(&self, StaticTireTrackID id)
{
	api::tireTrackRenderer_removeStaticTireTrack(self.cppPtr, id);
}
