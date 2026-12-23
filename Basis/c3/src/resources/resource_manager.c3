// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::resources::resource_manager;
import basis;
import basis::bindings;
import basis::delegate;
import basis::typeinfo;
import std::collections::list;

alias ResourceCallback = VoidDelegate0;

struct LooseFileMapping
{
	String sourceFilePath;
	String resourcePath;
	ResourceTypeID resourceType;
}

struct ResourceCallbackData
{
	uint id;
	ResourceCallback callback;
	CppPtr resourceCppPtr;
}

struct GlobalData
{
	CppPtr resourceManagerCppPtr;
	uint callbackIDAccumulator;
	List{ResourceCallbackData} registeredResourceCallbacks;
}

//----------------------------------------------------

fn ResourceType acquireResource(String resourcePath) <ResourceType>
{
	if (try resource = tryAcquireResource{ResourceType}(resourcePath)) return resource;

	basis::fatalErrorWithFormat("Could not find resource \"%s\".", resourcePath);
	unreachable();
}

// NOT_FOUND when there is no resource with the path.
fn ResourceType? tryAcquireResource(String resourcePath) <ResourceType>
{
	InteropString path = basis::toInteropString(resourcePath);

	CppPtr cppPtr = api::resourceManager_acquireResource(
		basis::g.resource_manager.resourceManagerCppPtr,
		&path,
		(int)basis::typeinfo::getResourceTypeID(ResourceType));

	if (cppPtr == 0) return NOT_FOUND~;

	ResourceType resource = { .cppPtr = cppPtr };
	return resource;
}

fn void getResourcesWithFileExtension(List{AllocString}* list, String fileExtension, bool appendToList)
{
	lock();
	defer unlock();

	if (!appendToList)
	{
		foreach (&item : *list) item.deinit();
		list.clear();
	}

	uint resourceCount;
	InteropString fileExt = basis::toInteropString(fileExtension);

	// The C++ side copies the resource paths into temp buffers until the end call.
	InteropString* interopStrings = api::resourceManager_beginGetResourcesWithFileExtension(
		basis::g.resource_manager.resourceManagerCppPtr,
		&fileExt,
		&resourceCount);

	for (uint i = 0; i < resourceCount; ++i)
	{
		list.push(alloc_string::initWithContents(list.allocator, basis::fromInteropString(&interopStrings[i])));
	}

	api::resourceManager_endGetResourcesWithFileExtension();
}

fn void registerResourceReloadedCallback(ResourceType resource, ResourceCallback callback) <ResourceType>
{
	lock();
	defer unlock();

	ResourceCallbackData data = {
		.id = basis::g.resource_manager.callbackIDAccumulator,
		.callback = callback,
		.resourceCppPtr = resource.cppPtr,
	};
	basis::g.resource_manager.callbackIDAccumulator++;

	basis::g.resource_manager.registeredResourceCallbacks.push(data);
	api::resourceManager_registerResourceReloadedCallback(data.resourceCppPtr, data.id);
}

fn void unregisterResourceReloadedCallback(ResourceType resource, ResourceCallback callback) <ResourceType>
{
	lock();
	defer unlock();

	List{ResourceCallbackData}* callbacks = &basis::g.resource_manager.registeredResourceCallbacks;
	foreach (i, element : *callbacks)
	{
		if (callback.eql(element.callback) && resource.cppPtr == element.resourceCppPtr)
		{
			callbacks.remove_at(i);
			api::resourceManager_unregisterResourceReloadedCallback(element.resourceCppPtr, element.id);
			return;
		}
	}
}

fn void addLooseFileResourcePack(String resourcePackName, LooseFileMapping[] fileMappings)
{
	lock();
	defer unlock();

	List{InteropLooseFileMapping} interopMappings;
	interopMappings.init(basis::g.allocator);
	defer interopMappings.free();

	foreach (mapping : fileMappings)
	{
		InteropLooseFileMapping interopMapping = {
			.sourceFilePath = basis::toInteropString(mapping.sourceFilePath),
			.resourcePath = basis::toInteropString(mapping.resourcePath),
			.resourceType = (int)mapping.resourceType,
		};
		interopMappings.push(interopMapping);
	}

	InteropString interopName = basis::toInteropString(resourcePackName);

	api::resourceManager_addLooseFileResourcePack(
		basis::g.resource_manager.resourceManagerCppPtr,
		&interopName,
		&interopMappings[0],
		(uint)fileMappings.len);
}

// The returned path points into C++ memory.
fn String? getSourceFilePathForResource(String resourcePath)
{
	InteropString interopResourcePath = basis::toInteropString(resourcePath);
	InteropString interopSourceFilePath;

	if (api::resourceManager_getSourceFilePathForResource(
		basis::g.resource_manager.resourceManagerCppPtr,
		&interopResourcePath,
		&interopSourceFilePath) != 1)
	{
		return NOT_FOUND~;
	}

	return basis::fromInteropString(&interopSourceFilePath);
}

//----------------------------------------------------
// Resource manager boilerplate. Don't call directly.

fn void init()
{
	basis::g.resource_manager.resourceManagerCppPtr = api::resourceManager_init();
	basis::g.resource_manager.registeredResourceCallbacks.init(basis::g.allocator);
}

fn void deinit()
{
	basis::g.resource_manager.registeredResourceCallbacks.free();
	api::resourceManager_deinit();
}

fn void _resourceWasReloaded(CppPtr resourceCppPtr, uint callbackID)
{
	lock();
	defer unlock();

	foreach (element : basis::g.resource_manager.registeredResourceCallbacks)
	{
		if (element.id == callbackID)
		{
			element.callback.call();
			return;
		}
	}
}

//----------------------------------------------------

fn void lock()
{
	api::resourceManager_lock(basis::g.resource_manager.resourceManagerCppPtr);
}

fn void unlock()
{
	api::resourceManager_unlock(basis::g.resource_manager.resourceManagerCppPtr);
}
