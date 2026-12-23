// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::debug_draw;
import basis;
import basis::bindings;

const int DEFAULT_SPHERE_POINT_COUNT = 30;

constset TextPivot : int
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

fn void drawLine2D(int x1, int y1, int x2, int y2, Color color)
{
	api::debugDraw_drawLine2D(x1, y1, x2, y2, &color, &color);
}

fn void drawLine2DMultiColor(int x1, int y1, int x2, int y2, Color color1, Color color2)
{
	api::debugDraw_drawLine2D(x1, y1, x2, y2, &color1, &color2);
}

fn void drawLine3D(Vec3 p1, Vec3 p2, Color color)
{
	api::debugDraw_drawLine3D(&p1, &p2, &color, &color);
}

fn void drawLine3DMultiColor(Vec3 p1, Vec3 p2, Color color1, Color color2)
{
	api::debugDraw_drawLine3D(&p1, &p2, &color1, &color2);
}

fn void drawAxisCross(Vec3 point, float scale)
{
	api::debugDraw_drawAxisCross(&point, scale);
}

fn void drawSphere(Vec3 center, float radius, Color color)
{
	api::debugDraw_drawSphere(&center, radius, &color, DEFAULT_SPHERE_POINT_COUNT);
}

fn void drawSphereWithPointCount(Vec3 center, float radius, Color color, int pointCount)
{
	api::debugDraw_drawSphere(&center, radius, &color, pointCount);
}

fn void drawTriangle3D(Vec3 p1, Vec3 p2, Vec3 p3, Color color1, Color color2, Color color3)
{
	api::debugDraw_drawTriangle3D(&p1, &p2, &p3, &color1, &color2, &color3);
}

fn void drawString(String text, Vec3 worldPosition, Color color)
{
	InteropString interopText = basis::toInteropString(text);
	api::debugDraw_drawString(&interopText, &worldPosition, &color);
}

fn void drawStringXY(String text, int x, int y, Color color, TextPivot pivot)
{
	InteropString interopText = basis::toInteropString(text);
	api::debugDraw_drawStringXY(&interopText, x, y, &color, (int)pivot);
}

// Draws the X, Y and Z axes in red, green and blue.
fn void drawMatrixAxes(Mat43 mat, float scale)
{
	drawMatrixAxesInternal(mat, scale, color::RED, color::GREEN, color::BLUE);
}

fn void drawMatrixAxesWithColor(Mat43 mat, float scale, Color color)
{
	drawMatrixAxesInternal(mat, scale, color, color, color);
}

fn void drawMatrixAxesInternal(Mat43 mat, float scale, Color colorX, Color colorY, Color colorZ) @local
{
	Vec3 pos = mat.getT();
	drawLine3D(pos, pos + mat.getX() * scale, colorX);
	drawLine3D(pos, pos + mat.getY() * scale, colorY);
	drawLine3D(pos, pos + mat.getZ() * scale, colorZ);
}
