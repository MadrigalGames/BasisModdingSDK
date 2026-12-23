// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::game_object::game_object_creation_parameters;
import basis;
import basis::bindings;

struct GameObjectCreationParametersPtr
{
	CppPtr cppPtr;
	bool explicitAllocation;
}

fn GameObjectCreationParametersPtr newParams()
{
	return { .cppPtr = api::gameObjectCreationParameters_newParams(), .explicitAllocation = true };
}

fn GameObjectCreationParametersPtr newParamsWithNameAndType(String objectName, String objectType)
{
	InteropString interopName = basis::toInteropString(objectName);
	InteropString interopType = basis::toInteropString(objectType);

	return {
		.cppPtr = api::gameObjectCreationParameters_newParamsWithNameAndType(&interopName, &interopType),
		.explicitAllocation = true,
	};
}

fn void GameObjectCreationParametersPtr.initFromCppPtr(&self, CppPtr cppPtr)
{
	self.cppPtr = cppPtr;
	self.explicitAllocation = false;
}

fn void GameObjectCreationParametersPtr.deinit(&self)
{
	if (self.explicitAllocation)
	{
		api::gameObjectCreationParameters_deleteParams(self.cppPtr);
	}

	self.cppPtr = 0;
	self.explicitAllocation = false;
}

fn bool GameObjectCreationParametersPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

fn void GameObjectCreationParametersPtr.setStartTransform(&self, Vec3 position, Quaternion orientation)
{
	api::gameObjectCreationParameters_setStartTransform(self.cppPtr, &position, &orientation);
}

fn void GameObjectCreationParametersPtr.setPropertyBundlePath(&self, String path)
{
	InteropString interopPath = basis::toInteropString(path);
	api::gameObjectCreationParameters_setPropertyBundlePath(self.cppPtr, &interopPath);
}
