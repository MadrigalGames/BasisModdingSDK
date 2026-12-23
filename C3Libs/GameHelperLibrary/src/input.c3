// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module ghl::input;
import basis;

constset InputContextID : inline char
{
	CINEMATIC_CONTROLS = basis::input::FIRST_INPUT_CONTEXT_ID + 100,
}

constset InputID : inline ushort
{
	// Cinematic controls.
	SKIP_CINEMATIC = basis::input::FIRST_GAME_INPUT_ID + 1000,
	CINEMATIC_DUMMY_INPUT,
}

fn void addInputs(AppContext* context)
{
	// Cinematic controls.
	context.addInput(InputID.SKIP_CINEMATIC, InputType.ACTION);
	context.addInput(InputID.CINEMATIC_DUMMY_INPUT, InputType.ACTION);
}

fn void setInputMappings(AppContext* appContext)
{
	// Cinematic controls.
	appContext.mapKeyboardInput(InputID.SKIP_CINEMATIC, KeyCode.KEY_ESCAPE, InputContextID.CINEMATIC_CONTROLS);
	appContext.mapGamepadButtonInput(InputID.SKIP_CINEMATIC, GamepadButton.B, InputContextID.CINEMATIC_CONTROLS);

	// When the CinematicControls ctxt is pushed, it is supposed to prevent the InputID.TogglePauseGame event from firing. This happens naturally
	// with the KB since the Escape key now maps to InputID.SkipCinematic instead, but the skipping is done with Button B on the gamepad, so instead
	// we map GamepadButton.Start to a dummy input which does nothing, except sits there and prevents InputID.TogglePauseGame from being fired.
	appContext.mapGamepadButtonInput(InputID.CINEMATIC_DUMMY_INPUT, GamepadButton.START, InputContextID.CINEMATIC_CONTROLS);
}

//----------------------------------------------------

enum PressedHeldState : char
{
	NO_INPUT,
	INPUT_PRESSED,
	INPUT_PRESSED_PAST_THRESHOLD,
}

enum PressedHeldOutput : char
{
	NONE,
	PRESSED,
	HELD,
}

struct PressedHeldInputHelper
{
	// This determines how long the input has to be pressed to be considered "held".
	float heldTimeThreshold;

	PressedHeldState state;
	float timeSinceInputDown;
}

fn void PressedHeldInputHelper.init(&self)
{
	self.heldTimeThreshold = 1.0f;
	self.reset();
}

fn PressedHeldOutput PressedHeldInputHelper.tick(&self, bool inputDown, float tickDeltaTime)
{
	if (self.state == PressedHeldState.NO_INPUT && inputDown)
	{
		self.timeSinceInputDown = 0.0f;
		self.state = PressedHeldState.INPUT_PRESSED;
	}
	else if (self.state == PressedHeldState.INPUT_PRESSED)
	{
		if (inputDown)
		{
			self.timeSinceInputDown += tickDeltaTime;

			if (self.timeSinceInputDown >= self.heldTimeThreshold)
			{
				self.state = PressedHeldState.INPUT_PRESSED_PAST_THRESHOLD;
				return PressedHeldOutput.HELD;
			}
		}
		else
		{
			bool pastThreshold = self.timeSinceInputDown >= self.heldTimeThreshold;
			self.reset();

			return pastThreshold ? PressedHeldOutput.HELD : PressedHeldOutput.PRESSED;
		}
	}
	else if (self.state == PressedHeldState.INPUT_PRESSED_PAST_THRESHOLD && !inputDown)
	{
		self.reset();
	}

	return PressedHeldOutput.NONE;
}

fn void PressedHeldInputHelper.reset(&self)
{
	self.state = PressedHeldState.NO_INPUT;
	self.timeSinceInputDown = basis::math::LARGEST_NUMBER;
}
