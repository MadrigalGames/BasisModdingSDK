// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::vehicle_controller;
import basis;
import basis::bindings;
import std::collections::fixedlist;

// Note that the values of these constsets match those on the C++ side.

constset VehicleControllerType : int
{
	TYPE_4W = 0,
	TYPE_NW = 1,
	TYPE_NO_DRIVE = 2,
}

constset DiffType : int
{
	NONE = 0,
	LIMITED_SLIP_4WD = 1,
	LIMITED_SLIP_FRONT_WD = 2,
	LIMITED_SLIP_REAR_WD = 3,
	OPEN_4WD = 4,
	OPEN_FRONT_WD = 5,
	OPEN_REAR_WD = 6,
}

// Wheel ordering:
// The first 4 wheels are the front/rear wheels.
// Index 0: Front left wheel
// Index 1: Front right wheel
// Index 2: Rear left wheel
// Index 3: Rear right wheel
// Index 4+: Other (eg. middle) wheels
// Even indices MUST be left side wheels, odd MUST be right side wheels.

struct WheelDescription
{
	float radius;
	float mass;
	float width;
	float maxSteerAngle;
	float maxBrakeTorque;
	float maxHandbrakeTorque;

	float maxSuspensionCompression;
	float maxSuspensionDroop;
	float springStrength;
	float springDamperRate;

	float camberAngleAtRest;
	float camberAngleAtMaxCompression;
	float camberAngleAtMaxDroop;

	Vec3 offset;
	bool driven; // Used only by NW controllers.

	// Used only by NW controllers.
	// Used to approximate Ackermann steering.
	float innerWheelMultiplier;
}

fn void WheelDescription.init(&self)
{
	*self = { .innerWheelMultiplier = 1.0f };
}

struct TorqueVectoringParameters
{
	bool enabled;

	// How much torque to deliver to wheels that are not touching the ground.
	float torquePerWheelInAir;

	// How many wheels need to be touching the ground for the torque vectoring to be enabled.
	uint wheelsOnGroundThreshold;
}

alias WheelDescriptionList = FixedList{WheelDescription, (sz)bindings::MAX_WHEEL_COUNT};
alias GearRatioList = FixedList{float, (sz)bindings::MAX_GEAR_COUNT};
alias SteerVsForwardSpeedTable = FixedList{float, (sz)bindings::STEER_VS_FORWARD_SPEED_TABLE_SIZE};

struct VehicleControllerDescription
{
	PhysicsActorPtr chassisRigidBody; // Leave null for no chassis rigid body.
	float chassisMass;
	Vec3 chassisCenterOfMass;

	WheelDescriptionList wheels;

	float engineMaxRotationSpeed; // rad/s
	float engineMaxTorque;

	DiffType differentialType;

	TorqueVectoringParameters torqueVectoring;

	GearRatioList gearRatios; // Including N & R.
	float gearSwitchTime;
	bool autoGearBox;

	float steerRiseRate;
	float steerFallRate;
	SteerVsForwardSpeedTable steerVsForwardSpeed;

	// If true, the vehicle must use VehicleWheelSwept as the material for the wheels.
	// If false, uses raycast wheels, and must use VehicleWheel as the material for the wheels.
	bool usesSweptWheels;
}

//----------------------------------------------------

struct VehicleControllerPtr
{
	CppPtr cppPtr;
	VehicleControllerType controllerType;
}

fn bool VehicleControllerPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void VehicleControllerPtr.reinit(&self, VehicleControllerDescription* desc)
{
	InteropVehCtrlDesc interopDesc;
	interopDesc.initFromDesc(desc);
	api::vehicleController_reinit(self.cppPtr, &interopDesc);
}

fn void VehicleControllerPtr.setInputData(&self, VehicleInputData inputData)
{
	InteropVehInputData interopData = {
		.acceleration = inputData.acceleration,
		.brake = inputData.brake,
		.steering = inputData.steering,
		.handbrake = inputData.handbrake,
	};

	api::vehicleController_setInputData(self.cppPtr, &interopData);
}

fn VehicleInputData VehicleControllerPtr.getInputData(&self)
{
	InteropVehInputData interopData;
	api::vehicleController_getInputData(self.cppPtr, &interopData);

	return {
		.acceleration = interopData.acceleration,
		.brake = interopData.brake,
		.steering = interopData.steering,
		.handbrake = interopData.handbrake,
	};
}

fn void VehicleControllerPtr.startGearChange(&self, VehicleGear targetGear)
{
	api::vehicleController_startGearChange(self.cppPtr, (int)targetGear);
}

fn void VehicleControllerPtr.forceGearChange(&self, VehicleGear targetGear)
{
	api::vehicleController_forceGearChange(self.cppPtr, (int)targetGear);
}

fn void VehicleControllerPtr.freezeInputData(&self, bool forceBrakes)
{
	api::vehicleController_freezeInputData(self.cppPtr, forceBrakes ? 1 : 0);
}

fn void VehicleControllerPtr.unfreezeInputData(&self)
{
	api::vehicleController_unfreezeInputData(self.cppPtr);
}

fn float VehicleControllerPtr.getFastestWheelRotationSpeed(&self)
{
	return api::vehicleController_getFastestWheelRotationSpeed(self.cppPtr);
}

fn void VehicleControllerPtr.addRef(&self)
{
	api::vehicleController_addRef(self.cppPtr);
}

fn void VehicleControllerPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::vehicleController_release(self.cppPtr);
	}
}

fn void VehicleControllerPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}

fn sz VehicleControllerPtr.getWheelCount(&self)
{
	return (sz)api::vehicleController_getWheelCount(self.cppPtr);
}

fn VehicleStateInfo VehicleControllerPtr.getStateInfo(&self)
{
	InteropVehStateInfo interopData;
	api::vehicleController_getStateInfo(self.cppPtr, &interopData);

	return {
		.engineRotationSpeed = interopData.engineRotationSpeed,
		.currentGear = (VehicleGear)interopData.currentGear,
		.currentSpeedForward = interopData.currentSpeedForward,
		.inAir = interopData.inAir,
		.hasStickyTires = interopData.hasStickyTires,
	};
}

fn VehicleDynamicState VehicleControllerPtr.getDynamicState(&self)
{
	InteropVehDynamicState interopData;
	api::vehicleController_getDynamicState(self.cppPtr, &interopData);

	return {
		.wheelRotationSpeeds = interopData.wheelRotationSpeeds,
		.wheelRotationAngles = interopData.wheelRotationAngles,
		.engineRotationSpeed = interopData.engineRotationSpeed,
		.currentGear = vehicles::gearFromInt(interopData.currentGear),
		.targetGear = vehicles::gearFromInt(interopData.targetGear),
		.gearSwitchTime = interopData.gearSwitchTime,
		.autoBoxSwitchTime = interopData.autoBoxSwitchTime,
	};
}

fn void VehicleControllerPtr.setDynamicState(&self, VehicleDynamicState state)
{
	InteropVehDynamicState interopData = {
		.wheelRotationSpeeds = state.wheelRotationSpeeds,
		.wheelRotationAngles = state.wheelRotationAngles,
		.engineRotationSpeed = state.engineRotationSpeed,
		.currentGear = (int)state.currentGear,
		.targetGear = (int)state.targetGear,
		.gearSwitchTime = state.gearSwitchTime,
		.autoBoxSwitchTime = state.autoBoxSwitchTime,
	};
	api::vehicleController_setDynamicState(self.cppPtr, &interopData);
}

fn VehicleWheelStateInfo VehicleControllerPtr.getWheelStateInfo(&self, sz wheelIndex)
{
	InteropVehWheelStateInfo interopData;
	api::vehicleController_getWheelStateInfo(self.cppPtr, (uint)wheelIndex, &interopData);

	return {
		.localTransform = { .position = interopData.localPos, .orientation = interopData.localOri },
		.contactPoint = interopData.contactPoint,
		.rotationSpeed = interopData.rotationSpeed,
		.rotationAngle = interopData.rotationAngle,
		.steeringAngle = interopData.steeringAngle,
		.inAir = interopData.inAir,
		.longitudinalSlip = interopData.longitudinalSlip,
		.lateralSlip = interopData.lateralSlip,
		.tireFriction = interopData.tireFriction,
		.suspensionJounce = interopData.suspensionJounce,
		.suspensionSpringForce = interopData.suspensionSpringForce,
		.surfaceMaterialCppPtr = interopData.surfaceMaterialCppPtr,
		.stickyTire = interopData.stickyTire,
	};
}
