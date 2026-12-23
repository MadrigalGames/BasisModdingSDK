// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::bindings;
import basis;

alias Callback = fn void(int value);

// Common function pointers:
alias FP_void = fn void();
alias FP_void_i32 = fn void(int);
alias FP_void_bool = fn void(bool);
alias FP_void_f32 = fn void(float);
alias FP_void_IntPtr64_i32 = fn void(IntPtr64, int);
alias FP_i32 = fn int();
alias FP_bool = fn bool();
alias FP_f32 = fn float();
alias FP_f32_u32 = fn float(uint);
alias FP_i32_IntPtr_IntPtr_u32 = fn int(IntPtr, IntPtr, uint);
alias FP_i32_IntPtr_IntPtr_u32_Vec3_Vec3 = fn int(IntPtr, IntPtr, uint, InteropVec3*, InteropVec3*);
alias FP_i32_IntPtr_IntPtr_u32_Vec3_Vec3_IntPtr = fn int(IntPtr, IntPtr, uint, InteropVec3*, InteropVec3*, IntPtr);
alias FP_i32_IntPtr_IntPtr64_u32 = fn int(IntPtr, IntPtr, uint);
alias FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3 = fn int(IntPtr, IntPtr, uint, InteropVec3*, InteropVec3*);
alias FP_i32_IntPtr_IntPtr64_u32_Vec3_Vec3_IntPtr64 = fn int(IntPtr, IntPtr, uint, InteropVec3*, InteropVec3*, IntPtr);
alias ImguiPlotMultiLinesGetter = fn float(IntPtr64, int);
// Add more here...

alias ComponentRegCallback = fn void(
	InteropTypedPtr zigLibCppPtr,
	InteropString* typeName,
	uint typeNameHash,
	InteropString* contextTypeName,
	uint updateSortingKey,
	IntPtr64 factoryInterfacePtr,
	uint flags);

//////////////////////////////////
// Interop types.
//////////////////////////////////

struct CppC3PointerPair
{
    uptr cpp;
    uptr c3;
}

alias InteropVec2 = Vec2;
alias InteropVec3 = Vec3;
alias InteropVec4 = Vec4;
alias InteropQuaternion = Quaternion;
alias InteropMat43 = Mat43;
alias InteropMat4 = Mat4;

alias InteropColor = Color;

struct InteropTypedPtr
{
    IntPtr64 ptr;
    uint type;
}

struct InteropClientProxy
{
    int hostID;
}

struct PhysicsInteropRayCastResult
{
    InteropVec3 hitPoint;
    InteropVec3 hitPointNormal;
    float distance;
    uptr hitGameObjectCppPtr;
    uptr hitPhysicsActorCppPtr;
    uint hitPhysicsActorType;
}

struct PhysicsInteropOverlapResult
{
    uptr gameObjectCppPtr;
    uptr physicsActorCppPtr;
    uint physicsActorType;
}

struct RendererInteropRayCastResult
{
    InteropVec3 hitPoint;
    InteropVec3 hitPointNormal;
    uptr hitObject;
}

struct InteropString
{
    char* ptr;
    uint len;
}

struct InteropBuffer
{
    char* ptr;
    uint capacity;
    uint len;
}

struct InteropLooseFileMapping
{
    InteropString sourceFilePath;
    InteropString resourcePath;
    int resourceType;
}

struct InteropExposedPropertyMeta
{
    int exposedPropertyType;
    int typeID;
    int versionAdded;
    int defaultValueBufferOffset;

    // Since interop types cannot contain pointers to be usable with WASM
    // we don't store InteropStrings here, but instead offsets + lengths into
    // a separate string buffer.

    //name: InteropString,
    uint nameStartOffset;
    uint nameLength;

    //options: InteropString,
    uint optionsStartOffset;
    uint optionsLength;
}

struct InteropNavMeshQueryFilter
{
    float[64] areaCost;
    ushort includeFlags;
    ushort excludeFlags;
}

struct InteropWheelDesc
{
    float radius;
    float mass;
    float width;
    float maxSteerAngle;
    float maxBrakeTorque;
    float maxHandbrakeTorque;
    float maxSuspensionCompression;
    float maxSuspensionDroop;
    float springStrength;
    float springDamperRate;
    float camberAngleAtRest;
    float camberAngleAtMaxCompression;
    float camberAngleAtMaxDroop;
    InteropVec3 offset;
    bool driven;
    float innerWheelMultiplier;
}

// TODO: move elsewhere...
const uint MAX_WHEEL_COUNT = 8;
const uint MAX_GEAR_COUNT = 12;
const uint STEER_VS_FORWARD_SPEED_TABLE_SIZE = 16;
const uint MAX_COLLISION_POINT_COUNT = 8;

struct InteropVehCtrlDesc
{
    CppPtr chassisRigidBodyIntPtr;
    float chassisMass;
    InteropVec3 chassisCenterOfMass;
    InteropWheelDesc[MAX_WHEEL_COUNT] wheels;
    uint wheelCount;
    float engineMaxRotationSpeed;
    float engineMaxTorque;
    int differentialType;
    bool torqueVectoringEnabled;
    float torquePerWheelInAir;
    uint wheelsOnGroundThreshold;
    float[MAX_GEAR_COUNT] gearRatios;
    uint gearCount;
    float gearSwitchTime;
    bool autoGearBox;
    float steerRiseRate;
    float steerFallRate;
    float[STEER_VS_FORWARD_SPEED_TABLE_SIZE] steerVsForwardSpeed;
    uint steerVsForwardSpeedCount;
    bool usesSweptWheels;
}

struct InteropVehInputData
{
    float acceleration;
    float brake;
    float steering;
    float handbrake;
}

struct InteropVehStateInfo
{
    float engineRotationSpeed;
    int currentGear;
    float currentSpeedForward;
    bool inAir;
    bool hasStickyTires;
}

struct InteropVehDynamicState
{
    float[8] wheelRotationSpeeds;
    float[8] wheelRotationAngles;
    float engineRotationSpeed;
    int currentGear;
    int targetGear;
    float gearSwitchTime;
    float autoBoxSwitchTime;
}

struct InteropVehWheelStateInfo
{
    InteropVec3 localPos;
    InteropQuaternion localOri;
    InteropVec3 contactPoint;
    float rotationSpeed;
    float rotationAngle;
    float steeringAngle;
    bool inAir;
    float longitudinalSlip;
    float lateralSlip;
    float tireFriction;
    float suspensionJounce;
    float suspensionSpringForce;
    CppPtr surfaceMaterialCppPtr;
    bool stickyTire;
}

struct InteropCollisionPoint
{
    InteropVec3 position;
    InteropVec3 normal;
    InteropVec3 impulse;
    float force;
    float closingSpeed;
    CppPtr material0;
    CppPtr material1;
}

struct InteropCollisionData
{
    CppPtr shape0;
    CppPtr shape1;
    CppPtr actor0;
    CppPtr actor1;
    uint actor0Type;
    uint actor1Type;
    InteropCollisionPoint[MAX_COLLISION_POINT_COUNT] collisionPoints;
    uint collisionPointCount;
}
