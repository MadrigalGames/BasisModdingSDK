// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::math::scene_node;
import basis;
import basis::bindings;

// `ownsMemory` is set for nodes created with newNode(), which deinit() deletes.
// Nodes from the engine or created as children are owned by their parent.
struct SceneNodePtr
{
	CppPtr cppPtr;
	bool ownsMemory;
}

fn SceneNodePtr newNode()
{
	return { .cppPtr = api::sceneNode_newNode(), .ownsMemory = true };
}

fn void SceneNodePtr.deinit(&self)
{
	if (self.ownsMemory) api::sceneNode_deleteNode(self.cppPtr);

	self.cppPtr = 0;
	self.ownsMemory = false;
}

fn bool SceneNodePtr.isNull(&self)
{
	return self.cppPtr == 0;
}

fn SceneNodePtr SceneNodePtr.createChildNode(&self)
{
	SceneNodePtr child = { .cppPtr = api::sceneNode_createChildNode(self.cppPtr) };
	return child;
}

fn void SceneNodePtr.destroyChildNode(&self, SceneNodePtr child)
{
	api::sceneNode_destroyChildNode(self.cppPtr, child.cppPtr);
}

fn void SceneNodePtr.detachAll(&self)
{
	api::sceneNode_detachAll(self.cppPtr);
}

fn void SceneNodePtr.destroyAllChildNodes(&self)
{
	api::sceneNode_destroyAllChildNodes(self.cppPtr);
}

fn void SceneNodePtr.setPosition(&self, Vec3 position)
{
	self.setPositionInSpace(position, CoordinateSpace.PARENT, false);
}

fn void SceneNodePtr.setPositionInSpace(&self, Vec3 position, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_setPosition(self.cppPtr, &position, (int)space, immediateUpdate);
}

fn Vec3 SceneNodePtr.getPosition(&self)
{
	return self.getPositionInSpace(CoordinateSpace.PARENT);
}

fn Vec3 SceneNodePtr.getPositionInSpace(&self, CoordinateSpace space)
{
	Vec3 position;
	api::sceneNode_getPosition(self.cppPtr, (int)space, &position);
	return position;
}

fn void SceneNodePtr.setOrientation(&self, Quaternion orientation)
{
	self.setOrientationInSpace(orientation, CoordinateSpace.PARENT, false);
}

fn void SceneNodePtr.setOrientationInSpace(&self, Quaternion orientation, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_setOrientation(self.cppPtr, &orientation, (int)space, immediateUpdate);
}

fn Quaternion SceneNodePtr.getOrientation(&self)
{
	return self.getOrientationInSpace(CoordinateSpace.PARENT);
}

fn Quaternion SceneNodePtr.getOrientationInSpace(&self, CoordinateSpace space)
{
	Quaternion orientation;
	api::sceneNode_getOrientation(self.cppPtr, (int)space, &orientation);
	return orientation;
}

fn void SceneNodePtr.setScale(&self, Vec3 scale, bool immediateUpdate)
{
	api::sceneNode_setScale(self.cppPtr, &scale, immediateUpdate);
}

fn Vec3 SceneNodePtr.getScale(&self)
{
	Vec3 scale;
	api::sceneNode_getScale(self.cppPtr, &scale);
	return scale;
}

fn void SceneNodePtr.translate(&self, Vec3 translation)
{
	self.translateInSpace(translation, CoordinateSpace.LOCAL, false);
}

fn void SceneNodePtr.translateInSpace(&self, Vec3 translation, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_translate(self.cppPtr, &translation, (int)space, immediateUpdate);
}

fn void SceneNodePtr.yaw(&self, float angle)
{
	self.yawInSpace(angle, CoordinateSpace.LOCAL, false);
}

fn void SceneNodePtr.yawInSpace(&self, float angle, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_yaw(self.cppPtr, angle, (int)space, immediateUpdate);
}

fn void SceneNodePtr.pitch(&self, float angle)
{
	self.pitchInSpace(angle, CoordinateSpace.LOCAL, false);
}

fn void SceneNodePtr.pitchInSpace(&self, float angle, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_pitch(self.cppPtr, angle, (int)space, immediateUpdate);
}

fn void SceneNodePtr.roll(&self, float angle)
{
	self.rollInSpace(angle, CoordinateSpace.LOCAL, false);
}

fn void SceneNodePtr.rollInSpace(&self, float angle, CoordinateSpace space, bool immediateUpdate)
{
	api::sceneNode_roll(self.cppPtr, angle, (int)space, immediateUpdate);
}

fn void SceneNodePtr.lookAtSceneNode(&self, SceneNodePtr sceneNode, bool immediateUpdate)
{
	api::sceneNode_lookAtSceneNode(self.cppPtr, sceneNode.cppPtr, immediateUpdate);
}

fn void SceneNodePtr.attachMeshInstance(&self, MeshInstancePtr meshInstance)
{
	api::sceneNode_attachMeshInstance(self.cppPtr, meshInstance.cppPtr);
}

fn void SceneNodePtr.detachMeshInstance(&self, MeshInstancePtr meshInstance)
{
	api::sceneNode_detachMeshInstance(self.cppPtr, meshInstance.cppPtr);
}

fn bool SceneNodePtr.isMeshInstanceAttached(&self, MeshInstancePtr meshInstance)
{
	return api::sceneNode_isMeshInstanceAttached(self.cppPtr, meshInstance.cppPtr) == 1;
}

fn void SceneNodePtr.attachCamera(&self, CameraPtr camera)
{
	api::sceneNode_attachCamera(self.cppPtr, camera.cppPtr);
}

fn void SceneNodePtr.detachCamera(&self, CameraPtr camera)
{
	api::sceneNode_detachCamera(self.cppPtr, camera.cppPtr);
}

fn bool SceneNodePtr.isCameraAttached(&self, CameraPtr camera)
{
	return api::sceneNode_isCameraAttached(self.cppPtr, camera.cppPtr) == 1;
}

fn Mat43 SceneNodePtr.getLocalToParentTransform(&self)
{
	Mat43 transform;
	api::sceneNode_getLocalToParentTransform(self.cppPtr, &transform);
	return transform;
}

fn Mat43 SceneNodePtr.getLocalToWorldTransform(&self)
{
	Mat43 transform;
	api::sceneNode_getLocalToWorldTransform(self.cppPtr, &transform);
	return transform;
}

fn Mat43 SceneNodePtr.getLocalToAncestorTransform(&self, SceneNodePtr ancestor)
{
	Mat43 transform;
	api::sceneNode_getLocalToAncestorTransform(self.cppPtr, ancestor.cppPtr, &transform);
	return transform;
}
