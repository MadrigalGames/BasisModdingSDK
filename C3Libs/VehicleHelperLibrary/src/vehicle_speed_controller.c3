// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::vehicle_speed_controller;
import basis;
import vhl::pid_controller;
import std::math;

struct VehicleSpeedController
{
	PIDData pidData;

	float targetSpeed;
}

//----------------------------------------------------

fn void VehicleSpeedController.init(&self)
{
	self.pidData = pid_controller::DEFAULT_PID_DATA;
	self.pidData.p = 0.5f;
	self.pidData.i = 0.05f;
	self.pidData.d = 0.1f;
	self.pidData.minIntegral = -20.0f;
	self.pidData.maxIntegral = 20.0f;
	self.pidData.min = -1.0f;
	self.pidData.max = 1.0f;

	self.targetSpeed = 0.0f;
}

fn void VehicleSpeedController.reset(&self)
{
	pid_controller::clear(&self.pidData);
}

fn void VehicleSpeedController.update(&self, float deltaTime, VehicleInputData* vehicleInputData, float currentSpeedForward)
{
	float currentError = self.targetSpeed - currentSpeedForward;

	float newValue = pid_controller::update(&self.pidData, currentError, deltaTime, true);

	vehicleInputData.acceleration = math::clamp(newValue, 0.0f, 1.0f);
	vehicleInputData.brake = math::clamp(newValue, -1.0f, 0.0f) * -1.0f;
}

//----------------------------------------------------

// Public, since the save states of its owners embed it.
struct SaveState
{
	float targetSpeed;
	float integral;
	float prevError;
}

fn SaveState VehicleSpeedController.captureState(&self)
{
	return { .targetSpeed = self.targetSpeed, .integral = self.pidData.integral, .prevError = self.pidData.prevError };
}

fn void VehicleSpeedController.restoreState(&self, SaveState state)
{
	self.targetSpeed = state.targetSpeed;
	self.pidData.integral = state.integral;
	self.pidData.prevError = state.prevError;
}
