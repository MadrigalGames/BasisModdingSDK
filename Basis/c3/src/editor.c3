// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::editor;
import basis;
import basis::bindings;

excuse EXPORT_FAILED;

fn void printInfo(String fmt, args...) @format(0)
{
	@pool()
	{
		String str = string::tformat(fmt, ...args);
		api::editor_printInfo(str.ptr, (uint)str.len);
	};
}

fn void printWarning(String fmt, args...) @format(0)
{
	@pool()
	{
		String str = string::tformat(fmt, ...args);
		api::editor_printWarning(str.ptr, (uint)str.len);
	};
}

fn void printError(String fmt, args...) @format(0)
{
	@pool()
	{
		String str = string::tformat(fmt, ...args);
		api::editor_printError(str.ptr, (uint)str.len);
	};
}

fn CameraPtr getEditorCamera()
{
	return { .cppPtr = api::editor_getEditorCamera() };
}

fn GameObjectPtr getParentObject(GameObjectPtr gameObject)
{
	return { .cppPtr = api::editor_getParentObject(gameObject.cppPtr) };
}

fn sz getDirectChildGameObjects(GameObjectPtr gameObject, CppPtr[] buffer)
{
	return (sz)api::editor_getDirectChildGameObjects(gameObject.cppPtr, buffer.ptr, (uint)buffer.len);
}

fn sz getAllChildGameObjects(GameObjectPtr gameObject, CppPtr[] buffer)
{
	return (sz)api::editor_getAllChildGameObjects(gameObject.cppPtr, buffer.ptr, (uint)buffer.len);
}

// These need to match EditorIntFlag and EditorFloatFlag in BasisEditorFlags.h.
constset IntFlag : int
{
	NONE = 0,
	TOOL_MODE = 1, // The editor's ToolMode.
	TRANSFORM_IN_WORLD_SPACE = 2, // 1 or 0.
	TRANSLATE_GIZMO_AXIS_FLIPPING_ENABLED = 3, // 1 or 0.
	DRAW_EDITOR_ICONS = 4, // 1 or 0.
	DRAW_TRIGGER_VOLUMES = 5, // A DrawTriggerVolumeFlag value.
	DRAW_LIGHT_PROBES = 6, // 1 or 0.
	SELECT_ONLY_ON_ACTIVE_LAYER = 7, // 1 or 0.
	SHOW_SELECTION_BOXES = 8, // 1 or 0.
	SHOW_WORLD_AXES = 9, // 1 or 0.
}

constset FloatFlag : int
{
	NONE = 0,
	CAMERA_SPEED = 1,
	TRANSLATE_SNAP_DISTANCE = 2,
	ROTATE_SNAP_ANGLE = 3,
}

fn int getIntFlag(IntFlag flag)
{
	return api::editor_getIntFlag((int)flag);
}

fn float getFloatFlag(FloatFlag flag)
{
	return api::editor_getFloatFlag((int)flag);
}

// This needs to match EditorDrawTriggerVolumeFlagValue in BasisEditorFlags.h.
constset DrawTriggerVolumeFlag : int
{
	NONE = 0,
	SELECTED = 1,
	ALL = 2,
}

fn DrawTriggerVolumeFlag getDrawTriggerVolumeFlag()
{
	return (DrawTriggerVolumeFlag)getIntFlag(IntFlag.DRAW_TRIGGER_VOLUMES);
}

// The editor's trigger volume menu: draw all of them, only the selected ones, or none.
fn bool shouldDrawTriggerVolume(bool selected)
{
	switch (getDrawTriggerVolumeFlag())
	{
		case DrawTriggerVolumeFlag.ALL: return true;
		case DrawTriggerVolumeFlag.SELECTED: return selected;
		default: return false;
	}
}
