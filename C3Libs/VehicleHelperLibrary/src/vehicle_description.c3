// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::vehicle_description;
import basis;
import basis::alloc_string;
import basis::json_helper;
import basis::resources::resource_manager;
import std::collections::list;
import std::collections::object;
import std::encoding::json;

const sz MAX_WHEEL_COUNT @local = (sz)bindings::MAX_WHEEL_COUNT;

alias VehicleDescriptionUpdateCallback = VoidDelegate0;

struct VehicleDescription
{
	Allocator allocator;
	List{VehicleDescriptionUpdateCallback} updateCallbackList;
	JsonResourcePtr jsonResource;

	VehicleControllerType vehicleControllerType;
	VehicleControllerDescription vehicleControllerDesc;

	AllocString autoGearBoxParameters;

	// The first wheelCount entries of the per-wheel arrays are in use.
	sz wheelCount;
	AllocString[MAX_WHEEL_COUNT] wheelRenderMaterials;
	AllocString[MAX_WHEEL_COUNT] wheelRenderMeshes;
	AllocString[MAX_WHEEL_COUNT] detachedWheelGameObjectTypes;
	Vec3[MAX_WHEEL_COUNT] detachedWheelLocalOffsets;

	bool drivingCameraEnabled;

	// Camera parameters when not hauling:
	Vec3 drivingCameraInitPosition;
	Vec3 drivingCameraLookAtPosition;
	float orbitCameraDistance;
	Vec3 orbitCameraLookAtPosition;
	float orbitCameraSidewaysOffset;
	float orbitCameraAimPitchOffset;

	// Camera parameters when hauling:
	Vec3 drivingCameraInitPositionHauling;
	Vec3 drivingCameraLookAtPositionHauling;
	float orbitCameraDistanceHauling;
	Vec3 orbitCameraLookAtPositionHauling;
	float orbitCameraSidewaysOffsetHauling;

	float topSpeed;
}

//----------------------------------------------------

fn void VehicleDescription.init(&self, Allocator allocator, JsonResourcePtr jsonResource, VehicleControllerType controllerType)
{
	*self = {
		.allocator = allocator,
		.jsonResource = jsonResource,
		.vehicleControllerType = controllerType,
		.drivingCameraEnabled = true,
	};

	self.updateCallbackList.init(allocator);
	self.autoGearBoxParameters.init(allocator);

	// All the strings are initialized, even if only some of them end up being used. Similarly,
	// all are deinitialized below, and only those that allocated memory will free it.
	for (sz i = 0; i < MAX_WHEEL_COUNT; ++i)
	{
		self.wheelRenderMaterials[i].init(allocator);
		self.wheelRenderMeshes[i].init(allocator);
		self.detachedWheelGameObjectTypes[i].init(allocator);
	}

	self.jsonResource.addRef();
}

fn void VehicleDescription.postInit(&self)
{
	resource_manager::registerResourceReloadedCallback{JsonResourcePtr}(self.jsonResource,
		delegate::method(ResourceCallback, self, &VehicleDescription.onResourceReloaded));

	self.loadFromJSON();
}

fn void VehicleDescription.beforeHotReload(&self)
{
	resource_manager::unregisterResourceReloadedCallback{JsonResourcePtr}(self.jsonResource,
		delegate::method(ResourceCallback, self, &VehicleDescription.onResourceReloaded));
}

fn void VehicleDescription.afterHotReload(&self)
{
	resource_manager::registerResourceReloadedCallback{JsonResourcePtr}(self.jsonResource,
		delegate::method(ResourceCallback, self, &VehicleDescription.onResourceReloaded));
}

fn void VehicleDescription.deinit(&self)
{
	resource_manager::unregisterResourceReloadedCallback{JsonResourcePtr}(self.jsonResource,
		delegate::method(ResourceCallback, self, &VehicleDescription.onResourceReloaded));

	self.autoGearBoxParameters.deinit();

	for (sz i = 0; i < MAX_WHEEL_COUNT; ++i)
	{
		self.wheelRenderMaterials[i].deinit();
		self.wheelRenderMeshes[i].deinit();
		self.detachedWheelGameObjectTypes[i].deinit();
	}

	self.updateCallbackList.free();
	self.jsonResource.release();
}

fn void VehicleDescription.addUpdateCallback(&self, VehicleDescriptionUpdateCallback callback)
{
	self.updateCallbackList.push(callback);
}

fn void VehicleDescription.removeUpdateCallback(&self, VehicleDescriptionUpdateCallback callback)
{
	foreach (i, cb : self.updateCallbackList)
	{
		if (cb.eql(callback))
		{
			self.updateCallbackList.remove_at(i);
			return;
		}
	}
}

//----------------------------------------------------

fn void VehicleDescription.onResourceReloaded(&self)
{
	self.loadFromJSON();

	foreach (cb : self.updateCallbackList)
	{
		cb.call();
	}
}

fn void VehicleDescription.loadFromJSON(&self)
{
	@pool()
	{
		Object*? parsed = json::tparse(self.jsonResource.getJsonData());
		if (catch err = parsed)
		{
			basis::fatalErrorWithFormat("Error loading vehicle description from JSON data: %s", err);
		}
		else
		{
			self.loadFromJSONObject(parsed);
		}
	};
}

fn void VehicleDescription.loadFromJSONObject(&self, Object* root)
{
	VehicleControllerDescription* desc = &self.vehicleControllerDesc;

	desc.chassisMass = json_helper::getFloatMember(root, "chassisMass");
	desc.chassisCenterOfMass = json_helper::getVec3Member(root, "chassisCenterOfMass");

	// Differential type.

	if (self.vehicleControllerType == VehicleControllerType.TYPE_4W)
	{
		switch (json_helper::getStringMember(root, "differentialType"))
		{
			case "LSFWD":
				desc.differentialType = DiffType.LIMITED_SLIP_FRONT_WD;
			case "LSRWD":
				desc.differentialType = DiffType.LIMITED_SLIP_REAR_WD;
			case "O4WD":
				desc.differentialType = DiffType.OPEN_4WD;
			case "OFWD":
				desc.differentialType = DiffType.OPEN_FRONT_WD;
			case "ORWD":
				desc.differentialType = DiffType.OPEN_REAR_WD;
			default:
				desc.differentialType = DiffType.LIMITED_SLIP_4WD;
		}
	}
	else
	{
		desc.differentialType = DiffType.NONE;
	}

	// Steering-related.

	desc.steerRiseRate = 2.5f;
	readOptionalFloat(root, "steerRiseRate", &desc.steerRiseRate);

	desc.steerFallRate = 5.0f;
	readOptionalFloat(root, "steerFallRate", &desc.steerFallRate);

	desc.steerVsForwardSpeed.clear();

	if (root.has_key("steerVsForwardSpeed"))
	{
		Object* steerVsForwardSpeedArray = json_helper::getArrayMember(root, "steerVsForwardSpeed");
		for (sz i = 0; i < steerVsForwardSpeedArray.get_len(); ++i)
		{
			desc.steerVsForwardSpeed.push(json_helper::numberAsFloat(steerVsForwardSpeedArray.get_at(i)));
		}
	}
	else
	{
		// Set some sensible defaults, pairs of speed and steering.
		desc.steerVsForwardSpeed.push_all({ 0.0f, 0.75f, 5.0f, 0.75f, 30.0f, 0.125f, 120.0f, 0.1f });
	}

	// Torque vectoring and engine/drive related.

	if (self.vehicleControllerType != VehicleControllerType.TYPE_NO_DRIVE)
	{
		if (root.has_key("torqueVectoring"))
		{
			Object* torqueVectoring = root.get("torqueVectoring") ?? null;
			desc.torqueVectoring.enabled = true;
			desc.torqueVectoring.torquePerWheelInAir = json_helper::getFloatMember(torqueVectoring, "torquePerWheelInAir");
			desc.torqueVectoring.wheelsOnGroundThreshold = json_helper::getUint32Member(torqueVectoring, "wheelsOnGroundThreshold");
		}
		else
		{
			desc.torqueVectoring.enabled = false;
		}

		desc.engineMaxRotationSpeed = json_helper::getFloatMember(root, "engineMaxRotationSpeed");
		desc.engineMaxTorque = json_helper::getFloatMember(root, "engineMaxTorque");

		Object* gearRatiosArray = json_helper::getArrayMember(root, "gearRatios");
		basis::@assert(gearRatiosArray.get_len() <= (sz)bindings::MAX_GEAR_COUNT);
		desc.gearRatios.clear();
		for (sz i = 0; i < gearRatiosArray.get_len(); ++i)
		{
			desc.gearRatios.push(json_helper::numberAsFloat(gearRatiosArray.get_at(i)));
		}

		self.autoGearBoxParameters.set(json_helper::getStringMember(root, "autoGearBoxParameters"));
	}

	// Wheels.

	desc.usesSweptWheels = false;
	readOptionalBool(root, "usesSweptWheels", &desc.usesSweptWheels);

	Object* wheelArray = json_helper::getArrayMember(root, "wheels");
	sz wheelCount = wheelArray.get_len();
	basis::@assert(wheelCount <= MAX_WHEEL_COUNT);
	basis::@assert(wheelCount >= 4);
	basis::@assert(wheelCount % 2 == 0);

	self.wheelCount = wheelCount;

	// If we have a wheel base, all wheels start out with its values.

	WheelDescription baseWheel;
	baseWheel.init();
	Vec3 baseDetachedOffset = { 0.0f, 1.0f, 0.0f };

	Object* wheelBase = root.get("wheelBase") ?? null;
	if (wheelBase)
	{
		self.readWheelFields(wheelBase, &baseWheel, &baseDetachedOffset, MAX_WHEEL_COUNT);
	}

	desc.wheels.clear();
	for (sz i = 0; i < wheelCount; ++i)
	{
		desc.wheels.push(baseWheel);
		self.detachedWheelLocalOffsets[i] = baseDetachedOffset;
	}

	// Collect data for the individual wheels:

	for (sz i = 0; i < wheelCount; ++i)
	{
		Object* wheelJson = wheelArray.get_at(i);
		WheelDescription* wheel = &desc.wheels[i];

		basis::@assert(wheelJson.has_key("offset"));
		wheel.offset = json_helper::getVec3Member(wheelJson, "offset");

		if (self.vehicleControllerType == VehicleControllerType.TYPE_NW)
		{
			basis::@assert(wheelJson.has_key("driven"));
			wheel.driven = json_helper::getBoolMember(wheelJson, "driven");
		}
		else
		{
			wheel.driven = false;
		}

		self.readWheelFields(wheelJson, wheel, &self.detachedWheelLocalOffsets[i], i);
	}

	// Cameras.

	self.drivingCameraEnabled = true;
	readOptionalBool(root, "drivingCameraEnabled", &self.drivingCameraEnabled);

	self.drivingCameraInitPosition = { 0.0f, 5.0f, -12.0f };
	self.drivingCameraLookAtPosition = { 0.0f, 1.3f, 0.0f };
	self.orbitCameraDistance = 15.0f;
	self.orbitCameraLookAtPosition = { 0.0f, 2.0f, 0.0f };
	self.orbitCameraSidewaysOffset = 0.0f;
	self.orbitCameraAimPitchOffset = 5.0f;

	readOptionalVec3(root, "drivingCameraInitPosition", &self.drivingCameraInitPosition);
	readOptionalVec3(root, "drivingCameraLookAtPosition", &self.drivingCameraLookAtPosition);
	readOptionalFloat(root, "orbitCameraDistance", &self.orbitCameraDistance);
	readOptionalVec3(root, "orbitCameraLookAtPosition", &self.orbitCameraLookAtPosition);
	readOptionalFloat(root, "orbitCameraSidewaysOffset", &self.orbitCameraSidewaysOffset);
	readOptionalFloat(root, "orbitCameraAimPitchOffset", &self.orbitCameraAimPitchOffset);

	self.drivingCameraInitPositionHauling = self.drivingCameraInitPosition;
	self.drivingCameraLookAtPositionHauling = self.drivingCameraLookAtPosition;
	self.orbitCameraDistanceHauling = self.orbitCameraDistance;
	self.orbitCameraLookAtPositionHauling = self.orbitCameraLookAtPosition;
	self.orbitCameraSidewaysOffsetHauling = self.orbitCameraSidewaysOffset;

	readOptionalVec3(root, "drivingCameraInitPositionHauling", &self.drivingCameraInitPositionHauling);
	readOptionalVec3(root, "drivingCameraLookAtPositionHauling", &self.drivingCameraLookAtPositionHauling);
	readOptionalFloat(root, "orbitCameraDistanceHauling", &self.orbitCameraDistanceHauling);
	readOptionalVec3(root, "orbitCameraLookAtPositionHauling", &self.orbitCameraLookAtPositionHauling);
	readOptionalFloat(root, "orbitCameraSidewaysOffsetHauling", &self.orbitCameraSidewaysOffsetHauling);

	readOptionalFloat(root, "topSpeed", &self.topSpeed);
}

// The fields a wheel and the wheel base share. With a wheel index of MAX_WHEEL_COUNT the
// strings are set for every wheel, as the wheel base does.
fn void VehicleDescription.readWheelFields(&self, Object* json, WheelDescription* wheel, Vec3* detachedOffset, sz wheelIndex)
{
	readOptionalFloat(json, "radius", &wheel.radius);
	readOptionalFloat(json, "mass", &wheel.mass);
	readOptionalFloat(json, "width", &wheel.width);
	readOptionalFloat(json, "maxSteerAngle", &wheel.maxSteerAngle);
	readOptionalFloat(json, "innerWheelMultiplier", &wheel.innerWheelMultiplier);
	readOptionalFloat(json, "maxBrakeTorque", &wheel.maxBrakeTorque);
	readOptionalFloat(json, "maxHandbrakeTorque", &wheel.maxHandbrakeTorque);
	readOptionalFloat(json, "maxSuspensionCompression", &wheel.maxSuspensionCompression);
	readOptionalFloat(json, "maxSuspensionDroop", &wheel.maxSuspensionDroop);
	readOptionalFloat(json, "springStrength", &wheel.springStrength);
	readOptionalFloat(json, "springDamperRate", &wheel.springDamperRate);
	readOptionalFloat(json, "camberAngleAtRest", &wheel.camberAngleAtRest);
	readOptionalFloat(json, "camberAngleAtMaxCompression", &wheel.camberAngleAtMaxCompression);
	readOptionalFloat(json, "camberAngleAtMaxDroop", &wheel.camberAngleAtMaxDroop);

	sz first = wheelIndex == MAX_WHEEL_COUNT ? 0 : wheelIndex;
	sz last = wheelIndex == MAX_WHEEL_COUNT ? self.wheelCount - 1 : wheelIndex;

	for (sz i = first; i <= last; ++i)
	{
		readOptionalString(json, "renderMaterial", &self.wheelRenderMaterials[i]);
		readOptionalString(json, "renderMesh", &self.wheelRenderMeshes[i]);
		readOptionalString(json, "detachedObjectType", &self.detachedWheelGameObjectTypes[i]);
	}

	readOptionalVec3(json, "detachedOffset", detachedOffset);
}

//----------------------------------------------------

fn void readOptionalFloat(Object* json, String name, float* value) @local
{
	if (json.has_key(name)) *value = json_helper::getFloatMember(json, name);
}

fn void readOptionalBool(Object* json, String name, bool* value) @local
{
	if (json.has_key(name)) *value = json_helper::getBoolMember(json, name);
}

fn void readOptionalVec3(Object* json, String name, Vec3* value) @local
{
	if (json.has_key(name)) *value = json_helper::getVec3Member(json, name);
}

fn void readOptionalString(Object* json, String name, AllocString* value) @local
{
	if (json.has_key(name)) value.set(json_helper::getStringMember(json, name));
}
