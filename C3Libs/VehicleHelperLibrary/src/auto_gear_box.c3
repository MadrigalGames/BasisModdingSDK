// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::auto_gear_box;
import basis;
import basis::binary_stream;
import basis::imgui;
import basis::implot;
import std::collections::fixedlist;

const float FORWARD_REVERSE_SWITCH_TIME @local = 0.2f;
const float FORWARD_TO_REVERSE_STATIONARY_TIME @local = 0.6f;
const float REVERSE_TO_FORWARD_STATIONARY_TIME @local = 0.5f;
const float FORWARD_REVERSE_SWITCH_MAX_SPEED @local = 2.0f;

const sz MAX_GEAR_COUNT = 6;
const sz MAX_CURVE_POINT_COUNT = 8;

alias ShiftCurve = FixedList{Vec2, MAX_CURVE_POINT_COUNT};

// Note the -1. For eg. 6 gears we only need 5 curves.
// The shift-up curves are, 1-2, 2-3, 3-4, 4-5, and 5-6.
// The shift-down curves are, 6-5, 5-4, 4-3, 3-2, and 2-1.
alias ShiftCurveList = FixedList{ShiftCurve, MAX_GEAR_COUNT - 1};

struct AutoGearBoxParams
{
	ShiftCurveList shiftUpCurves;
	ShiftCurveList shiftDownCurves;
	uint gearCount;
	float minTimeBetweenGearChanges;
}

fn void AutoGearBoxParams.init(&self)
{
	*self = { .minTimeBetweenGearChanges = 0.4f };
}

fn void AutoGearBoxParams.deserialize(&self, BinaryReadStream* stream)
{
	self.gearCount = stream.getInt(uint);
	self.minTimeBetweenGearChanges = stream.getFloat();

	// Reset back to zero.
	self.shiftUpCurves.clear();
	self.shiftDownCurves.clear();

	for (sz i = 0; i < (sz)self.gearCount - 1; ++i)
	{
		self.shiftUpCurves.push(readCurve(stream));
	}

	for (sz i = 0; i < (sz)self.gearCount - 1; ++i)
	{
		self.shiftDownCurves.push(readCurve(stream));
	}
}

fn void AutoGearBoxParams.serialize(&self, BinaryWriteStream* stream)
{
	stream.putInt(uint, self.gearCount);
	stream.putFloat(self.minTimeBetweenGearChanges);

	for (sz i = 0; i < (sz)self.gearCount - 1; ++i)
	{
		writeCurve(stream, &self.shiftUpCurves[i]);
	}

	for (sz i = 0; i < (sz)self.gearCount - 1; ++i)
	{
		writeCurve(stream, &self.shiftDownCurves[i]);
	}
}

fn ShiftCurve readCurve(BinaryReadStream* stream) @local
{
	ShiftCurve curve;
	uint pointCount = stream.getInt(uint);

	for (uint p = 0; p < pointCount; ++p)
	{
		curve.push(stream.get(Vec2));
	}

	return curve;
}

fn void writeCurve(BinaryWriteStream* stream, ShiftCurve* curve) @local
{
	stream.putInt(uint, (uint)curve.len());

	foreach (point : *curve)
	{
		stream.put(Vec2, point);
	}
}

//----------------------------------------------------

struct AutoGearBox
{
	VehicleControllerPtr controller;
	AutoGearBoxParams params;

	float timeSinceLastGearShift;
	float timeSpentAccelerating;
	float timeSpentBraking;
	float timeSpentStationary;

	// When this is enabled pressing long enough on the brake will eventually shift into reverse gear.
	bool brakeIntoReverseEnabled;
}

fn void AutoGearBox.init(&self, VehicleControllerPtr controller, AutoGearBoxParams* params)
{
	self.controller = controller;
	self.params = *params;
	self.brakeIntoReverseEnabled = true;

	self.reset();
}

fn void AutoGearBox.reset(&self)
{
	self.timeSinceLastGearShift = 100000.0f;
	self.timeSpentAccelerating = 0.0f;
	self.timeSpentBraking = 0.0f;
	self.timeSpentStationary = 0.0f;

	self.shiftGear(VehicleGear.GEAR_1);
}

fn void AutoGearBox.update(&self, float deltaTime, float inputAcceleration, float inputBrake, float inputHandBrake,
	VehicleInputData* vehicleInputData)
{
	VehicleStateInfo stateInfo = self.controller.getStateInfo();
	self.updateWithStateInfo(&stateInfo, deltaTime, inputAcceleration, inputBrake, inputHandBrake, vehicleInputData);
}

fn void AutoGearBox.updateWithStateInfo(
	&self,
	VehicleStateInfo* stateInfo,
	float deltaTime,
	float inputAcceleration,
	float inputBrake,
	float inputHandBrake,
	VehicleInputData* vehicleInputData)
{
	VehicleGear cg = stateInfo.currentGear;
	float speed = stateInfo.currentSpeedForward;

	// Switch gears:

	bool isInForwardGear = (int)cg >= (int)VehicleGear.GEAR_1;
	bool isInReverseGear = cg == VehicleGear.GEAR_R;

	if (isInForwardGear && self.shouldSwitchToReverse())
	{
		self.shiftGear(VehicleGear.GEAR_R);
	}
	else if (isInReverseGear && self.shouldSwitchToForward())
	{
		self.shiftGear(VehicleGear.GEAR_1);
	}
	else if (isInForwardGear && self.canShiftGear())
	{
		VehicleGear targetGear = self.updateTargetGear(cg, inputAcceleration, speed);

		if (targetGear != cg)
		{
			self.shiftGear(targetGear);
		}
	}

	// Apply input:

	if ((int)cg >= (int)VehicleGear.GEAR_1)
	{
		vehicleInputData.acceleration = inputAcceleration;
		vehicleInputData.brake = inputBrake;
	}
	else if (cg == VehicleGear.GEAR_R)
	{
		// In reverse gear we flip the acceleration and brake input.
		vehicleInputData.brake = inputAcceleration;
		vehicleInputData.acceleration = inputBrake;
	}

	vehicleInputData.handbrake = inputHandBrake; // Handbrake is piped straight through.

	self.timeSinceLastGearShift += deltaTime;

	if (inputAcceleration > 0.0f && inputBrake == 0.0f)
	{
		self.timeSpentAccelerating += deltaTime;
	}
	else
	{
		self.timeSpentAccelerating = 0.0f;
	}

	if (inputBrake > 0.0f && inputAcceleration == 0.0f)
	{
		self.timeSpentBraking += deltaTime;
	}
	else
	{
		self.timeSpentBraking = 0.0f;
	}

	if (basis::math::floatsAlmostEqualEpsilon(speed, 0.0f, FORWARD_REVERSE_SWITCH_MAX_SPEED))
	{
		self.timeSpentStationary += deltaTime;
	}
	else
	{
		self.timeSpentStationary = 0.0f;
	}
}

fn bool AutoGearBox.isBrakeIntoReverseEnabled(&self)
{
	return self.brakeIntoReverseEnabled;
}

fn void AutoGearBox.setBrakeIntoReverseEnabled(&self, bool enabled)
{
	self.brakeIntoReverseEnabled = enabled;
	if (!enabled)
	{
		VehicleStateInfo stateInfo = self.controller.getStateInfo();
		if (stateInfo.currentGear == VehicleGear.GEAR_R)
		{
			self.shiftGear(VehicleGear.GEAR_1);
		}
	}
}

//----------------------------------------------------

fn void AutoGearBox.debugDrawImgui(&self, String objectName, VehicleStateInfo* stateInfo, float vehicleTopSpeed)
{
	Vec2 avail = imgui::getContentRegionAvail();
	Vec2 size = { avail.x, avail.x * 0.75f };

	float throttle = self.controller.getInputData().acceleration;
	float speed = stateInfo.currentSpeedForward;

	imgui::textf("Current gear: %s", stateInfo.currentGear.asString());
	imgui::textf("Gear count: %d", self.params.gearCount);

	if (!implot::beginPlot("Shift curves", size, ImPlotFlags.NONE)) return;

	float[MAX_CURVE_POINT_COUNT] xs;
	float[MAX_CURVE_POINT_COUNT] ys;

	implot::setupAxis(ImAxis.X1, "Speed (km/h)", ImPlotAxisFlags.NONE);
	implot::setupAxis(ImAxis.Y1, "Throttle (%)", ImPlotAxisFlags.NONE);

	implot::setupAxisLimits(ImAxis.X1, -10.0f, vehicleTopSpeed + 10.0f, ImPlotCond.ALWAYS);
	implot::setupAxisLimits(ImAxis.Y1, -5.0f, 105.0f, ImPlotCond.ALWAYS);

	implot::setupLegend(ImPlotLocation.EAST, ImPlotLegendFlags.OUTSIDE);

	@pool()
	{
		// Shift-up curves.
		foreach (curveIndex, &curve : self.params.shiftUpCurves)
		{
			sz count = copyCurvePoints(curve, &xs, &ys);
			String label = string::tformat("%d -> %d##shiftUp_%d", curveIndex + 1, curveIndex + 2, curveIndex);

			ImPlotSpec spec;
			spec.init();
			spec.lineWeight = 3.0f;
			implot::plotLineEx(label, xs[:count], ys[:count], spec);
		}

		// Shift-down curves.
		foreach (curveIndex, &curve : self.params.shiftDownCurves)
		{
			sz count = copyCurvePoints(curve, &xs, &ys);
			String label = string::tformat("%d -> %d##shiftDown_%d", curveIndex + 2, curveIndex + 1, curveIndex);

			implot::plotLine(label, xs[:count], ys[:count]);
		}
	};

	// Current position.

	Vec2 currentPosition = { conversions::mpsToKmh(speed), throttle * 100.0f };

	{
		float[2] x = { -1000.0f, 1000.0f };
		float[2] y = { currentPosition.y, currentPosition.y };

		ImPlotSpec spec;
		spec.init();
		spec.lineColor = color::WHITE;
		implot::plotLineEx("##currentShiftH", x[..], y[..], spec);
	}

	{
		float[2] x = { currentPosition.x, currentPosition.x };
		float[2] y = { -1000.0f, 1000.0f };

		ImPlotSpec spec;
		spec.init();
		spec.lineColor = color::WHITE;
		implot::plotLineEx("##currentShiftV", x[..], y[..], spec);
	}

	{
		float[1] x = { currentPosition.x };
		float[1] y = { currentPosition.y };

		ImPlotSpec spec;
		spec.init();
		spec.markerFillColor = color::WHITE;
		spec.markerLineColor = color::WHITE;
		implot::plotScatterEx("##currentShift", x[..], y[..], spec);
	}

	implot::endPlot();
}

fn sz copyCurvePoints(ShiftCurve* curve, float[MAX_CURVE_POINT_COUNT]* xs, float[MAX_CURVE_POINT_COUNT]* ys) @local
{
	foreach (i, point : *curve)
	{
		(*xs)[i] = point.x;
		(*ys)[i] = point.y;
	}

	return curve.len();
}

//----------------------------------------------------

fn void AutoGearBox.shiftGear(&self, VehicleGear targetGear)
{
	self.controller.forceGearChange(targetGear);
	self.timeSinceLastGearShift = 0.0f;
}

fn bool AutoGearBox.canShiftGear(&self)
{
	return self.timeSinceLastGearShift >= self.params.minTimeBetweenGearChanges;
}

fn bool AutoGearBox.shouldSwitchToForward(&self)
{
	return self.timeSpentAccelerating >= FORWARD_REVERSE_SWITCH_TIME &&
		self.timeSpentStationary >= REVERSE_TO_FORWARD_STATIONARY_TIME;
}

fn bool AutoGearBox.shouldSwitchToReverse(&self)
{
	return self.brakeIntoReverseEnabled &&
		self.timeSpentBraking >= FORWARD_REVERSE_SWITCH_TIME &&
		self.timeSpentStationary >= FORWARD_TO_REVERSE_STATIONARY_TIME;
}

fn VehicleGear AutoGearBox.updateTargetGear(&self, VehicleGear currentGear, float throttle, float speed)
{
	// We need to be in a "forward gear", ie. not in R or N.
	basis::@assert((int)currentGear >= (int)VehicleGear.GEAR_1 && (int)currentGear <= (int)VehicleGear.GEAR_10);

	// The first forward gear has numeric value 2, the second 3 etc. so subtract two to get the index of the forward gear.
	int gearIndex = (int)currentGear - 2;

	// Convert speed from m/s to km/h, and throttle from [0, 1] to [0, 100].
	Vec2 point = { conversions::mpsToKmh(speed), throttle * 100.0f };

	if (gearIndex == 0)
	{
		if (!self.shiftUp(point, &gearIndex)) return currentGear;
	}
	else if (gearIndex == (int)self.params.gearCount - 1)
	{
		if (!self.shiftDown(point, &gearIndex)) return currentGear;
	}
	else
	{
		if (!self.shiftUp(point, &gearIndex))
		{
			if (!self.shiftDown(point, &gearIndex)) return currentGear;
		}
	}

	// Convert from forward gear index back to the numeric value of the gear.
	return (VehicleGear)(gearIndex + 2);
}

fn bool AutoGearBox.shiftUp(&self, Vec2 input, int* gear)
{
	int lastGear = (int)self.params.gearCount - 1;

	if (*gear == lastGear) return false;

	basis::@assert(*gear < lastGear);

	int originalGear = *gear;
	int firstCurveIndex = *gear;
	int lastCurveIndex = (int)self.params.gearCount - 2;

	for (int i = firstCurveIndex; i <= lastCurveIndex; ++i)
	{
		if (isPointToRightOfShiftCurve(input, &self.params.shiftUpCurves[(sz)i]))
		{
			*gear = *gear + 1;
		}
	}

	basis::@assert(*gear <= lastGear);

	return originalGear != *gear;
}

fn bool AutoGearBox.shiftDown(&self, Vec2 input, int* gear)
{
	basis::@assert(*gear > 0);

	int originalGear = *gear;
	int firstCurveIndex = *gear - 1;

	for (int i = firstCurveIndex; i >= 0; --i)
	{
		if (!isPointToRightOfShiftCurve(input, &self.params.shiftDownCurves[(sz)i]))
		{
			*gear = *gear - 1;
		}
	}

	basis::@assert(*gear >= 0);

	return originalGear != *gear;
}

//----------------------------------------------------

fn bool isPointToRightOfShiftCurve(Vec2 point, ShiftCurve* shiftCurve) @local
{
	for (sz i = 0; i + 1 < shiftCurve.len(); ++i)
	{
		Vec2 p0 = (*shiftCurve)[i];
		Vec2 p1 = (*shiftCurve)[i + 1];

		if (point.x >= p1.x)
		{
			// The point is to the right of the whole segment, so skip to the next one.
			continue;
		}

		if (point.x < p0.x && point.y >= p0.y)
		{
			// The point is to the left of the whole segment, return false.
			return false;
		}

		Vec2 segmentDir = (p1 - p0).normalized();
		Vec2 p0ToPoint = (point - p0).normalized();

		float segmentAngle = segmentDir.dot(vec2::UNIT_Y);
		float p0ToPointAngle = p0ToPoint.dot(vec2::UNIT_Y);

		if (p0ToPointAngle > segmentAngle) return false;
	}

	return true;
}
