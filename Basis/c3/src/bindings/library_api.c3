// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis;
import basis::binary_stream;
import basis::bindings;
import basis::component_factory;
import basis::debug_overlay;
import basis::delegate;
import basis::flow_state_interface;
import basis::messaging;
import basis::network::propagated_value;
import basis::physics::physics_actor;
import basis::physics::physics_scene;
import basis::physics::physics_trigger;
import basis::player_controller;
import basis::resources::resource_manager;
import std::core::mem::allocators;
import std::core::runtime;

$featdef BASIS_BUILD_AS_APP;
$featdef BASIS_BIND_GOOFY;
$featdef BASIS_BIND_BYPROD;
$featdef BASIS_BIND_NEMO;
$featdef BASIS_BIND_MERLIN;
$featdef BASIS_BIND_TRAMPOLINE;

// Note! Keep this in sync with the C++ side.
constset LibraryType : uint
{
    UNKNOWN = 0,
    NATIVE_DYNAMIC_LIBRARY = 1,
    WASM_CLIENT = 2,
    WASM_SERVER = 3,
}
// Consider making in an enum, since it then can be easily printed
// enum LibraryType : uint
// {
//    UNKNOWN,
//    NATIVE_DYNAMIC_LIBRARY,
//    WASM_CLIENT,
//    WASM_SERVER,
// }


// Note! Keep this in sync with the C++ side.
constset BasisInitFlags : uint
{
    NONE            = 0,
    BIND_GOOFY      = 1 << 0,
    BIND_BYPROD     = 1 << 1,
    BIND_NEMO       = 1 << 2,
    BIND_MERLIN     = 1 << 3,
    BIND_TRAMPOLINE = 1 << 4,
}

InteropTypedPtr _gLibCppPtr = { .ptr = 0, .type = 0 };

fn InteropTypedPtr getLibCppPtr()
{
    return _gLibCppPtr;
}

fn LibraryType getZigLibraryType()
{
	LibraryType type = (LibraryType)_gLibCppPtr.type;
	return type;
}

//----------------------------------------------------

// Exported engine C-api:

fn BasisInitFlags basisInit(InteropTypedPtr libCppPtr) @export("basisInit")
{
    _gLibCppPtr = libCppPtr;

    uint flags = 0;

    // A library asks for the optional bindings with features, eg. -D BASIS_BIND_BYPROD.
    $if $feat(BASIS_BIND_GOOFY):
        flags |= (uint)BasisInitFlags.BIND_GOOFY;
    $endif
    $if $feat(BASIS_BIND_BYPROD):
        flags |= (uint)BasisInitFlags.BIND_BYPROD;
    $endif
    $if $feat(BASIS_BIND_NEMO):
        flags |= (uint)BasisInitFlags.BIND_NEMO;
    $endif
    $if $feat(BASIS_BIND_MERLIN):
        flags |= (uint)BasisInitFlags.BIND_MERLIN;
    $endif
    $if $feat(BASIS_BIND_TRAMPOLINE):
        flags |= (uint)BasisInitFlags.BIND_TRAMPOLINE;
    $endif

    return (BasisInitFlags)flags;
}

fn uint basisInit_WASM(char* buffer, uint bufferLength) @export("basisInit_WASM") @feat(WASM)
{
	wasmInitialize();
	@assert(bufferLength == InteropTypedPtr::size);
	return (uint)basisInit(*(InteropTypedPtr*)buffer);
}

// WAMR only calls _initialize for WASI modules, so the @init functions, among them the
// std wasm heap setup, run from the first exports the host calls.
bool wasmInitialized @local @feat(WASM);

fn void wasmInitialize() @local @feat(WASM)
{
	if (wasmInitialized) return;
	wasmInitialized = true;
	runtime::wasm_initialize();
}

// The host copies data into our memory through wasm_runtime_module_malloc. With malloc and free
// exported, WAMR allocates through the C3 heap. Without them it reserves its own heap inside
// linear memory, and the C3 allocator, which treats everything past __heap_base as free, would
// allocate from the same bytes.
fn void* wasmMalloc(uint size) @export("malloc") @feat(WASM)
{
	wasmInitialize();
	return mem::malloc((sz)size);
}

fn void wasmFree(void* ptr) @export("free") @feat(WASM)
{
	mem::free(ptr);
}

// export fn basisDeinit() void {
//     // Any cleanup to do?
// }

// Called on the server thread itself.
// The temp allocator is only created implicitly on the thread that loaded the library.
fn void onServerThreadStarted() @export("onServerThreadStarted")
{
	allocators::auto_create_temp = true;
}

fn void onServerThreadExiting() @export("onServerThreadExiting")
{
	allocators::destroy_temp_allocators();
}

// App / Mod controller:

// The library API looks a bit different depending on whether we are building the app
// or a mod. library_api_app.c3 and library_api_mod.c3 are picked by the BASIS_BUILD_AS_APP feature.

// Player controller:

fn void playerController_update(IntPtr64 playerControllerInterfaceIntPtr, float deltaTime) @export("PlayerController_update")
{
	((PlayerControllerInterface*)(IntPtr)playerControllerInterfaceIntPtr).update(deltaTime);
}

fn void playerController_tick(IntPtr64 playerControllerInterfaceIntPtr, float tickDeltaTime) @export("PlayerController_tick")
{
	((PlayerControllerInterface*)(IntPtr)playerControllerInterfaceIntPtr).tick(tickDeltaTime);
}

fn void playerController_onMessageReceived(IntPtr64 playerControllerInterfaceIntPtr, int message, uint senderNameHash, CppPtr parametersIntPtr) @export("PlayerController_onMessageReceived")
{
	MessageParametersPtr parameters;
	parameters.init(parametersIntPtr);
	((PlayerControllerInterface*)(IntPtr)playerControllerInterfaceIntPtr).onMessageReceived(message, senderNameHash, parameters);
}

// Component factory:

fn IntPtr64 cFactory_newComponent(IntPtr64 factoryInterfaceIntPtr, InteropTypedPtr cppContextPtr, bool onClient) @export("CFactory_newComponent")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return (IntPtr64)iface.newComponent(cppContextPtr, onClient);

    // var factoryInterfacePtr = castIntPtr(ComponentFactoryInterface, factoryInterfaceIntPtr);
    // const componentIntPtr = factoryInterfacePtr.newComponent(cppContextPtr, onClient);
    // return basis.bindings.hostIntPtrFromLib(componentIntPtr);
	//return 0;
}

fn IntPtr64 cFactory_newComponent_WASM(IntPtr64 factoryInterfaceIntPtr, CppPtr cppContextPtr_0, uint cppContextPtr_1, bool onClient) @export("CFactory_newComponent_WASM") @feat(WASM)
{
	InteropTypedPtr cppContextPtr = { .ptr = cppContextPtr_0, .type = cppContextPtr_1 };
	return cFactory_newComponent(factoryInterfaceIntPtr, cppContextPtr, onClient);
}

fn void cFactory_deleteComponent(IntPtr64 factoryInterfaceIntPtr, bool onClient, IntPtr64 componentIntPtr) @export("CFactory_deleteComponent")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.deleteComponent(onClient, (IntPtr)componentIntPtr);

    // var factoryInterfacePtr = castIntPtr(ComponentFactoryInterface, factoryInterfaceIntPtr);
    // const compIntPtr = basis.bindings.libIntPtrFromHost(componentIntPtr);
    // factoryInterfacePtr.deleteComponent(onClient, compIntPtr);
}

fn void cFactory_updateComponents(IntPtr64 factoryInterfaceIntPtr, bool onClient, float deltaTime) @export("CFactory_updateComponents")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.update(onClient, deltaTime);
    //var factoryInterfacePtr = castIntPtr(ComponentFactoryInterface, factoryInterfaceIntPtr);
    //factoryInterfacePtr.update(onClient, deltaTime);
}

fn void cFactory_preTickComponents(IntPtr64 factoryInterfaceIntPtr, bool onClient, float tickDeltaTime) @export("CFactory_preTickComponents")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.preTick(onClient, tickDeltaTime);
    //var factoryInterfacePtr = castIntPtr(ComponentFactoryInterface, factoryInterfaceIntPtr);
    //factoryInterfacePtr.preTick(onClient, tickDeltaTime);
}

fn void cFactory_tickComponents(IntPtr64 factoryInterfaceIntPtr, bool onClient, float tickDeltaTime) @export("CFactory_tickComponents")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.tick(onClient, tickDeltaTime);
    //var factoryInterfacePtr = castIntPtr(ComponentFactoryInterface, factoryInterfaceIntPtr);
    //factoryInterfacePtr.tick(onClient, tickDeltaTime);
}

fn IntPtr64 cFactory_createBlueprintProperties(IntPtr64 factoryInterfaceIntPtr) @export("CFactory_createBlueprintProperties")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return (IntPtr64)iface.createBlueprintProperties();
}

fn int cFactory_loadBlueprintPropertiesJSON(IntPtr64 factoryInterfaceIntPtr, IntPtr64 bpPropsIntPtr, InteropString* json) @export("CFactory_loadBlueprintPropertiesJSON")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return iface.bpPropsLoadJSON((IntPtr)bpPropsIntPtr, basis::fromInteropString(json)) ? 1 : 0;
}

fn int cFactory_loadBlueprintPropertiesJSON_WASM(IntPtr64 factoryInterfaceIntPtr, IntPtr64 bpPropsIntPtr, char* jsonPtr, uint jsonLength) @export("CFactory_loadBlueprintPropertiesJSON_WASM") @feat(WASM)
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return iface.bpPropsLoadJSON((IntPtr)bpPropsIntPtr, (String)jsonPtr[:jsonLength]) ? 1 : 0;
}

fn void cFactory_setBlueprintProperties(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, IntPtr64 bpPropsIntPtr) @export("CFactory_setBlueprintProperties")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.setBlueprintProperties((IntPtr)componentIntPtr, (IntPtr)bpPropsIntPtr);
}

fn void cFactory_readExposedPropertyLayout(IntPtr64 factoryInterfaceIntPtr, CppPtr readerIntPtr) @export("CFactory_readExposedPropertyLayout")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.readExposedPropertyLayout(readerIntPtr);
}

fn uint cFactory_readExposedPropertyMeta(
    IntPtr64 factoryInterfaceIntPtr,
    InteropExposedPropertyMeta* metaBuffer,
    uint metaBufferLength,
    InteropBuffer* defaultValueBuffer,
    InteropBuffer* stringBuffer,
) @export("CFactory_readExposedPropertyMeta")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return iface.readExposedPropertyMeta(metaBuffer, metaBufferLength, defaultValueBuffer, stringBuffer);
}

fn uint cFactory_readExposedPropertyMeta_WASM(
    IntPtr64 factoryInterfaceIntPtr,
    uint metaBufferLength, // In InteropExposedPropertyMeta elements
    char* metaBufferPtr,
    uint metaBufferByteLength,
    char* defaultValueBufferPtr,
    uint defaultValueBufferLength,
    char* stringBufferPtr,
    uint stringBufferLength,
) @export("CFactory_readExposedPropertyMeta_WASM") @feat(WASM)
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;

	const uint META_BUFFER_MAX_COUNT = 64;
	InteropExposedPropertyMeta[META_BUFFER_MAX_COUNT] metaBuffer;

	InteropBuffer defaultValueBuffer = { .ptr = defaultValueBufferPtr, .capacity = defaultValueBufferLength, .len = 0 };
	InteropBuffer stringBuffer = { .ptr = stringBufferPtr, .capacity = stringBufferLength, .len = 0 };

	uint propertyCount = iface.readExposedPropertyMeta(
		&metaBuffer[0],
		metaBufferLength < META_BUFFER_MAX_COUNT ? metaBufferLength : META_BUFFER_MAX_COUNT,
		&defaultValueBuffer,
		&stringBuffer);

	if (propertyCount > 0)
	{
		BinaryWriteStream stream = binary_stream::initWriteStream(metaBufferPtr[:metaBufferByteLength], true);

		// NOTE! If this serialization is changed, the counterpart in C++ in
		// ZigWamrLibrary::CFactory_readExposedPropertyMeta() also must be changed.

		// Prepend the data with the number of bytes written to the two other buffers.
		stream.putInt(uint, defaultValueBuffer.len);
		stream.putInt(uint, stringBuffer.len);

		for (uint i = 0; i < propertyCount; ++i)
		{
			stream.putInt(int, metaBuffer[i].exposedPropertyType);
			stream.putInt(int, metaBuffer[i].typeID);
			stream.putInt(int, metaBuffer[i].versionAdded);
			stream.putInt(int, metaBuffer[i].defaultValueBufferOffset);

			stream.putInt(uint, metaBuffer[i].nameStartOffset);
			stream.putInt(uint, metaBuffer[i].nameLength);
			stream.putInt(uint, metaBuffer[i].optionsStartOffset);
			stream.putInt(uint, metaBuffer[i].optionsLength);
		}
	}

	return propertyCount;
}

fn void cFactory_registerAngelScript(
    IntPtr64 factoryInterfaceIntPtr,
    CppPtr componentRegistrationIntPtr,
) @export("CFactory_registerAngelScript")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.registerAngelScript(componentRegistrationIntPtr);
}

fn void cFactory_create(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr) @export("CFactory_create")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.create((IntPtr)componentIntPtr);
}

fn void cFactory_onObjectCreated(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr) @export("CFactory_onObjectCreated")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onObjectCreated((IntPtr)componentIntPtr);
}

fn void cFactory_drawEditor(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, bool selected, bool hoveredOver) @export("CFactory_drawEditor")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.drawEditor((IntPtr)componentIntPtr, selected, hoveredOver);
}

fn void cFactory_onMessageReceived(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, int message2, uint senderNameHash, CppPtr parametersIntPtr) @export("CFactory_onMessageReceived")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	MessageParametersPtr parameters;
	parameters.init(parametersIntPtr);
	iface.onMessageReceived((IntPtr)componentIntPtr, message2, senderNameHash, parameters);
}

fn void cFactory_onPipeDataReceived(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, ulong pipe, char* data, uint dataLength) @export("CFactory_onPipeDataReceived")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onPipeDataReceived((IntPtr)componentIntPtr, pipe, data[:dataLength]);
}

fn void cFactory_onBecameClientLocalAvatar(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr) @export("CFactory_onBecameClientLocalAvatar")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onBecameClientLocalAvatar((IntPtr)componentIntPtr);
}

fn void cFactory_onLostClientLocalAvatar(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr) @export("CFactory_onLostClientLocalAvatar")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onLostClientLocalAvatar((IntPtr)componentIntPtr);
}

fn void cFactory_onBecameServerAvatar(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, int hostID) @export("CFactory_onBecameServerAvatar")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onBecameServerAvatar((IntPtr)componentIntPtr, hostID);
}

fn void cFactory_onLostServerAvatar(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, int hostID) @export("CFactory_onLostServerAvatar")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.onLostServerAvatar((IntPtr)componentIntPtr, hostID);
}

fn void cFactory_syncExposedPropertyValues(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    InteropBuffer* valueBuffer,
    int direction,
) @export("CFactory_syncExposedPropertyValues")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.syncExposedPropertyValues((IntPtr)componentIntPtr, valueBuffer, direction);
}

fn int cFactory_exposedPropertyEvent(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    InteropString* propertyName,
    int eventType,
) @export("CFactory_exposedPropertyEvent")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return iface.exposedPropertyEvent((IntPtr)componentIntPtr, propertyName, eventType);
}

fn int cFactory_exportLevel(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    int phase,
    CppPtr dataBlockMgrCppPtr,
) @export("CFactory_exportLevel")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	return iface.exportLevel((IntPtr)componentIntPtr, phase, dataBlockMgrCppPtr);
}

fn void cFactory_serializeEditorState(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    InteropBuffer* stateData,
) @export("CFactory_serializeEditorState")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.serializeEditorState((IntPtr)componentIntPtr, stateData);
}

fn void cFactory_deserializeEditorState(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    InteropString* stateData,
) @export("CFactory_deserializeEditorState")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.deserializeEditorState((IntPtr)componentIntPtr, stateData);
}

fn void cFactory_resetEditorState(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
) @export("CFactory_resetEditorState")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.resetEditorState((IntPtr)componentIntPtr);
}

fn void cFactory_editorStateModeChanged(
    IntPtr64 factoryInterfaceIntPtr,
    IntPtr64 componentIntPtr,
    bool editingEnabled,
) @export("CFactory_editorStateModeChanged")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.editorStateModeChanged((IntPtr)componentIntPtr, editingEnabled);
}

// Propagated value:

fn void pV_updateFloat(IntPtr64 pvPtr, float value, bool localChange, double valueTime) @export("PV_updateFloat")
{
	((PropagatedValue{float}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateDouble(IntPtr64 pvPtr, double value, bool localChange, double valueTime) @export("PV_updateDouble")
{
	((PropagatedValue{double}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateInt32(IntPtr64 pvPtr, int value, bool localChange, double valueTime) @export("PV_updateInt32")
{
	((PropagatedValue{int}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateUint32(IntPtr64 pvPtr, uint value, bool localChange, double valueTime) @export("PV_updateUint32")
{
	((PropagatedValue{uint}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateInt16(IntPtr64 pvPtr, short value, bool localChange, double valueTime) @export("PV_updateInt16")
{
	((PropagatedValue{short}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateUint16(IntPtr64 pvPtr, ushort value, bool localChange, double valueTime) @export("PV_updateUint16")
{
	((PropagatedValue{ushort}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateInt64(IntPtr64 pvPtr, long value, bool localChange, double valueTime) @export("PV_updateInt64")
{
	((PropagatedValue{long}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateUint64(IntPtr64 pvPtr, ulong value, bool localChange, double valueTime) @export("PV_updateUint64")
{
	((PropagatedValue{ulong}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateInt8(IntPtr64 pvPtr, ichar value, bool localChange, double valueTime) @export("PV_updateInt8")
{
	((PropagatedValue{ichar}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateUint8(IntPtr64 pvPtr, char value, bool localChange, double valueTime) @export("PV_updateUint8")
{
	((PropagatedValue{char}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateBool(IntPtr64 pvPtr, bool value, bool localChange, double valueTime) @export("PV_updateBool")
{
	((PropagatedValue{bool}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateVec2(IntPtr64 pvPtr, InteropVec2* value, bool localChange, double valueTime) @export("PV_updateVec2")
{
	((PropagatedValue{Vec2}*)(IntPtr)pvPtr).setPropagated(*value, localChange, valueTime);
}

fn void pV_updateVec2_WASM(IntPtr64 pvPtr, float x, float y, bool localChange, double valueTime) @export("PV_updateVec2_WASM") @feat(WASM)
{
	Vec2 value = { x, y };
	((PropagatedValue{Vec2}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateVec3(IntPtr64 pvPtr, InteropVec3* value, bool localChange, double valueTime) @export("PV_updateVec3")
{
	((PropagatedValue{Vec3}*)(IntPtr)pvPtr).setPropagated(*value, localChange, valueTime);
}

fn void pV_updateVec3_WASM(IntPtr64 pvPtr, float x, float y, float z, bool localChange, double valueTime) @export("PV_updateVec3_WASM") @feat(WASM)
{
	Vec3 value = { x, y, z };
	((PropagatedValue{Vec3}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateVec4(IntPtr64 pvPtr, InteropVec4* value, bool localChange, double valueTime) @export("PV_updateVec4")
{
	((PropagatedValue{Vec4}*)(IntPtr)pvPtr).setPropagated(*value, localChange, valueTime);
}

fn void pV_updateVec4_WASM(IntPtr64 pvPtr, float x, float y, float z, float w, bool localChange, double valueTime) @export("PV_updateVec4_WASM") @feat(WASM)
{
	Vec4 value = { x, y, z, w };
	((PropagatedValue{Vec4}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateQuaternion(IntPtr64 pvPtr, InteropQuaternion* value, bool localChange, double valueTime) @export("PV_updateQuaternion")
{
	((PropagatedValue{Quaternion}*)(IntPtr)pvPtr).setPropagated(*value, localChange, valueTime);
}

fn void pV_updateQuaternion_WASM(IntPtr64 pvPtr, float w, float x, float y, float z, bool localChange, double valueTime) @export("PV_updateQuaternion_WASM") @feat(WASM)
{
	Quaternion value = { w, x, y, z };
	((PropagatedValue{Quaternion}*)(IntPtr)pvPtr).setPropagated(value, localChange, valueTime);
}

fn void pV_updateMat43(IntPtr64 pvPtr, InteropMat43* value, bool localChange, double valueTime) @export("PV_updateMat43")
{
	((PropagatedValue{Mat43}*)(IntPtr)pvPtr).setPropagated(*value, localChange, valueTime);
}

fn void pA_fire(IntPtr64 paPtr, bool localChange, double valueTime) @export("PA_fire")
{
	((PropagatedAction*)(IntPtr)paPtr).firePropagated(localChange, valueTime);
}

// Resource mananger:

fn void resourceManager_resourceWasReloaded(CppPtr resourceCppPtr, uint callbackID) @export("ResourceManager_resourceWasReloaded")
{
	resource_manager::_resourceWasReloaded(resourceCppPtr, callbackID);
}

// Flow state:

fn void flowState_deinit(IntPtr64 flowStateInterfaceIntPtr) @export("FlowState_deinit")
{
	((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).deinit();
}

fn void flowState_onEnter(IntPtr64 flowStateInterfaceIntPtr) @export("FlowState_onEnter")
{
	((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).onEnter();
}

fn void flowState_onExit(IntPtr64 flowStateInterfaceIntPtr) @export("FlowState_onExit")
{
	((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).onExit();
}

fn void flowState_update(IntPtr64 flowStateInterfaceIntPtr, float deltaTime) @export("FlowState_update")
{
	((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).update(deltaTime);
}

fn int flowState_isLoadingComplete(IntPtr64 flowStateInterfaceIntPtr) @export("FlowState_isLoadingComplete")
{
	return ((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).isLoadingComplete() ? 1 : 0;
}

fn void flowState_onMessageReceived(IntPtr64 flowStateInterfaceIntPtr, int message, uint senderNameHash, CppPtr parametersIntPtr) @export("FlowState_onMessageReceived")
{
	MessageParametersPtr parameters;
	parameters.init(parametersIntPtr);
	((FlowStateInterface*)(IntPtr)flowStateInterfaceIntPtr).onMessageReceived(message, senderNameHash, parameters);
}

// Debug overlay:

fn void debugOverlay_runImGuiMenuBarCallbacks() @export("DebugOverlay_runImGuiMenuBarCallbacks")
{
	debug_overlay::_runImGuiMenuBarCallbacks();
}

fn void debugOverlay_runImGuiCallbacks() @export("DebugOverlay_runImGuiCallbacks")
{
	debug_overlay::_runImGuiCallbacks();
}

// Message node:

fn void messageNode_onMessageReceived(IntPtr64 nodeIntPtr, int message, uint senderNameHash, CppPtr parametersIntPtr) @export("MessageNode_onMessageReceived")
{
	MessageNode* node = (MessageNode*)(IntPtr)nodeIntPtr;
	MessageParametersPtr parameters;
	parameters.init(parametersIntPtr);
	if (node.onMessageReceived.isBound())
	{
		node.onMessageReceived.call(message, senderNameHash, parameters);
	}
}

// Physics:

fn void physics_onTriggerEnterEvent(CppPtr triggerActorIntPtr, CppPtr otherActorIntPtr, uint otherActorType) @export("Physics_onTriggerEnterEvent")
{
	physics_trigger::_onTriggerEnterEvent(triggerActorIntPtr, otherActorIntPtr, otherActorType);
}

fn void physics_onTriggerExitEvent(CppPtr triggerActorIntPtr, CppPtr otherActorIntPtr, uint otherActorType, bool otherActorRemoved) @export("Physics_onTriggerExitEvent")
{
	physics_trigger::_onTriggerExitEvent(triggerActorIntPtr, otherActorIntPtr, otherActorType, otherActorRemoved);
}

fn void physics_onCollisionCallback(CppPtr sceneIntPtr, InteropCollisionData* interopCollisionData) @export("Physics_onCollisionCallback")
{
	CollisionData collisionData;

	collisionData.shape0 = { .cppPtr = interopCollisionData.shape0 };
	collisionData.shape1 = { .cppPtr = interopCollisionData.shape1 };

	// Leave the actors null when there is no associated actor (e.g. a removed actor).
	if (interopCollisionData.actor0 != 0)
	{
		collisionData.actor0 = { .cppPtr = interopCollisionData.actor0, .actorType = (PhysicsActorType)interopCollisionData.actor0Type };
	}
	if (interopCollisionData.actor1 != 0)
	{
		collisionData.actor1 = { .cppPtr = interopCollisionData.actor1, .actorType = (PhysicsActorType)interopCollisionData.actor1Type };
	}

	for (uint i = 0; i < interopCollisionData.collisionPointCount; ++i)
	{
		InteropCollisionPoint* src = &interopCollisionData.collisionPoints[i];

		CollisionPoint point = {
			.position = src.position,
			.normal = src.normal,
			.impulse = src.impulse,
			.force = src.force,
			.closingSpeed = src.closingSpeed,
			.material0 = { .cppPtr = src.material0 },
			.material1 = { .cppPtr = src.material1 },
		};
		collisionData.collisionPoints.push(point);
	}

	physics_scene::_onCollisionCallback(sceneIntPtr, &collisionData);
}

fn void cFactory_captureState(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, InteropBuffer* stateData) @export("CFactory_captureState")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.captureState((IntPtr)componentIntPtr, stateData);
}

fn void cFactory_restoreState(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, InteropString* stateData) @export("CFactory_restoreState")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.restoreState((IntPtr)componentIntPtr, stateData);
}

fn uint cFactory_captureState_WASM(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, char* stateDataPtr, uint stateDataCapacity) @export("CFactory_captureState_WASM") @feat(WASM)
{
	InteropBuffer stateData = { .ptr = stateDataPtr, .capacity = stateDataCapacity, .len = 0 };

	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.captureState((IntPtr)componentIntPtr, &stateData);

	return stateData.len;
}

fn void cFactory_restoreState_WASM(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, char* stateDataPtr, uint stateDataLength) @export("CFactory_restoreState_WASM") @feat(WASM)
{
	InteropString stateData = { .ptr = stateDataPtr, .len = stateDataLength };

	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.restoreState((IntPtr)componentIntPtr, &stateData);
}

fn void cGlobalSystem_captureState(IntPtr64 globalSystemIntPtr, InteropBuffer* stateData) @export("CGlobalSystem_captureState")
{
	GlobalSystemInterface* iface = (GlobalSystemInterface*)(IntPtr)globalSystemIntPtr;
	iface.captureState(stateData);
}

fn void cGlobalSystem_restoreState(IntPtr64 globalSystemIntPtr, InteropString* stateData) @export("CGlobalSystem_restoreState")
{
	GlobalSystemInterface* iface = (GlobalSystemInterface*)(IntPtr)globalSystemIntPtr;
	iface.restoreState(stateData);
}

fn void cFactory_getAngelScriptPreface(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, InteropBuffer* outBuffer) @export("CFactory_getAngelScriptPreface")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.getAngelScriptPreface((IntPtr)componentIntPtr, outBuffer);
}

fn void cFactory_appendAngelScriptMethodAutoCompleteItems(IntPtr64 factoryInterfaceIntPtr, IntPtr64 componentIntPtr, IntPtr vectorPtr) @export("CFactory_appendAngelScriptMethodAutoCompleteItems")
{
	ComponentFactoryInterface* iface = (ComponentFactoryInterface*)(IntPtr)factoryInterfaceIntPtr;
	iface.appendAngelScriptMethodAutoCompleteItems((IntPtr)componentIntPtr, vectorPtr);
}
