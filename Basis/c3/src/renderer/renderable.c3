// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::renderable;
import basis;

struct RenderablePtr
{
	CppPtr cppPtr;
}

// TODO: Add a method for getting the renderable type, and methods for "casting" the
// renderable into a sub type such as a MeshInstance. The pointer cast should happen on
// the C++ side, returning a new MeshInstancePtr with the cast C++ pointer.

// fn void RenderablePtr.setVisible(&self, bool visible)
// {
// 	basis::bindings::api::renderable_setVisible(self.cppPtr, visible);
// }

// fn bool RenderablePtr.isVisible(&self)
// {
// 	return basis::bindings::api::renderable_isVisible(self.cppPtr);
// }
