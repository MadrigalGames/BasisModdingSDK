// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::renderer;
import basis;
import basis::bindings;

// Keep in sync with the enum in Renderer_setGraphicsOption() in C++.
constset GraphicsOption : int
{
	SSAO = 0,
	ANTI_ALIASING = 1,
	SHADOWS = 2,
	SHELL_GRASS = 3,
	VIGNETTE = 4,
}

struct RendererPtr
{
	CppPtr cppPtr;
}

fn bool RendererPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn RenderScenePtr RendererPtr.getPrimaryScene(&self)
{
	RenderScenePtr scene = { .cppPtr = api::renderer_getPrimaryScene(self.cppPtr) };
	return scene;
}

fn void RendererPtr.addCameraToBackOfQueue(&self, CameraPtr camera)
{
	api::renderer_addCameraToBackOfQueue(self.cppPtr, camera.cppPtr);
}

fn void RendererPtr.addCameraToFrontOfQueue(&self, CameraPtr camera)
{
	api::renderer_addCameraToFrontOfQueue(self.cppPtr, camera.cppPtr);
}

fn void RendererPtr.removeCameraFromQueue(&self, CameraPtr camera)
{
	api::renderer_removeCameraFromQueue(self.cppPtr, camera.cppPtr);
}

fn CameraPtr RendererPtr.getMainCamera(&self)
{
	CameraPtr camera = { .cppPtr = api::renderer_getMainCamera(self.cppPtr) };
	return camera;
}

fn uint RendererPtr.getWindowWidth(&self)
{
	return api::renderer_getWindowWidth(self.cppPtr);
}

fn uint RendererPtr.getWindowHeight(&self)
{
	return api::renderer_getWindowHeight(self.cppPtr);
}

// The render viewport can be smaller than the render window.
fn uint RendererPtr.getRenderWidth(&self)
{
	return api::renderer_getRenderWidth(self.cppPtr);
}

fn uint RendererPtr.getRenderHeight(&self)
{
	return api::renderer_getRenderHeight(self.cppPtr);
}

fn float RendererPtr.getAspectRatio(&self)
{
	return (float)self.getWindowWidth() / (float)self.getWindowHeight();
}

fn float RendererPtr.getRenderScale(&self)
{
	return api::renderer_getRenderScale(self.cppPtr);
}

fn void RendererPtr.setRenderScale(&self, float scale)
{
	api::renderer_setRenderScale(self.cppPtr, scale);
}

fn void RendererPtr.setGraphicsOption(&self, GraphicsOption option, int value)
{
	api::renderer_setGraphicsOption(self.cppPtr, (int)option, value);
}

fn MeshPtr RendererPtr.createMesh(&self, MeshGeometryPtr geom, bool createImmutableGPUBuffers, String debugName)
{
	InteropString interopDebugName = basis::toInteropString(debugName);
	MeshPtr mesh = { .cppPtr = api::renderer_createMesh(self.cppPtr, geom.cppPtr, createImmutableGPUBuffers, &interopDebugName) };
	return mesh;
}

fn MeshPtr RendererPtr.createMeshManual(&self, VertexFormatType vertexFormatType, uint vertexCount, uint indexCount, String debugName)
{
	InteropString interopDebugName = basis::toInteropString(debugName);
	MeshPtr mesh = { .cppPtr = api::renderer_createMeshManual(self.cppPtr, (int)vertexFormatType, vertexCount, indexCount, &interopDebugName) };
	return mesh;
}

fn void RendererPtr.captureSinglePre2DFrame(&self, String outputFolderPath)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_captureSinglePre2DFrame(self.cppPtr, &interopPath);
}

fn void RendererPtr.captureSingleFullEndUserFrame(&self, String outputFolderPath)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_captureSingleFullEndUserFrame(self.cppPtr, &interopPath);
}

fn void RendererPtr.captureSingleFullFrame(&self, String outputFolderPath)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_captureSingleFullFrame(self.cppPtr, &interopPath);
}

fn void RendererPtr.startCapturingPre2DFrames(&self, String outputFolderPath, bool debugDrawInfo, uint interval)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_startCapturingPre2DFrames(self.cppPtr, &interopPath, debugDrawInfo ? 1 : 0, interval);
}

fn void RendererPtr.startCapturingFullEndUserFrames(&self, String outputFolderPath, bool debugDrawInfo, uint interval)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_startCapturingFullEndUserFrames(self.cppPtr, &interopPath, debugDrawInfo ? 1 : 0, interval);
}

fn void RendererPtr.startCapturingFullFrames(&self, String outputFolderPath, bool debugDrawInfo, uint interval)
{
	InteropString interopPath = basis::toInteropString(outputFolderPath);
	api::renderer_startCapturingFullFrames(self.cppPtr, &interopPath, debugDrawInfo ? 1 : 0, interval);
}

fn void RendererPtr.stopCapturingFrames(&self)
{
	api::renderer_stopCapturingFrames(self.cppPtr);
}

fn void RendererPtr.applyDisplayOptions(&self, RenderWindowMode renderWindowMode, int width, int height, bool vsync, int framerateLimit)
{
	api::renderer_applyDisplayOptions(self.cppPtr, (int)renderWindowMode, width, height, vsync, framerateLimit);
}

fn void RendererPtr.applyVsyncAndFramerateLimit(&self, bool vsync, int framerateLimit)
{
	api::renderer_applyVsyncAndFramerateLimit(self.cppPtr, vsync, framerateLimit);
}

// The engine's current window mode. Use it to detect mode changes that bypass the game-side options, eg. Alt+Enter.
fn RenderWindowMode RendererPtr.getWindowMode(&self)
{
	return (RenderWindowMode)api::renderer_getWindowMode(self.cppPtr);
}

fn DisplacementEffectRendererPtr RendererPtr.getDisplacementEffectRenderer(&self)
{
	DisplacementEffectRendererPtr effectRenderer = { .cppPtr = api::renderer_getDisplacementEffectRenderer(self.cppPtr) };
	return effectRenderer;
}
