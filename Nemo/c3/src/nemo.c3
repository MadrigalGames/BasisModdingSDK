// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo;
import basis;
import basis::messaging;

// Enums:

/////////////////////////////////////////////////
// Note! Keep the enums in sync with the C++ versions!
/////////////////////////////////////////////////

constset MissionState : uint
{
	LOCKED = 0,
	UNLOCKED = 1,
	STARTED = 2,
	COMPLETED = 3,
	FAILED = 4,
	ABORTED = 5,
	UNKNOWN_ON_CLIENT = 6, // Pseudo-state: Missions are only executed on the server. On the client their state is unknown.
}

constset ConversationState : uint
{
	IDLE = 0,
	ACTIVE = 1,
}

// The meaning of each status is up to the game.
constset ItemStatus : uint
{
	DEFAULT = 0,
	LOCKED = 1,
	UNLOCKED = 2,
	SEEN = 3,
	OWNED = 4,
	DESTROYED = 5,
}

constset DialogueMood : uint
{
	NEUTRAL = 0,
	CALM = 1,
	HAPPY = 2,
	ANGRY = 3,
	SURPRISED = 4,
}

// Flags:

constset DialogueLineFlags : uint
{
	NONE = 0,
	INTRO = 1 << 0,
	CUTOFF = 1 << 1,
}

constset DatabaseTickFlags : uint
{
	NONE = 0,
	MISSIONS = 1 << 0,
}

constset NemoMessageCategory : inline int
{
	MISSIONS = messaging::FIRST_GAME_MESSAGE_CATEGORY + 60,
	ITEMS = messaging::FIRST_GAME_MESSAGE_CATEGORY + 61,
}

constset NemoMessage : inline int
{
	// Mission messages (category: Missions)
	MISSION_UNLOCKED = messaging::FIRST_GAME_MESSAGE + 600,
	MISSION_STARTED = messaging::FIRST_GAME_MESSAGE + 601,
	MISSION_COMPLETED = messaging::FIRST_GAME_MESSAGE + 602,
	MISSION_ABORTED = messaging::FIRST_GAME_MESSAGE + 603,
	MISSION_FAILED = messaging::FIRST_GAME_MESSAGE + 604,
	MISSION_GUIDANCE_UPDATED = messaging::FIRST_GAME_MESSAGE + 605,
	MISSION_DIALOGUE = messaging::FIRST_GAME_MESSAGE + 606,
	MISSION_MARKER_UPDATED = messaging::FIRST_GAME_MESSAGE + 607,
	MISSION_REQUESTED_TRACKED_STATUS = messaging::FIRST_GAME_MESSAGE + 608,
	MISSION_DINK_REAL_TIME_TG_DIALOGUE_LINE = messaging::FIRST_GAME_MESSAGE + 609,
	MISSION_DINK_REAL_TIME_TG_DIALOGUE_CANCELLED = messaging::FIRST_GAME_MESSAGE + 610,
	MISSION_DINK_REAL_TIME_TG_DIALOGUE_ACQUIRE_LOCK = messaging::FIRST_GAME_MESSAGE + 611,
	MISSION_DINK_REAL_TIME_TG_DIALOGUE_RELEASE_LOCK = messaging::FIRST_GAME_MESSAGE + 612,
	MISSION_DINK_REAL_TIME_VOICE_DIALOGUE_LINE = messaging::FIRST_GAME_MESSAGE + 613,
	MISSION_DINK_REAL_TIME_VOICE_DIALOGUE_CANCELLED = messaging::FIRST_GAME_MESSAGE + 614,
	MISSION_DINK_REAL_TIME_VOICE_DIALOGUE_ACQUIRE_LOCK = messaging::FIRST_GAME_MESSAGE + 615,
	MISSION_DINK_REAL_TIME_VOICE_DIALOGUE_RELEASE_LOCK = messaging::FIRST_GAME_MESSAGE + 616,
	MISSION_AUTO_SAVE_REQUESTED = messaging::FIRST_GAME_MESSAGE + 617,
	MISSION_TUTORIAL_REQUESTED = messaging::FIRST_GAME_MESSAGE + 618,

	// Item messages (category: Items)
	ITEM_UPDATED = messaging::FIRST_GAME_MESSAGE + 620,
}

// Misc:

const String NEMO_DB_SCRIPT_HANDLE_NAME = "nemoDB";
