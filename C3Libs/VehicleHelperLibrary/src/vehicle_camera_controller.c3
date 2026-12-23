// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::vehicle_camera_controller;
import basis;
import basis::input;
import basis::physics::physics_scene;

//----------------------------------------------------
// TODO: Turn these into hot values when we have support for them.

const float CAMERA_CATCH_UP_SPEED @local = 0.06666666f;

const float CAMERA_WIDER_FOV_CATCH_UP_SPEED @local = 0.05f;
const float CAMERA_NARROWER_FOV_CATCH_UP_SPEED @local = 0.5f;
const bool ADJUST_FOV_WITH_SPEED @local = true;

const float CAMERA_DEFAULT_FOV @local = 0.25f * basis::math::PI;
const float CAMERA_DEFAULT_HAULING_FOV @local = 0.28f * basis::math::PI;

const float CAMERA_MAX_FOV @local = 0.40f * basis::math::PI;

const float CAMERA_MIN_FOV_SPEED @local = 4.0f;
const float CAMERA_MAX_FOV_SPEED @local = 27.77777f;

const float ORBIT_H_MOUSE_SENSITIVITY @local = 0.05f;
const float ORBIT_V_MOUSE_SENSITIVITY @local = 0.05f;

const float ORBIT_H_GAMEPAD_SENSITIVITY @local = 0.03f;
const float ORBIT_V_GAMEPAD_SENSITIVITY @local = 0.02f;

const float ORBIT_TARGET_OFFSET @local = 0.02f;
const bool ORBIT_AIM_ACCELERATION @local = true;

const float BLEND_TO_DRIVING_SPEED @local = 0.02f;
const float BLEND_TO_ORBIT_SPEED @local = 0.04f;

const float BLEND_TO_NON_HAULING_SPEED @local = 0.015f;
const float BLEND_TO_HAULING_SPEED @local = 0.015f;

const float COLLISION_SPHERE_RADIUS @local = 1.0f;
const float COLLISION_RETURN_SPEED @local = 0.05f;

const float COLLISION_AABB_SCALE @local = 1.4f;

const bool PRINT_DRIVING_CAMERA_VECTORS @local = false;

const float DEFAULT_ORBIT_DISTANCE @local = 25.0f;
const float FAR_PLANE @local = 1600.0f;

//----------------------------------------------------

enum VehicleCameraMode : char
{
	DRIVING,
	ORBIT,
}

struct DrivingModeData
{
	Vec3 wantedLocalPosition;
	Vec3 wantedLocalLookAtPos;
	float cameraTargetDistance;
	bool firstUpdateAfterSettingParameters;
	float fovSpeed;
	float fov;
	float lastCollisionDistance;
	Vec3 wantedWorldPosition;
	Vec3 wantedWorldLookAtPos;
	Vec3 currentPosition;
	Vec3 currentLookAtPosition;
	TransformInterpolator interpolator;

	// Used instead of the wanted pose by the first update after the parameters are set.
	bool hasRestoredLocalPositions;
	Vec3 restoredLocalPosition;
	Vec3 restoredLocalLookAtPosition;
}

struct OrbitModeData
{
	Vec3 lookAtPosition; // This is an offset from the vehicle position, in world space.
	float horizontalRotation;
	float verticalRotation;
	float fov;
	float lastCollisionDistance;
	SceneNodePtr vehicleNode;
	SceneNodePtr verticalTiltNode;
	SceneNodePtr cameraNode;
	TransformInterpolator interpolator;
}

struct VehicleCameraController
{
	ClientPtr client;
	PhysicsScenePtr physicsScene;

	Mat43 vehicleWorldMatrix;

	bool enabled;
	VehicleCameraMode vehicleCameraMode;
	bool haulingEnabled;

	// When this is 0.0 we are fully in driving mode. When, 1.0, fully in orbit mode.
	float cameraModeBlendFactor;
	FloatInterpolator cameraModeBlendFactorInterpolator;

	// When this is 0.0 we are fully in normal mode. When, 1.0, fully in hauling mode.
	float haulingBlendFactor;
	FloatInterpolator haulingBlendFactorInterpolator;

	Vec3 cameraPosition;
	Quaternion cameraOrientation;
	float cameraFov;

	bool drivingCameraEnabled;

	DrivingModeData[2] drivingModeData;
	OrbitModeData[2] orbitModeData;

	bool usingGamepad;

	bool invertYMouse;
	bool invertYGamepad;

	uint ignoreCameraCollisionsTagFlag;
	uint blocksCameraTagFlag;
	StringHash vehicleObjectNameHash;
	physics_scene::RayCastCallback sweepCallback;
}

//----------------------------------------------------

fn void VehicleCameraController.init(&self, ClientPtr client, bool invertYMouse, bool invertYGamepad,
	uint ignoreCameraCollisionsTagFlag, uint blocksCameraTagFlag)
{
	*self = {
		.client = client,
		.physicsScene = client.getPrimaryPhysicsScene(),
		.vehicleWorldMatrix = mat43::IDENTITY,
		.vehicleCameraMode = VehicleCameraMode.DRIVING,
		.cameraOrientation = quaternion::IDENTITY,
		.cameraFov = basis::math::PI * 0.25f,
		.drivingCameraEnabled = true,
		.invertYMouse = invertYMouse,
		.invertYGamepad = invertYGamepad,
		.ignoreCameraCollisionsTagFlag = ignoreCameraCollisionsTagFlag,
		.blocksCameraTagFlag = blocksCameraTagFlag,
	};

	for (sz i = 0; i < 2; ++i)
	{
		self.drivingModeData[i].firstUpdateAfterSettingParameters = true;
		self.drivingModeData[i].lastCollisionDistance = -1.0f;
		self.orbitModeData[i].lastCollisionDistance = -1.0f;
	}
}

fn void VehicleCameraController.postInit(&self)
{
	for (sz i = 0; i < 2; ++i)
	{
		OrbitModeData* orbit = &self.orbitModeData[i];
		orbit.vehicleNode = scene_node::newNode();
		orbit.verticalTiltNode = orbit.vehicleNode.createChildNode();
		orbit.cameraNode = orbit.verticalTiltNode.createChildNode();
		orbit.cameraNode.setPosition({ 0.0f, 0.0f, -DEFAULT_ORBIT_DISTANCE });

		self.drivingModeData[i].fov = CAMERA_DEFAULT_FOV;

		orbit.fov = i == 0 ? CAMERA_DEFAULT_FOV : CAMERA_DEFAULT_HAULING_FOV;
	}
}

fn void VehicleCameraController.deinit(&self)
{
	if (self.enabled)
	{
		self.disable();
	}

	for (sz i = 0; i < 2; ++i)
	{
		OrbitModeData* orbit = &self.orbitModeData[i];
		orbit.vehicleNode.destroyAllChildNodes();
		orbit.vehicleNode.deinit();

		orbit.cameraNode = {};
		orbit.verticalTiltNode = {};
		orbit.vehicleNode = {};
	}
}

//----------------------------------------------------

fn void VehicleCameraController.enable(&self)
{
	VehicleCameraMode mode = self.drivingCameraEnabled ? VehicleCameraMode.DRIVING : VehicleCameraMode.ORBIT;

	basis::@assert(!self.enabled);

	self.orbitModeData[0].verticalRotation = 0.35f;
	self.orbitModeData[1].verticalRotation = 0.35f;

	self.vehicleCameraMode = mode;
	self.cameraModeBlendFactor = mode == VehicleCameraMode.DRIVING ? 0.0f : 1.0f;

	self.enabled = true;
}

fn void VehicleCameraController.disable(&self)
{
	basis::@assert(self.enabled);
	self.enabled = false;
}

fn void VehicleCameraController.toggleMode(&self)
{
	self.vehicleCameraMode = self.vehicleCameraMode == VehicleCameraMode.DRIVING ? VehicleCameraMode.ORBIT : VehicleCameraMode.DRIVING;
}

fn void VehicleCameraController.setHaulingCamera(&self, bool enabled, bool blendBetweenModes)
{
	self.haulingEnabled = enabled;

	if (!blendBetweenModes)
	{
		self.haulingBlendFactor = enabled ? 1.0f : 0.0f;
	}
}

fn void VehicleCameraController.tick(
	&self,
	StringHash vehicleObjectNameHash,
	Vec3 vehiclePosition,
	Quaternion vehicleOrientation,
	Vec3 vehicleLinearVelocity,
	Vec3 vehicleAngularVelocity,
	float orbitModeHorizontalDelta,
	float orbitModeVerticalDelta)
{
	self.vehicleObjectNameHash = vehicleObjectNameHash;
	self.usingGamepad = input::getGameInputMode() == GameInputMode.GAMEPAD;

	bool invertY = (self.usingGamepad && self.invertYGamepad) || (!self.usingGamepad && self.invertYMouse);
	float verticalDelta = invertY ? -orbitModeVerticalDelta : orbitModeVerticalDelta;

	// Update the camera mode blend factor.
	if (self.vehicleCameraMode == VehicleCameraMode.DRIVING)
	{
		self.cameraModeBlendFactor = basis::math::clamp(self.cameraModeBlendFactor - BLEND_TO_DRIVING_SPEED, 0.0f, 1.0f);
	}
	else
	{
		self.cameraModeBlendFactor = basis::math::clamp(self.cameraModeBlendFactor + BLEND_TO_ORBIT_SPEED, 0.0f, 1.0f);
	}
	self.cameraModeBlendFactorInterpolator.pushFloat(self.cameraModeBlendFactor);

	// Update the hauling blend factor.
	if (self.haulingEnabled)
	{
		self.haulingBlendFactor = basis::math::clamp(self.haulingBlendFactor + BLEND_TO_HAULING_SPEED, 0.0f, 1.0f);
	}
	else
	{
		self.haulingBlendFactor = basis::math::clamp(self.haulingBlendFactor - BLEND_TO_NON_HAULING_SPEED, 0.0f, 1.0f);
	}
	self.haulingBlendFactorInterpolator.pushFloat(self.haulingBlendFactor);

	self.vehicleWorldMatrix = mat43::fromOrientationPosition(vehicleOrientation, vehiclePosition);

	for (sz i = 0; i < 2; ++i)
	{
		// Check if we are fully in normal or hauling mode, as opposed to blending between them.
		bool fullyNormal = self.haulingBlendFactor == 0.0f;
		bool fullyHauling = self.haulingBlendFactor == 1.0f;

		// Check if we are fully in driving or orbit camera mode, as opposed to blending between them.
		bool fullyDriving = self.cameraModeBlendFactor == 0.0f;
		bool fullyOrbit = self.cameraModeBlendFactor == 1.0f;

		// See if we should check camera collisions.
		// (No point in doing normal mode collisions if we are fully in hauling mode and vice versa).
		bool checkCameraModeCollisions = (i == 0 && !fullyHauling) || (i == 1 && !fullyNormal);

		self.tickDrivingCamera(
			&self.drivingModeData[i],
			vehiclePosition,
			vehicleLinearVelocity,
			checkCameraModeCollisions && !fullyOrbit);

		self.tickOrbitCamera(
			&self.orbitModeData[i],
			vehiclePosition,
			vehicleLinearVelocity,
			orbitModeHorizontalDelta,
			verticalDelta,
			checkCameraModeCollisions && !fullyDriving);
	}
}

fn void VehicleCameraController.update(&self, float deltaTime)
{
	if (!self.enabled) return;

	float interpolationFactor = self.client.getInterpolationFactor32();

	Vec3 pos;
	Quaternion ori;
	float fov;

	if (self.haulingBlendFactor == 0.0f)
	{
		// Fully blended to normal (non-hauling mode).
		self.getBlendedCameraTransform(&pos, &ori, &fov, interpolationFactor, false);
	}
	else if (self.haulingBlendFactor == 1.0f)
	{
		// Fully blended to hauling mode.
		self.getBlendedCameraTransform(&pos, &ori, &fov, interpolationFactor, true);
	}
	else
	{
		// Blending between hauling and non-hauling modes.

		Vec3 nonHaulingPos;
		Quaternion nonHaulingOri;
		float nonHaulingFov;
		self.getBlendedCameraTransform(&nonHaulingPos, &nonHaulingOri, &nonHaulingFov, interpolationFactor, false);

		Vec3 haulingPos;
		Quaternion haulingOri;
		float haulingFov;
		self.getBlendedCameraTransform(&haulingPos, &haulingOri, &haulingFov, interpolationFactor, true);

		float interpolatedHaulingBlendFactor = self.haulingBlendFactorInterpolator.getInterpolatedFloat(interpolationFactor);
		pos = vec3::smoothStep(interpolatedHaulingBlendFactor, nonHaulingPos, haulingPos);
		ori = quaternion::slerp(basis::math::smoothStep(interpolatedHaulingBlendFactor, 0.0f, 1.0f), nonHaulingOri, haulingOri);
		fov = basis::math::smoothStep(interpolatedHaulingBlendFactor, nonHaulingFov, haulingFov);
	}

	self.cameraPosition = pos;
	self.cameraOrientation = ori;
	self.cameraFov = fov;
}

fn void VehicleCameraController.setParameters(
	&self,
	bool drivingCameraEnabled,
	Vec3 drivingModeInitialPosition,
	Vec3 drivingModeLookAtPosition,
	float orbitModeDistance,
	Vec3 orbitModeLookAtPosition,
	float orbitCameraSidewaysOffset,
	Vec3 drivingModeInitialPositionHauling,
	Vec3 drivingModeLookAtPositionHauling,
	float orbitModeDistanceHauling,
	Vec3 orbitModeLookAtPositionHauling,
	float orbitCameraSidewaysOffsetHauling)
{
	self.drivingCameraEnabled = drivingCameraEnabled;

	if (self.vehicleCameraMode == VehicleCameraMode.DRIVING && !self.drivingCameraEnabled)
	{
		self.vehicleCameraMode = VehicleCameraMode.ORBIT;
	}

	// Normal (non-hauling):

	DrivingModeData* driving = &self.drivingModeData[0];
	driving.wantedLocalPosition = drivingModeInitialPosition;
	driving.wantedLocalLookAtPos = drivingModeLookAtPosition;
	driving.cameraTargetDistance = (driving.wantedLocalLookAtPos - driving.wantedLocalPosition).length();
	driving.firstUpdateAfterSettingParameters = true;

	self.orbitModeData[0].cameraNode.setPosition({ orbitCameraSidewaysOffset, 0.0f, -orbitModeDistance });
	self.orbitModeData[0].lookAtPosition = orbitModeLookAtPosition;

	// Hauling:

	driving = &self.drivingModeData[1];
	driving.wantedLocalPosition = drivingModeInitialPositionHauling;
	driving.wantedLocalLookAtPos = drivingModeLookAtPositionHauling;
	driving.cameraTargetDistance = (driving.wantedLocalLookAtPos - driving.wantedLocalPosition).length();
	driving.firstUpdateAfterSettingParameters = true;

	self.orbitModeData[1].cameraNode.setPosition({ orbitCameraSidewaysOffsetHauling, 0.0f, -orbitModeDistanceHauling });
	self.orbitModeData[1].lookAtPosition = orbitModeLookAtPositionHauling;
}

//----------------------------------------------------

fn void VehicleCameraController.tickDrivingCamera(
	&self,
	DrivingModeData* data,
	Vec3 vehiclePosition,
	Vec3 vehicleLinearVelocity,
	bool checkCollisions)
{
	Vec3 horizontalVelocity = { vehicleLinearVelocity.x, 0.0f, vehicleLinearVelocity.z };
	float horizontalSpeed = horizontalVelocity.length();

	// We adjust the FOV with the horizontal speed of the vehicle, but to avoid
	// jerking the camera FOV as the speed changes rapidly we maintain a "fov speed"
	// member which smoothly follows the speed changes. The catch-up speed
	// values specify how tightly it follows the actual speed.
	// 1.0 = Follow the actual speed closely, while lower values make changes smoother.
	// We have separate values for wider and narrower FOVs, since it usually
	// should take a while to make the FOV wider while it is a good idea to quickly
	// let it fall back to a narrower value (eg. if the car suddenly stops).

	if (!basis::math::floatsAlmostEqual(horizontalSpeed, data.fovSpeed))
	{
		if (horizontalSpeed > data.fovSpeed)
		{
			data.fovSpeed += CAMERA_WIDER_FOV_CATCH_UP_SPEED * (horizontalSpeed - data.fovSpeed);
		}
		else if (horizontalSpeed < data.fovSpeed)
		{
			data.fovSpeed -= CAMERA_NARROWER_FOV_CATCH_UP_SPEED * (data.fovSpeed - horizontalSpeed);
		}
	}

	float fovAdjustment = 0.0f;
	if (ADJUST_FOV_WITH_SPEED)
	{
		// Make the camera FOV larger as the speed increases.
		float fovFactor = basis::math::remapFloat(data.fovSpeed, CAMERA_MIN_FOV_SPEED, CAMERA_MAX_FOV_SPEED, 0.0f, 1.0f);
		fovAdjustment = basis::math::smoothStep(fovFactor, 0.0f, 1.0f);
		data.fov = basis::math::smoothStep(fovFactor, CAMERA_DEFAULT_FOV, CAMERA_MAX_FOV);
	}
	else
	{
		data.fov = CAMERA_DEFAULT_FOV;
	}

	data.wantedWorldPosition = self.vehicleWorldMatrix.transformPoint(data.wantedLocalPosition);
	data.wantedWorldLookAtPos = self.vehicleWorldMatrix.transformPoint(data.wantedLocalLookAtPos);

	if (ADJUST_FOV_WITH_SPEED)
	{
		// As the FOV increases, move the camera closer to the vehicle to compensate.
		Vec3 camForward = (data.wantedWorldLookAtPos - data.wantedWorldPosition).normalized();
		data.wantedWorldPosition += camForward.multiplyFloat(data.cameraTargetDistance * 0.75f * fovAdjustment);
	}

	// Don't let the camera Y position go below the vehicle's Y position.
	data.wantedWorldPosition.y = basis::math::max(data.wantedWorldPosition.y, vehiclePosition.y);

	if (data.firstUpdateAfterSettingParameters)
	{
		data.firstUpdateAfterSettingParameters = false;

		data.interpolator.clear();

		if (data.hasRestoredLocalPositions)
		{
			data.currentPosition = self.vehicleWorldMatrix.transformPoint(data.restoredLocalPosition);
			data.currentLookAtPosition = self.vehicleWorldMatrix.transformPoint(data.restoredLocalLookAtPosition);
			data.hasRestoredLocalPositions = false;
		}
		else
		{
			data.currentPosition = data.wantedWorldPosition;
			data.currentLookAtPosition = data.wantedWorldLookAtPos;
		}
	}
	else
	{
		data.currentPosition = data.currentPosition.lerp(data.wantedWorldPosition, CAMERA_CATCH_UP_SPEED);
		data.currentLookAtPosition = data.currentLookAtPosition.lerp(data.wantedWorldLookAtPos, CAMERA_CATCH_UP_SPEED);
	}

	// Calculate the orientation based on the camera position and camera look at position.

	Quaternion currentOrientation = quaternion::IDENTITY;

	if (!basis::math::vec3sAlmostEqual(data.currentPosition, data.currentLookAtPosition))
	{
		Mat43 m;
		m.lookAtSafe(data.currentPosition, data.currentLookAtPosition, vec3::UNIT_Y);
		currentOrientation.fromRotationMatrix(m);
	}

	if (checkCollisions)
	{
		// Check for camera collisions with the environment and move towards the look-at position if needed.
		data.currentPosition = self.resolveCollisions(data.currentPosition, data.currentLookAtPosition, &data.lastCollisionDistance);
	}
	else
	{
		data.lastCollisionDistance = -1.0f;
	}

	data.interpolator.pushTransform(data.currentPosition, currentOrientation);

	if (PRINT_DRIVING_CAMERA_VECTORS)
	{
		basis::printf("Camera - pos: [%f, %f, %f], lookat: [%f, %f, %f]\n",
			data.currentPosition.x, data.currentPosition.y, data.currentPosition.z,
			data.currentLookAtPosition.x, data.currentLookAtPosition.y, data.currentLookAtPosition.z);
	}
}

fn void VehicleCameraController.tickOrbitCamera(
	&self,
	OrbitModeData* data,
	Vec3 vehiclePosition,
	Vec3 vehicleLinearVelocity,
	float orbitModeHorizontalDelta,
	float orbitModeVerticalDelta,
	bool checkCollisions)
{
	float horizontalDelta = orbitModeHorizontalDelta;
	float verticalDelta = orbitModeVerticalDelta;

	if (ORBIT_AIM_ACCELERATION && self.usingGamepad)
	{
		self.doAimAcceleration(&horizontalDelta, &verticalDelta);
	}

	float hSensitivity = self.usingGamepad ? ORBIT_H_GAMEPAD_SENSITIVITY : ORBIT_H_MOUSE_SENSITIVITY;
	float vSensitivity = self.usingGamepad ? ORBIT_V_GAMEPAD_SENSITIVITY : ORBIT_V_MOUSE_SENSITIVITY;

	// Apply the rotations:

	if (self.vehicleCameraMode == VehicleCameraMode.ORBIT)
	{
		if (horizontalDelta != 0.0f)
		{
			data.horizontalRotation += horizontalDelta * hSensitivity;
			if (data.horizontalRotation < 0.0f) data.horizontalRotation += basis::math::TWO_PI;
			if (data.horizontalRotation > basis::math::TWO_PI) data.horizontalRotation -= basis::math::TWO_PI;
		}

		data.verticalRotation = basis::math::clamp(data.verticalRotation - verticalDelta * vSensitivity, 0.0f, 1.0f);
	}
	else
	{
		// We have fully blended to the driving camera, keep the horizontalRotation aligned with the vehicle orientation
		// so that we get a nice transition back to the orbit camera later.
		if (self.cameraModeBlendFactor == 0.0f)
		{
			Vec3 vehicleForward = self.vehicleWorldMatrix.getZ();
			data.horizontalRotation = basis::math::atan2(vehicleForward.x, vehicleForward.z);
		}
	}

	// Move the vehicle node along with the vehicle:

	Vec3 cameraTarget = vehiclePosition + vehicleLinearVelocity.multiplyFloat(ORBIT_TARGET_OFFSET) + data.lookAtPosition;

	data.vehicleNode.setPositionInSpace(cameraTarget, CoordinateSpace.PARENT, true);

	// Rotate the nodes:

	// The up/down value is normalized (0..1). 0 means no rotation while 1 means
	// 90 degrees rotation (looking at the avatar from straight above).

	float lowestAngle = -basis::math::degreesToRadians(20.0f);
	float highestAngle = basis::math::degreesToRadians(70.0f);
	float upDownRotation = basis::math::remapFloat(data.verticalRotation, 0.0f, 1.0f, lowestAngle, highestAngle);

	Quaternion leftRightOrientation;
	leftRightOrientation.setRotationY(data.horizontalRotation);

	Quaternion upDownOrientation;
	upDownOrientation.setRotationX(upDownRotation);

	data.vehicleNode.setOrientationInSpace(leftRightOrientation, CoordinateSpace.PARENT, true);
	data.verticalTiltNode.setOrientationInSpace(upDownOrientation, CoordinateSpace.PARENT, true);

	// Calculate the world space transform of the camera node and push to the interpolator:

	Vec3 currentPosition = data.cameraNode.getPositionInSpace(CoordinateSpace.WORLD);
	Quaternion currentOrientation = data.cameraNode.getOrientationInSpace(CoordinateSpace.WORLD);

	if (checkCollisions)
	{
		// The verticalTiltNode is the node the camera looks at.
		// Check for camera collisions with the environment and move towards the verticalTiltNode if needed.
		Vec3 lookAtPos = data.verticalTiltNode.getPositionInSpace(CoordinateSpace.WORLD);
		currentPosition = self.resolveCollisions(currentPosition, lookAtPos, &data.lastCollisionDistance);
	}
	else
	{
		data.lastCollisionDistance = -1.0f;
	}

	data.interpolator.pushTransform(currentPosition, currentOrientation);
}

// Moves the camera towards the look-at position when the environment is in the way. The last
// collision distance smooths the movement back out, using the distance left to move as an
// error multiplier.
fn Vec3 VehicleCameraController.resolveCollisions(&self, Vec3 currentPosition, Vec3 lookAtPos, float* lastCollisionDistance)
{
	if (basis::math::vec3sAlmostEqual(currentPosition, lookAtPos)) return currentPosition;

	Vec3 sweepDir = currentPosition - lookAtPos;
	float originalDistance = sweepDir.normalizeAndReturnPrevLength();

	if (*lastCollisionDistance >= 0.0f && *lastCollisionDistance < originalDistance)
	{
		float distanceError = originalDistance - *lastCollisionDistance;
		*lastCollisionDistance += COLLISION_RETURN_SPEED * distanceError;
	}
	else
	{
		*lastCollisionDistance = originalDistance;
	}

	if (try hit = self.sweepForCollisions(currentPosition, lookAtPos, sweepDir, originalDistance))
	{
		float distance = hit.distance;

		if (*lastCollisionDistance < distance)
		{
			distance = *lastCollisionDistance;
		}
		else
		{
			*lastCollisionDistance = distance;
		}

		return lookAtPos + sweepDir.multiplyFloat(distance);
	}

	return lookAtPos + sweepDir.multiplyFloat(*lastCollisionDistance);
}

fn void VehicleCameraController.getBlendedCameraTransform(
	&self,
	Vec3* position,
	Quaternion* rotation,
	float* fov,
	float interpolationFactor,
	bool hauling)
{
	// Blend the camera transforms:

	Vec3 drivingPos = vec3::ZERO;
	Quaternion drivingOri = quaternion::IDENTITY;

	Vec3 orbitPos = vec3::ZERO;
	Quaternion orbitOri = quaternion::IDENTITY;

	sz dataIndex = hauling ? 1 : 0;

	float camModeBlendFactor = self.cameraModeBlendFactorInterpolator.getInterpolatedFloat(interpolationFactor);

	self.drivingModeData[dataIndex].interpolator.getInterpolatedTransform(interpolationFactor, &drivingPos, &drivingOri);
	self.orbitModeData[dataIndex].interpolator.getInterpolatedTransform(interpolationFactor, &orbitPos, &orbitOri);

	*position = vec3::smoothStep(camModeBlendFactor, drivingPos, orbitPos);
	*rotation = quaternion::slerp(basis::math::smoothStep(camModeBlendFactor, 0.0f, 1.0f), drivingOri, orbitOri);

	// Blend the FOVs:

	*fov = basis::math::smoothStep(camModeBlendFactor, self.drivingModeData[dataIndex].fov, self.orbitModeData[dataIndex].fov);
}

fn void VehicleCameraController.doAimAcceleration(&self, float* horizontal, float* vertical)
{
	// TODO: Port this over from the C++ version.
}

// A hit only counts when the camera is inside the AABB of the hit object. This allows the
// camera to move behind tall slim objects like trees and electric poles.
fn physics_scene::RayCastResult? VehicleCameraController.sweepForCollisions(&self, Vec3 currentPosition, Vec3 currentLookAtPosition,
	Vec3 sweepDir, float originalDistance)
{
	uint blockingActors = (uint)PhysicsActorType.RIGID_BODY_STATIC | (uint)PhysicsActorType.HEIGHT_FIELD |
		(uint)PhysicsActorType.RIGID_BODY_DYNAMIC;

	self.sweepCallback.shouldReportHit.initMethod(self, &VehicleCameraController.shouldSweepReportHit);

	physics_scene::RayCastResult[8] hitResults;
	uint hitCount = self.physicsScene.sphereSweepWithCallback(COLLISION_SPHERE_RADIUS, currentLookAtPosition, sweepDir, originalDistance,
		hitResults[..], blockingActors, &self.sweepCallback);

	for (uint i = 0; i < hitCount; ++i)
	{
		physics_scene::RayCastResult* hit = &hitResults[i];

		if (hit.distance >= originalDistance) continue;
		if (hit.physicsActorCppPtr == 0) continue;

		PhysicsActorPtr actor = hit.getPhysicsActor();

		if (actor.actorType == PhysicsActorType.RIGID_BODY_DYNAMIC)
		{
			if (hit.distance <= 0.0f) continue;
			if (self.isInsideActor(currentPosition, actor)) return *hit;
			continue;
		}

		// Check if we should ignore this hit.
		GameObjectPtr go = hit.getGameObject();
		if (!go.isNull() && (go.getGameTag() & self.ignoreCameraCollisionsTagFlag) != 0) continue;

		Aabb hitObjectBounds = actor.getWorldBounds();

		// We scale the collision AABB a bit to make it more likely we hit it.
		// We seem to get a bit nicer results this way.
		hitObjectBounds.scale(COLLISION_AABB_SCALE);

		if (hitObjectBounds.containsVec3(currentPosition)) return *hit;
	}

	return NOT_FOUND~;
}

fn bool VehicleCameraController.shouldSweepReportHit(&self, PhysicsActorPtr actor)
{
	if (actor.actorType != PhysicsActorType.RIGID_BODY_DYNAMIC) return true;

	GameObjectPtr go = actor.getAssociatedGameObject();
	if (go.isNull()) return false;
	if ((go.getGameTag() & self.blocksCameraTagFlag) == 0) return false;

	return go.getNameHash() != self.vehicleObjectNameHash;
}

fn bool VehicleCameraController.isInsideActor(&self, Vec3 position, PhysicsActorPtr actor)
{
	physics_scene::OverlapResult[16] results;
	uint count = self.physicsScene.getSphereOverlapping(position, COLLISION_SPHERE_RADIUS, results[..],
		(uint)PhysicsActorType.RIGID_BODY_DYNAMIC);

	foreach (result : results[:count])
	{
		if (result.physicsActorCppPtr == actor.cppPtr) return true;
	}

	return false;
}

//----------------------------------------------------

// Public, since the camera's owner saves it as its own state.
// The driving positions are in the vehicle's local space, so they follow the vehicle's restored transform.
struct SaveState
{
	VehicleCameraMode vehicleCameraMode;
	float cameraModeBlendFactor;
	bool haulingEnabled;
	float haulingBlendFactor;
	DrivingSaveState[2] driving;
	OrbitSaveState[2] orbit;
}

struct DrivingSaveState
{
	Vec3 localPosition;
	Vec3 localLookAtPosition;
	float fovSpeed;
	float lastCollisionDistance;
}

struct OrbitSaveState
{
	float horizontalRotation;
	float verticalRotation;
	float lastCollisionDistance;
}

fn void SaveState.setDefaults(&self)
{
	*self = {};
	foreach (&driving : self.driving) driving.setDefaults();
	foreach (&orbit : self.orbit) orbit.setDefaults();
}

fn void DrivingSaveState.setDefaults(&self)
{
	*self = { .lastCollisionDistance = -1.0f };
}

fn void OrbitSaveState.setDefaults(&self)
{
	*self = { .verticalRotation = 0.35f, .lastCollisionDistance = -1.0f };
}

fn SaveState VehicleCameraController.captureState(&self)
{
	Mat43 worldToVehicle = self.vehicleWorldMatrix.inverseRT();

	SaveState state = {
		.vehicleCameraMode = self.vehicleCameraMode,
		.cameraModeBlendFactor = self.cameraModeBlendFactor,
		.haulingEnabled = self.haulingEnabled,
		.haulingBlendFactor = self.haulingBlendFactor,
	};

	for (sz i = 0; i < 2; ++i)
	{
		DrivingModeData* driving = &self.drivingModeData[i];
		state.driving[i] = {
			.localPosition = worldToVehicle.transformPoint(driving.currentPosition),
			.localLookAtPosition = worldToVehicle.transformPoint(driving.currentLookAtPosition),
			.fovSpeed = driving.fovSpeed,
			.lastCollisionDistance = driving.lastCollisionDistance,
		};

		OrbitModeData* orbit = &self.orbitModeData[i];
		state.orbit[i] = {
			.horizontalRotation = orbit.horizontalRotation,
			.verticalRotation = orbit.verticalRotation,
			.lastCollisionDistance = orbit.lastCollisionDistance,
		};
	}

	return state;
}

// Call right after setParameters(), which would otherwise snap the driving cameras to their wanted pose.
fn void VehicleCameraController.applyRestoredState(&self, SaveState* state)
{
	self.vehicleCameraMode = self.drivingCameraEnabled ? state.vehicleCameraMode : VehicleCameraMode.ORBIT;
	self.cameraModeBlendFactor = state.cameraModeBlendFactor;
	self.cameraModeBlendFactorInterpolator.clear();

	self.haulingEnabled = state.haulingEnabled;
	self.haulingBlendFactor = state.haulingBlendFactor;
	self.haulingBlendFactorInterpolator.clear();

	for (sz i = 0; i < 2; ++i)
	{
		DrivingModeData* driving = &self.drivingModeData[i];
		driving.hasRestoredLocalPositions = !basis::math::vec3sAlmostEqual(state.driving[i].localPosition, state.driving[i].localLookAtPosition);
		driving.restoredLocalPosition = state.driving[i].localPosition;
		driving.restoredLocalLookAtPosition = state.driving[i].localLookAtPosition;
		driving.fovSpeed = state.driving[i].fovSpeed;
		driving.lastCollisionDistance = state.driving[i].lastCollisionDistance;

		OrbitModeData* orbit = &self.orbitModeData[i];
		orbit.horizontalRotation = state.orbit[i].horizontalRotation;
		orbit.verticalRotation = state.orbit[i].verticalRotation;
		orbit.lastCollisionDistance = state.orbit[i].lastCollisionDistance;
		orbit.interpolator.clear();
	}
}
