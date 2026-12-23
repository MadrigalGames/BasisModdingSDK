// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::components;
import basis;
import basis::bindings;
import basis::component_factory;
import basis::exposed_properties;

constset ComponentFlags : uint
{
    NONE = 0,
    HAS_UPDATE = (1 << 0),
    HAS_PRETICK = (1 << 1),
    HAS_TICK = (1 << 2),
    HAS_EXPOSED_PROPERTIES = (1 << 3),
    HAS_BLUEPRINT_PROPERTIES = (1 << 4),
    NEEDS_EXPORT = (1 << 5),
    IS_TRANSFORM_COMPONENT = (1 << 6),
    IS_SCRIPTED = (1 << 7),
    HAS_DRAW_EDITOR = (1 << 8),
    HAS_EDITOR_STATE = (1 << 9),
    HAS_SAVE_STATE = (1 << 10),
}

//----------------------------------------------------

// We cannot access MeshComponents directly since they are written in C++
// but we can get the pointers to the interesting members of the MeshComponent.
// This struct contains all of the interesting members in one place.
struct MeshComponentData
{
	SceneNodePtr sceneNode;
	MeshPtr mesh;
	MeshInstancePtr meshInstance;
}

struct GlobalData
{
	// Keep a list of all factory interface pointers here. We currently support
	// up to 200 factories on the c++ side, so let's do the same here.
	ComponentFactoryInterface*[200] factoryInterfacePointers;
	sz factoryInterfaceCount;
}

//----------------------------------------------------

// Marks a struct as a component type. The registration name is what blueprints use to
// refer to the component. Components with a lower update order are updated first.
attrmacro @Component(registrationName) = @tag("registration_name", registrationName), @tag("update_order", 50);
attrmacro @OrderedComponent(registrationName, updateOrder) = @tag("registration_name", registrationName), @tag("update_order", updateOrder);

fn String getComponentTypeName() <ComponentType>
{
	return ComponentType::get_tag("registration_name");
}

fn uint getComponentUpdateOrder() <ComponentType>
{
	return ComponentType::get_tag("update_order");
}

//----------------------------------------------------

// ComponentType needs the @Component attribute, a context field of one of the
// basis::component_contexts types and an init(&self, ContextType context) method.
fn void initComponentType(ComponentRegCallback callback) <ComponentType>
{
	GameObjectComponentFactory{ComponentType}* factory = alloc::new(basis::g.allocator, GameObjectComponentFactory{ComponentType});
	factory.init(basis::g.components.factoryInterfaceCount);

	String componentTypeName = getComponentTypeName{ComponentType}();
	uint updateSortingKey = getComponentUpdateOrder{ComponentType}();

	InteropString typeName = basis::toInteropString(componentTypeName);
	StringHash typeNameHash = basis::makeStringHash(componentTypeName);
	InteropString contextTypeName = basis::toInteropString($Typefrom($reflect(ComponentType.context).type)::name);

	uint flags = 0;

	$if $defined(ComponentType.update):
		flags |= (uint)ComponentFlags.HAS_UPDATE;
	$endif

	$if $defined(ComponentType.preTick):
		flags |= (uint)ComponentFlags.HAS_PRETICK;
	$endif

	$if $defined(ComponentType.tick):
		flags |= (uint)ComponentFlags.HAS_TICK;
	$endif

	$if exposed_properties::hasExposedProperties(ComponentType):
		flags |= (uint)ComponentFlags.HAS_EXPOSED_PROPERTIES;
	$endif

	$if $defined(ComponentType.blueprintProperties):
		flags |= (uint)ComponentFlags.HAS_BLUEPRINT_PROPERTIES;
	$endif

	$if $defined(ComponentType.exportLevel):
		flags |= (uint)ComponentFlags.NEEDS_EXPORT;
	$endif

    // Not supported yet...
    // if (Factory.isTransformComponent)
	// {
    //     flags |= (uint)ComponentFlags.IS_TRANSFORM_COMPONENT;
    // }

	$if $defined(ComponentType.registerAngelScript):
		flags |= (uint)ComponentFlags.IS_SCRIPTED;
	$endif

	$if $defined(ComponentType.drawEditor):
		flags |= (uint)ComponentFlags.HAS_DRAW_EDITOR;
	$endif

	$if $defined(ComponentType.serializeEditorState) && $defined(ComponentType.deserializeEditorState):
		flags |= (uint)ComponentFlags.HAS_EDITOR_STATE;
	$endif

	$if $defined(ComponentType.captureState) && $defined(ComponentType.restoreState):
		flags |= (uint)ComponentFlags.HAS_SAVE_STATE;
	$endif

    IntPtr64 factoryIfaceIntPtr = (IntPtr64)(IntPtr)&factory.iface;

    basis::g.components.factoryInterfacePointers[basis::g.components.factoryInterfaceCount] = &factory.iface;
    ++basis::g.components.factoryInterfaceCount;

	InteropTypedPtr libCppPtr = basis::getLibCppPtr();

	basis::bindings::api::registerComponentType(
		callback,
		libCppPtr,
		&typeName,
		typeNameHash,
		&contextTypeName,
		updateSortingKey,
		factoryIfaceIntPtr,
		flags,
	);
}

// Registers a library's component types in list order, so a type's index in the list is its
// factory's typeIndex. afterHotReload() takes the same list.
macro void registerComponentTypes($componentTypes, ComponentRegCallback callback)
{
	$foreach $componentType : $componentTypes:
		initComponentType{$Typefrom($componentType)}(callback);
	$endforeach
}

fn void beforeHotReload()
{
	// Make all factories call beforeHotReload() on their components, if they have that method.
	for (sz i = 0; i < basis::g.components.factoryInterfaceCount; ++i)
	{
		basis::g.components.factoryInterfacePointers[i].beforeHotReload();
	}
}

macro void afterHotReload($componentTypes)
{
	// Fix up the VTables to point to the functions of the new DLL.
	for (sz i = 0; i < basis::g.components.factoryInterfaceCount; ++i)
	{
		ComponentFactoryInterface* iface = basis::g.components.factoryInterfacePointers[i];
		$foreach $typeIndex, $componentType : $componentTypes:
			if (iface.typeIndex == $typeIndex)
			{
				((GameObjectComponentFactory{$Typefrom($componentType)}*)iface.object).setupVTable();
			}
		$endforeach
	}

	// Make all factories call afterHotReload() on their components, if they have that method.
	for (sz i = 0; i < basis::g.components.factoryInterfaceCount; ++i)
	{
		basis::g.components.factoryInterfacePointers[i].afterHotReload();
	}
}

fn void deinitComponentTypes()
{
	for (sz i = 0; i < basis::g.components.factoryInterfaceCount; ++i)
	{
		basis::g.components.factoryInterfacePointers[i].deinit();
	}
	basis::g.components.factoryInterfaceCount = 0;
}
