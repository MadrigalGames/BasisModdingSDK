// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::camera;
import basis;
import basis::bindings;

struct CameraPtr
{
	CppPtr cppPtr;
}

fn bool CameraPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void CameraPtr.setPerspective(&self, float fovY, float aspectRatio, float nearClip, float farClip)
{
	api::camera_setPerspective(self.cppPtr, fovY, aspectRatio, nearClip, farClip);
}

fn void CameraPtr.setOrthographic(&self, float width, float height, float nearClip, float farClip)
{
	api::camera_setOrthographic(self.cppPtr, width, height, nearClip, farClip);
}

fn Vec3 CameraPtr.getWorldPosition(&self)
{
	Vec3 position;
	api::camera_getWorldPosition(self.cppPtr, &position);
	return position;
}

fn Vec3 CameraPtr.getForwardDirection(&self)
{
	Vec3 direction;
	api::camera_getForwardDirection(self.cppPtr, &direction);
	return direction;
}

fn float CameraPtr.getFovY(&self)
{
	return api::camera_getFovY(self.cppPtr);
}

fn float CameraPtr.getFovX(&self)
{
	return api::camera_getFovX(self.cppPtr);
}

fn float CameraPtr.getNearClip(&self)
{
	return api::camera_getNearClip(self.cppPtr);
}

fn float CameraPtr.getFarClip(&self)
{
	return api::camera_getFarClip(self.cppPtr);
}

fn void CameraPtr.getPickRay(&self, int screenX, int screenY, CoordinateSpace space, Vec3* rayOrigin, Vec3* rayDirection)
{
	api::camera_getPickRay(self.cppPtr, screenX, screenY, (int)space, rayOrigin, rayDirection);
}

fn bool CameraPtr.worldToScreen(&self, Vec3 worldPos, float* x, float* y)
{
	return api::camera_worldToScreen(self.cppPtr, &worldPos, x, y);
}

fn void CameraPtr.worldToScreenUnbounded(&self, Vec3 worldPos, float* x, float* y)
{
	api::camera_worldToScreenUnbounded(self.cppPtr, &worldPos, x, y);
}

fn Mat43 CameraPtr.getViewMatrix(&self)
{
	Mat43 viewMatrix;
	api::camera_getViewMatrix(self.cppPtr, &viewMatrix);
	return viewMatrix;
}

fn Mat4 CameraPtr.getProjectionMatrix(&self)
{
	Mat4 projectionMatrix;
	api::camera_getProjectionMatrix(self.cppPtr, &projectionMatrix);
	return projectionMatrix;
}

fn bool CameraPtr.isAttached(&self)
{
	return api::camera_getParentSceneNode(self.cppPtr) != 0;
}

fn SceneNodePtr CameraPtr.getParentSceneNode(&self)
{
	SceneNodePtr node = { .cppPtr = api::camera_getParentSceneNode(self.cppPtr) };
	return node;
}
