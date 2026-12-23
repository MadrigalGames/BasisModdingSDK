// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::components::timbre_event_script_component;
import basis;
import basis::angelscript;
import basis::angelscript::script_code;
import basis::exposed_properties;
import byprod::components::timbre_event_component;

struct TimbreEventScriptComponent @Component("timbre.TimbreEventScriptComponent")
{
	GameObjectComponent context;

	TimbreEventComponent* eventComponent; // Null on the server.

	PropagatedAction playAction;
	PropagatedAction stopAction;
	PropagatedAction stopViaSignalAction;

	ScriptCode scriptCode @ExposedScriptCode(Template.SCRIPT, "");
}

//----------------------------------------------------

fn void TimbreEventScriptComponent.registerAngelScript(TimbreEventScriptComponent* selfDummy, ComponentRegistration reg)
{
	reg.registerComponentType("TimbreEventScriptComponent");

	reg.registerComponentMethod("void playEvent()", fn void(IntPtr _self) {
		angelscript::getComponentSelf{TimbreEventScriptComponent}(_self).playEvent();
	});
	reg.registerComponentMethod("void stopEvent()", fn void(IntPtr _self) {
		angelscript::getComponentSelf{TimbreEventScriptComponent}(_self).stopEvent();
	});
	reg.registerComponentMethod("void stopEventViaSignal()", fn void(IntPtr _self) {
		angelscript::getComponentSelf{TimbreEventScriptComponent}(_self).stopEventViaSignal();
	});
}

//----------------------------------------------------

fn void TimbreEventScriptComponent.init(&self, GameObjectComponent context)
{
	self.context = context;

	self.playAction.init(&self.context, "playAction", true, false);
	self.stopAction.init(&self.context, "stopAction", true, false);
	self.stopViaSignalAction.init(&self.context, "stopViaSignalAction", true, false);

	self.scriptCode.init(context.allocator);
}

fn void TimbreEventScriptComponent.onObjectCreated(&self)
{
	GameObjectPtr go = self.context.getGameObject();
	self.eventComponent = go.getComponent(TimbreEventComponent);

	self.setupCallbacks();
}

fn void TimbreEventScriptComponent.destroy(&self)
{
	self.tearDownCallbacks();

	self.scriptCode.deinit();
	self.playAction.deinit();
	self.stopAction.deinit();
	self.stopViaSignalAction.deinit();
}

fn void TimbreEventScriptComponent.tick(&self, float tickDeltaTime)
{
	self.context.callScriptOnTick(tickDeltaTime);
}

fn void TimbreEventScriptComponent.beforeHotReload(&self)
{
	self.tearDownCallbacks();
}

fn void TimbreEventScriptComponent.afterHotReload(&self)
{
	self.setupCallbacks();
}

//----------------------------------------------------

fn void TimbreEventScriptComponent.setupCallbacks(&self)
{
	self.playAction.setActionFiredCallback(self, &TimbreEventScriptComponent.onPlayActionFired);
	self.stopAction.setActionFiredCallback(self, &TimbreEventScriptComponent.onStopActionFired);
	self.stopViaSignalAction.setActionFiredCallback(self, &TimbreEventScriptComponent.onStopViaSignalActionFired);
}

fn void TimbreEventScriptComponent.tearDownCallbacks(&self)
{
	self.playAction.clearActionFiredCallback();
	self.stopAction.clearActionFiredCallback();
	self.stopViaSignalAction.clearActionFiredCallback();
}

fn void TimbreEventScriptComponent.onPlayActionFired(&self, bool localChange, double valueTime)
{
	if (self.eventComponent) self.eventComponent.playEvent();
}

fn void TimbreEventScriptComponent.onStopActionFired(&self, bool localChange, double valueTime)
{
	if (self.eventComponent) self.eventComponent.stopEvent();
}

fn void TimbreEventScriptComponent.onStopViaSignalActionFired(&self, bool localChange, double valueTime)
{
	if (self.eventComponent) self.eventComponent.stopEventViaSignal();
}

//----------------------------------------------------

// Script API:

fn void TimbreEventScriptComponent.playEvent(&self)
{
	self.playAction.fire();
}

fn void TimbreEventScriptComponent.stopEvent(&self)
{
	self.stopAction.fire();
}

fn void TimbreEventScriptComponent.stopEventViaSignal(&self)
{
	self.stopViaSignalAction.fire();
}
