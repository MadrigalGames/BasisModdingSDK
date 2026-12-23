// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::debug_overlay;
import basis;
import basis::bindings;
import basis::delegate;
import std::collections::list;

alias ImGuiCallback = VoidDelegate0;
alias ImGuiCallbackID = int;

//----------------------------------------------------
// State management
//----------------------------------------------------

struct ImGuiCallbackEntry
{
	ImGuiCallbackID id;
	ImGuiCallback cb;
}

struct GlobalData
{
	List{ImGuiCallbackEntry} imGuiMenuBarCallbacks;
	ImGuiCallbackID nextImGuiMenuBarCallbackID;

	List{ImGuiCallbackEntry} imGuiCallbacks;
	ImGuiCallbackID nextImGuiCallbackID;
}

fn void init()
{
	basis::g.debug_overlay.imGuiMenuBarCallbacks.init(basis::g.allocator);
	basis::g.debug_overlay.imGuiCallbacks.init(basis::g.allocator);
}

fn void deinit()
{
	basis::g.debug_overlay.imGuiMenuBarCallbacks.free();
	basis::g.debug_overlay.imGuiCallbacks.free();
}

//----------------------------------------------------
// Public interface
//----------------------------------------------------

fn bool isVisible()
{
	return api::debugOverlay_isVisible() == 1;
}

fn ImGuiCallbackID registerImGuiMenuBarCallback(ImGuiCallback cb)
{
	GlobalData* g = &basis::g.debug_overlay;

	if (g.imGuiMenuBarCallbacks.len() == 0)
	{
		api::debugOverlay_setImGuiMenuBarCallbackEnabled(basis::getLibCppPtr(), 1);
	}

	ImGuiCallbackID id = g.nextImGuiMenuBarCallbackID;
	ImGuiCallbackEntry entry = { .id = id, .cb = cb };
	g.imGuiMenuBarCallbacks.push(entry);
	++g.nextImGuiMenuBarCallbackID;
	return id;
}

fn void unregisterImGuiMenuBarCallback(ImGuiCallbackID id)
{
	GlobalData* g = &basis::g.debug_overlay;

	removeCallback(&g.imGuiMenuBarCallbacks, id);

	if (g.imGuiMenuBarCallbacks.len() == 0)
	{
		api::debugOverlay_setImGuiMenuBarCallbackEnabled(basis::getLibCppPtr(), 0);
	}
}

fn ImGuiCallbackID registerImGuiCallback(ImGuiCallback cb)
{
	GlobalData* g = &basis::g.debug_overlay;

	if (g.imGuiCallbacks.len() == 0)
	{
		api::debugOverlay_setImGuiCallbackEnabled(basis::getLibCppPtr(), 1);
	}

	ImGuiCallbackID id = g.nextImGuiCallbackID;
	ImGuiCallbackEntry entry = { .id = id, .cb = cb };
	g.imGuiCallbacks.push(entry);
	++g.nextImGuiCallbackID;
	return id;
}

fn void unregisterImGuiCallback(ImGuiCallbackID id)
{
	GlobalData* g = &basis::g.debug_overlay;

	removeCallback(&g.imGuiCallbacks, id);

	if (g.imGuiCallbacks.len() == 0)
	{
		api::debugOverlay_setImGuiCallbackEnabled(basis::getLibCppPtr(), 0);
	}
}

fn void debugTrace(String fmt, args...) @format(0)
{
	@pool()
	{
		String text = string::tformat(fmt, ...args);
		api::debugOverlay_debugTrace(text.ptr, (uint)text.len);
	};
}

fn void debugWarning(String fmt, args...) @format(0)
{
	@pool()
	{
		String text = string::tformat(fmt, ...args);
		api::debugOverlay_debugWarning(text.ptr, (uint)text.len);
	};
}

fn bool areDebugObjectWindowKeysPressed()
{
	return api::debugOverlay_areDebugObjectWindowKeysPressed() == 1;
}

fn void showDebugActionAtPosition(Vec3 position, Vec3 surfaceNormal)
{
	api::debugOverlay_showDebugActionAtPosition(&position, &surfaceNormal);
}

fn void addDebugSpawnableObjectType(String objectType, float distanceFromSurface)
{
	InteropString interopType = basis::toInteropString(objectType);
	api::debugOverlay_addDebugSpawnableObjectType(&interopType, distanceFromSurface);
}

fn void removeCallback(List{ImGuiCallbackEntry}* callbacks, ImGuiCallbackID id) @local
{
	foreach (i, entry : *callbacks)
	{
		if (entry.id == id)
		{
			callbacks.remove_at(i);
			return;
		}
	}
}

//----------------------------------------------------
// Don't call these directly.
//----------------------------------------------------

fn void _runImGuiMenuBarCallbacks()
{
	foreach (entry : basis::g.debug_overlay.imGuiMenuBarCallbacks)
	{
		entry.cb.call();
	}
}

fn void _runImGuiCallbacks()
{
	foreach (entry : basis::g.debug_overlay.imGuiCallbacks)
	{
		entry.cb.call();
	}
}
