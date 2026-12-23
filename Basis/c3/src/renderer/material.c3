// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::renderer::material;
import basis;
import basis::bindings;

struct MaterialPtr
{
	CppPtr cppPtr;
}

fn bool MaterialPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void MaterialPtr.addRef(&self)
{
	api::material_addRef(self.cppPtr);
}

fn void MaterialPtr.release(&self)
{
	api::material_release(self.cppPtr);
}

fn void MaterialPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
