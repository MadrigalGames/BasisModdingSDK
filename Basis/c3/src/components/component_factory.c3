// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::component_factory;
import basis;
import basis::bindings;
import basis::editor;
import basis::exposed_properties;
import basis::exposed_properties::exposed_property_layout_reader;
import basis::save_game;
import std::collections::list;

alias DeinitFn = fn void(IntPtr factory);
alias HotReloadFn = fn void(IntPtr factory);
alias NewComponentFn = fn IntPtr(IntPtr factory, InteropTypedPtr cppContextPtr, bool onClient);
alias DeleteComponentFn = fn void(IntPtr factory, bool onClient, IntPtr componentIntPtr);
alias UpdateFn = fn void(IntPtr factory, bool onClient, float deltaTime);
alias ComponentFn = fn void(IntPtr factory, IntPtr componentIntPtr);
alias DrawEditorFn = fn void(IntPtr factory, IntPtr componentIntPtr, bool selected, bool hoveredOver);
alias CreateBlueprintPropertiesFn = fn IntPtr(IntPtr factory);
alias BpPropsLoadJSONFn = fn bool(IntPtr factory, IntPtr bpPropsIntPtr, String json);
alias SetBlueprintPropertiesFn = fn void(IntPtr factory, IntPtr componentIntPtr, IntPtr bpPropsIntPtr);
alias OnMessageReceivedFn = fn void(IntPtr factory, IntPtr componentIntPtr, Message message, StringHash senderNameHash, MessageParametersPtr parameters);
alias OnPipeDataReceivedFn = fn void(IntPtr factory, IntPtr componentIntPtr, PipeID pipe, char[] data);
alias ServerAvatarFn = fn void(IntPtr factory, IntPtr componentIntPtr, int hostID);
alias ExportLevelFn = fn int(IntPtr factory, IntPtr componentIntPtr, int phase, CppPtr dataBlockMgrCppPtr);
alias SerializeEditorStateFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropBuffer* stateData);
alias DeserializeEditorStateFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropString* stateData);
alias EditorStateModeChangedFn = fn void(IntPtr factory, IntPtr componentIntPtr, bool editingEnabled);
alias CaptureStateFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropBuffer* stateData);
alias RestoreStateFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropString* stateData);
alias RegisterAngelScriptFn = fn void(IntPtr factory, CppPtr componentRegistrationIntPtr);
alias GetAngelScriptPrefaceFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropBuffer* outBuffer);
alias AppendAngelScriptMethodAutoCompleteItemsFn = fn void(IntPtr factory, IntPtr componentIntPtr, IntPtr vectorPtr);
alias ReadExposedPropertyLayoutFn = fn void(IntPtr factory, CppPtr readerIntPtr);
alias ReadExposedPropertyMetaFn = fn uint(IntPtr factory, InteropExposedPropertyMeta* metaBuffer, uint metaBufferLength, InteropBuffer* defaultValueBuffer, InteropBuffer* stringBuffer);
alias SyncExposedPropertyValuesFn = fn void(IntPtr factory, IntPtr componentIntPtr, InteropBuffer* valueBuffer, int direction);
alias ExposedPropertyEventFn = fn int(IntPtr factory, IntPtr componentIntPtr, InteropString* propertyName, int eventType);

// A component with blueprint properties has a field named blueprintProperties, a pointer
// to its properties type. The properties type parses the blueprint's JSON with
// fn void? loadJSON(&self, String json). It can set defaults with init(&self, Allocator)
// and free what it owns with deinit(&self).
alias BlueprintPropertiesOf <ComponentType> = $Typefrom($defined(ComponentType.blueprintProperties)
	??? $Typefrom($reflect(ComponentType.blueprintProperties).type)::inner
	: void::typeid);

struct VirtualTable
{
	DeinitFn deinit;
	HotReloadFn beforeHotReload;
	HotReloadFn afterHotReload;
	NewComponentFn newComponent;
	DeleteComponentFn deleteComponent;
	UpdateFn update;
	UpdateFn preTick;
	UpdateFn tick;
	CreateBlueprintPropertiesFn createBlueprintProperties;
	BpPropsLoadJSONFn bpPropsLoadJSON;
	SetBlueprintPropertiesFn setBlueprintProperties;

	// Methods forwarded to individual components:
	ComponentFn create;
	ComponentFn onObjectCreated;
	DrawEditorFn drawEditor;
	OnMessageReceivedFn onMessageReceived;
	OnPipeDataReceivedFn onPipeDataReceived;
	ComponentFn onBecameClientLocalAvatar;
	ComponentFn onLostClientLocalAvatar;
	ServerAvatarFn onBecameServerAvatar;
	ServerAvatarFn onLostServerAvatar;
	ExportLevelFn exportLevel;
	SerializeEditorStateFn serializeEditorState;
	DeserializeEditorStateFn deserializeEditorState;
	ComponentFn resetEditorState;
	EditorStateModeChangedFn editorStateModeChanged;
	CaptureStateFn captureState;
	RestoreStateFn restoreState;
	RegisterAngelScriptFn registerAngelScript;
	GetAngelScriptPrefaceFn getAngelScriptPreface;
	AppendAngelScriptMethodAutoCompleteItemsFn appendAngelScriptMethodAutoCompleteItems;
	ReadExposedPropertyLayoutFn readExposedPropertyLayout;
	ReadExposedPropertyMetaFn readExposedPropertyMeta;
	SyncExposedPropertyValuesFn syncExposedPropertyValues;
	ExposedPropertyEventFn exposedPropertyEvent;
}

struct ComponentFactoryInterface
{
	IntPtr object;
	VirtualTable* vTable;
	sz typeIndex;
}

fn void ComponentFactoryInterface.deinit(&self)
{
	self.vTable.deinit(self.object);
}

fn void ComponentFactoryInterface.beforeHotReload(&self)
{
	self.vTable.beforeHotReload(self.object);
}

fn void ComponentFactoryInterface.afterHotReload(&self)
{
	self.vTable.afterHotReload(self.object);
}

fn IntPtr ComponentFactoryInterface.newComponent(&self, InteropTypedPtr cppContextPtr, bool onClient)
{
	return self.vTable.newComponent(self.object, cppContextPtr, onClient);
}

fn void ComponentFactoryInterface.deleteComponent(&self, bool onClient, IntPtr componentIntPtr)
{
	self.vTable.deleteComponent(self.object, onClient, componentIntPtr);
}

fn void ComponentFactoryInterface.update(&self, bool onClient, float deltaTime)
{
	self.vTable.update(self.object, onClient, deltaTime);
}

fn void ComponentFactoryInterface.preTick(&self, bool onClient, float tickDeltaTime)
{
	self.vTable.preTick(self.object, onClient, tickDeltaTime);
}

fn void ComponentFactoryInterface.tick(&self, bool onClient, float tickDeltaTime)
{
	self.vTable.tick(self.object, onClient, tickDeltaTime);
}

fn IntPtr ComponentFactoryInterface.createBlueprintProperties(&self)
{
	return self.vTable.createBlueprintProperties(self.object);
}

fn bool ComponentFactoryInterface.bpPropsLoadJSON(&self, IntPtr bpPropsIntPtr, String json)
{
	return self.vTable.bpPropsLoadJSON(self.object, bpPropsIntPtr, json);
}

fn void ComponentFactoryInterface.setBlueprintProperties(&self, IntPtr componentIntPtr, IntPtr bpPropsIntPtr)
{
	self.vTable.setBlueprintProperties(self.object, componentIntPtr, bpPropsIntPtr);
}

fn void ComponentFactoryInterface.create(&self, IntPtr componentIntPtr)
{
	self.vTable.create(self.object, componentIntPtr);
}

fn void ComponentFactoryInterface.onObjectCreated(&self, IntPtr componentIntPtr)
{
	self.vTable.onObjectCreated(self.object, componentIntPtr);
}

fn void ComponentFactoryInterface.drawEditor(&self, IntPtr componentIntPtr, bool selected, bool hoveredOver)
{
	self.vTable.drawEditor(self.object, componentIntPtr, selected, hoveredOver);
}

fn void ComponentFactoryInterface.onMessageReceived(&self, IntPtr componentIntPtr, Message message, StringHash senderNameHash, MessageParametersPtr parameters)
{
	self.vTable.onMessageReceived(self.object, componentIntPtr, message, senderNameHash, parameters);
}

fn void ComponentFactoryInterface.onPipeDataReceived(&self, IntPtr componentIntPtr, PipeID pipe, char[] data)
{
	self.vTable.onPipeDataReceived(self.object, componentIntPtr, pipe, data);
}

fn void ComponentFactoryInterface.onBecameClientLocalAvatar(&self, IntPtr componentIntPtr)
{
	self.vTable.onBecameClientLocalAvatar(self.object, componentIntPtr);
}

fn void ComponentFactoryInterface.onLostClientLocalAvatar(&self, IntPtr componentIntPtr)
{
	self.vTable.onLostClientLocalAvatar(self.object, componentIntPtr);
}

fn void ComponentFactoryInterface.onBecameServerAvatar(&self, IntPtr componentIntPtr, int hostID)
{
	self.vTable.onBecameServerAvatar(self.object, componentIntPtr, hostID);
}

fn void ComponentFactoryInterface.onLostServerAvatar(&self, IntPtr componentIntPtr, int hostID)
{
	self.vTable.onLostServerAvatar(self.object, componentIntPtr, hostID);
}

fn int ComponentFactoryInterface.exportLevel(&self, IntPtr componentIntPtr, int phase, CppPtr dataBlockMgrCppPtr)
{
	return self.vTable.exportLevel(self.object, componentIntPtr, phase, dataBlockMgrCppPtr);
}

fn void ComponentFactoryInterface.serializeEditorState(&self, IntPtr componentIntPtr, InteropBuffer* stateData)
{
	self.vTable.serializeEditorState(self.object, componentIntPtr, stateData);
}

fn void ComponentFactoryInterface.deserializeEditorState(&self, IntPtr componentIntPtr, InteropString* stateData)
{
	self.vTable.deserializeEditorState(self.object, componentIntPtr, stateData);
}

fn void ComponentFactoryInterface.resetEditorState(&self, IntPtr componentIntPtr)
{
	self.vTable.resetEditorState(self.object, componentIntPtr);
}

fn void ComponentFactoryInterface.editorStateModeChanged(&self, IntPtr componentIntPtr, bool editingEnabled)
{
	self.vTable.editorStateModeChanged(self.object, componentIntPtr, editingEnabled);
}

fn void ComponentFactoryInterface.captureState(&self, IntPtr componentIntPtr, InteropBuffer* stateData)
{
	self.vTable.captureState(self.object, componentIntPtr, stateData);
}

fn void ComponentFactoryInterface.restoreState(&self, IntPtr componentIntPtr, InteropString* stateData)
{
	self.vTable.restoreState(self.object, componentIntPtr, stateData);
}

fn void ComponentFactoryInterface.registerAngelScript(&self, CppPtr componentRegistrationIntPtr)
{
	self.vTable.registerAngelScript(self.object, componentRegistrationIntPtr);
}

fn void ComponentFactoryInterface.getAngelScriptPreface(&self, IntPtr componentIntPtr, InteropBuffer* outBuffer)
{
	self.vTable.getAngelScriptPreface(self.object, componentIntPtr, outBuffer);
}

fn void ComponentFactoryInterface.appendAngelScriptMethodAutoCompleteItems(&self, IntPtr componentIntPtr, IntPtr vectorPtr)
{
	self.vTable.appendAngelScriptMethodAutoCompleteItems(self.object, componentIntPtr, vectorPtr);
}

fn void ComponentFactoryInterface.readExposedPropertyLayout(&self, CppPtr readerIntPtr)
{
	self.vTable.readExposedPropertyLayout(self.object, readerIntPtr);
}

fn uint ComponentFactoryInterface.readExposedPropertyMeta(&self, InteropExposedPropertyMeta* metaBuffer, uint metaBufferLength, InteropBuffer* defaultValueBuffer, InteropBuffer* stringBuffer)
{
	return self.vTable.readExposedPropertyMeta(self.object, metaBuffer, metaBufferLength, defaultValueBuffer, stringBuffer);
}

fn void ComponentFactoryInterface.syncExposedPropertyValues(&self, IntPtr componentIntPtr, InteropBuffer* valueBuffer, int direction)
{
	self.vTable.syncExposedPropertyValues(self.object, componentIntPtr, valueBuffer, direction);
}

fn int ComponentFactoryInterface.exposedPropertyEvent(&self, IntPtr componentIntPtr, InteropString* propertyName, int eventType)
{
	return self.vTable.exposedPropertyEvent(self.object, componentIntPtr, propertyName, eventType);
}

//----------------------------------------------------

fn void setupVTable(ComponentFactoryInterface* iface, VirtualTable* vTable) <FactoryType>
{
	vTable.deinit = (DeinitFn)&FactoryType.deinit;
	vTable.beforeHotReload = (HotReloadFn)&FactoryType.beforeHotReload;
	vTable.afterHotReload = (HotReloadFn)&FactoryType.afterHotReload;
	vTable.newComponent = (NewComponentFn)&FactoryType.newComponent;
	vTable.deleteComponent = (DeleteComponentFn)&FactoryType.deleteComponent;
	vTable.update = (UpdateFn)&FactoryType.update;
	vTable.preTick = (UpdateFn)&FactoryType.preTick;
	vTable.tick = (UpdateFn)&FactoryType.tick;
	vTable.createBlueprintProperties = (CreateBlueprintPropertiesFn)&FactoryType.createBlueprintProperties;
	vTable.bpPropsLoadJSON = (BpPropsLoadJSONFn)&FactoryType.bpPropsLoadJSON;
	vTable.setBlueprintProperties = (SetBlueprintPropertiesFn)&FactoryType.setBlueprintProperties;
	vTable.create = (ComponentFn)&FactoryType.create;
	vTable.onObjectCreated = (ComponentFn)&FactoryType.onObjectCreated;
	vTable.drawEditor = (DrawEditorFn)&FactoryType.drawEditor;
	vTable.onMessageReceived = (OnMessageReceivedFn)&FactoryType.onMessageReceived;
	vTable.onPipeDataReceived = (OnPipeDataReceivedFn)&FactoryType.onPipeDataReceived;
	vTable.onBecameClientLocalAvatar = (ComponentFn)&FactoryType.onBecameClientLocalAvatar;
	vTable.onLostClientLocalAvatar = (ComponentFn)&FactoryType.onLostClientLocalAvatar;
	vTable.onBecameServerAvatar = (ServerAvatarFn)&FactoryType.onBecameServerAvatar;
	vTable.onLostServerAvatar = (ServerAvatarFn)&FactoryType.onLostServerAvatar;
	vTable.exportLevel = (ExportLevelFn)&FactoryType.exportLevel;
	vTable.serializeEditorState = (SerializeEditorStateFn)&FactoryType.serializeEditorState;
	vTable.deserializeEditorState = (DeserializeEditorStateFn)&FactoryType.deserializeEditorState;
	vTable.resetEditorState = (ComponentFn)&FactoryType.resetEditorState;
	vTable.editorStateModeChanged = (EditorStateModeChangedFn)&FactoryType.editorStateModeChanged;
	vTable.captureState = (CaptureStateFn)&FactoryType.captureState;
	vTable.restoreState = (RestoreStateFn)&FactoryType.restoreState;
	vTable.registerAngelScript = (RegisterAngelScriptFn)&FactoryType.registerAngelScript;
	vTable.getAngelScriptPreface = (GetAngelScriptPrefaceFn)&FactoryType.getAngelScriptPreface;
	vTable.appendAngelScriptMethodAutoCompleteItems = (AppendAngelScriptMethodAutoCompleteItemsFn)&FactoryType.appendAngelScriptMethodAutoCompleteItems;
	vTable.readExposedPropertyLayout = (ReadExposedPropertyLayoutFn)&FactoryType.readExposedPropertyLayout;
	vTable.readExposedPropertyMeta = (ReadExposedPropertyMetaFn)&FactoryType.readExposedPropertyMeta;
	vTable.syncExposedPropertyValues = (SyncExposedPropertyValuesFn)&FactoryType.syncExposedPropertyValues;
	vTable.exposedPropertyEvent = (ExposedPropertyEventFn)&FactoryType.exposedPropertyEvent;

	iface.vTable = vTable;
}

//----------------------------------------------------

struct GameObjectComponentFactory <ComponentType>
{
	ComponentFactoryInterface iface;
	VirtualTable vTable;
	List{ ComponentType* } clientComponents;
	List{ ComponentType* } serverComponents;

	// One per blueprint using the component type, created by the engine.
	List{ void* } bpPropList;
}

fn void GameObjectComponentFactory.init(&self, sz typeIndex)
{
	self.iface.object = (IntPtr)self;
	self.iface.typeIndex = typeIndex;
	self.setupVTable();

	self.clientComponents.init(basis::g.allocator);
	self.serverComponents.init(basis::g.allocator);
	self.bpPropList.init(basis::g.allocator);
}

// Points the vtable at this library's functions. Run again on the new library after a hot reload.
fn void GameObjectComponentFactory.setupVTable(&self)
{
	component_factory::setupVTable{GameObjectComponentFactory{ComponentType}}(&self.iface, &self.vTable);
}

fn void GameObjectComponentFactory.deinit(&self)
{
	self.clientComponents.free();
	self.serverComponents.free();

	$if $defined(ComponentType.blueprintProperties):
		foreach (bpProps : self.bpPropList)
		{
			BlueprintPropertiesOf{ComponentType}* typedBPProps = bpProps;
			$if $defined(BlueprintPropertiesOf{ComponentType}.deinit):
				typedBPProps.deinit();
			$endif
			alloc::free(basis::g.allocator, typedBPProps);
		}
	$endif
	self.bpPropList.free();

	// Release the memory for the factory itself.
	alloc::free(basis::g.allocator, self);
}

fn void GameObjectComponentFactory.beforeHotReload(&self)
{
	$if $defined(ComponentType.beforeHotReload):
		// Note: We run the function for both the client and server component here.
		// That should always be safe to do as the hot-reload is done inside of a
		// thread gate on the C++ side.

		foreach (comp : self.clientComponents)
		{
			comp.beforeHotReload();
		}

		foreach (comp : self.serverComponents)
		{
			comp.beforeHotReload();
		}
	$endif
}

fn void GameObjectComponentFactory.afterHotReload(&self)
{
	$if $defined(ComponentType.afterHotReload):
		// Note: We run the function for both the client and server component here.
		// That should always be safe to do as the hot-reload is done inside of a
		// thread gate on the C++ side.

		foreach (comp : self.clientComponents)
		{
			comp.afterHotReload();
		}

		foreach (comp : self.serverComponents)
		{
			comp.afterHotReload();
		}
	$endif
}

fn IntPtr GameObjectComponentFactory.newComponent(&self, InteropTypedPtr cppContextPtr, bool onClient)
{
	// Allocate the component on the heap.
	ComponentType* componentPtr = alloc::new(basis::g.allocator, ComponentType);

	$Typeof(componentPtr.context) context;
	context.init(basis::g.allocator, cppContextPtr, onClient);
	componentPtr.init(context);

	if (onClient)
	{
		self.clientComponents.push(componentPtr);
	}
	else
	{
		self.serverComponents.push(componentPtr);
	}

	return (IntPtr)componentPtr;
}

fn void GameObjectComponentFactory.deleteComponent(&self, bool onClient, IntPtr componentIntPtr)
{
	ComponentType* componentPtr = (ComponentType*)componentIntPtr;

	$if $defined(ComponentType.destroy):
		componentPtr.destroy();
	$endif

	// Remove the component ptr from the correct list.
	if (onClient)
	{
		foreach (i, compPtr : self.clientComponents)
		{
			if (compPtr == componentPtr)
			{
				self.clientComponents.remove_at(i);
				break;
			}
		}
	}
	else
	{
		foreach (i, compPtr : self.serverComponents)
		{
			if (compPtr == componentPtr)
			{
				self.serverComponents.remove_at(i);
				break;
			}
		}
	}

	alloc::free(basis::g.allocator, componentPtr);
}

fn void GameObjectComponentFactory.update(&self, bool onClient, float deltaTime)
{
	$if $defined(ComponentType.update):
		if (onClient)
		{
			foreach (comp : self.clientComponents)
			{
				comp.update(deltaTime);
			}
		}
		else
		{
			foreach (comp : self.serverComponents)
			{
				comp.update(deltaTime);
			}
		}
	$endif
}

fn void GameObjectComponentFactory.preTick(&self, bool onClient, float tickDeltaTime)
{
	$if $defined(ComponentType.preTick):
		if (onClient)
		{
			foreach (comp : self.clientComponents)
			{
				comp.preTick(tickDeltaTime);
			}
		}
		else
		{
			foreach (comp : self.serverComponents)
			{
				comp.preTick(tickDeltaTime);
			}
		}
	$endif
}

fn void GameObjectComponentFactory.tick(&self, bool onClient, float tickDeltaTime)
{
	$if $defined(ComponentType.tick):
		if (onClient)
		{
			foreach (comp : self.clientComponents)
			{
				comp.tick(tickDeltaTime);
			}
		}
		else
		{
			foreach (comp : self.serverComponents)
			{
				comp.tick(tickDeltaTime);
			}
		}
	$endif
}

fn IntPtr GameObjectComponentFactory.createBlueprintProperties(&self)
{
	$if $defined(ComponentType.blueprintProperties):
		BlueprintPropertiesOf{ComponentType}* properties = alloc::new(basis::g.allocator, BlueprintPropertiesOf{ComponentType});
		$if $defined(BlueprintPropertiesOf{ComponentType}.init):
			properties.init(basis::g.allocator);
		$endif
		self.bpPropList.push(properties);
		return (IntPtr)properties;
	$else
		return 0;
	$endif
}

fn bool GameObjectComponentFactory.bpPropsLoadJSON(&self, IntPtr bpPropsIntPtr, String json)
{
	$if $defined(ComponentType.blueprintProperties):
		BlueprintPropertiesOf{ComponentType}* properties = (BlueprintPropertiesOf{ComponentType}*)bpPropsIntPtr;

		$assert $defined(BlueprintPropertiesOf{ComponentType}.loadJSON) : "Blueprint properties need a loadJSON(&self, String json) method.";
		if (catch err = properties.loadJSON(json))
		{
			basis::fatalErrorWithFormat("Error loading blueprint properties for component \"%s\". JSON error: %s\nJSON: %s", ComponentType::name, err, json);
			return false;
		}

		return true;
	$else
		return false;
	$endif
}

fn void GameObjectComponentFactory.setBlueprintProperties(&self, IntPtr componentIntPtr, IntPtr bpPropsIntPtr)
{
	$if $defined(ComponentType.blueprintProperties):
		ComponentType* component = (ComponentType*)componentIntPtr;
		component.blueprintProperties = (BlueprintPropertiesOf{ComponentType}*)bpPropsIntPtr;
	$endif
}

fn void GameObjectComponentFactory.create(&self, IntPtr componentIntPtr)
{
	$if $defined(ComponentType.create):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.create();
	$endif
}

fn void GameObjectComponentFactory.onObjectCreated(&self, IntPtr componentIntPtr)
{
	$if $defined(ComponentType.onObjectCreated):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onObjectCreated();
	$endif
}

fn void GameObjectComponentFactory.drawEditor(&self, IntPtr componentIntPtr, bool selected, bool hoveredOver)
{
	$if $defined(ComponentType.drawEditor):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.drawEditor(selected, hoveredOver);
	$endif
}

fn void GameObjectComponentFactory.onMessageReceived(&self, IntPtr componentIntPtr, Message message, StringHash senderNameHash, MessageParametersPtr parameters)
{
	$if $defined(ComponentType.onMessageReceived):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onMessageReceived(message, senderNameHash, parameters);
	$endif
}

fn void GameObjectComponentFactory.onPipeDataReceived(&self, IntPtr componentIntPtr, PipeID pipe, char[] data)
{
	$if $defined(ComponentType.onPipeDataReceived):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onPipeDataReceived(pipe, data);
	$endif
}

fn void GameObjectComponentFactory.onBecameClientLocalAvatar(&self, IntPtr componentIntPtr)
{
	$if $defined(ComponentType.onBecameClientLocalAvatar):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onBecameClientLocalAvatar();
	$endif
}

fn void GameObjectComponentFactory.onLostClientLocalAvatar(&self, IntPtr componentIntPtr)
{
	$if $defined(ComponentType.onLostClientLocalAvatar):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onLostClientLocalAvatar();
	$endif
}

fn void GameObjectComponentFactory.onBecameServerAvatar(&self, IntPtr componentIntPtr, int hostID)
{
	$if $defined(ComponentType.onBecameServerAvatar):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onBecameServerAvatar(hostID);
	$endif
}

fn void GameObjectComponentFactory.onLostServerAvatar(&self, IntPtr componentIntPtr, int hostID)
{
	$if $defined(ComponentType.onLostServerAvatar):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.onLostServerAvatar(hostID);
	$endif
}

fn int GameObjectComponentFactory.exportLevel(&self, IntPtr componentIntPtr, int phase, CppPtr dataBlockMgrCppPtr)
{
	$if $defined(ComponentType.exportLevel):
		LevelDataBlockManagerPtr mgr = { .cppPtr = dataBlockMgrCppPtr, .constPtr = false };

		ComponentType* comp = (ComponentType*)componentIntPtr;
		if (catch err = comp.exportLevel(phase, mgr))
		{
			editor::printError("Export error: %s", err);
			return 1; // Nonzero = error
		}
	$endif

	return 0; // Zero = success
}

fn void GameObjectComponentFactory.serializeEditorState(&self, IntPtr componentIntPtr, InteropBuffer* stateData)
{
	$if $defined(ComponentType.serializeEditorState):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.serializeEditorState(stateData);
	$endif
}

fn void GameObjectComponentFactory.deserializeEditorState(&self, IntPtr componentIntPtr, InteropString* stateData)
{
	$if $defined(ComponentType.deserializeEditorState):
		String json = basis::fromInteropString(stateData);

		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.deserializeEditorState(json);
	$endif
}

fn void GameObjectComponentFactory.resetEditorState(&self, IntPtr componentIntPtr)
{
	$if $defined(ComponentType.resetEditorState):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.resetEditorState();
	$endif
}

fn void GameObjectComponentFactory.editorStateModeChanged(&self, IntPtr componentIntPtr, bool editingEnabled)
{
	$if $defined(ComponentType.editorStateModeChanged):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.editorStateModeChanged(editingEnabled);
	$endif
}

fn void GameObjectComponentFactory.captureState(&self, IntPtr componentIntPtr, InteropBuffer* stateData)
{
	$if $defined(ComponentType.captureState) && $defined(ComponentType.restoreState):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		save_game::captureSaveState{ComponentType}(comp, comp.context.getName(), stateData);
	$else
		stateData.len = 0;
	$endif
}

fn void GameObjectComponentFactory.restoreState(&self, IntPtr componentIntPtr, InteropString* stateData)
{
	$if $defined(ComponentType.captureState) && $defined(ComponentType.restoreState):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		save_game::restoreSaveState{ComponentType}(comp, comp.context.getName(), basis::fromInteropString(stateData));
	$endif
}

fn void GameObjectComponentFactory.registerAngelScript(&self, CppPtr componentRegistrationIntPtr)
{
	$if $defined(ComponentType.registerAngelScript):
		ComponentRegistration reg = { .cppPtr = componentRegistrationIntPtr };
		ComponentType.registerAngelScript(null, reg);
	$endif
}

fn void GameObjectComponentFactory.getAngelScriptPreface(&self, IntPtr componentIntPtr, InteropBuffer* outBuffer)
{
	$if $defined(ComponentType.getAngelScriptPreface):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.getAngelScriptPreface(outBuffer);
	$else
		outBuffer.len = 0;
	$endif
}

fn void GameObjectComponentFactory.appendAngelScriptMethodAutoCompleteItems(&self, IntPtr componentIntPtr, IntPtr vectorPtr)
{
	$if $defined(ComponentType.appendAngelScriptMethodAutoCompleteItems):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		comp.appendAngelScriptMethodAutoCompleteItems(vectorPtr);
	$endif
}

fn void GameObjectComponentFactory.readExposedPropertyLayout(&self, CppPtr readerIntPtr)
{
	$if exposed_properties::hasExposedProperties(ComponentType):
		ExposedPropertyLayoutReaderPtr reader = { .cppPtr = readerIntPtr, .allocator = basis::g.allocator };
		exposed_properties::readLayout(ComponentType, reader);
	$endif
}

fn uint GameObjectComponentFactory.readExposedPropertyMeta(&self, InteropExposedPropertyMeta* metaBuffer, uint metaBufferLength, InteropBuffer* defaultValueBuffer, InteropBuffer* stringBuffer)
{
	$if exposed_properties::hasExposedProperties(ComponentType):
		return exposed_properties::readMeta(ComponentType, metaBuffer, metaBufferLength, defaultValueBuffer, stringBuffer, basis::g.allocator);
	$else
		return 0;
	$endif
}

fn void GameObjectComponentFactory.syncExposedPropertyValues(&self, IntPtr componentIntPtr, InteropBuffer* valueBuffer, int direction)
{
	$if exposed_properties::hasExposedProperties(ComponentType):
		ComponentType* comp = (ComponentType*)componentIntPtr;
		exposed_properties::syncValues(ComponentType, comp, valueBuffer, direction);
	$endif
}

const int EXP_PROP_EVENT_WILL_CHANGE @local = 0;
const int EXP_PROP_EVENT_CHANGED @local = 1;
const int EXP_PROP_EVENT_ACTION_EXECUTED @local = 2;
const int EXP_PROP_EVENT_IS_VISIBLE @local = 3;

fn int GameObjectComponentFactory.exposedPropertyEvent(&self, IntPtr componentIntPtr, InteropString* propertyName, int eventType)
{
	ComponentType* comp = (ComponentType*)componentIntPtr;
	String name = basis::fromInteropString(propertyName);

	switch (eventType)
	{
		case EXP_PROP_EVENT_WILL_CHANGE:
			$if $defined(ComponentType.exposedPropertyValueWillChange):
				comp.exposedPropertyValueWillChange(name);
			$endif
			break;
		case EXP_PROP_EVENT_CHANGED:
			$if $defined(ComponentType.exposedPropertyValueChanged):
				comp.exposedPropertyValueChanged(name);
			$endif
			break;
		case EXP_PROP_EVENT_ACTION_EXECUTED:
			$if $defined(ComponentType.editorButtonActionExecuted):
				comp.editorButtonActionExecuted(name);
			$endif
			break;
		case EXP_PROP_EVENT_IS_VISIBLE:
			$if $defined(ComponentType.isExposedPropertyVisible):
				return comp.isExposedPropertyVisible(name) ? 1 : 0;
			$else
				return 1; // Default: true (ie. visible)
			$endif
	}

	return 0;
}
