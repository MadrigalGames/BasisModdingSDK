// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::components::auto_gear_box_component;
import basis;
import basis::binary_stream;
import basis::resources::resource_manager;
import vhl::auto_gear_box;

struct AutoGearBoxComponent @Component("vhl.AutoGearBoxComponent")
{
	GameObjectComponent context;
	RawDataFilePtr parameterResource;
	VehicleControllerPtr controller;
	AutoGearBox autoGearBox;
	bool isSetup;
}

//----------------------------------------------------

fn void AutoGearBoxComponent.init(&self, GameObjectComponent context)
{
	self.context = context;
}

fn void AutoGearBoxComponent.destroy(&self)
{
	self.releaseParameterResource();
}

//----------------------------------------------------

fn void AutoGearBoxComponent.initAutoGearBox(&self, String parameterResourcePath, VehicleControllerPtr vehicleController)
{
	self.releaseParameterResource();

	self.controller = vehicleController;

	self.parameterResource = resource_manager::acquireResource{RawDataFilePtr}(parameterResourcePath);
	resource_manager::registerResourceReloadedCallback{RawDataFilePtr}(self.parameterResource,
		delegate::method(ResourceCallback, self, &AutoGearBoxComponent.onParametersUpdated));

	self.initParameters();

	self.isSetup = true;
}

fn void AutoGearBoxComponent.updateAutoGearBox(
	&self,
	float deltaTime,
	float inputAcceleration,
	float inputBrake,
	float inputHandBrake,
	VehicleInputData* vehicleInputData)
{
	basis::@assert(self.isSetup);
	self.autoGearBox.update(deltaTime, inputAcceleration, inputBrake, inputHandBrake, vehicleInputData);
}

fn void AutoGearBoxComponent.resetAutoGearBox(&self)
{
	self.autoGearBox.reset();
}

fn void AutoGearBoxComponent.beforeHotReload(&self)
{
	if (!self.parameterResource.isNull())
	{
		resource_manager::unregisterResourceReloadedCallback{RawDataFilePtr}(self.parameterResource,
			delegate::method(ResourceCallback, self, &AutoGearBoxComponent.onParametersUpdated));
	}
}

fn void AutoGearBoxComponent.afterHotReload(&self)
{
	if (!self.parameterResource.isNull())
	{
		resource_manager::registerResourceReloadedCallback{RawDataFilePtr}(self.parameterResource,
			delegate::method(ResourceCallback, self, &AutoGearBoxComponent.onParametersUpdated));
	}
}

//----------------------------------------------------

fn void AutoGearBoxComponent.releaseParameterResource(&self)
{
	if (self.parameterResource.isNull()) return;

	resource_manager::unregisterResourceReloadedCallback{RawDataFilePtr}(self.parameterResource,
		delegate::method(ResourceCallback, self, &AutoGearBoxComponent.onParametersUpdated));
	self.parameterResource.releaseAndZero();
}

fn void AutoGearBoxComponent.initParameters(&self)
{
	basis::@assert(!self.parameterResource.isNull());

	BinaryReadStream stream = binary_stream::initReadStream(self.parameterResource.getRawData(), true);

	AutoGearBoxParams params;
	params.init();
	params.deserialize(&stream);

	self.autoGearBox.init(self.controller, &params);
}

fn void AutoGearBoxComponent.onParametersUpdated(&self)
{
	self.initParameters();
}
