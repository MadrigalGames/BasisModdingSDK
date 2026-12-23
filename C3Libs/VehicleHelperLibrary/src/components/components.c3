// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::components;
import basis;
import vhl::components::auto_gear_box_component;
import vhl::components::vehicle_controller_component;
import vhl::components::wheel_renderer_component;

const typeid[*] LIST = {
	VehicleControllerComponent::typeid,
	VehicleWheelRendererComponent::typeid,
	AutoGearBoxComponent::typeid,
};
