// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::interop_types;
import basis;
import basis::bindings;

fn void InteropVehCtrlDesc.initFromDesc(&self, VehicleControllerDescription* desc)
{
	*self = {};

	self.chassisRigidBodyIntPtr = desc.chassisRigidBody.cppPtr;
	self.chassisMass = desc.chassisMass;
	self.chassisCenterOfMass = desc.chassisCenterOfMass;

	self.wheelCount = (uint)desc.wheels.len();
	foreach (i, wheel : desc.wheels.array_view())
	{
		self.wheels[i].radius = wheel.radius;
		self.wheels[i].mass = wheel.mass;
		self.wheels[i].width = wheel.width;
		self.wheels[i].maxSteerAngle = wheel.maxSteerAngle;
		self.wheels[i].maxBrakeTorque = wheel.maxBrakeTorque;
		self.wheels[i].maxHandbrakeTorque = wheel.maxHandbrakeTorque;
		self.wheels[i].maxSuspensionCompression = wheel.maxSuspensionCompression;
		self.wheels[i].maxSuspensionDroop = wheel.maxSuspensionDroop;
		self.wheels[i].springStrength = wheel.springStrength;
		self.wheels[i].springDamperRate = wheel.springDamperRate;
		self.wheels[i].camberAngleAtRest = wheel.camberAngleAtRest;
		self.wheels[i].camberAngleAtMaxCompression = wheel.camberAngleAtMaxCompression;
		self.wheels[i].camberAngleAtMaxDroop = wheel.camberAngleAtMaxDroop;
		self.wheels[i].offset = wheel.offset;
		self.wheels[i].driven = wheel.driven;
		self.wheels[i].innerWheelMultiplier = wheel.innerWheelMultiplier;
	}

	self.engineMaxRotationSpeed = desc.engineMaxRotationSpeed;
	self.engineMaxTorque = desc.engineMaxTorque;
	self.differentialType = (int)desc.differentialType;
	self.torqueVectoringEnabled = desc.torqueVectoring.enabled;
	self.torquePerWheelInAir = desc.torqueVectoring.torquePerWheelInAir;
	self.wheelsOnGroundThreshold = desc.torqueVectoring.wheelsOnGroundThreshold;

	self.gearCount = (uint)desc.gearRatios.len();
	foreach (i, gearRatio : desc.gearRatios.array_view())
	{
		self.gearRatios[i] = gearRatio;
	}

	self.gearSwitchTime = desc.gearSwitchTime;
	self.autoGearBox = desc.autoGearBox;

	self.steerRiseRate = desc.steerRiseRate;
	self.steerFallRate = desc.steerFallRate;

	self.steerVsForwardSpeedCount = (uint)desc.steerVsForwardSpeed.len();
	foreach (i, value : desc.steerVsForwardSpeed.array_view())
	{
		self.steerVsForwardSpeed[i] = value;
	}

	self.usesSweptWheels = desc.usesSweptWheels;
}
