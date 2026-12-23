// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module nemo::dialogue_timing;

// Auto-delay inserted between consecutive dialogue lines. Used by both
// mission real-time dialogue (cpp side) and the conversation system.
//
// Keep these in sync with Nemo/include/nemo/NemoDialogueTiming.h.

const float AUTO_DELAY_SAME_SPEAKER = 0.3f;
const float AUTO_DELAY_SPEAKER_CHANGE = 0.6f;

// Auto-delay inserted between a player choice selection and the first
// dialogue line that follows. Conversation-only.
const float AUTO_DELAY_AFTER_CHOICE = 0.4f;
