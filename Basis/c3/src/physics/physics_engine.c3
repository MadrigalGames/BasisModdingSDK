// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_engine;
import basis;
import basis::bindings;

// Note! Keep in sync with the C++ side.
constset BasePhysicsMaterialName : uint
{
	DEFAULT = 0, // Must have integral value 0.
	DEFAULT_GROUND = 1,
	TRIGGER = 2,
	CHARACTER = 3,
	VEHICLE_CHASSIS = 4,
	VEHICLE_WHEEL = 5,
	GRAVEL_GROUND = 6,
	GRASS_GROUND = 7,
	CLIFF_GROUND = 8,
	MUD_GROUND = 9,
	TARMAC_GROUND = 10,
	METAL_GROUND = 11,
	ICE_GROUND = 12,
	SAND_GROUND = 13,
	SNOW_GROUND = 14,
	GHOST = 15,
	DEFAULT_IGNORE_INTERNAL_COLLISIONS_1 = 16,
	DEFAULT_IGNORE_INTERNAL_COLLISIONS_2 = 17,
	DRIVABLE_DYNAMIC_OBJECT = 18,
	VEHICLE_WHEEL_SWEPT = 19,
}

const sz MAX_SHAPE_COUNT @local = 8;
const sz MAX_CONVEX_MESH_VERTEX_COUNT @local = 256;

struct PhysicsEnginePtr
{
	CppPtr cppPtr;
}

fn bool PhysicsEnginePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

//----------------------------------------------------

// Materials:

fn PhysicsMaterialPtr PhysicsEnginePtr.getDefaultMaterial(&self)
{
	return { .cppPtr = api::physicsMaterial_getDefaultMaterial(self.cppPtr) };
}

fn PhysicsMaterialPtr PhysicsEnginePtr.getBaseMaterial(&self, BasePhysicsMaterialName materialName)
{
	return { .cppPtr = api::physicsMaterial_getBaseMaterial(self.cppPtr, (uint)materialName) };
}

//----------------------------------------------------

// Shapes:

fn PhysicsShapePtr PhysicsEnginePtr.createBox(
	&self,
	float width,
	float height,
	float depth,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createBox(
		self.cppPtr,
		width,
		height,
		depth,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

fn PhysicsShapePtr PhysicsEnginePtr.createSphere(
	&self,
	float radius,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createSphere(
		self.cppPtr,
		radius,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

fn PhysicsShapePtr PhysicsEnginePtr.createCapsule(
	&self,
	float radius,
	float height,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createCapsule(
		self.cppPtr,
		radius,
		height,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

fn PhysicsShapePtr PhysicsEnginePtr.createCylinder(
	&self,
	float radius,
	float height,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createCylinder(
		self.cppPtr,
		radius,
		height,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

fn PhysicsShapePtr PhysicsEnginePtr.createCylinderX(
	&self,
	float radius,
	float height,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createCylinderX(
		self.cppPtr,
		radius,
		height,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

fn PhysicsShapePtr PhysicsEnginePtr.createCylinderZ(
	&self,
	float radius,
	float height,
	PhysicsMaterialPtr material,
	PhysicsTransform localTransform,
	bool exclusive)
{
	CppPtr cppPtr = api::physicsShape_createCylinderZ(
		self.cppPtr,
		radius,
		height,
		material.cppPtr,
		&localTransform.position,
		&localTransform.orientation,
		exclusive);

	return { .cppPtr = cppPtr };
}

//----------------------------------------------------

// Rigid bodies:

fn PhysicsActorPtr PhysicsEnginePtr.createRigidBodyDynamic(
	&self,
	PhysicsShapePtr[] shapes,
	float mass,
	Vec3 coM,
	PhysicsTransform initialTransform,
	bool kinematic,
	bool useCCD)
{
	basis::@assert(shapes.len <= MAX_SHAPE_COUNT);

	CppPtr[MAX_SHAPE_COUNT] shapePtrs;
	foreach (i, shape : shapes)
	{
		shapePtrs[i] = shape.cppPtr;
	}

	CppPtr cppPtr = api::physicsActor_createRigidBodyDynamic(
		self.cppPtr,
		&shapePtrs[0],
		(uint)shapes.len,
		mass,
		&coM,
		&initialTransform.position,
		&initialTransform.orientation,
		kinematic,
		useCCD);

	return { .cppPtr = cppPtr, .actorType = PhysicsActorType.RIGID_BODY_DYNAMIC };
}

fn PhysicsActorPtr PhysicsEnginePtr.createRigidBodyStatic(
	&self,
	PhysicsShapePtr[] shapes,
	PhysicsTransform initialTransform)
{
	basis::@assert(shapes.len <= MAX_SHAPE_COUNT);

	CppPtr[MAX_SHAPE_COUNT] shapePtrs;
	foreach (i, shape : shapes)
	{
		shapePtrs[i] = shape.cppPtr;
	}

	CppPtr cppPtr = api::physicsActor_createRigidBodyStatic(
		self.cppPtr,
		&shapePtrs[0],
		(uint)shapes.len,
		&initialTransform.position,
		&initialTransform.orientation);

	return { .cppPtr = cppPtr, .actorType = PhysicsActorType.RIGID_BODY_STATIC };
}

//----------------------------------------------------

// Triggers:

fn PhysicsActorPtr PhysicsEnginePtr.createBoxTrigger(
	&self,
	float width,
	float height,
	float depth,
	PhysicsTransform initialTransform,
	bool ignoreStaticObjects,
	bool ignoreRemovedObjects)
{
	CppPtr cppPtr = api::physicsActor_createBoxTrigger(
		basis::getLibCppPtr(),
		self.cppPtr,
		width,
		height,
		depth,
		&initialTransform.position,
		&initialTransform.orientation,
		ignoreStaticObjects,
		ignoreRemovedObjects);

	return { .cppPtr = cppPtr, .actorType = PhysicsActorType.TRIGGER };
}

fn PhysicsActorPtr PhysicsEnginePtr.createSphereTrigger(
	&self,
	float radius,
	PhysicsTransform initialTransform,
	bool ignoreStaticObjects,
	bool ignoreRemovedObjects)
{
	CppPtr cppPtr = api::physicsActor_createSphereTrigger(
		basis::getLibCppPtr(),
		self.cppPtr,
		radius,
		&initialTransform.position,
		&initialTransform.orientation,
		ignoreStaticObjects,
		ignoreRemovedObjects);

	return { .cppPtr = cppPtr, .actorType = PhysicsActorType.TRIGGER };
}

//----------------------------------------------------

// Vehicles:

fn VehicleControllerPtr PhysicsEnginePtr.createVehicleController(
	&self,
	VehicleControllerDescription* desc,
	VehicleControllerType controllerType)
{
	InteropVehCtrlDesc interopDesc;
	interopDesc.initFromDesc(desc);

	CppPtr cppPtr = api::vehicleController_createVehicleController(
		self.cppPtr,
		&interopDesc,
		(int)controllerType);

	return { .cppPtr = cppPtr, .controllerType = controllerType };
}

//----------------------------------------------------

// Joints:

fn PhysicsJointPtr PhysicsEnginePtr.createFixedJoint(
	&self,
	PhysicsActorPtr actorA,
	PhysicsTransform actorATransform,
	PhysicsActorPtr actorB,
	PhysicsTransform actorBTransform)
{
	CppPtr cppPtr = api::physicsJoint_createFixedJoint(
		self.cppPtr,
		actorA.cppPtr,
		&actorATransform.position,
		&actorATransform.orientation,
		actorB.cppPtr,
		&actorBTransform.position,
		&actorBTransform.orientation);

	return { .cppPtr = cppPtr, .jointType = PhysicsJointType.FIXED };
}

fn PhysicsJointPtr PhysicsEnginePtr.createSphericalJoint(
	&self,
	PhysicsActorPtr actorA,
	PhysicsTransform actorATransform,
	PhysicsActorPtr actorB,
	PhysicsTransform actorBTransform)
{
	CppPtr cppPtr = api::physicsJoint_createSphericalJoint(
		self.cppPtr,
		actorA.cppPtr,
		&actorATransform.position,
		&actorATransform.orientation,
		actorB.cppPtr,
		&actorBTransform.position,
		&actorBTransform.orientation);

	return { .cppPtr = cppPtr, .jointType = PhysicsJointType.SPHERICAL };
}

fn PhysicsJointPtr PhysicsEnginePtr.createDistanceJoint(
	&self,
	PhysicsActorPtr actorA,
	PhysicsTransform actorATransform,
	PhysicsActorPtr actorB,
	PhysicsTransform actorBTransform)
{
	CppPtr cppPtr = api::physicsJoint_createDistanceJoint(
		self.cppPtr,
		actorA.cppPtr,
		&actorATransform.position,
		&actorATransform.orientation,
		actorB.cppPtr,
		&actorBTransform.position,
		&actorBTransform.orientation);

	return { .cppPtr = cppPtr, .jointType = PhysicsJointType.DISTANCE };
}

fn PhysicsJointPtr PhysicsEnginePtr.createDof6Joint(
	&self,
	PhysicsActorPtr actorA,
	PhysicsTransform actorATransform,
	PhysicsActorPtr actorB,
	PhysicsTransform actorBTransform)
{
	CppPtr cppPtr = api::physicsJoint_createDof6Joint(
		self.cppPtr,
		actorA.cppPtr,
		&actorATransform.position,
		&actorATransform.orientation,
		actorB.cppPtr,
		&actorBTransform.position,
		&actorBTransform.orientation);

	return { .cppPtr = cppPtr, .jointType = PhysicsJointType.DOF6 };
}

fn PhysicsJointPtr PhysicsEnginePtr.createSphericalSpringJoint(
	&self,
	PhysicsActorPtr actorA,
	PhysicsTransform actorATransform,
	PhysicsActorPtr actorB,
	PhysicsTransform actorBTransform,
	float stiffness,
	float damping,
	float forceLimit)
{
	CppPtr cppPtr = api::physicsJoint_createSphericalSpringJoint(
		self.cppPtr,
		actorA.cppPtr,
		&actorATransform.position,
		&actorATransform.orientation,
		actorB.cppPtr,
		&actorBTransform.position,
		&actorBTransform.orientation,
		stiffness,
		damping,
		forceLimit);

	return { .cppPtr = cppPtr, .jointType = PhysicsJointType.SPHERICAL_SPRING };
}

//----------------------------------------------------

// Misc:

fn PhysicsTriMeshPtr PhysicsEnginePtr.createTriMesh(&self, char[] triMeshData)
{
	InteropString data = basis::toInteropString((String)triMeshData);
	return { .cppPtr = api::physicsTriMesh_createTriMesh(self.cppPtr, &data) };
}

// PhysX caps convex hulls at 255 vertices, so the vertex count is limited.
fn PhysicsConvexMeshPtr PhysicsEnginePtr.createConvexMesh(&self, Vec3[] vertices)
{
	basis::@assert(vertices.len <= MAX_CONVEX_MESH_VERTEX_COUNT);
	return { .cppPtr = api::physicsConvexMesh_createConvexMesh(self.cppPtr, vertices.ptr, (uint)vertices.len) };
}
