// ----------------------------------------------------
// Copyright (c) 2018-2026 Madrigal Ltd.
// This file is part of the Basis modding SDK, and is subject to the
// terms and conditions of the Basis modding SDK License Agreement.
// https://www.madrigalgames.com
// ----------------------------------------------------

module basis::utils::game_object_debug_popup;
import basis;
import basis::command_prompt;
import basis::debug_overlay;
import basis::imgui;
import basis::os_utility;

struct GlobalData
{
	// Null when no popup has been shown.
	GameObjectPtr debugTargetObject;
}

const String POPUP_ID @local = "debug_object_popup";

//----------------------------------------------------

fn void show(GameObjectPtr targetObject)
{
	basis::g.game_object_debug_popup.debugTargetObject = targetObject;
	imgui::openPopup(POPUP_ID, ImGuiPopupFlags.NONE);
}

// DebugComponentType is a component with drawActionSubmenu(&self, bool localServerRunning)
// and drawPopupContent(&self, bool localServerRunning) methods.
fn void update() <DebugComponentType>
{
	bool localServerRunning = app::isLocalServerRunning();

	if (imgui::beginPopup(POPUP_ID, ImGuiWindowFlags.NONE))
	{
		GameObjectPtr debugTarget = basis::g.game_object_debug_popup.debugTargetObject;
		basis::@assert(!debugTarget.isNull());

		DebugComponentType* debugComponent = debugTarget.getComponent(DebugComponentType);

		String targetName = debugTarget.getName();

		imgui::pushStyleColor(ImGuiCol.TEXT_DISABLED, color::YELLOW);
		imgui::menuItem(targetName, false, false);
		imgui::popStyleColor(1);
		imgui::separator();

		if (imgui::beginMenu("Copy to clipboard...", true))
		{
			if (imgui::menuItem("Name", false, true))
			{
				copyToClipboard(debugTarget.getName());
			}

			if (imgui::menuItem("Type", false, true))
			{
				copyToClipboard(debugTarget.getType());
			}

			if (imgui::menuItem("Position", false, true))
			{
				Vec3 position = debugTarget.getWorldPosition();
				@pool()
				{
					copyToClipboard(string::tformat("%.4f, %.4f, %.4f", position.x, position.y, position.z));
				};
			}

			imgui::endMenu();
		}

		if (imgui::beginMenu("Actions...", true))
		{
			imgui::pushStyleColor(ImGuiCol.TEXT, color::RED);
			imgui::pushStyleColor(ImGuiCol.TEXT_DISABLED, (Color){ 150, 0, 0, 255 });
			if (imgui::menuItem("Destroy GameObject", false, localServerRunning))
			{
				command_prompt::fmtAndParseCommand("gamestate.destroyobject(\"%s\")", targetName);
			}
			imgui::popStyleColor(2);

			if (debugComponent)
			{
				debugComponent.drawActionSubmenu(localServerRunning);
			}

			imgui::endMenu();
		}

		if (debugComponent)
		{
			debugComponent.drawPopupContent(localServerRunning);
		}

		imgui::endPopup();
	}
}

fn void copyToClipboard(String text) @local
{
	if (os_utility::writeStringToClipboard(text))
	{
		debug_overlay::debugTrace("Copied \"%s\" to the clipboard", text);
	}
	else
	{
		debug_overlay::debugWarning("Unable to open clipboard");
	}
}
