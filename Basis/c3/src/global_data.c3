// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::global_data;
import basis;
import basis::components;
import basis::debug_overlay;
import basis::physics::physics_scene;
import basis::physics::physics_trigger;
import basis::resources::resource_manager;
import basis::renderer::screen_fade;
import basis::utils::free_camera_controller;
import basis::utils::game_object_debug_popup;

struct LibraryGlobalData
{
	// Global allocator. Only use it for global-data purposes.
	// If it is possible to pass an allocator to a function, prefer that.
	Allocator allocator;

	// When adding more global data here, if possible, name each field
	// after the module where it is used.
	physics_trigger::GlobalData physics_trigger;
	physics_scene::GlobalData physics_scene;
	debug_overlay::GlobalData debug_overlay;
	components::GlobalData components;
	resource_manager::GlobalData resource_manager;
	screen_fade::GlobalData screen_fade;
	free_camera_controller::GlobalData free_camera_controller;
	game_object_debug_popup::GlobalData game_object_debug_popup;
}

// The data starts zeroed, so each module's GlobalData must be valid when zeroed
// or get an init() call here.
fn void create(Allocator allocator)
{
	basis::g = alloc::new(allocator, LibraryGlobalData);
	basis::g.allocator = allocator;

	physics_trigger::init();
	physics_scene::init();
	debug_overlay::init();
	resource_manager::init();
	free_camera_controller::init();
}

fn void destroy()
{
	resource_manager::deinit();
	debug_overlay::deinit();
	physics_scene::deinit();
	physics_trigger::deinit();

	alloc::free(basis::g.allocator, basis::g);
	basis::g = null;
}
