// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::imgui;
import basis;
import basis::bindings;

constset ImGuiPopupFlags : int
{
	NONE = 0,
	//MouseButtonLeft = 0, // For BeginPopupContext*(): open on Left Mouse release. Guaranteed to always be == 0 (same as ImGuiMouseButton_Left)
	MOUSE_BUTTON_RIGHT = 1, // For BeginPopupContext*(): open on Right Mouse release. Guaranteed to always be == 1 (same as ImGuiMouseButton_Right)
	MOUSE_BUTTON_MIDDLE = 2, // For BeginPopupContext*(): open on Middle Mouse release. Guaranteed to always be == 2 (same as ImGuiMouseButton_Middle)
	MOUSE_BUTTON_MASK = 0x1F,
	//MouseButtonDefault_ = 1,
	NO_REOPEN = 1 << 5, // For OpenPopup*(), BeginPopupContext*(): don't reopen same popup if already open (won't reposition, won't reinitialize navigation)
	//NoReopenAlwaysNavInit = 1 << 6, // For OpenPopup*(), BeginPopupContext*(): focus and initialize navigation even when not reopening.
	NO_OPEN_OVER_EXISTING_POPUP = 1 << 7, // For OpenPopup*(), BeginPopupContext*(): don't open if there's already a popup at the same level of the popup stack
	NO_OPEN_OVER_ITEMS = 1 << 8, // For BeginPopupContextWindow(): don't return true when hovering items, only when hovering empty space
	ANY_POPUP_ID = 1 << 10, // For IsPopupOpen(): ignore the ImGuiID parameter and test for any popup.
	ANY_POPUP_LEVEL = 1 << 11, // For IsPopupOpen(): search/test at any level of the popup stack (default test in the current level)

	ANY_POPUP = (1 << 10) | (1 << 11), //ImGuiPopupFlags_AnyPopupId | ImGuiPopupFlags_AnyPopupLevel,
}

constset ImGuiWindowFlags : int
{
	NONE = 0,
	NO_TITLE_BAR = 1 << 0, // Disable title-bar
	NO_RESIZE = 1 << 1, // Disable user resizing with the lower-right grip
	NO_MOVE = 1 << 2, // Disable user moving the window
	NO_SCROLLBAR = 1 << 3, // Disable scrollbars (window can still scroll with mouse or programmatically)
	NO_SCROLL_WITH_MOUSE = 1 << 4, // Disable user vertically scrolling with mouse wheel. On child window, mouse wheel will be forwarded to the parent unless NoScrollbar is also set.
	NO_COLLAPSE = 1 << 5, // Disable user collapsing window by double-clicking on it. Also referred to as Window Menu Button (e.g. within a docking node).
	ALWAYS_AUTO_RESIZE = 1 << 6, // Resize every window to its content every frame
	NO_BACKGROUND = 1 << 7, // Disable drawing background color (WindowBg, etc.) and outside border. Similar as using SetNextWindowBgAlpha(0.0f).
	NO_SAVED_SETTINGS = 1 << 8, // Never load/save settings in .ini file
	NO_MOUSE_INPUTS = 1 << 9, // Disable catching mouse, hovering test with pass through.
	MENU_BAR = 1 << 10, // Has a menu-bar
	HORIZONTAL_SCROLLBAR = 1 << 11, // Allow horizontal scrollbar to appear (off by default). You may use SetNextWindowContentSize(ImVec2(width,0.0f)); prior to calling Begin() to specify width. Read code in imgui_demo in the "Horizontal Scrolling" section.
	NO_FOCUS_ON_APPEARING = 1 << 12, // Disable taking focus when transitioning from hidden to visible state
	NO_BRING_TO_FRONT_ON_FOCUS = 1 << 13, // Disable bringing window to front when taking focus (e.g. clicking on it or programmatically giving it focus)
	ALWAYS_VERTICAL_SCROLLBAR = 1 << 14, // Always show vertical scrollbar (even if ContentSize.y < Size.y)
	ALWAYS_HORIZONTAL_SCROLLBAR = 1 << 15, // Always show horizontal scrollbar (even if ContentSize.x < Size.x)
	NO_NAV_INPUTS = 1 << 16, // No keyboard/gamepad navigation within the window
	NO_NAV_FOCUS = 1 << 17, // No focusing toward this window with keyboard/gamepad navigation (e.g. skipped by CTRL+TAB)
	UNSAVED_DOCUMENT = 1 << 18, // Display a dot next to the title. When used in a tab/docking context, tab is selected when clicking the X + closure is not assumed (will wait for user to stop submitting the tab). Otherwise closure is assumed when pressing the X, so if you keep submitting the tab may reappear at end of tab bar.

	NO_NAV = (1 << 16) | (1 << 17), //ImGuiWindowFlags_NoNavInputs | ImGuiWindowFlags_NoNavFocus,
	NO_DECORATION = (1 << 0) | (1 << 1) | (1 << 3) | (1 << 5), //ImGuiWindowFlags_NoTitleBar | ImGuiWindowFlags_NoResize | ImGuiWindowFlags_NoScrollbar | ImGuiWindowFlags_NoCollapse,
	NO_INPUTS = (1 << 9) | (1 << 16) | (1 << 17), //ImGuiWindowFlags_NoMouseInputs | ImGuiWindowFlags_NoNavInputs | ImGuiWindowFlags_NoNavFocus,
}

constset ImGuiTreeNodeFlags : int
{
	NONE = 0,
	SELECTED = 1 << 0, // Draw as selected
	FRAMED = 1 << 1, // Draw frame with background (e.g. for CollapsingHeader)
	ALLOW_OVERLAP = 1 << 2, // Hit testing to allow subsequent widgets to overlap this one
	NO_TREE_PUSH_ON_OPEN = 1 << 3, // Don't do a TreePush() when open (e.g. for CollapsingHeader) = no extra indent nor pushing on ID stack
	NO_AUTO_OPEN_ON_LOG = 1 << 4, // Don't automatically and temporarily open node when Logging is active (by default logging will automatically open tree nodes)
	DEFAULT_OPEN = 1 << 5, // Default node to be open
	OPEN_ON_DOUBLE_CLICK = 1 << 6, // Open on double-click instead of simple click (default for multi-select unless any _OpenOnXXX behavior is set explicitly). Both behaviors may be combined.
	OPEN_ON_ARROW = 1 << 7, // Open when clicking on the arrow part (default for multi-select unless any _OpenOnXXX behavior is set explicitly). Both behaviors may be combined.
	LEAF = 1 << 8, // No collapsing, no arrow (use as a convenience for leaf nodes).
	BULLET = 1 << 9, // Display a bullet instead of arrow. IMPORTANT: node can still be marked open/close if you don't set the _Leaf flag!
	FRAME_PADDING = 1 << 10, // Use FramePadding (even for an unframed text node) to vertically align text baseline to regular widget height. Equivalent to calling AlignTextToFramePadding() before the node.
	SPAN_AVAIL_WIDTH = 1 << 11, // Extend hit box to the right-most edge, even if not framed. This is not the default in order to allow adding other items on the same line without using AllowOverlap mode.
	SPAN_FULL_WIDTH = 1 << 12, // Extend hit box to the left-most and right-most edges (cover the indent area).
	SPAN_LABEL_WIDTH = 1 << 13, // Narrow hit box + narrow hovering highlight, will only cover the label text.
	SPAN_ALL_COLUMNS = 1 << 14, // Frame will span all columns of its container table (label will still fit in current column)
	LABEL_SPAN_ALL_COLUMNS = 1 << 15, // Label will span all columns of its container table
	//NoScrollOnOpen     = 1 << 16,  // FIXME: TODO: Disable automatic scroll on TreePop() if node got just open and contents is not visible
	NAV_LEFT_JUMPS_BACK_HERE = 1 << 17, // (WIP) Nav: left direction may move to this TreeNode() from any of its child (items submitted between TreeNode and TreePop)

	COLLAPSING_HEADER = (1 << 1) | (1 << 3) | (1 << 4), //ImGuiTreeNodeFlags_Framed | ImGuiTreeNodeFlags_NoTreePushOnOpen | ImGuiTreeNodeFlags_NoAutoOpenOnLog,
}

constset ImGuiHoveredFlags : int
{
	NONE = 0, // Return true if directly over the item/window, not obstructed by another window, not obstructed by an active popup or modal blocking inputs under them.
	CHILD_WINDOWS = 1 << 0, // IsWindowHovered() only: Return true if any children of the window is hovered
	ROOT_WINDOW = 1 << 1, // IsWindowHovered() only: Test from root window (top most parent of the current hierarchy)
	ANY_WINDOW = 1 << 2, // IsWindowHovered() only: Return true if any window is hovered
	NO_POPUP_HIERARCHY = 1 << 3, // IsWindowHovered() only: Do not consider popup hierarchy (do not treat popup emitter as parent of popup) (when used with _ChildWindows or _RootWindow)
	//DockHierarchy = 1 << 4, // IsWindowHovered() only: Consider docking hierarchy (treat dockspace host as parent of docked window) (when used with _ChildWindows or _RootWindow)
	ALLOW_WHEN_BLOCKED_BY_POPUP = 1 << 5, // Return true even if a popup window is normally blocking access to this item/window
	//AllowWhenBlockedByModal = 1 << 6, // Return true even if a modal popup window is normally blocking access to this item/window. FIXME-TODO: Unavailable yet.
	ALLOW_WHEN_BLOCKED_BY_ACTIVE_ITEM = 1 << 7, // Return true even if an active item is blocking access to this item/window. Useful for Drag and Drop patterns.
	ALLOW_WHEN_OVERLAPPED_BY_ITEM = 1 << 8, // IsItemHovered() only: Return true even if the item uses AllowOverlap mode and is overlapped by another hoverable item.
	ALLOW_WHEN_OVERLAPPED_BY_WINDOW = 1 << 9, // IsItemHovered() only: Return true even if the position is obstructed or overlapped by another window
	ALLOW_WHEN_DISABLED = 1 << 10, // IsItemHovered() only: Return true even if the item is disabled
	NO_NAV_OVERRIDE = 1 << 11, // Disable using gamepad/keyboard navigation state when active, always query mouse.
	ALLOW_WHEN_OVERLAPPED = (1 << 8) | (1 << 9), // ImGuiHoveredFlags_AllowWhenOverlappedByItem | ImGuiHoveredFlags_AllowWhenOverlappedByWindow,
	RECT_ONLY = (1 << 5) | (1 << 7) | (1 << 8) | (1 << 9), // ImGuiHoveredFlags_AllowWhenBlockedByPopup | ImGuiHoveredFlags_AllowWhenBlockedByActiveItem | ImGuiHoveredFlags_AllowWhenOverlapped,
	ROOT_AND_CHILD_WINDOWS = (1 << 1) | (1 << 0), // ImGuiHoveredFlags_RootWindow | ImGuiHoveredFlags_ChildWindows,

	// Tooltips mode
	FOR_TOOLTIP = 1 << 12, // Shortcut for standard flags when using IsItemHovered() + SetTooltip() sequence.

	// Hovering delays (for tooltips)
	STATIONARY = 1 << 13, // Require mouse to be stationary for style.HoverStationaryDelay (~0.15 sec) _at least one time_. After this, can move on same item/window. Using the stationary test tends to reduces the need for a long delay.
	DELAY_NONE = 1 << 14, // IsItemHovered() only: Return true immediately (default). As this is the default you generally ignore this.
	DELAY_SHORT = 1 << 15, // IsItemHovered() only: Return true after style.HoverDelayShort elapsed (~0.15 sec) (shared between items) + requires mouse to be stationary for style.HoverStationaryDelay (once per item).
	DELAY_NORMAL = 1 << 16, // IsItemHovered() only: Return true after style.HoverDelayNormal elapsed (~0.40 sec) (shared between items) + requires mouse to be stationary for style.HoverStationaryDelay (once per item).
	NO_SHARED_DELAY = 1 << 17, // IsItemHovered() only: Disable shared delay system where moving from one item to the next keeps the previous timer for a short time (standard for tooltips with long delays)
}

constset ImGuiCond : int
{
	NONE = 0, // No condition (always set the variable), same as _Always
	ALWAYS = 1 << 0, // No condition (always set the variable), same as _None
	ONCE = 1 << 1, // Set the variable once per runtime session (only the first call will succeed)
	FIRST_USE_EVER = 1 << 2, // Set the variable if the object/window has no persistently saved data (no entry in .ini file)
	APPEARING = 1 << 3, // Set the variable if the object/window is appearing after being hidden/inactive (or the first time)
}

constset ImGuiSliderFlags : int
{
	NONE = 0,
	LOGARITHMIC = 1 << 5, // Make the widget logarithmic (linear otherwise). Consider using ImGuiSliderFlags_NoRoundToFormat with this if using a format-string with small amount of digits.
	NO_ROUND_TO_FORMAT = 1 << 6, // Disable rounding underlying value to match precision of the display format string (e.g. %.3f values are rounded to those 3 digits).
	NO_INPUT = 1 << 7, // Disable CTRL+Click or Enter key allowing to input text directly into the widget.
	WRAP_AROUND = 1 << 8, // Enable wrapping around from max to min and from min to max. Only supported by DragXXX() functions for now.
	CLAMP_ON_INPUT = 1 << 9, // Clamp value to min/max bounds when input manually with CTRL+Click. By default CTRL+Click allows going out of bounds.
	CLAMP_ZERO_RANGE = 1 << 10, // Clamp even if min==max==0.0f. Otherwise due to legacy reason DragXXX functions don't clamp with those values. When your clamping limits are dynamic you almost always want to use it.
	NO_SPEED_TWEAKS = 1 << 11, // Disable keyboard modifiers altering tweak speed. Useful if you want to alter tweak speed yourself based on your own logic.
	ALWAYS_CLAMP = (1 << 9) | (1 << 10), //ImGuiSliderFlags_ClampOnInput | ImGuiSliderFlags_ClampZeroRange,
	//InvalidMask_       = 0x7000000F,   // [Internal] We treat using those bits as being potentially a 'float power' argument from the previous API that has got miscast to this enum, and will trigger an assert if needed.
}

constset ImGuiCol : int
{
	TEXT = 0,
	TEXT_DISABLED = 1,
	WINDOW_BG = 2, // Background of normal windows
	CHILD_BG = 3, // Background of child windows
	POPUP_BG = 4, // Background of popups, menus, tooltips windows
	BORDER = 5,
	BORDER_SHADOW = 6,
	FRAME_BG = 7, // Background of checkbox, radio button, plot, slider, text input
	FRAME_BG_HOVERED = 8,
	FRAME_BG_ACTIVE = 9,
	TITLE_BG = 10, // Title bar
	TITLE_BG_ACTIVE = 11, // Title bar when focused
	TITLE_BG_COLLAPSED = 12, // Title bar when collapsed
	MENU_BAR_BG = 13,
	SCROLLBAR_BG = 14,
	SCROLLBAR_GRAB = 15,
	SCROLLBAR_GRAB_HOVERED = 16,
	SCROLLBAR_GRAB_ACTIVE = 17,
	CHECK_MARK = 18, // Checkbox tick and RadioButton circle
	SLIDER_GRAB = 19,
	SLIDER_GRAB_ACTIVE = 20,
	BUTTON = 21,
	BUTTON_HOVERED = 22,
	BUTTON_ACTIVE = 23,
	HEADER = 24, // Header* colors are used for CollapsingHeader, TreeNode, Selectable, MenuItem
	HEADER_HOVERED = 25,
	HEADER_ACTIVE = 26,
	SEPARATOR = 27,
	SEPARATOR_HOVERED = 28,
	SEPARATOR_ACTIVE = 29,
	RESIZE_GRIP = 30, // Resize grip in lower-right and lower-left corners of windows.
	RESIZE_GRIP_HOVERED = 31,
	RESIZE_GRIP_ACTIVE = 32,
	TAB_HOVERED = 33, // Tab background, when hovered
	TAB = 34, // Tab background, when tab-bar is focused & tab is unselected
	TAB_SELECTED = 35, // Tab background, when tab-bar is focused & tab is selected
	TAB_SELECTED_OVERLINE = 36, // Tab horizontal overline, when tab-bar is focused & tab is selected
	TAB_DIMMED = 37, // Tab background, when tab-bar is unfocused & tab is unselected
	TAB_DIMMED_SELECTED = 38, // Tab background, when tab-bar is unfocused & tab is selected
	TAB_DIMMED_SELECTED_OVERLINE = 39, //..horizontal overline, when tab-bar is unfocused & tab is selected
	PLOT_LINES = 40,
	PLOT_LINES_HOVERED = 41,
	PLOT_HISTOGRAM = 42,
	PLOT_HISTOGRAM_HOVERED = 43,
	TABLE_HEADER_BG = 44, // Table header background
	TABLE_BORDER_STRONG = 45, // Table outer and header borders (prefer using Alpha=1.0 here)
	TABLE_BORDER_LIGHT = 46, // Table inner borders (prefer using Alpha=1.0 here)
	TABLE_ROW_BG = 47, // Table row background (even rows)
	TABLE_ROW_BG_ALT = 48, // Table row background (odd rows)
	TEXT_LINK = 49, // Hyperlink color
	TEXT_SELECTED_BG = 50,
	DRAG_DROP_TARGET = 51, // Rectangle highlighting a drop target
	NAV_CURSOR = 52, // Color of keyboard/gamepad navigation cursor/rectangle, when visible
	NAV_WINDOWING_HIGHLIGHT = 53, // Highlight window when using CTRL+TAB
	NAV_WINDOWING_DIM_BG = 54, // Darken/colorize entire screen behind the CTRL+TAB window list, when active
	MODAL_WINDOW_DIM_BG = 55, // Darken/colorize entire screen behind a modal window, when one is active
	COUNT = 56,
}

//----------------------------------------------------

fn bool begin(String name, ImGuiWindowFlags flags)
{
	InteropString interopName = basis::toInteropString(name);
	return api::imGui_begin(&interopName, (int)flags) == 1;
}

fn bool beginEx(String name, bool* p_open, ImGuiWindowFlags flags)
{
	InteropString interopName = basis::toInteropString(name);
	return api::imGui_beginEx(&interopName, p_open, (int)flags) == 1;
}

fn void end()
{
	api::imGui_end();
}

fn bool beginMenu(String name, bool enabled)
{
	InteropString interopName = basis::toInteropString(name);
	return api::imGui_beginMenu(&interopName, enabled ? 1 : 0) == 1;
}

fn void endMenu()
{
	api::imGui_endMenu();
}

fn bool menuItem(String label, bool selected, bool enabled)
{
	InteropString interopLabel = basis::toInteropString(label);
	return api::imGui_menuItem(&interopLabel, selected ? 1 : 0, enabled ? 1 : 0) == 1;
}

fn void openPopup(String id, ImGuiPopupFlags popupFlags)
{
	InteropString interopID = basis::toInteropString(id);
	api::imGui_openPopup(&interopID, (int)popupFlags);
}

fn bool beginPopup(String id, ImGuiWindowFlags flags)
{
	InteropString interopID = basis::toInteropString(id);
	return api::imGui_beginPopup(&interopID, (int)flags) == 1;
}

fn void endPopup()
{
	api::imGui_endPopup();
}

fn bool beginPopupModal(String name, ImGuiWindowFlags flags)
{
	InteropString interopName = basis::toInteropString(name);
	return api::imGui_beginPopupModal(&interopName, (int)flags) == 1;
}

fn void closeCurrentPopup()
{
	api::imGui_closeCurrentPopup();
}

fn void setItemDefaultFocus()
{
	api::imGui_setItemDefaultFocus();
}

fn void dummy(Vec2 size)
{
	api::imGui_dummy(&size);
}

fn Vec2 getMainViewportCenter()
{
	Vec2 center;
	api::imGui_getMainViewportCenter(&center);
	return center;
}

fn void pushStyleColor(ImGuiCol idx, Color col)
{
	api::imGui_pushStyleColor((int)idx, &col);
}

fn void popStyleColor(int count)
{
	api::imGui_popStyleColor(count);
}

fn void separator()
{
	api::imGui_separator();
}

fn void text(String txt)
{
	InteropString interopText = basis::toInteropString(txt);
	api::imGui_text(&interopText);
}

fn void textf(String fmt, args...) @format(0)
{
	@pool()
	{
		text(string::tformat(fmt, ...args));
	};
}

fn void textColored(Color col, String txt)
{
	InteropString interopText = basis::toInteropString(txt);
	api::imGui_textColored(&col, &interopText);
}

fn void sameline()
{
	// These are the default parameter values to ImGui::SameLine().
	float offsetFromStartX = 0.0f;
	float spacingW = -1.0f;
	api::imGui_sameline(offsetFromStartX, spacingW);
}

fn bool collapsingHeader(String label, ImGuiTreeNodeFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	return api::imGui_collapsingHeader(&interopLabel, (int)flags) == 1;
}

fn bool button(String label, Vec2 size)
{
	InteropString interopLabel = basis::toInteropString(label);
	return api::imGui_button(&interopLabel, &size) == 1;
}

fn bool isItemHovered(ImGuiHoveredFlags flags)
{
	return api::imGui_isItemHovered((int)flags) == 1;
}

fn void setTooltip(String label)
{
	InteropString interopLabel = basis::toInteropString(label);
	api::imGui_setTooltip(&interopLabel);
}

fn void endTooltip()
{
	api::imGui_endTooltip();
}

fn void setNextWindowPos(Vec2 pos, ImGuiCond cond, Vec2 pivot)
{
	api::imGui_setNextWindowPos(&pos, (int)cond, &pivot);
}

fn void setNextWindowSize(Vec2 size, ImGuiCond cond)
{
	api::imGui_setNextWindowSize(&size, (int)cond);
}

fn void setNextWindowBgAlpha(float alpha)
{
	api::imGui_setNextWindowBgAlpha(alpha);
}

fn bool beginListBox(String label, Vec2 size)
{
	InteropString interopLabel = basis::toInteropString(label);
	return api::imGui_beginListBox(&interopLabel, &size) == 1;
}

fn void endListBox()
{
	api::imGui_endListBox();
}

fn bool radioButton(String label, int* v, int v_button)
{
	InteropString interopLabel = basis::toInteropString(label);
	return api::imGui_radioButton(&interopLabel, v, v_button) == 1;
}

fn float getScrollX()
{
	return api::imGui_getScrollX();
}

fn float getScrollY()
{
	return api::imGui_getScrollY();
}

fn void setScrollX(float scrollX)
{
	api::imGui_setScrollX(scrollX);
}

fn void setScrollY(float scrollY)
{
	api::imGui_setScrollY(scrollY);
}

fn float getScrollMaxX()
{
	return api::imGui_getScrollMaxX();
}

fn float getScrollMaxY()
{
	return api::imGui_getScrollMaxY();
}

fn void setScrollHereX(float centerXRatio)
{
	api::imGui_setScrollHereX(centerXRatio);
}

fn void setScrollHereY(float centerYRatio)
{
	api::imGui_setScrollHereY(centerYRatio);
}

fn void setScrollFromPosX(float localX, float centerXRatio)
{
	api::imGui_setScrollFromPosX(localX, centerXRatio);
}

fn void setScrollFromPosY(float localY, float centerYRatio)
{
	api::imGui_setScrollFromPosY(localY, centerYRatio);
}

fn bool dragFloat(String label, float* v, float v_speed, float v_min, float v_max, String format, ImGuiSliderFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	InteropString interopFormat = basis::toInteropString(format);
	return api::imGui_dragFloat(&interopLabel, v, v_speed, v_min, v_max, &interopFormat, (int)flags) == 1;
}

fn bool dragInt(String label, int* v, float v_speed, int v_min, int v_max, String format, ImGuiSliderFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	InteropString interopFormat = basis::toInteropString(format);
	return api::imGui_dragInt(&interopLabel, v, v_speed, v_min, v_max, &interopFormat, (int)flags) == 1;
}

fn bool sliderFloat(String label, float* v, float v_min, float v_max, String format, ImGuiSliderFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	InteropString interopFormat = basis::toInteropString(format);
	return api::imGui_sliderFloat(&interopLabel, v, v_min, v_max, &interopFormat, (int)flags) == 1;
}

fn bool sliderInt(String label, int* v, int v_min, int v_max, String format, ImGuiSliderFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	InteropString interopFormat = basis::toInteropString(format);
	return api::imGui_sliderInt(&interopLabel, v, v_min, v_max, &interopFormat, (int)flags) == 1;
}

alias PlotMultiLinesGetter = ImguiPlotMultiLinesGetter;

const sz PLOT_MULTI_LINES_MAX_DATA_COUNT @local = 16; // Keep in sync with C++.

fn void plotMultiLines(
	char[] tempBuffer,
	String label,
	String[] names,
	Color[] colors,
	PlotMultiLinesGetter getter,
	IntPtr64[] datas,
	int values_count,
	float scale_min,
	float scale_max,
	Vec2 graph_size)
{
	basis::@assert(names.len <= PLOT_MULTI_LINES_MAX_DATA_COUNT);
	basis::@assert(names.len == colors.len);
	basis::@assert(names.len == datas.len);

	BinaryWriteStream stream = binary_stream::initWriteStream(tempBuffer, true);

	stream.putInt(uint, (uint)names.len);
	stream.putString(label);

	foreach (name : names)
	{
		stream.putString(name);
	}

	foreach (color : colors)
	{
		stream.put(Color, color);
	}

	foreach (data : datas)
	{
		stream.putInt(IntPtr64, data);
	}

	stream.putInt(int, values_count);
	stream.putFloat(scale_min);
	stream.putFloat(scale_max);
	stream.put(Vec2, graph_size);

	api::imGui_plotMultiLines(tempBuffer.ptr, (uint)stream.cursorPosition, getter);
}

fn Vec2 getContentRegionAvail()
{
	Vec2 region;
	api::imGui_getContentRegionAvail(&region);
	return region;
}

fn void pushID(int int_id)
{
	api::imGui_pushID(int_id);
}

fn void pushIDPtr(void* anyPointer)
{
	api::imGui_pushIDPtr((IntPtr)anyPointer);
}

fn void popID()
{
	api::imGui_popID();
}
