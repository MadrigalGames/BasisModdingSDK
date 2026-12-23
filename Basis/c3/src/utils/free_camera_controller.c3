// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::utils::free_camera_controller;
import basis;
import basis::command_prompt;
import basis::debug_overlay;
import basis::os_utility;
import std::encoding::json;

struct GlobalData
{
	float fovMultiplier;
}

fn void init()
{
	basis::g.free_camera_controller.fovMultiplier = 1.0f;
}

fn void registerCmdPrompt()
{
	command_prompt::registerFloatValue("camera", "freecamfov", &setFOVMultiplier, &getFOVMultiplier, false, "");
}

fn void unregisterCmdPrompt()
{
	command_prompt::unregister("camera", "freecamfov");
}

//----------------------------------------------------

struct FreeCameraController
{
	ClientPtr client;

	SceneNodePtr inputNode;

	Vec3 cameraPosition;
	Quaternion cameraOrientation;
	float baseCameraFov;

	float forwardBackward;
	float leftRight;
	float upDown;

	bool enabled;

	TransformInterpolator transformInterpolator;
}

struct ClipboardTransform
{
	float[3] position;
	float[4] orientation;
}

//----------------------------------------------------

fn void FreeCameraController.init(&self, ClientPtr client)
{
	*self = {
		.client = client,
		.cameraPosition = vec3::ZERO,
		.cameraOrientation = quaternion::IDENTITY,
		.baseCameraFov = basis::math::PI * 0.25f,
	};
	self.inputNode = scene_node::newNode();
}

fn void FreeCameraController.deinit(&self)
{
	if (self.enabled)
	{
		self.disable();
	}

	self.inputNode.deinit();
	self.inputNode = {};
}

//----------------------------------------------------

fn float FreeCameraController.getCameraFov(&self)
{
	return self.baseCameraFov * basis::g.free_camera_controller.fovMultiplier;
}

fn void FreeCameraController.enable(&self, Vec3 position, Quaternion orientation)
{
	self.inputNode.setPosition(position);
	self.inputNode.setOrientation(orientation);
	self.transformInterpolator.clear();

	self.enabled = true;
}

fn void FreeCameraController.disable(&self)
{
	self.enabled = false;
}

fn void FreeCameraController.tick(&self, float tickDeltaTime)
{
	if (!self.enabled) return;

	Vec3 cameraTranslation = { self.leftRight, self.upDown, self.forwardBackward };
	cameraTranslation = cameraTranslation * (tickDeltaTime * 20.0f);

	if (cameraTranslation.length() > 0.0f)
	{
		self.inputNode.translate(cameraTranslation);
	}

	self.transformInterpolator.pushTransform(self.inputNode.getPosition(), self.inputNode.getOrientation());
}

fn void FreeCameraController.update(&self, float deltaTime)
{
	if (!self.enabled) return;

	if (self.transformInterpolator.hasTransforms)
	{
		Vec3 pos = vec3::ZERO;
		Quaternion ori = quaternion::IDENTITY;

		self.transformInterpolator.getInterpolatedTransform(self.client.getInterpolationFactor32(), &pos, &ori);

		self.cameraPosition = pos;
		self.cameraOrientation = ori;
	}
	else
	{
		self.cameraPosition = self.inputNode.getPosition();
		self.cameraOrientation = self.inputNode.getOrientation();
	}
}

fn void FreeCameraController.setCameraTransform(&self, Vec3 position, Quaternion orientation)
{
	self.inputNode.setPosition(position);
	self.inputNode.setOrientation(orientation);
	self.cameraPosition = position;
	self.cameraOrientation = orientation;
	self.transformInterpolator.clear();
}

fn void FreeCameraController.updateCameraMovement(&self, float forwardBackward, float leftRight, float upDown)
{
	self.forwardBackward = forwardBackward;
	self.leftRight = leftRight;
	self.upDown = upDown;
}

fn void FreeCameraController.updateCameraPitch(&self, float delta)
{
	self.inputNode.pitchInSpace(-delta * 0.02f, CoordinateSpace.LOCAL, false);
}

fn void FreeCameraController.updateCameraYaw(&self, float delta)
{
	self.inputNode.yawInSpace(delta * 0.02f, CoordinateSpace.WORLD, false);
}

fn void FreeCameraController.copyTransformToClipboard(&self)
{
	Vec3 pos = self.inputNode.getPosition();
	Quaternion ori = self.inputNode.getOrientation();

	@pool()
	{
		String text = string::tformat(
			"{\"position\":[%.5f, %.5f, %.5f],\"orientation\":[%.5f, %.5f, %.5f, %.5f]}",
			pos.x, pos.y, pos.z, ori.w, ori.x, ori.y, ori.z);

		if (!os_utility::writeStringToClipboard(text))
		{
			debug_overlay::debugWarning("Error writing json data to the clipboard.");
		}
	};

	debug_overlay::debugTrace("Copied free cam transform to clipboard.");
}

fn void FreeCameraController.pasteTransformFromClipboard(&self)
{
	String? text = os_utility::readStringFromClipboard();
	if (catch text)
	{
		debug_overlay::debugWarning("Could not paste free cam transform. No text data on clipboard.");
		return;
	}

	bool pasted = false;

	@pool()
	{
		ClipboardTransform? t = json::unmarshal(tmem, text, ClipboardTransform);
		if (try t)
		{
			self.setCameraTransform(vec3::fromSlice(t.position[..]), quaternion::initFromSlice(t.orientation[..]));
			pasted = true;
		}
	};

	if (pasted)
	{
		debug_overlay::debugTrace("Pasted free cam transform from clipboard.");
	}
	else
	{
		debug_overlay::debugWarning("Could not paste free cam transform. Invalid data on clipboard.");
	}
}

//----------------------------------------------------

fn void setFOVMultiplier(float multiplier) @local
{
	basis::g.free_camera_controller.fovMultiplier = multiplier;
}

fn float getFOVMultiplier() @local
{
	return basis::g.free_camera_controller.fovMultiplier;
}
