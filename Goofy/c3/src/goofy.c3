// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy;
import basis;
import goofy::global_data;

goofy::global_data::LibraryGlobalData* g;

// Enums:

constset UIFitMode : uint
{
	FILL = 0, // The UI will fill the entire screen, getting stretched if needed.
	CONTAIN = 1, // The UI will maintain its aspect ratio and will be scaled to fit inside the screen.
	//COVER = 2, // The UI will maintain its aspect ratio and will be clipped if needed.
}

constset UIPositionType : uint
{
	UNKNOWN = 0,
	ABSOLUTE = 1,
	RELATIVE = 2,
}

constset UIWidgetType : uint
{
	UNKNOWN = 0,
	BUTTON = 1,
	RECTANGLE = 2,
	LABEL = 3,
	CANVAS = 4,
	IMAGE_BOX = 5,
	VERTICAL_STACK = 6,
	VIDEO_PLAYER = 7,
	SPIN_BOX = 8,
	USER_WIDGET = 9,
}

constset UINavDirection : uint
{
	UP = 0,
	DOWN = 1,
	LEFT = 2,
	RIGHT = 3,

	COUNT = 4,
}

constset UIWidgetStateFlags : inline uint
{
	NONE = 0,
	FOCUSED = (1 << 0),
	PRESSED = (1 << 1),
	PRESSED2 = (1 << 2), // Eg. for widgets that have multiple buttons.
	DISABLED = (1 << 3),
}

constset UIEvent : uint
{
	NONE = 0,
	FOCUS_MOVED = 1,
	FOCUS_MOVED_BY_USER_INPUT = 2,
	BUTTON_CLICKED = 3,
	UI_LANGUAGE_CHANGED = 4,

	// Nav dir events are only raised if setRaiseNavDirEvents(true) has been called on the UI view.
	NAV_DIR = 5, // Dir = event args int0

	// Mouse events are only raised if setRaiseMouseEvents(true) has been called on the UI view.
	MOUSE_MOVED = 6, // x = event args float0, y = event args float1
	MOUSE_PRESSED = 7, // button = event args int0, x = event args float0, y = event args float1
	MOUSE_RELEASED = 8, // button = event args int0, x = event args float0, y = event args float1
	MOUSE_WHEEL_MOVED = 9, // amount = event args float0

	// Raised by spin box widgets when the user changes the selected value via input
	// (mouse, keyboard, gamepad). Not raised on programmatic setSelectedValue calls.
	SPIN_BOX_VALUE_CHANGED = 10,

	// More...

	COUNT = 11,
}

struct UIEventArgs
{
	float float0;
	float float1;
	int int0;
	int int1;
}

const UIEventArgs EMPTY_EVENT_ARGS = { 0.0f, 0.0f, 0, 0 };

constset UIPivot : uint
{
	UP_LEFT = 0,
	UP_RIGHT = 1,
	UP_CENTER = 2,
	DOWN_LEFT = 3,
	DOWN_RIGHT = 4,
	DOWN_CENTER = 5,
	CENTER_LEFT = 6,
	CENTER_RIGHT = 7,
	CENTER = 8,
}

// Keep in sync with C++!
constset LanguageID : int
{
	ENGLISH = 0,
	FRENCH = 1,
	ITALIAN = 2,
	GERMAN = 3,
	SPANISH = 4,
	SWEDISH = 5,
}

// Types:

alias FontHandle = int;
