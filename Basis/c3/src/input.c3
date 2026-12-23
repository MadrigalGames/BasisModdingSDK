// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::input;
import basis;

// These are intentionally higher than in C++, to prevent accidental overlapping.
const char FIRST_INPUT_CONTEXT_ID = 32;
const ushort FIRST_GAME_INPUT_ID = 256;

// Keep these values in sync with the C++ versions!

constset GameInputMode : inline int
{
	MOUSE_KEYBOARD = 0,
	GAMEPAD = 1,
}

constset InputType : inline int
{
	RANGE = 0,
	STATE = 1,
	ACTION = 2,
}

constset MouseButtonID : inline int
{
	BUTTON_LEFT = 0,
	BUTTON_RIGHT = 1,
	BUTTON_MIDDLE = 2,
	BUTTON3 = 3,
	BUTTON4 = 4,
	BUTTON5 = 5,
	BUTTON6 = 6,
	BUTTON7 = 7,
}

constset InputSource : inline int
{
	UNKNOWN = 0,
	MOUSE_AXIS_X = 1,
	MOUSE_AXIS_Y = 2,
	MOUSE_AXIS_Z = 3,
	MOUSE_AXIS_X_RELATIVE = 4,
	MOUSE_AXIS_Y_RELATIVE = 5,
	MOUSE_AXIS_Z_RELATIVE = 6,
	MOUSE_BUTTON = 7,
	KEYBOARD = 8,
	GAMEPAD_L_THUMB_AXIS_X = 9,
	GAMEPAD_L_THUMB_AXIS_Y = 10,
	GAMEPAD_R_THUMB_AXIS_X = 11,
	GAMEPAD_R_THUMB_AXIS_Y = 12,
	GAMEPAD_L_TRIGGER = 13,
	GAMEPAD_R_TRIGGER = 14,
	GAMEPAD_BUTTON = 15,
}

constset InputMappingFlags : inline int
{
	NONE = 0,
	BUTTON_NEG_RANGE_VALUE = 1 << 0, // When mapping a button to a range, pressing the button yields a negative range value rather than a positive.
	MOUSE_LOCKED_ONLY = 1 << 1, // For mouse input, only capture when the mouse cursor is locked.
}

constset Thumbstick : inline int
{
	LEFT = 0,
	RIGHT = 1,
}

// Keyboard scan codes
constset KeyCode : inline int
{
	KEY_UNASSIGNED = 0x00,
	KEY_ESCAPE = 0x01,
	KEY_1 = 0x02,
	KEY_2 = 0x03,
	KEY_3 = 0x04,
	KEY_4 = 0x05,
	KEY_5 = 0x06,
	KEY_6 = 0x07,
	KEY_7 = 0x08,
	KEY_8 = 0x09,
	KEY_9 = 0x0A,
	KEY_0 = 0x0B,
	KEY_MINUS = 0x0C, // - on main keyboard
	KEY_EQUALS = 0x0D,
	KEY_BACKSPACE = 0x0E,
	KEY_TAB = 0x0F,
	KEY_Q = 0x10,
	KEY_W = 0x11,
	KEY_E = 0x12,
	KEY_R = 0x13,
	KEY_T = 0x14,
	KEY_Y = 0x15,
	KEY_U = 0x16,
	KEY_I = 0x17,
	KEY_O = 0x18,
	KEY_P = 0x19,
	KEY_LBRACKET = 0x1A,
	KEY_RBRACKET = 0x1B,
	KEY_RETURN = 0x1C, // Enter on main keyboard
	KEY_LCONTROL = 0x1D,
	KEY_A = 0x1E,
	KEY_S = 0x1F,
	KEY_D = 0x20,
	KEY_F = 0x21,
	KEY_G = 0x22,
	KEY_H = 0x23,
	KEY_J = 0x24,
	KEY_K = 0x25,
	KEY_L = 0x26,
	KEY_SEMICOLON = 0x27,
	KEY_APOSTROPHE = 0x28,
	KEY_GRAVE = 0x29, // Accent Grave
	KEY_LSHIFT = 0x2A,
	KEY_BACKSLASH = 0x2B,
	KEY_Z = 0x2C,
	KEY_X = 0x2D,
	KEY_C = 0x2E,
	KEY_V = 0x2F,
	KEY_B = 0x30,
	KEY_N = 0x31,
	KEY_M = 0x32,
	KEY_COMMA = 0x33,
	KEY_PERIOD = 0x34, // . on main keyboard
	KEY_SLASH = 0x35, // / on main keyboard
	KEY_RSHIFT = 0x36,
	KEY_MULTIPLY = 0x37, // * on numeric keypad
	KEY_LALT = 0x38,
	KEY_SPACE = 0x39,
	KEY_CAPITAL = 0x3A,
	KEY_F1 = 0x3B,
	KEY_F2 = 0x3C,
	KEY_F3 = 0x3D,
	KEY_F4 = 0x3E,
	KEY_F5 = 0x3F,
	KEY_F6 = 0x40,
	KEY_F7 = 0x41,
	KEY_F8 = 0x42,
	KEY_F9 = 0x43,
	KEY_F10 = 0x44,
	KEY_NUMLOCK = 0x45,
	KEY_SCROLL = 0x46, // Scroll Lock
	KEY_NUMPAD7 = 0x47,
	KEY_NUMPAD8 = 0x48,
	KEY_NUMPAD9 = 0x49,
	KEY_SUBTRACT = 0x4A, // - on numeric keypad
	KEY_NUMPAD4 = 0x4B,
	KEY_NUMPAD5 = 0x4C,
	KEY_NUMPAD6 = 0x4D,
	KEY_ADD = 0x4E, // + on numeric keypad
	KEY_NUMPAD1 = 0x4F,
	KEY_NUMPAD2 = 0x50,
	KEY_NUMPAD3 = 0x51,
	KEY_NUMPAD0 = 0x52,
	KEY_DECIMAL = 0x53, // . on numeric keypad
	KEY_OEM_102 = 0x56,
	KEY_F11 = 0x57,
	KEY_F12 = 0x58,
	KEY_F13 = 0x64,
	KEY_F14 = 0x65,
	KEY_F15 = 0x66,
	KEY_KANA = 0x70,
	KEY_ABNT_C1 = 0x73, // / ? on Portugese (Brazilian) keyboards
	KEY_CONVERT = 0x79, // (Japanese keyboard)
	KEY_NOCONVERT = 0x7B, // (Japanese keyboard)
	KEY_YEN = 0x7D, // (Japanese keyboard)
	KEY_ABNT_C2 = 0x7E, // Numpad . on Portugese (Brazilian) keyboards
	KEY_NUMPADEQUALS = 0x8D, // = on numeric keypad (NEC PC98)
	KEY_PREVTRACK = 0x90, // Previous Track (KC_CIRCUMFLEX on Japanese keyboard)
	KEY_AT = 0x91,
	KEY_COLON = 0x92,
	KEY_UNDERLINE = 0x93,
	KEY_KANJI = 0x94,
	KEY_STOP = 0x95,
	KEY_AX = 0x96,
	KEY_UNLABELED = 0x97,
	KEY_NEXTTRACK = 0x99, // Next Track
	KEY_NUMPADENTER = 0x9C, // Enter on numeric keypad
	KEY_RCONTROL = 0x9D,
	KEY_MUTE = 0xA0, // Mute
	KEY_CALCULATOR = 0xA1, // Calculator
	KEY_PLAYPAUSE = 0xA2, // Play / Pause
	KEY_MEDIASTOP = 0xA4, // Media Stop
	KEY_VOLUMEDOWN = 0xAE, // Volume -
	KEY_VOLUMEUP = 0xB0, // Volume +
	KEY_WEBHOME = 0xB2, // Web home
	KEY_NUMPADCOMMA = 0xB3, // , on numeric keypad (NEC PC98)
	KEY_DIVIDE = 0xB5, // / on numeric keypad
	KEY_SYSRQ = 0xB7,
	KEY_RMENU = 0xB8, // Right Alt
	KEY_PAUSE = 0xC5, // Pause
	KEY_HOME = 0xC7, // Home on arrow keypad
	KEY_UP = 0xC8, // UpArrow on arrow keypad
	KEY_PGUP = 0xC9, // PgUp on arrow keypad
	KEY_LEFT = 0xCB, // LeftArrow on arrow keypad
	KEY_RIGHT = 0xCD, // RightArrow on arrow keypad
	KEY_END = 0xCF, // End on arrow keypad
	KEY_DOWN = 0xD0, // DownArrow on arrow keypad
	KEY_PGDOWN = 0xD1, // PgDn on arrow keypad
	KEY_INSERT = 0xD2, // Insert on arrow keypad
	KEY_DELETE = 0xD3, // Delete on arrow keypad
	KEY_LWIN = 0xDB, // Left Windows key
	KEY_RWIN = 0xDC, // Right Windows key
	KEY_APPS = 0xDD, // AppMenu key
	KEY_POWER = 0xDE, // System Power
	KEY_SLEEP = 0xDF, // System Sleep
	KEY_WAKE = 0xE3, // System Wake
	KEY_WEBSEARCH = 0xE5, // Web Search
	KEY_WEBFAVORITES = 0xE6, // Web Favorites
	KEY_WEBREFRESH = 0xE7, // Web Refresh
	KEY_WEBSTOP = 0xE8, // Web Stop
	KEY_WEBFORWARD = 0xE9, // Web Forward
	KEY_WEBBACK = 0xEA, // Web Back
	KEY_MYCOMPUTER = 0xEB, // My Computer
	KEY_MAIL = 0xEC, // Mail
	KEY_MEDIASELECT = 0xED, // Media Select
}

constset GamepadButton : inline int
{
	A = 1 << 0,
	B = 1 << 1,
	X = 1 << 2,
	Y = 1 << 3,
	DPAD_UP = 1 << 4,
	DPAD_DOWN = 1 << 5,
	DPAD_LEFT = 1 << 6,
	DPAD_RIGHT = 1 << 7,
	LEFT_BUMPER = 1 << 8,
	RIGHT_BUMPER = 1 << 9,
	LEFT_THUMB = 1 << 10,
	RIGHT_THUMB = 1 << 11,
	START = 1 << 12,
	BACK = 1 << 13,
}

//----------------------------------------------------

// Input contexts and IDs are passed as their plain values. Inline constsets
// (eg. a game's input context set) convert to these without casts.

fn void addGameInputContextToFront(char context)
{
	basis::bindings::api::inputManager_addGameInputContextToFront(context);
}

fn void addGameInputContextToBack(char context)
{
	basis::bindings::api::inputManager_addGameInputContextToBack(context);
}

fn bool isGameInputContextEnabled(char context)
{
	return basis::bindings::api::inputManager_isGameInputContextEnabled(context);
}

fn void removeGameInputContext(char context)
{
	basis::bindings::api::inputManager_removeGameInputContext(context);
}

// Fills contexts, a slice of an input context constset, with the first enabled input
// contexts that belong to that constset, ie. lie between its first and last value.
// Returns how many were written.
macro sz getNFirstEnabledInputContexts(contexts)
{
	char firstValue = (char)$Typeof(contexts[0])::values[0];
	char lastValue = (char)$Typeof(contexts[0])::values[$Typeof(contexts[0])::len - 1];

	char[32] buffer;
	sz contextCount = (sz)basis::bindings::api::inputManager_getNFirstEnabledInputContexts(&buffer[0], 32);
	sz count = contexts.len < contextCount ? contexts.len : contextCount;
	sz validCount = 0;

	for (sz i = 0; i < count; ++i)
	{
		if (buffer[i] >= firstValue && buffer[i] <= lastValue)
		{
			contexts[validCount] = ($Typeof(contexts[0]))buffer[i];
			validCount++;
		}
	}

	return validCount;
}

// Input contexts are reference counted. This removes all references to
// an input context, forcing the ref count to zero.
fn void forceRemoveGameInputContext(char context)
{
	while (isGameInputContextEnabled(context))
	{
		removeGameInputContext(context);
	}
}

fn bool isCursorLocked()
{
	return basis::bindings::api::inputManager_isCursorLocked();
}

fn void lockCursor()
{
	basis::bindings::api::inputManager_lockCursor();
}

fn void releaseCursor()
{
	basis::bindings::api::inputManager_releaseCursor();
}

fn GameInputMode getGameInputMode()
{
	return (GameInputMode)basis::bindings::api::inputManager_getGameInputMode();
}

fn bool isKeyPressed(KeyCode keyCode)
{
	return basis::bindings::api::inputManager_isKeyPressed((uint)keyCode);
}

fn bool isMouseButtonPressed(MouseButtonID id)
{
	return basis::bindings::api::inputManager_isMouseButtonPressed((uint)id);
}

// True if the given gamepad button is currently held on any connected gamepad. Useful for raw polling.
fn bool isGamepadButtonDown(GamepadButton button)
{
	return basis::bindings::api::inputManager_isGamepadButtonDown(button);
}

// Only reads gamepad 0 for now.
fn Vec2 getGamepadThumbstick(Thumbstick thumbstick)
{
	Vec2 value;
	basis::bindings::api::inputManager_getGamepadThumbstick(thumbstick, &value);
	return value;
}

// Drives the gamepad's two rumble motors. low = left motor (low frequency), high = right motor
// (high frequency), each 0..1. No-op when the index is not a connected gamepad.
fn void setGamepadVibration(int index, float lowFrequency, float highFrequency)
{
	basis::bindings::api::inputManager_setGamepadVibration(index, lowFrequency, highFrequency);
}

// Gets the first keyboard key currently down. Returns false if there is none. Intended for rebind capture.
fn bool getFirstPressedKey(KeyCode* keyCode)
{
	int value = basis::bindings::api::inputManager_getFirstPressedKey();
	if (value < 0) return false;
	*keyCode = (KeyCode)value;
	return true;
}

// Gets the first mouse button currently down. Returns false if there is none. Same usage as getFirstPressedKey.
fn bool getFirstPressedMouseButton(MouseButtonID* button)
{
	int value = basis::bindings::api::inputManager_getFirstPressedMouseButton();
	if (value < 0) return false;
	*button = (MouseButtonID)value;
	return true;
}

// Writes the OS-localized name of a key into buffer (UTF-8) and returns the written part.
// Names follow the player's physical keyboard layout (e.g. AZERTY, Finnish). Empty on
// non-Windows or if the OS has no name for the key.
fn String getKeyName(KeyCode keyCode, char[] buffer)
{
	uint written = basis::bindings::api::inputManager_getKeyName((uint)keyCode, buffer.ptr, (uint)buffer.len);
	return (String)buffer[:written];
}

fn bool getMappedKeyCode(ushort inputID, char context, int flags, KeyCode* keyCode)
{
	int value;
	if (!basis::bindings::api::inputManager_getMappedKeyCode(inputID, context, flags, &value)) return false;
	*keyCode = (KeyCode)value;
	return true;
}

fn bool getMappedMouseButton(ushort inputID, char context, int flags, MouseButtonID* button)
{
	int value;
	if (!basis::bindings::api::inputManager_getMappedMouseButton(inputID, context, flags, &value)) return false;
	*button = (MouseButtonID)value;
	return true;
}

fn bool getMappedGamepadButton(ushort inputID, char context, int flags, GamepadButton* button)
{
	int value;
	if (!basis::bindings::api::inputManager_getMappedGamepadButton(inputID, context, flags, &value)) return false;
	*button = (GamepadButton)value;
	return true;
}

fn bool getMappedInputSource(ushort inputID, char context, int flags, GameInputMode gameInputMode, InputSource* source)
{
	int value;
	if (!basis::bindings::api::inputManager_getMappedInputSource(inputID, context, flags, gameInputMode, &value)) return false;
	*source = (InputSource)value;
	return true;
}
