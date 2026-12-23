// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module goofy::bindings @feat(WASM) @private;
import basis;

// Host functions imported by wasm modules.

// ===============================

// class GoofyManager

extern fn void goofyManager_setAspectRatio_WASM(float aspectRatio) @wasm("env", "GoofyManager_setAspectRatio_WASM");
extern fn void goofyManager_setFitMode_WASM(uint fitMode) @wasm("env", "GoofyManager_setFitMode_WASM");
extern fn CppPtr goofyManager_createView_WASM(char* namePtr, uint nameLength) @wasm("env", "GoofyManager_createView_WASM");
extern fn CppPtr goofyManager_createViewWithScript_WASM(char* namePtr, uint nameLength, char* scriptPtr, uint scriptLength) @wasm("env", "GoofyManager_createViewWithScript_WASM");
extern fn void goofyManager_destroyView_WASM(CppPtr viewCppPtr) @wasm("env", "GoofyManager_destroyView_WASM");
extern fn void goofyManager_pushViewOntoStack_WASM(CppPtr viewCppPtr) @wasm("env", "GoofyManager_pushViewOntoStack_WASM");
extern fn void goofyManager_pushModalViewOntoStack_WASM(CppPtr viewCppPtr) @wasm("env", "GoofyManager_pushModalViewOntoStack_WASM");
extern fn void goofyManager_removeViewFromStack_WASM(CppPtr viewCppPtr) @wasm("env", "GoofyManager_removeViewFromStack_WASM");
extern fn void goofyManager_clearViewStack_WASM() @wasm("env", "GoofyManager_clearViewStack_WASM");
extern fn int goofyManager_createFont_WASM(char* namePtr, uint nameLength, char* ttfFilePtr, uint ttfFileLength) @wasm("env", "GoofyManager_createFont_WASM");
extern fn void goofyManager_registerAction_WASM(char* actionNamePtr, uint actionNameLength) @wasm("env", "GoofyManager_registerAction_WASM");
extern fn void goofyManager_fireAction_WASM(char* actionNamePtr, uint actionNameLength) @wasm("env", "GoofyManager_fireAction_WASM");
extern fn void goofyManager_setActionCallback_WASM(char* actionNamePtr, uint actionNameLength, WasmFuncPtr callback) @wasm("env", "GoofyManager_setActionCallback_WASM");
extern fn void goofyManager_clearActionCallback_WASM(char* actionNamePtr, uint actionNameLength) @wasm("env", "GoofyManager_clearActionCallback_WASM");
extern fn void goofyManager_registerProperty_WASM(char* propertyNamePtr, uint propertyNameLength, int valueType, char* initialValueBuffer, uint initialValueBufferLength) @wasm("env", "GoofyManager_registerProperty_WASM");
extern fn int goofyManager_getPropertyType_WASM(char* propertyNamePtr, uint propertyNameLength) @wasm("env", "GoofyManager_getPropertyType_WASM");
extern fn void goofyManager_getPropertyValue_WASM(char* propertyNamePtr, uint propertyNameLength, int valueType, char* valuePtr, uint valueLength) @wasm("env", "GoofyManager_getPropertyValue_WASM");
extern fn void goofyManager_setPropertyValue_WASM(char* propertyNamePtr, uint propertyNameLength, int valueType, char* valuePtr, uint valueLength) @wasm("env", "GoofyManager_setPropertyValue_WASM");
extern fn void goofyManager_registerStringProperty_WASM(char* propertyNamePtr, uint propertyNameLength, char* initialValuePtr, uint initialValueLength) @wasm("env", "GoofyManager_registerStringProperty_WASM");
extern fn void goofyManager_setZigEventHandlingEnabled_WASM(int enabled) @wasm("env", "GoofyManager_setZigEventHandlingEnabled_WASM");

// ===============================

// class GoofySkins

extern fn void goofySkins_registerSkin_WASM(char* skinNamePtr, uint skinNameLength) @wasm("env", "GoofySkins_registerSkin_WASM");

// ===============================

// class GoofyUIView

extern fn CppPtr goofyUIView_getWidget_WASM(CppPtr cppPtr, char* namePtr, uint nameLength) @wasm("env", "GoofyUIView_getWidget_WASM");
extern fn void goofyUIView_requestFocusChange_WASM(CppPtr cppPtr, CppPtr widgetcppPtr, uint widgetType) @wasm("env", "GoofyUIView_requestFocusChange_WASM");
extern fn void goofyUIView_setRecreationCallbackEnabled_WASM(CppPtr cppPtr, int enabled) @wasm("env", "GoofyUIView_setRecreationCallbackEnabled_WASM");
extern fn void goofyUIView_setRaiseNavDirEvents_WASM(CppPtr cppPtr, int raiseEvents) @wasm("env", "GoofyUIView_setRaiseNavDirEvents_WASM");
extern fn void goofyUIView_setRaiseMouseEvents_WASM(CppPtr cppPtr, int raiseEvents) @wasm("env", "GoofyUIView_setRaiseMouseEvents_WASM");

// ===============================

// class GoofyUIWidget

extern fn void goofyUIWidget_setPosition_WASM(CppPtr cppPtr, uint widgetType, float posX, float posY) @wasm("env", "GoofyUIWidget_setPosition_WASM");
extern fn float goofyUIWidget_getPosX_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_getPosX_WASM");
extern fn float goofyUIWidget_getPosY_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_getPosY_WASM");
extern fn void goofyUIWidget_setSize_WASM(CppPtr cppPtr, uint widgetType, float width, float height) @wasm("env", "GoofyUIWidget_setSize_WASM");
extern fn float goofyUIWidget_getWidth_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_getWidth_WASM");
extern fn float goofyUIWidget_getHeight_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_getHeight_WASM");
extern fn void goofyUIWidget_setVisible_WASM(CppPtr cppPtr, uint widgetType, bool visible) @wasm("env", "GoofyUIWidget_setVisible_WASM");
extern fn int goofyUIWidget_isVisible_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_isVisible_WASM");
extern fn void goofyUIWidget_setEnabled_WASM(CppPtr cppPtr, uint widgetType, bool enabled) @wasm("env", "GoofyUIWidget_setEnabled_WASM");
extern fn int goofyUIWidget_isEnabled_WASM(CppPtr cppPtr, uint widgetType) @wasm("env", "GoofyUIWidget_isEnabled_WASM");

// ===============================

// class GoofyUIImageBox

extern fn void goofyUIImageBox_play_WASM(CppPtr cppPtr) @wasm("env", "GoofyUIImageBox_play_WASM");
extern fn void goofyUIImageBox_pause_WASM(CppPtr cppPtr) @wasm("env", "GoofyUIImageBox_pause_WASM");
extern fn void goofyUIImageBox_stop_WASM(CppPtr cppPtr) @wasm("env", "GoofyUIImageBox_stop_WASM");
extern fn void goofyUIImageBox_jumpToEnd_WASM(CppPtr cppPtr) @wasm("env", "GoofyUIImageBox_jumpToEnd_WASM");

// ===============================

// class GoofySVGImage

extern fn CppPtr goofySVGImage_newImage_WASM() @wasm("env", "GoofySVGImage_newImage_WASM");
extern fn void goofySVGImage_deleteImage_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGImage_deleteImage_WASM");
extern fn float goofySVGImage_getWidth_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGImage_getWidth_WASM");
extern fn float goofySVGImage_getHeight_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGImage_getHeight_WASM");
extern fn void goofySVGImage_loadImage_WASM(CppPtr cppPtr, CppPtr rawDataFileCppPtr) @wasm("env", "GoofySVGImage_loadImage_WASM");
extern fn void goofySVGImage_render_WASM(CppPtr cppPtr, CppPtr nvgCppCtxt, float screenWidth, float screenHeight, float pixelRectMinX, float pixelRectMinY, float pixelRectMaxX, float pixelRectMaxY, float rectMinX, float rectMinY, float rectMaxX, float rectMaxY) @wasm("env", "GoofySVGImage_render_WASM");
extern fn void goofySVGImage_renderUnstretched_WASM(CppPtr cppPtr, CppPtr nvgCppCtxt, float screenWidth, float screenHeight, float pixelRectMinX, float pixelRectMinY, float pixelRectMaxX, float pixelRectMaxY, float positionX, float positionY, float width, uint pivot) @wasm("env", "GoofySVGImage_renderUnstretched_WASM");
extern fn void goofySVGImage_renderInPixelRect_WASM(CppPtr cppPtr, CppPtr nvgCppCtxt, float screenWidth, float screenHeight, float pixelRectMinX, float pixelRectMinY, float pixelRectMaxX, float pixelRectMaxY, float rectMinX, float rectMinY, float rectMaxX, float rectMaxY) @wasm("env", "GoofySVGImage_renderInPixelRect_WASM");

// ===============================

// class GoofySVGAnimationPlayer

extern fn CppPtr goofySVGAnimationPlayer_newPlayer_WASM() @wasm("env", "GoofySVGAnimationPlayer_newPlayer_WASM");
extern fn void goofySVGAnimationPlayer_deletePlayer_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_deletePlayer_WASM");
extern fn float goofySVGAnimationPlayer_getWidth_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_getWidth_WASM");
extern fn float goofySVGAnimationPlayer_getHeight_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_getHeight_WASM");
extern fn void goofySVGAnimationPlayer_setDeltaTimeLimitEnabled_WASM(CppPtr cppPtr, bool enabled) @wasm("env", "GoofySVGAnimationPlayer_setDeltaTimeLimitEnabled_WASM");
extern fn void goofySVGAnimationPlayer_loadAnimation_WASM(CppPtr cppPtr, CppPtr rawDataFilecppPtr) @wasm("env", "GoofySVGAnimationPlayer_loadAnimation_WASM");
extern fn void goofySVGAnimationPlayer_render_WASM(CppPtr cppPtr, CppPtr nvgCppCtxt, float screenWidth, float screenHeight, float pixelRectMinX, float pixelRectMinY, float pixelRectMaxX, float pixelRectMaxY, float rectMinX, float rectMinY, float rectMaxX, float rectMaxY) @wasm("env", "GoofySVGAnimationPlayer_render_WASM");
extern fn void goofySVGAnimationPlayer_renderUnstretched_WASM(CppPtr cppPtr, CppPtr nvgCppCtxt, float screenWidth, float screenHeight, float pixelRectMinX, float pixelRectMinY, float pixelRectMaxX, float pixelRectMaxY, float positionX, float positionY, float width, uint pivot) @wasm("env", "GoofySVGAnimationPlayer_renderUnstretched_WASM");
extern fn void goofySVGAnimationPlayer_play_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_play_WASM");
extern fn void goofySVGAnimationPlayer_pause_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_pause_WASM");
extern fn void goofySVGAnimationPlayer_stop_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_stop_WASM");
extern fn void goofySVGAnimationPlayer_jumpToEnd_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_jumpToEnd_WASM");
extern fn void goofySVGAnimationPlayer_setLooping_WASM(CppPtr cppPtr, bool looping) @wasm("env", "GoofySVGAnimationPlayer_setLooping_WASM");
extern fn void goofySVGAnimationPlayer_update_WASM(CppPtr cppPtr, float deltaTime) @wasm("env", "GoofySVGAnimationPlayer_update_WASM");
extern fn uint goofySVGAnimationPlayer_getState_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_getState_WASM");
extern fn float goofySVGAnimationPlayer_getCurrentTime_WASM(CppPtr cppPtr) @wasm("env", "GoofySVGAnimationPlayer_getCurrentTime_WASM");
extern fn void goofySVGAnimationPlayer_setCurrentTime_WASM(CppPtr cppPtr, float time) @wasm("env", "GoofySVGAnimationPlayer_setCurrentTime_WASM");
