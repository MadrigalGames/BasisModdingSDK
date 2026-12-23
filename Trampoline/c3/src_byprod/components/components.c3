// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module byprod::components;
import basis;
import byprod::components::timbre_event_component;
import byprod::components::timbre_event_script_component;

const typeid[*] LIST = {
	TimbreEventComponent::typeid,
	TimbreEventScriptComponent::typeid,
};
