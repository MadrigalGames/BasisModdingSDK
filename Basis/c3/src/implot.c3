// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::implot;
import basis;
import basis::bindings;

constset ImAxis : int
{
	// horizontal axes
	X1 = 0, // enabled by default
	X2 = 1, // disabled by default
	X3 = 2, // disabled by default
	// vertical axes
	Y1 = 3, // enabled by default
	Y2 = 4, // disabled by default
	Y3 = 5, // disabled by default
	// bookkeeping
	COUNT = 6,
}

constset ImPlotFlags : int
{
	NONE = 0, // default
	NO_TITLE = 1 << 0, // the plot title will not be displayed (titles are also hidden if preceded by double hashes, e.g. "##MyPlot")
	NO_LEGEND = 1 << 1, // the legend will not be displayed
	NO_MOUSE_TEXT = 1 << 2, // the mouse position, in plot coordinates, will not be displayed inside of the plot
	NO_INPUTS = 1 << 3, // the user will not be able to interact with the plot
	NO_MENUS = 1 << 4, // the user will not be able to open context menus
	NO_BOX_SELECT = 1 << 5, // the user will not be able to box-select
	NO_FRAME = 1 << 6, // the ImGui frame will not be rendered
	EQUAL = 1 << 7, // x and y axes pairs will be constrained to have the same units/pixel
	CROSSHAIRS = 1 << 8, // the default mouse cursor will be replaced with a crosshair when hovered
	CANVAS_ONLY = (1 << 0) | (1 << 1) | (1 << 4) | (1 << 5) | (1 << 2), // ImPlotFlags_NoTitle | ImPlotFlags_NoLegend | ImPlotFlags_NoMenus | ImPlotFlags_NoBoxSelect | ImPlotFlags_NoMouseText
}

constset ImPlotAxisFlags : int
{
	NONE = 0, // default
	NO_LABEL = 1 << 0, // the axis label will not be displayed (axis labels are also hidden if the supplied string name is nullptr)
	NO_GRID_LINES = 1 << 1, // no grid lines will be displayed
	NO_TICK_MARKS = 1 << 2, // no tick marks will be displayed
	NO_TICK_LABELS = 1 << 3, // no text labels will be displayed
	NO_INITIAL_FIT = 1 << 4, // axis will not be initially fit to data extents on the first rendered frame
	NO_MENUS = 1 << 5, // the user will not be able to open context menus with right-click
	NO_SIDE_SWITCH = 1 << 6, // the user will not be able to switch the axis side by dragging it
	NO_HIGHLIGHT = 1 << 7, // the axis will not have its background highlighted when hovered or held
	OPPOSITE = 1 << 8, // axis ticks and labels will be rendered on the conventionally opposite side (i.e, right or top)
	FOREGROUND = 1 << 9, // grid lines will be displayed in the foreground (i.e. on top of data) instead of the background
	INVERT = 1 << 10, // the axis will be inverted
	AUTO_FIT = 1 << 11, // axis will be auto-fitting to data extents
	RANGE_FIT = 1 << 12, // axis will only fit points if the point is in the visible range of the **orthogonal** axis
	PAN_STRETCH = 1 << 13, // panning in a locked or constrained state will cause the axis to stretch if possible
	LOCK_MIN = 1 << 14, // the axis minimum value will be locked when panning/zooming
	LOCK_MAX = 1 << 15, // the axis maximum value will be locked when panning/zooming
	LOCK = (1 << 14) | (1 << 15), //ImPlotAxisFlags_LockMin | ImPlotAxisFlags_LockMax,
	NO_DECORATIONS = (1 << 0) | (1 << 1) | (1 << 2) | (1 << 3), //ImPlotAxisFlags_NoLabel | ImPlotAxisFlags_NoGridLines | ImPlotAxisFlags_NoTickMarks | ImPlotAxisFlags_NoTickLabels,
	AUX_DEFAULT = (1 << 1) | (1 << 8), //ImPlotAxisFlags_NoGridLines | ImPlotAxisFlags_Opposite,
}

constset ImPlotMarker : int
{
	NONE = -2, // no marker
	AUTO = -1, // automatic marker selection
	CIRCLE = 0, // a circle marker (default)
	SQUARE = 1, // a square maker
	DIAMOND = 2, // a diamond marker
	UP = 3, // an upward-pointing triangle marker
	DOWN = 4, // an downward-pointing triangle marker
	LEFT = 5, // an leftward-pointing triangle marker
	RIGHT = 6, // an rightward-pointing triangle marker
	CROSS = 7, // a cross marker (not fill-able)
	PLUS = 8, // a plus marker (not fill-able)
	ASTERISK = 9, // a asterisk marker (not fill-able)
	COUNT = 10,
}

constset ImPlotItemFlags : int
{
	NONE = 0,
	NO_LEGEND = 1 << 0, // the item won't have a legend entry displayed
	NO_FIT = 1 << 1, // the item won't be considered for plot fits
}

constset ImPlotDragToolFlags : int
{
	NONE = 0, // default
	NO_CURSORS = 1 << 0, // drag tools won't change cursor icons when hovered or held
	NO_FIT = 1 << 1, // the drag tool won't be considered for plot fits
	NO_INPUTS = 1 << 2, // lock the tool from user inputs
	DELAYED = 1 << 3, // tool rendering will be delayed one frame; useful when applying position-constraints
}

constset ImPlotLocation : int
{
	CENTER = 0, // center-center
	NORTH = 1 << 0, // top-center
	SOUTH = 1 << 1, // bottom-center
	WEST = 1 << 2, // center-left
	EAST = 1 << 3, // center-right
	NORTH_WEST = (1 << 0) | (1 << 2), // top-left
	NORTH_EAST = (1 << 0) | (1 << 3), // top-right
	SOUTH_WEST = (1 << 1) | (1 << 2), // bottom-left
	SOUTH_EAST = (1 << 1) | (1 << 3), // bottom-right
}

constset ImPlotCond : int
{
	NONE = 0, // No condition (always set the variable), same as _Always
	ALWAYS = (1 << 0), // No condition (always set the variable)
	ONCE = (1 << 1), // Set the variable once per runtime session (only the first call will succeed)
}

constset ImPlotLegendFlags : int
{
	NONE = 0, // default
	NO_BUTTONS = 1 << 0, // legend icons will not function as hide/show buttons
	NO_HIGHLIGHT_ITEM = 1 << 1, // plot items will not be highlighted when their legend entry is hovered
	NO_HIGHLIGHT_AXIS = 1 << 2, // axes will not be highlighted when legend entries are hovered (only relevant if x/y-axis count > 1)
	NO_MENUS = 1 << 3, // the user will not be able to open context menus with right-click
	OUTSIDE = 1 << 4, // legend will be rendered outside of the plot area
	HORIZONTAL = 1 << 5, // legend entries will be displayed horizontally
	SORT = 1 << 6, // legend entries will be displayed in alphabetical order
	REVERSE = 1 << 7, // legend entries will be displayed in reverse order
}

//----------------------------------------------------

const Color AUTO_COLOR = color::TRANSPARENT;
const int IM_PLOT_AUTO = -1;

//----------------------------------------------------

struct ImPlotSpec
{
	Color lineColor; // line color (applies to lines, bar edges); IMPLOT_AUTO_COL will use next Colormap color or current item color
	float lineWeight; // line weight in pixels (applies to lines, bar edges, marker edges)
	Color fillColor; // fill color (applies to shaded regions, bar faces); IMPLOT_AUTO_COL will use next Colormap color or current item color
	float fillAlpha; // alpha multiplier (applies to FillColor and MarkerFillColor)
	ImPlotMarker marker; // marker type; specify ImPlotMarker_Auto to use the next unused marker
	float markerSize; // size of markers (radius) *in pixels*
	Color markerLineColor; // marker edge color; IMPLOT_AUTO_COL will use LineColor
	Color markerFillColor; // marker face color; IMPLOT_AUTO_COL will use LineColor
	float size; // size of error bar whiskers (width or height), and digital bars (height) *in pixels*
	int offset; // data index offset
	int stride; // data stride in bytes; IM_PLOT_AUTO will result in sizeof(T) where T is the type passed to PlotX
	ImPlotItemFlags flags; // optional item flags; can be composed from common ImPlotItemFlags and/or specialized ImPlotXFlags
}

fn void ImPlotSpec.init(&self)
{
	*self = {
		.lineColor = AUTO_COLOR,
		.lineWeight = 1.0f,
		.fillColor = AUTO_COLOR,
		.fillAlpha = 1.0f,
		.marker = ImPlotMarker.NONE,
		.markerSize = 4.0f,
		.markerLineColor = AUTO_COLOR,
		.markerFillColor = AUTO_COLOR,
		.size = 4.0f,
		.offset = 0,
		.stride = IM_PLOT_AUTO,
		.flags = ImPlotItemFlags.NONE,
	};
}

fn void ImPlotSpec.serialize(self, BinaryWriteStream* stream)
{
	stream.put(Color, self.lineColor);
	stream.putFloat(self.lineWeight);
	stream.put(Color, self.fillColor);
	stream.putFloat(self.fillAlpha);
	stream.putInt(int, (int)self.marker);
	stream.putFloat(self.markerSize);
	stream.put(Color, self.markerLineColor);
	stream.put(Color, self.markerFillColor);
	stream.putFloat(self.size);
	stream.putInt(int, self.offset);
	stream.putInt(int, self.stride);
	stream.putInt(int, (int)self.flags);
}

//----------------------------------------------------

const sz SPEC_DATA_BUFFER_SIZE @local = 128;

fn bool beginPlot(String title_id, Vec2 size, ImPlotFlags flags)
{
	InteropString interopTitle = basis::toInteropString(title_id);
	return api::imPlot_beginPlot(&interopTitle, &size, (int)flags) == 1;
}

fn void endPlot()
{
	api::imPlot_endPlot();
}

fn void setupAxis(ImAxis axis, String label, ImPlotAxisFlags flags)
{
	InteropString interopLabel = basis::toInteropString(label);
	api::imPlot_setupAxis((int)axis, &interopLabel, (int)flags);
}

fn void setupAxisLimits(ImAxis axis, float v_min, float v_max, ImPlotCond cond)
{
	api::imPlot_setupAxisLimits((int)axis, v_min, v_max, (int)cond);
}

fn void setupLegend(ImPlotLocation location, ImPlotLegendFlags flags)
{
	api::imPlot_setupLegend((int)location, (int)flags);
}

fn void plotLine(String label_id, float[] xs, float[] ys)
{
	InteropString interopLabel = basis::toInteropString(label_id);
	basis::@assert(xs.len == ys.len);
	api::imPlot_plotLine(&interopLabel, xs.ptr, ys.ptr, (int)xs.len);
}

fn void plotLineEx(String label_id, float[] xs, float[] ys, ImPlotSpec spec)
{
	char[SPEC_DATA_BUFFER_SIZE] specDataBuffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(specDataBuffer[..], true);
	stream.put(ImPlotSpec, spec);

	InteropString interopLabel = basis::toInteropString(label_id);
	basis::@assert(xs.len == ys.len);
	api::imPlot_plotLineEx(&interopLabel, xs.ptr, ys.ptr, (int)xs.len, &specDataBuffer[0], (uint)stream.cursorPosition);
}

fn void plotScatter(String label_id, float[] xs, float[] ys)
{
	InteropString interopLabel = basis::toInteropString(label_id);
	basis::@assert(xs.len == ys.len);
	api::imPlot_plotScatter(&interopLabel, xs.ptr, ys.ptr, (int)xs.len);
}

fn void plotScatterEx(String label_id, float[] xs, float[] ys, ImPlotSpec spec)
{
	char[SPEC_DATA_BUFFER_SIZE] specDataBuffer;
	BinaryWriteStream stream = binary_stream::initWriteStream(specDataBuffer[..], true);
	stream.put(ImPlotSpec, spec);

	InteropString interopLabel = basis::toInteropString(label_id);
	basis::@assert(xs.len == ys.len);
	api::imPlot_plotScatterEx(&interopLabel, xs.ptr, ys.ptr, (int)xs.len, &specDataBuffer[0], (uint)stream.cursorPosition);
}

fn bool dragPoint(int id, double* x, double* y, Color col, float size, ImPlotDragToolFlags flags, bool* out_clicked, bool* out_hovered, bool* out_held)
{
	return api::imPlot_dragPoint(id, x, y, &col, size, (int)flags, out_clicked, out_hovered, out_held) == 1;
}
