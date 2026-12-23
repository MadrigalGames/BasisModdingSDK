// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::physics::physics_joint;
import basis;
import basis::bindings;

// Note! Keep in sync with the C++ side.
constset PhysicsJointType : uint
{
	FIXED = 0,
	PRISMATIC = 1, // aka slider
	REVOLUTE = 2, // aka hinge
	SPHERICAL = 3, // aka point-to-point
	DISTANCE = 4,
	DOF6 = 5,
	SPHERICAL_SPRING = 6,
}

// Note! Keep in sync with the C++ side.
constset Dof6JointAxis : uint
{
	ALONG_X = 0,
	ALONG_Y = 1,
	ALONG_Z = 2,
	AROUND_X = 3,
	AROUND_Y = 4,
	AROUND_Z = 5,
}

// Note! Keep in sync with the C++ side.
constset Dof6JointMotion : uint
{
	LOCKED = 0,
	LIMITED = 1,
	FREE = 2,
}

// Note! Keep in sync with the C++ side.
constset Dof6JointDrive : uint
{
	X = 0, // Drive along the X-axis
	Y = 1, // Drive along the Y-axis
	Z = 2, // Drive along the Z-axis
	SWING = 3, // Rotational drive around the Y- and Z-axis
	TWIST = 4, // Rotational drive around the X-axis
	SLERP = 5, // Drive of all three angular degrees along a SLERP-path (note: takes precedence over Swing/Twist)
}

constset JointActorIndex : uint
{
	ACTOR_0 = 0,
	ACTOR_1 = 1,
}

struct PhysicsJointPtr
{
	CppPtr cppPtr;
	PhysicsJointType jointType;
}

fn bool PhysicsJointPtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn void PhysicsJointPtr.enableProjection(&self, bool projectToActor0, float linearTolerance, float angularTolerance)
{
	api::physicsJoint_enableProjection(self.cppPtr, (uint)self.jointType, projectToActor0, linearTolerance, angularTolerance);
}

fn void PhysicsJointPtr.setBreakForce(&self, float force, float torque)
{
	api::physicsJoint_setBreakForce(self.cppPtr, (uint)self.jointType, force, torque);
}

fn void PhysicsJointPtr.setDof6Motion(&self, Dof6JointAxis axis, Dof6JointMotion motion)
{
	basis::@assertd(self.jointType == PhysicsJointType.DOF6, "Calling setDof6Motion() on a non-Dof6 joint.");
	api::physicsJoint_setDof6Motion(self.cppPtr, (uint)axis, (uint)motion);
}

fn void PhysicsJointPtr.setDof6Drive(&self, Dof6JointDrive drive, float driveStiffness, float driveDamping, float driveForceLimit, bool isAcceleration)
{
	basis::@assertd(self.jointType == PhysicsJointType.DOF6, "Calling setDof6Drive() on a non-Dof6 joint.");
	api::physicsJoint_setDof6Drive(self.cppPtr, (uint)drive, driveStiffness, driveDamping, driveForceLimit, isAcceleration);
}

fn void PhysicsJointPtr.setDof6TwistLimit(&self, float lower, float upper)
{
	basis::@assertd(self.jointType == PhysicsJointType.DOF6, "Calling setDof6TwistLimit() on a non-Dof6 joint.");
	api::physicsJoint_setDof6TwistLimit(self.cppPtr, lower, upper);
}

// The cone the joint frame's X axis may swing inside, as the limit angles from the frame's Y and
// Z axes, in radians. Only has an effect on axes set to Limited.
fn void PhysicsJointPtr.setDof6SwingLimit(&self, float yLimitAngle, float zLimitAngle)
{
	basis::@assertd(self.jointType == PhysicsJointType.DOF6, "Calling setDof6SwingLimit() on a non-Dof6 joint.");
	api::physicsJoint_setDof6SwingLimit(self.cppPtr, yLimitAngle, zLimitAngle);
}

fn void PhysicsJointPtr.setDriveGoalPose(&self, PhysicsTransform pose)
{
	if (self.jointType != PhysicsJointType.DOF6)
	{
		return; // Only the Dof6 joint supports drives at the moment...
	}

	api::physicsJoint_setDriveGoalPose(self.cppPtr, (uint)self.jointType, &pose.position, &pose.orientation);
}

fn void PhysicsJointPtr.setLocalPose(&self, JointActorIndex actorIndex, PhysicsTransform pose)
{
	api::physicsJoint_setLocalPose(self.cppPtr, (uint)self.jointType, (uint)actorIndex, &pose.position, &pose.orientation);
}

// linear and angular may be null.
fn void PhysicsJointPtr.getConstraintForce(&self, Vec3* linear, Vec3* angular)
{
	Vec3 interopLin = vec3::ZERO;
	Vec3 interopAng = vec3::ZERO;

	api::physicsJoint_getConstraintForce(self.cppPtr, (uint)self.jointType, &interopLin, &interopAng);

	if (linear) *linear = interopLin;
	if (angular) *angular = interopAng;
}

fn void PhysicsJointPtr.setInvMassScale0(&self, float invMassScale)
{
	api::physicsJoint_setInvMassScale0(self.cppPtr, (uint)self.jointType, invMassScale);
}

fn void PhysicsJointPtr.setInvInertiaScale0(&self, float invInertiaScale)
{
	api::physicsJoint_setInvInertiaScale0(self.cppPtr, (uint)self.jointType, invInertiaScale);
}

fn void PhysicsJointPtr.setInvMassScale1(&self, float invMassScale)
{
	api::physicsJoint_setInvMassScale1(self.cppPtr, (uint)self.jointType, invMassScale);
}

fn void PhysicsJointPtr.setInvInertiaScale1(&self, float invInertiaScale)
{
	api::physicsJoint_setInvInertiaScale1(self.cppPtr, (uint)self.jointType, invInertiaScale);
}

fn float PhysicsJointPtr.getInvMassScale0(&self)
{
	return api::physicsJoint_getInvMassScale0(self.cppPtr, (uint)self.jointType);
}

fn float PhysicsJointPtr.getInvInertiaScale0(&self)
{
	return api::physicsJoint_getInvInertiaScale0(self.cppPtr, (uint)self.jointType);
}

fn float PhysicsJointPtr.getInvMassScale1(&self)
{
	return api::physicsJoint_getInvMassScale1(self.cppPtr, (uint)self.jointType);
}

fn float PhysicsJointPtr.getInvInertiaScale1(&self)
{
	return api::physicsJoint_getInvInertiaScale1(self.cppPtr, (uint)self.jointType);
}

fn void PhysicsJointPtr.addRef(&self)
{
	api::physicsJoint_addRef(self.cppPtr, (uint)self.jointType);
}

fn void PhysicsJointPtr.release(&self)
{
	if (self.cppPtr != 0)
	{
		api::physicsJoint_release(self.cppPtr, (uint)self.jointType);
	}
}

fn void PhysicsJointPtr.releaseAndZero(&self)
{
	self.release();
	self.cppPtr = 0;
}
