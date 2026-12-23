// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl;
import basis;
import vhl::global_data;
import vhl::vehicle_database;

// The global data ptr.
vhl::global_data::LibraryGlobalData* g;

//----------------------------------------------------

fn void beforeHotReload()
{
	vehicle_database::beforeHotReload();
}

fn void afterHotReload()
{
	vehicle_database::afterHotReload();
}

fn Vec4 vehicleInputToVec4(VehicleInputData inputData)
{
	return { inputData.acceleration, inputData.brake, inputData.steering, inputData.handbrake };
}

fn VehicleInputData vec4ToVehicleInput(Vec4 vec4)
{
	return { .acceleration = vec4.x, .brake = vec4.y, .steering = vec4.z, .handbrake = vec4.w };
}
