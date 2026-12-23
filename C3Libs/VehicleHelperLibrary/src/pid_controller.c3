// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::pid_controller;
import basis;

struct PIDData
{
	float p;
	float i;
	float d;
	float min;
	float max;
	float minIntegral;
	float maxIntegral;
	float integral;
	float prevError;
}

const PIDData DEFAULT_PID_DATA = {
	.p = 1.0f,
	.i = 1.0f,
	.d = 1.0f,
	.min = -basis::math::LARGEST_NUMBER,
	.max = basis::math::LARGEST_NUMBER,
	.minIntegral = -basis::math::LARGEST_NUMBER,
	.maxIntegral = basis::math::LARGEST_NUMBER,
	.integral = 0.0f,
	.prevError = 0.0f,
};

fn float update(PIDData* data, float err, float deltaTime, bool signChangeIntegralReset)
{
	data.integral += err * deltaTime;

	// We allow limiting the integral value to fight integral windup.
	// https://en.wikipedia.org/wiki/Integral_windup
	data.integral = math::clamp(data.integral, data.minIntegral, data.maxIntegral);

	float derivative = (err - data.prevError) / deltaTime;

	if (signChangeIntegralReset)
	{
		// We allow resetting the integral when the error is zero or changes sign.
		// See the last paragraph of the integral windup article above.
		// We seem to be getting nicer results with cruise control and driving AI
		// if we don't zero the term completely but rather halve it.
		if (math::abs(err) <= 0.000001f || math::sign(err) != math::sign(data.prevError))
		{
			data.integral *= 0.5f;
		}
	}

	data.prevError = err;

	float result =
		err * data.p +
		data.integral * data.i +
		derivative * data.d;

	return math::clamp(result, data.min, data.max);
}

fn void clear(PIDData* data)
{
	data.integral = 0.0f;
	data.prevError = 0.0f;
}
