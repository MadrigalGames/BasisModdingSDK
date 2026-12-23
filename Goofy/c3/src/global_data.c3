// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::global_data;
import basis;
import goofy;
import goofy::canvas;
import goofy::manager;
import goofy::user_widget;
import goofy::view;

struct LibraryGlobalData
{
	// Global allocator. Only use it for global-data purposes!
	// If it is possible to pass an allocator to a function, prefer that.
	Allocator allocator;

	// When adding more global data here, if possible, try to name each field
	// according to the file where it is used.
	manager::GlobalData manager;
	canvas::GlobalData canvas;
	user_widget::GlobalData user_widget;
	view::GlobalData view;
}

fn void create(Allocator allocator)
{
	goofy::g = alloc::new(allocator, LibraryGlobalData);
	goofy::g.allocator = allocator;

	canvas::init();
	user_widget::init();
	view::init();
}

fn void destroy()
{
	view::deinit();
	user_widget::deinit();
	canvas::deinit();

	alloc::free(goofy::g.allocator, goofy::g);
	goofy::g = null;
}
