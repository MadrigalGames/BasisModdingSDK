// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::mod_controller;
import basis;
import basis::app;
import basis::bindings;
import basis::mod_controller_interface;

// Creates a mod controller of type ControllerType. It must have the members `ModControllerInterface iface`
// and `ModControllerContext context`, and may have init() and deinit() methods.
fn ControllerType* create(Allocator allocator) <ControllerType>
{
	ControllerType* controller = alloc::new(allocator, ControllerType);

	controller.iface.object = (IntPtr)controller;
	basis::mod_controller_interface::setupVTable{ControllerType}(&controller.iface, alloc::new(allocator, mod_controller_interface::VirtualTable));

	CppPtr cppPtr = basis::bindings::api::modController_createModController(basis::getLibCppPtr(), (IntPtr)&controller.iface);
	controller.context.init(allocator, cppPtr);

	$if $defined(ControllerType.init):
		controller.init();
	$endif

	return controller;
}

fn void destroy(ControllerType* controller) <ControllerType>
{
	Allocator allocator = controller.context.allocator;

	$if $defined(ControllerType.deinit):
		controller.deinit();
	$endif

	controller.context.deinit();

	alloc::free(allocator, controller.iface.vTable);
	alloc::free(allocator, controller);
}

//----------------------------------------------------

struct ModControllerContext
{
	Allocator allocator;
	CppPtr cppPtr;
}

fn void ModControllerContext.init(&self, Allocator allocator, CppPtr cppPtr)
{
	self.allocator = allocator;
	self.cppPtr = cppPtr;
}

fn void ModControllerContext.deinit(&self)
{
}

fn AppMode ModControllerContext.getAppMode(&self)
{
	return (AppMode)basis::bindings::api::modController_getAppMode(self.cppPtr);
}
