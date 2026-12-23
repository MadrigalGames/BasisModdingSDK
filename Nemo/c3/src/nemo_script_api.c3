// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::nemo_script_api;
import basis;
import basis::angelscript;
import nemo;

// This type wraps the scripting API for Nemo global variables, missions, etc.
// Can be used as a field in a game object component to easily add the API
// to that component. The field is named nemoAPI, and the component's
// registerAngelScript calls nemo_script_api::registerAngelScript{ComponentType}(reg).
struct NemoScriptAPI
{
	DatabasePtr database;
}

fn GlobalVariableSetPtr NemoScriptAPI.getGlobalVariableSet(&self, String setPath)
{
	GlobalVariableSetPtr set = self.database.getGlobalVariableSetByPath(setPath);
	basis::@assertf(!set.isNull(), "Invalid GVS path: \"%s\".", setPath);
	return set;
}

fn MissionPtr NemoScriptAPI.getMission(&self, String missionPath)
{
	MissionPtr mission = self.database.getMissionByPath(missionPath);
	basis::@assertf(!mission.isNull(), "Invalid mission path: \"%s\".", missionPath);
	return mission;
}

//----------------------------------------------------

fn void registerAngelScript(ComponentRegistration reg) <Container>
{
	reg.registerComponentMethod(
		"float readFloat(const string &in setPath, const string &in variableName)",
		&readWrapper{Container, float});
	reg.registerComponentMethod(
		"void writeFloat(const string &in setPath, const string &in variableName, float value)",
		&writeWrapper{Container, float});
	reg.registerComponentMethod(
		"int readInt(const string &in setPath, const string &in variableName)",
		&readWrapper{Container, int});
	reg.registerComponentMethod(
		"void writeInt(const string &in setPath, const string &in variableName, int value)",
		&writeWrapper{Container, int});
	reg.registerComponentMethod(
		"bool readBool(const string &in setPath, const string &in variableName)",
		&readWrapper{Container, bool});
	reg.registerComponentMethod(
		"void writeBool(const string &in setPath, const string &in variableName, bool value)",
		&writeWrapper{Container, bool});
	reg.registerComponentMethod(
		"void readString(const string &in setPath, const string &in variableName, string &out value)",
		&readStringWrapper{Container});
	reg.registerComponentMethod(
		"void writeString(const string &in setPath, const string &in variableName, const string &in value)",
		&writeStringWrapper{Container});
	reg.registerComponentMethod("void startMission(const string &in missionPath)", &startMissionWrapper{Container});
	reg.registerComponentMethod("void abortMission(const string &in missionPath)", &abortMissionWrapper{Container});
	reg.registerComponentMethod("void sendMissionSignal(const string &in missionPath, const string &in signalName)",
		&sendMissionSignalWrapper{Container});
}

//----------------------------------------------------

fn Type readWrapper(IntPtr selfPtr, StringRefConstIn setPath, StringRefConstIn variableName) <Container, Type>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	GlobalVariableSetPtr set = self.nemoAPI.getGlobalVariableSet(angelscript::getStringRefConstIn(setPath));
	String name = angelscript::getStringRefConstIn(variableName);

	$switch:
		$case Type::typeid == float::typeid:
			return set.readFloat(name);
		$case Type::typeid == int::typeid:
			return set.readInt(name);
		$case Type::typeid == bool::typeid:
			return set.readBool(name);
		$default:
			$error "Unsupported global variable type.";
	$endswitch
}

fn void writeWrapper(IntPtr selfPtr, StringRefConstIn setPath, StringRefConstIn variableName, Type value) <Container, Type>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	GlobalVariableSetPtr set = self.nemoAPI.getGlobalVariableSet(angelscript::getStringRefConstIn(setPath));
	String name = angelscript::getStringRefConstIn(variableName);

	$switch:
		$case Type::typeid == float::typeid:
			set.writeFloat(name, value);
		$case Type::typeid == int::typeid:
			set.writeInt(name, value);
		$case Type::typeid == bool::typeid:
			set.writeBool(name, value);
		$default:
			$error "Unsupported global variable type.";
	$endswitch
}

fn void readStringWrapper(IntPtr selfPtr, StringRefConstIn setPath, StringRefConstIn variableName, StringRefOut value) <Container>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	GlobalVariableSetPtr set = self.nemoAPI.getGlobalVariableSet(angelscript::getStringRefConstIn(setPath));
	angelscript::setStringRefOut(value, set.readString(angelscript::getStringRefConstIn(variableName)));
}

fn void writeStringWrapper(IntPtr selfPtr, StringRefConstIn setPath, StringRefConstIn variableName, StringRefConstIn value) <Container>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	GlobalVariableSetPtr set = self.nemoAPI.getGlobalVariableSet(angelscript::getStringRefConstIn(setPath));
	set.writeString(angelscript::getStringRefConstIn(variableName), angelscript::getStringRefConstIn(value));
}

fn void startMissionWrapper(IntPtr selfPtr, StringRefConstIn missionPath) <Container>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	MissionPtr mission = self.nemoAPI.getMission(angelscript::getStringRefConstIn(missionPath));
	mission.start();
}

fn void abortMissionWrapper(IntPtr selfPtr, StringRefConstIn missionPath) <Container>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	MissionPtr mission = self.nemoAPI.getMission(angelscript::getStringRefConstIn(missionPath));
	mission.abort();
}

fn void sendMissionSignalWrapper(IntPtr selfPtr, StringRefConstIn missionPath, StringRefConstIn signalName) <Container>
{
	Container* self = angelscript::getComponentSelf{Container}(selfPtr);
	MissionPtr mission = self.nemoAPI.getMission(angelscript::getStringRefConstIn(missionPath));
	mission.sendSignal(angelscript::getStringRefConstIn(signalName));
}
