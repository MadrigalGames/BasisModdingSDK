// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::timeline_event;
import basis;
import basis::json_helper;

alias TimelineEventEnterExitFn = fn void(TimelineEventInterface* self, bool skippingTimeline);
alias TimelineEventTickFn = fn void(TimelineEventInterface* self, float tickDeltaTime);
alias TimelineEventGetFloatFn = fn float(TimelineEventInterface* self);
alias TimelineEventGetBoolFn = fn bool(TimelineEventInterface* self);
alias TimelineEventDestroyFn = fn void(TimelineEventInterface* self);
alias TimelineEventGetTypeNameFn = fn String();
alias TimelineEventCaptureStateFn = fn String?(TimelineEventInterface* self);
alias TimelineEventRestoreStateFn = fn void?(TimelineEventInterface* self, String json, float timeIntoEvent);

struct TimelineEventVTable
{
	// These can be implemented by the event struct, if needed.
	TimelineEventEnterExitFn enter;
	TimelineEventEnterExitFn exit;
	TimelineEventTickFn tick;

	// These read the eventData member of the event struct, which needs no methods for them.
	TimelineEventGetFloatFn getStartTime;
	TimelineEventGetFloatFn getDuration;
	TimelineEventGetBoolFn isInstantaneous;

	// This must be implemented by the event struct, and should destroy it, deallocating the
	// memory as well.
	TimelineEventDestroyFn destroy;

	TimelineEventGetTypeNameFn getTypeName;

	// Null when the event struct does not support saving. The state crosses the interface as JSON text.
	TimelineEventCaptureStateFn captureState;
	TimelineEventRestoreStateFn restoreState;
}

// An event struct has a TimelineEventData member named eventData and a destroy() that frees it,
// and can implement enter(), exit() and tick().

// Save support is opt-in. An event with state to keep declares a SaveState, captureState() and
// restoreState(SaveState state, float timeIntoEvent). One with nothing to keep leaves out
// SaveState and captureState() and declares only restoreState(float timeIntoEvent), its state is
// saved as {}. An event with neither cannot be saved. restoreState() returns void?.

// The vtable is held by value, so a hot reload fixup rewrites it in place.
struct TimelineEventInterface
{
	IntPtr object;
	uint typeNameHash;
	TimelineEventVTable vTable;
}

// A negative duration makes the event instantaneous.
struct TimelineEventData
{
	float startTime;
	float duration;
	bool onClient;
}

//----------------------------------------------------

fn void TimelineEventInterface.enter(&self, bool skippingTimeline)
{
	self.vTable.enter(self, skippingTimeline);
}

fn void TimelineEventInterface.exit(&self, bool skippingTimeline)
{
	self.vTable.exit(self, skippingTimeline);
}

fn void TimelineEventInterface.tick(&self, float tickDeltaTime)
{
	self.vTable.tick(self, tickDeltaTime);
}

fn float TimelineEventInterface.getStartTime(&self)
{
	return self.vTable.getStartTime(self);
}

fn float TimelineEventInterface.getDuration(&self)
{
	return self.vTable.getDuration(self);
}

fn bool TimelineEventInterface.isInstantaneous(&self)
{
	return self.vTable.isInstantaneous(self);
}

fn void TimelineEventInterface.destroy(&self)
{
	self.vTable.destroy(self);
}

// The string points into the game library, so do not keep it across a hot reload.
fn String TimelineEventInterface.getTypeName(&self)
{
	return self.vTable.getTypeName();
}

fn bool TimelineEventInterface.supportsSaving(&self)
{
	return self.vTable.captureState != null;
}

// The event's SaveState as JSON, in temp memory.
fn String? TimelineEventInterface.captureState(&self)
{
	return self.vTable.captureState(self);
}

// Only called for an event that was active when the state was captured. It picks up where it
// was, timeIntoEvent seconds after its start.
fn void? TimelineEventInterface.restoreState(&self, String json, float timeIntoEvent)
{
	return self.vTable.restoreState(self, json, timeIntoEvent);
}

macro TimelineEventInterface.getTyped(&self, $Type)
{
	return ($Type*)self.object;
}

//----------------------------------------------------

fn TimelineEventInterface make(EventType* event) <EventType>
{
	TimelineEventInterface iface = {
		.object = (IntPtr)event,
		.typeNameHash = typeinfo::getNameHashFromType{EventType}(),
	};
	setupVTable{EventType}(&iface.vTable);
	return iface;
}

// Re-points the vtable of an event of the given type, after a hot reload.
fn void fixupVTable(TimelineEventInterface* iface) <EventType>
{
	if (iface.typeNameHash == typeinfo::getNameHashFromType{EventType}())
	{
		setupVTable{EventType}(&iface.vTable);
	}
}

// See TimelineEventInterface for what an event struct implements.
fn void setupVTable(TimelineEventVTable* vTable) <EventType>
{
	$assert !$defined(EventType.captureState) || $defined(EventType.restoreState)
		: "A timeline event with captureState must also declare restoreState.";

	vTable.enter = fn void(TimelineEventInterface* self, bool skippingTimeline) {
		$if $defined(EventType.enter):
			((EventType*)self.object).enter(skippingTimeline);
		$endif
	};
	vTable.exit = fn void(TimelineEventInterface* self, bool skippingTimeline) {
		$if $defined(EventType.exit):
			((EventType*)self.object).exit(skippingTimeline);
		$endif
	};
	vTable.tick = fn void(TimelineEventInterface* self, float tickDeltaTime) {
		$if $defined(EventType.tick):
			((EventType*)self.object).tick(tickDeltaTime);
		$endif
	};

	vTable.getStartTime = fn float(TimelineEventInterface* self) {
		return ((EventType*)self.object).eventData.startTime;
	};
	vTable.getDuration = fn float(TimelineEventInterface* self) {
		return ((EventType*)self.object).eventData.duration;
	};
	vTable.isInstantaneous = fn bool(TimelineEventInterface* self) {
		return ((EventType*)self.object).eventData.duration < 0.0f;
	};

	vTable.destroy = fn void(TimelineEventInterface* self) {
		((EventType*)self.object).destroy();
	};

	vTable.getTypeName = fn String() {
		return EventType::name;
	};

	$switch:
		$case $defined(EventType.captureState):
			vTable.captureState = fn String?(TimelineEventInterface* self) {
				DString out;
				out.tinit();
				json_helper::write{SaveStateOf{EventType}}(&out, ((EventType*)self.object).captureState())!;
				return out.str_view();
			};
			vTable.restoreState = fn void?(TimelineEventInterface* self, String json, float timeIntoEvent) {
				SaveStateOf{EventType} state = json_helper::read{SaveStateOf{EventType}}(tmem, json)!;
				((EventType*)self.object).restoreState(state, timeIntoEvent)!;
			};
		$case $defined(EventType.restoreState):
			vTable.captureState = fn String?(TimelineEventInterface* self) {
				return "{}";
			};
			vTable.restoreState = fn void?(TimelineEventInterface* self, String json, float timeIntoEvent) {
				((EventType*)self.object).restoreState(timeIntoEvent)!;
			};
		$default:
			vTable.captureState = null;
			vTable.restoreState = null;
	$endswitch
}
