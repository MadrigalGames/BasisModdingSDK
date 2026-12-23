// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module vhl::vehicle_database;
import basis;
import basis::resources::resource_manager;
import vhl;
import vhl::vehicle_description;
import std::collections::map;
import std::thread;

struct GlobalData
{
	HashMap{StringHash, VehicleDescription*} descriptionMap;
	Mutex mutex;
}

fn GlobalData* getG() @local
{
	return &vhl::g.vehicle_database;
}

// Wasm modules run single threaded, and std's mutex isn't implemented there.
fn void lockMutex(GlobalData* g) @local
{
	$if !env::WASM:
		g.mutex.lock();
	$endif
}

fn void unlockMutex(GlobalData* g) @local
{
	$if !env::WASM:
		g.mutex.unlock();
	$endif
}

//----------------------------------------------------

fn void init()
{
	GlobalData* g = getG();

	$if !env::WASM:
		g.mutex.init()!!;
	$endif
	g.descriptionMap.init(vhl::g.allocator);
}

fn void deinit()
{
	GlobalData* g = getG();

	g.descriptionMap.@each(; StringHash pathHash, VehicleDescription* desc)
	{
		desc.deinit();
		alloc::free(vhl::g.allocator, desc);
	};
	g.descriptionMap.free();

	$if !env::WASM:
		g.mutex.destroy();
	$endif
}

fn void beforeHotReload()
{
	GlobalData* g = getG();

	g.descriptionMap.@each(; StringHash pathHash, VehicleDescription* desc)
	{
		desc.beforeHotReload();
	};
}

fn void afterHotReload()
{
	GlobalData* g = getG();

	g.descriptionMap.@each(; StringHash pathHash, VehicleDescription* desc)
	{
		desc.afterHotReload();
	};
}

fn bool preloadVehicleDescription(String path, VehicleControllerType controllerType)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	return preloadVehicleDescriptionInternal(path, controllerType);
}

fn VehicleDescription* getVehicleDescription(String path, VehicleControllerType controllerType)
{
	GlobalData* g = getG();

	lockMutex(g);
	defer unlockMutex(g);

	return getVehicleDescriptionInternal(path, controllerType);
}

//----------------------------------------------------

fn bool preloadVehicleDescriptionInternal(String path, VehicleControllerType controllerType) @local
{
	GlobalData* g = getG();
	StringHash pathHash = basis::makeStringHash(path);

	if (!g.descriptionMap.has_key(pathHash))
	{
		JsonResourcePtr json = resource_manager::acquireResource{JsonResourcePtr}(path);

		VehicleDescription* desc = alloc::new(vhl::g.allocator, VehicleDescription);
		desc.init(vhl::g.allocator, json, controllerType);
		desc.postInit();

		g.descriptionMap.set(pathHash, desc);

		json.release();
	}

	return true;
}

fn VehicleDescription* getVehicleDescriptionInternal(String path, VehicleControllerType controllerType) @local
{
	GlobalData* g = getG();

	if (preloadVehicleDescriptionInternal(path, controllerType))
	{
		if (try desc = g.descriptionMap.get(basis::makeStringHash(path))) return desc;
	}

	basis::fatalErrorWithFormat("Could not load vehicle description with path \"%s\".", path);
	return null;
}
