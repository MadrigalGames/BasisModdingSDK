// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::character_controller;
import basis;
import basis::bindings;

struct CharacterControllerPtr
{
	CppPtr cppPtr;
}

fn void CharacterControllerPtr.setMovementVector(&self, Vec2 movementVector)
{
	api::characterController_setMovementVector(self.cppPtr, &movementVector);
}

fn Vec2 CharacterControllerPtr.getMovementVector(&self)
{
	Vec2 movementVector;
	api::characterController_getMovementVector(self.cppPtr, &movementVector);
	return movementVector;
}

fn Vec3 CharacterControllerPtr.getLinearVelocity(&self)
{
	Vec3 velocity;
	api::characterController_getLinearVelocity(self.cppPtr, &velocity);
	return velocity;
}

fn void CharacterControllerPtr.addRef(&self)
{
	api::characterController_addRef(self.cppPtr);
}

fn void CharacterControllerPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::characterController_release(self.cppPtr);
	}
}

fn void CharacterControllerPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
