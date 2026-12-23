// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis SDK, and is subject to the
// terms and conditions of the Basis SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module trampoline::byprod_utils;

import basis;
import basis::binary_stream;
import trampoline::bindings;

struct SoundBankData
{
	String soundBankName;
	String soundBankResourcePath;
}

fn void loadAdditiveProject(String projectResourcePath, SoundBankData[] soundBanks)
{
	char[2048] buffer;

	BinaryWriteStream stream = binary_stream::initWriteStream(buffer[..], true);

	stream.putString(projectResourcePath);
	stream.putInt(uint, (uint)soundBanks.len);

	foreach (soundBank : soundBanks)
	{
		stream.putString(soundBank.soundBankName);
		stream.putString(soundBank.soundBankResourcePath);
	}

	trampoline::bindings::api::byProdUtils_loadAdditiveProject(&buffer[0], (uint)stream.cursorPosition);
}

// How long a bulk audio clip is, by the hash of its runtime path. Negative
// when not found. Safe to call from both client and server threads, since
// the data is collected at startup and then never touched.
fn float getBulkAudioClipDuration(uint pathHash)
{
	return trampoline::bindings::api::byProdUtils_getBulkAudioClipDuration(pathHash);
}
