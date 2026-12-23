// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::vehicles;
import basis;
import basis::bindings;

// MAX_WHEEL_COUNT and MAX_GEAR_COUNT are in basis::bindings, next to the interop structs that use them.

// Note that the values of this constset match the values of the gears enum in physx::PxVehicleGearsData.
constset VehicleGear : int
{
	GEAR_R = 0,
	GEAR_N = 1,
	GEAR_1 = 2,
	GEAR_2 = 3,
	GEAR_3 = 4,
	GEAR_4 = 5,
	GEAR_5 = 6,
	GEAR_6 = 7,
	GEAR_7 = 8,
	GEAR_8 = 9,
	GEAR_9 = 10,
	GEAR_10 = 11,

	GEAR_MAX_COUNT = 12,
}

fn VehicleGear gearFromInt(int value)
{
	if (value < 0 || value >= (int)VehicleGear.GEAR_MAX_COUNT)
	{
		return VehicleGear.GEAR_1;
	}
	return (VehicleGear)value;
}

fn String VehicleGear.asString(self)
{
	switch ((int)self)
	{
		case 0: return "R";
		case 1: return "N";
		case 2: return "1";
		case 3: return "2";
		case 4: return "3";
		case 5: return "4";
		case 6: return "5";
		case 7: return "6";
		case 8: return "7";
		case 9: return "8";
		case 10: return "9";
		default: return "10";
	}
}

struct VehicleInputData
{
	float acceleration; // Range: [0, 1]. 1 = Gas pedal fully pressed, 0 = pedal resting.
	float brake; // Range: [0, 1]. 1 = Brake pedal fully pressed, 0 = pedal resting.
	float steering; // Range: [-1, 1]. 1 = Steer to the right, -1 = steer to the left.
	float handbrake; // Range: [0, 1]. 1 = Handbrake fully engaged, 0 = handbrake fully disengaged.
}

struct VehicleStateInfo
{
	float engineRotationSpeed; // rad/s
	VehicleGear currentGear;
	float currentSpeedForward; // m/s
	bool inAir;
	bool hasStickyTires;
}

fn void VehicleStateInfo.init(&self)
{
	*self = { .currentGear = VehicleGear.GEAR_N };
}

// Mainly for save games. Plain data, so a component can put it straight into its SaveState.
struct VehicleDynamicState
{
	float[bindings::MAX_WHEEL_COUNT] wheelRotationSpeeds;
	float[bindings::MAX_WHEEL_COUNT] wheelRotationAngles;
	float engineRotationSpeed; // rad/s
	VehicleGear currentGear;
	VehicleGear targetGear;
	float gearSwitchTime;
	float autoBoxSwitchTime;
}

fn void VehicleDynamicState.init(&self)
{
	*self = { .currentGear = VehicleGear.GEAR_N, .targetGear = VehicleGear.GEAR_N };
}

struct VehicleWheelStateInfo
{
	PhysicsTransform localTransform;
	Vec3 contactPoint;
	float rotationSpeed; // rad/s
	float rotationAngle;
	float steeringAngle;
	bool inAir;
	float longitudinalSlip;
	float lateralSlip;
	float tireFriction;
	float suspensionJounce;
	float suspensionSpringForce;
	CppPtr surfaceMaterialCppPtr;
	bool stickyTire;
}

fn PhysicsMaterialPtr VehicleWheelStateInfo.getMaterial(&self)
{
	PhysicsMaterialPtr material = { .cppPtr = self.surfaceMaterialCppPtr };
	return material;
}
