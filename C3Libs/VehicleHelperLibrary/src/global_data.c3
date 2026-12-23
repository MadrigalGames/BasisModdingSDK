// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::global_data;
import basis;
import vhl;
import vhl::vehicle_database;

struct LibraryGlobalData
{
	// Global allocator. Only use it for global-data purposes!
	// If it is possible to pass an allocator to a function, prefer that.
	Allocator allocator;

	// When adding more global data here, if possible, try to name each field
	// according to the file where it is used.
	vehicle_database::GlobalData vehicle_database;
}

fn void create(Allocator allocator)
{
	vhl::g = alloc::new(allocator, LibraryGlobalData);
	vhl::g.allocator = allocator;

	vehicle_database::init();
}

fn void destroy()
{
	vehicle_database::deinit();

	alloc::free(vhl::g.allocator, vhl::g);
	vhl::g = null;
}
