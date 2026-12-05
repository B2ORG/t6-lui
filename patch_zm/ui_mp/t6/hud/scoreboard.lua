local f0_local0 = 0
local f0_local1 = 0
local f0_local2 = 0
local f0_local3 = 0.7
local f0_local4
local f0_local5 = 0.2
local f0_local6 = 337
local f0_local7 = 66
local f0_local8
local f0_local9 = 0.3
local f0_local10 = 32
local f0_local11 = "Condensed"
local f0_local12 = 5
local f0_local13 = 2
local f0_local14 = 0
local f0_local15 = {}
local f0_local16 = 232
local f0_local17 = 82
local f0_local18 = 0.5
local f0_local19 = 0.5
local f0_local20 = 0.5
local f0_local21 = 0.1
local f0_local22 = {
	name = "row_selected"
}
local f0_local23
local f0_local24 = 27
local f0_local25 = 18
local f0_local26 = f0_local24
local f0_local27 = -35
local f0_local28 = "ExtraSmall"
local f0_local29 = f0_local24
local f0_local30 = 190 - f0_local24
local f0_local31 = 2
local f0_local32 = 4
local f0_local33 = 100
local f0_local34
local f0_local35
local f0_local36 = 460
local f0_local37
local f0_local38
local f0_local39
local f0_local40 = CoD.MPZM(0, 4 * f0_local29)
local f0_local41 = f0_local40
local f0_local42 = CoD.MPZM(23, 8)
local f0_local43 = CoD.MPZM(15, 4)
local f0_local44
local f0_local45
local f0_local46
CoD.ScoreboardRow = InheritFrom(LUI.UIElement)
local function f0_local47__y_d_u_g_g_w_d(f1_arg0, f1_arg1)
	f1_arg0.m_ownerController = f1_arg1
end
local function f0_local48__J_s_f_a_c_Z_n(f2_arg0)
	return f2_arg0.m_ownerController
end
local function f0_local49__N_h_c_a_y_k_l(f3_arg0)
	if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED and f3_arg0 == "MPUI_DOWNS" then
		return "MPUI_RETURNS"
	end
	return f3_arg0
end
local function f0_local50__K_a_I_q_n_Z(f4_arg0)
	local f4_local0 = f4_arg0.m_ownerController
	local f4_local1
	if f4_arg0.mode == "theater" then
		f4_local1 = Engine.Localize("MENU_THEATER_PARTY")
	else
		local f4_local2
		local f4_local3
		if f4_arg0.frontEndOnly then
			local f4_local4 = Engine.GetAARScoreboard(f4_local0)
			f4_local3 = f4_local4.gametype
			f4_local2 = f4_local4.mapName
		else
			f4_local3 = Dvar.ui_gametype:get()
			f4_local2 = Dvar.ui_mapname:get()
		end
		local f4_local4 = ""
		if Engine.PartyConnectingToDedicated() then
			f4_local4 = " : "
		else
			f4_local4 = " - "
		end
		local f4_local5 = {
			Engine.Localize(UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f4_local3, 7)),
			f4_local4,
			Engine.Localize(UIExpression.TableLookup(nil, CoD.mapsTable, 0, f4_local2, 3))
		}
		if CoD.isZombie then
			f4_local5[1] = CoD.GetZombieGameTypeName(f4_local3, f4_local2)
		end
		if not f4_arg0.frontEndOnly and CoD.isZombie == false and Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
			local f4_local6 = Engine.GetGametypeSetting("roundLimit")
			local f4_local7 = Engine.GetRoundsPlayed(f4_local0)
			if f4_local7 ~= nil and f4_local6 ~= 1 then
				table.insert(f4_local5, " - ")
				if CoD.IsInOvertime(f4_local0) then
					table.insert(f4_local5, Engine.Localize("MP_OVERTIME"))
				elseif f4_local6 == 0 then
					table.insert(f4_local5, Engine.Localize("MPUI_ROUND_X", f4_local7 + 1))
				else
					table.insert(f4_local5, Engine.Localize("MPUI_ROUND_X_OF_Y", f4_local7 + 1, f4_local6))
				end
			end
		end
		f4_local1 = table.concat(f4_local5)
	end
	return f4_local1
end
function CreateScoreBoardBody(f5_arg0, f5_arg1, f5_arg2)
	f5_arg0.m_ownerController = f5_arg1
	f5_arg0.setOwner = f0_local47__y_d_u_g_g_w_d
	f5_arg0.getOwner = f0_local48__J_s_f_a_c_Z_n
	f5_arg0:setOwner(f5_arg1)
	f5_arg0.frontEndOnly = f5_arg2
	f5_arg0.mode = "game"
	f0_local15[1] = RegisterMaterial("ping_bar_01")
	f0_local15[2] = RegisterMaterial("ping_bar_02")
	f0_local15[3] = RegisterMaterial("ping_bar_03")
	f0_local15[4] = RegisterMaterial("ping_bar_04")
	local f5_local0 = {
		rightAnchor = true,
		leftAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = 0
	}
	f5_arg0.scoreboardContainer = CoD.SplitscreenScaler.new(f5_local0, 1.35)
	f5_arg0:addElement(f5_arg0.scoreboardContainer)
	if not f5_arg2 then
		f5_arg0.leftButtonPromptBar:close()
		f5_arg0.rightButtonPromptBar:close()
		f5_arg0.scoreboardContainer:addElement(f5_arg0.leftButtonPromptBar)
		f5_arg0.scoreboardContainer:addElement(f5_arg0.rightButtonPromptBar)
	end
	local f5_local1 = LUI.UIElement.new()
	f5_local1:setLeftRight(true, true, 0, 0)
	f5_local1:setTopBottom(true, false, 0, f0_local10)
	f5_arg0.scoreboardContainer:addElement(f5_local1)
	local f5_local2 = LUI.UIImage.new()
	f5_local2:setLeftRight(true, true, 0, 0)
	f5_local2:setTopBottom(true, true, 0, 0)
	f5_local2:setRGB(0, 0, 0)
	f5_local2:setAlpha(f0_local3)
	f5_local1:addElement(f5_local2)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		local f5_local3 = LUI.UIImage.new()
		f5_local3:setLeftRight(true, true, 2, -2)
		f5_local3:setTopBottom(true, false, 2, 7)
		f5_local3:setImage(RegisterMaterial("white"))
		f5_local3:setAlpha(0.06)
		f5_local1:addElement(f5_local3)
	end
	if not f5_arg2 then
		local f5_local3 = CoD.GameTimer.new()
		f5_local3:setLeftRight(true, false, 10, 10)
		f5_local3:setTopBottom(false, false, -CoD.textSize[f0_local11] / 2, CoD.textSize[f0_local11] / 2)
		f5_local3:setFont(CoD.fonts[f0_local11])
		f5_local1:addElement(f5_local3)
		f5_arg0.gameTimer = f5_local3
	end
	local f5_local3 = f0_local50__K_a_I_q_n_Z(f5_arg0)
	local f5_local4 = LUI.UIText.new()
	f5_local4:setLeftRight(true, false, 80, 80)
	f5_local4:setTopBottom(false, false, -CoD.textSize.Default / 2, CoD.textSize.Default / 2)
	f5_local4:setFont(CoD.fonts.Default)
	f5_local4:setText(f5_local3)
	f5_local4:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f5_local1:addElement(f5_local4)
	f5_arg0.headerTitle = f5_local4
	local f5_local5 = LUI.UIContainer.new()
	f5_local1:addElement(f5_local5)
	f5_arg0.columnHeaderContainer = f5_local5
	local f5_local6 = f0_local30 + f0_local6
	local f5_local7 = f0_local12
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f5_local7 = f5_local7 - f0_local13
		f5_local6 = f5_local6 - f0_local25 - f0_local24 * 2 - f0_local17
	end
	for f5_local11 = 0, f5_local7 - 1 do
		local f5_local12 = LUI.UIText.new()
		f5_local12:setLeftRight(true, false, f5_local6, f5_local6 + f0_local7)
		f5_local12:setTopBottom(false, false, -CoD.textSize[f0_local28] / 2, CoD.textSize[f0_local28] / 2)
		f5_local12:setFont(CoD.fonts[f0_local28])
		f5_local12:setAlignment(LUI.Alignment.Center)
		f5_local12:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f5_local12:setAlpha(0.5)
		if CoD.isZombie then
			f5_local12:setText(Engine.Localize(f0_local49__N_h_c_a_y_k_l(Engine.GetScoreBoardColumnName(f5_arg1, f5_local11))))
		else
			f5_local12:setText(Engine.Localize(Engine.GetScoreBoardColumnName(f5_arg1, f5_local11)))
		end
		f5_local5:addElement(f5_local12)
		f5_local6 = f5_local6 + f0_local7
	end
	if CoD.isPC and not f5_arg2 and Dvar.tu7_scoreboardPingAsNumbers:get() == true then
		local f5_local8 = 5
		local f5_local9 = LUI.UIText.new()
		f5_local9:setLeftRight(true, false, f5_local6, f5_local6 + f0_local24 + f5_local8)
		f5_local9:setTopBottom(false, false, -CoD.textSize[f0_local28] / 2, CoD.textSize[f0_local28] / 2)
		f5_local9:setFont(CoD.fonts[f0_local28])
		f5_local9:setAlignment(LUI.Alignment.Right)
		f5_local9:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f5_local9:setAlpha(0.5)
		f5_local9:setText(Engine.Localize("CGAME_SB_PING"))
		f5_local5:addElement(f5_local9)
		f5_local6 = f5_local6 + f0_local24 + f5_local8
	end
	f5_arg0.teamElements = {}
	local f5_local8 = Engine.GetGametypeSetting("teamCount")
	if CoD.isZombie and Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED then
		f5_local8 = 2
	end
	if f5_arg2 then
		f5_local8 = Engine.GetAARScoreboard(f5_arg1).teamCount
	end
	for f5_local12 = 1, f5_local8 do
		local f5_local13 = f0_local8()
		table.insert(f5_arg0.teamElements, f5_local13)
		f5_arg0.scoreboardContainer:addElement(f5_local13)
	end
	local f5_local9 = f0_local42
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f5_local9 = f0_local43
		local f5_local10 = Dvar.ui_gametype:get()
		if CoD.isZombie and (f5_local10 == CoD.Zombie.GAMETYPE_ZGRIEF or f5_local10 == CoD.Zombie.GAMETYPE_ZCLEANSED) then
			f5_local9 = 8
		end
	end
	f5_arg0.rows = {}
	for f5_local13 = 1, f5_local9 do
		local f5_local14 = CoD.ScoreboardRow.new(f5_arg1, f5_local13)
		f5_arg0.scoreboardContainer:addElement(f5_local14)
		table.insert(f5_arg0.rows, f5_local14)
	end
	if not f5_arg0.frontEndOnly then
		if UIExpression.IsDemoPlaying(f5_arg1) == 1 then
			f5_arg0.spectatePlayerButtonPrompt = CoD.ButtonPrompt.new("primary", "", f5_arg0, "button_prompt_spectate_demo_player")
		else
			f5_arg0.muteButtonPrompt = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_MUTE"), f5_arg0, "button_prompt_toggle_mute")
		end
		if UIExpression.IsDemoPlaying(f5_arg1) == 1 then
			f5_arg0.switchScoreboardMode = CoD.ButtonPrompt.new("alt1", "", f5_arg0, "button_prompt_switch_scoreboard_mode", false, nil, false, nil, "S")
		end
		f5_arg0.showGamerCardButtonPrompt = CoD.ButtonPrompt.new("alt2", Engine.Localize("MENU_LB_VIEW_PLAYER_CARD"), f5_arg0, "button_prompt_show_gamercard", false, nil, false, nil, "P")
	end
	f0_local39(f5_arg0)
end
local function f0_local51__8_h_o_y_Z_c(f6_arg0, f6_arg1)
	if f6_arg0.spectatePlayerButtonPrompt then
		f6_arg0.spectatePlayerButtonPrompt:processEvent(f6_arg1)
	end
	if f6_arg0.muteButtonPrompt then
		f6_arg0.muteButtonPrompt:processEvent(f6_arg1)
	end
	f6_arg0:dispatchEventToChildren(f6_arg1)
end
LUI.createMenu.Scoreboard = function (f7_arg0)
	if CoD.isZombie == true then
		f0_local44 = CoD.Zombie.IsDLCMap(CoD.Zombie.DLC2Maps)
		f0_local45 = CoD.Zombie.IsDLCMap(CoD.Zombie.DLC4Maps)
		f0_local46 = Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLASSIC
		if f0_local44 == true then
			require("T6.Zombie.ScoreboardCraftablesZombie")
		end
		if f0_local45 == true then
			require("T6.Zombie.ScoreboardCraftablesTombZombie")
		end
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f0_local14 = f0_local13 * f0_local7 + f0_local17 + f0_local25 + f0_local24 * 3
	end
	f0_local41 = f0_local40
	if (f0_local44 == true or f0_local45 == true) and f0_local46 == true then
		f0_local41 = f0_local41 + 75
	end
	if Engine.IsSplitscreen() == true then
		f0_local41 = f0_local41 + f0_local29
	end
	local f7_local0 = CoD.Menu.NewFromState("Scoreboard")
	f7_local0:setLeftRight(false, false, -CoD.SDSafeWidth / 2 + f0_local14 / 2, CoD.SDSafeWidth / 2 - f0_local14 / 2)
	f7_local0:setTopBottom(false, false, -CoD.SDSafeHeight / 2 + f0_local41, CoD.SDSafeHeight / 2)
	f7_local0:setOwner(f7_arg0)
	if (f0_local44 == true or f0_local45 == true) and f0_local46 == true then
		local f7_local1 = f0_local30 + f0_local6
		local f7_local2 = f0_local12
		if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
			f7_local2 = f7_local2 - f0_local13
			f7_local1 = f7_local1 - f0_local25 - f0_local24 * 2 - f0_local17
		end
		if f0_local44 == true then
			CoD.ScoreboardCraftablesZombie.new(f7_local0, f7_local1)
		elseif f0_local45 == true then
			CoD.ScoreboardCraftablesTombZombie.new(f7_local0, f7_local1)
		end
	end
	CreateScoreBoardBody(f7_local0, f7_arg0)
	f7_local0.close = f0_local4
	f7_local0:registerEventHandler("close_all_ingame_menus", f7_local0.close)
	f7_local0:registerEventHandler("close_scoreboard_menu", f7_local0.close)
	f7_local0:registerEventHandler("row_selected", f0_local23)
	f7_local0:registerEventHandler("update_scoreboard", f0_local39)
	f7_local0:registerEventHandler("button_prompt_show_gamercard", f0_local35)
	f7_local0:registerEventHandler("button_prompt_toggle_mute", f0_local37)
	f7_local0:registerEventHandler("button_prompt_spectate_demo_player", SwitchPlayer)
	f7_local0:registerEventHandler("button_prompt_switch_scoreboard_mode", SwitchScoreboardMode)
	f7_local0:registerEventHandler("fullscreen_viewport_start", FullscreenStart)
	f7_local0:registerEventHandler("fullscreen_viewport_stop", FullscreenStop)
	if CoD.isPC then
		f7_local0:registerEventHandler("input_source_changed", f0_local51__8_h_o_y_Z_c)
	end
	return f7_local0
end
f0_local4 = function (f8_arg0, f8_arg1)
	f8_arg0.focusableRowIndex = nil
	f8_arg0.selectedClientNum = nil
	f8_arg0.selectedScoreboardIndex = nil
	CoD.Menu.close(f8_arg0)
end
f0_local8 = function (f9_arg0)
	local f9_local0 = LUI.UIElement.new()
	f9_local0:setLeftRight(true, true, 0, 0)
	f9_local0:setUseStencil(true)
	f9_local0:setAlpha(0)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		local f9_local1 = LUI.UIImage.new()
		f9_local1:setLeftRight(true, true, 0, 0)
		f9_local1:setTopBottom(true, true, 0, 0)
		f9_local1:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
		f9_local1:setRGB(0, 0, 0)
		f9_local1:setAlpha(0.5)
		f9_local0:addElement(f9_local1)
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		f9_local0.highlightGlow = LUI.UIImage.new()
		f9_local0.highlightGlow:setLeftRight(true, false, 2, f0_local30 + f0_local24 - 2)
		f9_local0.highlightGlow:setTopBottom(false, true, -45, -2)
		f9_local0.highlightGlow:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
		f9_local0.highlightGlow:setAlpha(0.4)
		f9_local0:addElement(f9_local0.highlightGlow)
	end
	local f9_local1 = 128
	local f9_local2 = (f0_local30 + f0_local24 - 2) / 2 - f9_local1 / 2
	local f9_local3 = 36
	f9_local0.factionIcon = LUI.UIImage.new()
	f9_local0.factionIcon:setLeftRight(true, false, f9_local2, f9_local2 + f9_local1)
	f9_local0.factionIcon:setTopBottom(false, false, -f9_local1 / 2, f9_local1 / 2)
	f9_local0.factionIcon:setAlpha(f0_local9)
	f9_local0:addElement(f9_local0.factionIcon)
	f9_local0.background = LUI.UIImage.new()
	f9_local0.background:setLeftRight(true, true, 0, 0)
	f9_local0.background:setTopBottom(true, true, 0, 0)
	f9_local0.background:setRGB(f0_local0, f0_local1, f0_local2)
	f9_local0.background:setAlpha(f0_local3)
	f9_local0:addElement(f9_local0.background)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		local f9_local4 = LUI.UIImage.new()
		f9_local4:setLeftRight(true, false, 2, f0_local30 + f0_local24 - 2)
		f9_local4:setTopBottom(true, false, 2, 9)
		f9_local4:setImage(RegisterMaterial("white"))
		f9_local4:setAlpha(0.06)
		f9_local0:addElement(f9_local4)
	end
	local f9_local4 = 5
	f9_local0.teamScore = LUI.UIText.new()
	f9_local0.teamScore:setLeftRight(true, false, f9_local4, f9_local4)
	f9_local0.teamScore:setTopBottom(true, false, -4, CoD.textSize.Big - 4)
	f9_local0.teamScore:setFont(CoD.fonts.Big)
	f9_local0.teamScore:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f9_local0:addElement(f9_local0.teamScore)
	local f9_local5 = 38
	f9_local0.factionName = LUI.UIText.new()
	f9_local0.factionName:setLeftRight(true, false, f9_local4, f9_local4)
	f9_local0.factionName:setTopBottom(true, false, f9_local5, f9_local5 + CoD.textSize.ExtraSmall)
	f9_local0.factionName:setFont(CoD.fonts.ExtraSmall)
	f9_local0.factionName:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f9_local0:addElement(f9_local0.factionName)
	return f9_local0
end
f0_local23 = function (f10_arg0, f10_arg1)
	if f10_arg0.frontEndOnly then
		return
	end
	f10_arg0.focusableRowIndex = f10_arg1.row.focusableRowIndex
	f10_arg0.selectedClientNum = f10_arg1.row.clientNum
	f10_arg0.selectedScoreboardIndex = f10_arg1.row.scoreboardIndex
	local f10_local0 = 0
	if Engine.IsSplitscreen() and f10_arg0.forcedFullscreen ~= true then
		if not Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) then
			local f10_local1 = 0
			local f10_local2 = 9
			local f10_local3 = 13
			if f10_local2 < f10_arg0.focusableRowIndex then
				if f10_arg0.focusableRowIndex < f10_local3 then
					f10_local1 = f10_arg0.focusableRowIndex - f10_local2
				else
					f10_local1 = f10_local3 - f10_local2
				end
			end
			f10_local0 = f10_local1 * f0_local29
		end
		f10_arg0:setTopBottom(false, false, -CoD.SDSafeHeight / 2 + f0_local41 - f10_local0, CoD.SDSafeHeight / 2)
	end
	local f10_local1 = Engine.GetClientNum(f10_arg0:getOwner())
	f0_local38(f10_arg0, f10_local1)
	if f10_arg0.showGamerCardButtonPrompt ~= nil then
		local f10_local2 = f10_arg1.row.playerName.gamertag
		local f10_local3 = f10_local2:len()
		if f10_local3 > 3 and f10_local2:sub(f10_local3, f10_local3) == ")" then
			f10_arg0.showGamerCardButtonPrompt:hide()
		else
			f10_arg0.showGamerCardButtonPrompt:show()
		end
	end
end
f0_local35 = function (f11_arg0, f11_arg1)
	if f11_arg0.frontEndOnly then
		return
	end
	if f11_arg0.selectedClientNum then
		Engine.BlockGameFromKeyEvent()
		CoD.FriendPopup.SelectedPlayerXuid = Engine.GetMatchScoreboardClientXuid(f11_arg0.selectedClientNum)
		CoD.FriendPopup.SelectedPlayerName = Engine.GetFullGamertagForScoreboardIndex(f11_arg0.selectedScoreboardIndex)
		if CoD.FriendPopup.SelectedPlayerXuid and CoD.FriendPopup.SelectedPlayerXuid ~= 0 then
			local f11_local0 = f11_arg0:openPopup("FriendPopup", f11_arg1.controller)
			f11_local0:setClass(CoD.InGameMenu)
			f11_local0.isInGameMenu = true
		end
	end
end
f0_local37 = function (f12_arg0, f12_arg1)
	if f12_arg0.frontEndOnly then
		return
	end
	if f12_arg0.selectedClientNum then
		Engine.TogglePlayerMute(f12_arg0:getOwner(), f12_arg0.selectedClientNum)
		Engine.BlockGameFromKeyEvent()
		f0_local39(f12_arg0)
	end
end
SwitchPlayer = function (f13_arg0, f13_arg1)
	if f13_arg0.frontEndOnly then
		return
	end
	if f13_arg0.selectedClientNum then
		Engine.Exec(f13_arg0.m_ownerController, "demo_switchplayer 0 " .. f13_arg0.selectedClientNum)
		Engine.BlockGameFromKeyEvent()
		f0_local39(f13_arg0)
	end
end
SwitchScoreboardMode = function (f14_arg0, f14_arg1)
	if f14_arg0.frontEndOnly then
		return
	end
	if f14_arg0.mode == "game" then
		f14_arg0.mode = "theater"
	else
		f14_arg0.mode = "game"
	end
	Engine.BlockGameFromKeyEvent()
	f0_local39(f14_arg0)
end
FullscreenStart = function (f15_arg0, f15_arg1)
	f15_arg0.forcedFullscreen = true
	f15_arg0:dispatchEventToChildren(f15_arg1)
end
FullscreenStop = function (f16_arg0, f16_arg1)
	f16_arg0.forcedFullscreen = false
	f16_arg0:dispatchEventToChildren(f16_arg1)
end
f0_local38 = function (f17_arg0, f17_arg1)
	if f17_arg0.frontEndOnly then
		return
	end
	if UIExpression.IsDemoPlaying(f17_arg0.m_ownerController) == 1 then
		if f17_arg0.mode == "theater" then
			f17_arg0.switchScoreboardMode:setText(Engine.Localize("MENU_VIEW_GAME_SCOREBOARD"))
			f17_arg0.spectatePlayerButtonPrompt:close()
		else
			f17_arg0.switchScoreboardMode:setText(Engine.Localize("MENU_VIEW_THEATER_PARTY"))
			if f17_arg0.selectedScoreboardIndex ~= nil then
				local f17_local0 = Engine.GetFullGamertagForScoreboardIndex(f17_arg0.selectedScoreboardIndex)
				f17_arg0.spectatePlayerButtonPrompt:setText(Engine.Localize("MENU_SPECTATE_DEMO_PLAYER", f17_local0))
				if UIExpression.IsDemoClipPlaying() == 0 then
					f17_arg0:addLeftButtonPrompt(f17_arg0.spectatePlayerButtonPrompt)
				end
			end
		end
		f17_arg0:addRightButtonPrompt(f17_arg0.switchScoreboardMode)
	else
		local f17_local0
		if f17_arg0.selectedClientNum and f17_arg0.selectedClientNum ~= f17_arg1 then
			f17_local0 = Engine.IsPlayerMuteToggled(f17_arg0:getOwner(), f17_arg0.selectedClientNum)
		end
		if f17_local0 ~= nil and not Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) then
			if f17_local0 then
				f17_arg0.muteButtonPrompt:setText(Engine.Localize("MENU_UNMUTE"))
			else
				f17_arg0.muteButtonPrompt:setText(Engine.Localize("MENU_MUTE"))
			end
			f17_arg0:addLeftButtonPrompt(f17_arg0.muteButtonPrompt)
		else
			f17_arg0.muteButtonPrompt:close()
		end
		local f17_local1 = UIExpression.IsGuest(f17_arg0.m_ownerController) == 0 and Engine.IsSplitscreen() == false and not Engine.SessionModeIsMode(CoD.SESSIONMODE_OFFLINE) and not Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) and (CoD.isZombie ~= true or not (Engine.PartyGetPlayerCount() <= 1))
		if f17_local1 and not CoD.isWIIU and not CoD.isPC then
			f17_arg0:addRightButtonPrompt(f17_arg0.showGamerCardButtonPrompt)
		else
			f17_arg0.showGamerCardButtonPrompt:close()
		end
	end
end
UpdateGameScoreboard = function (f18_arg0)
	local f18_local0
	if CoD.isZombie and Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED then
		f18_local0 = Engine.GetTeamPositions(f18_arg0:getOwner(), 2)
	else
		f18_local0 = Engine.GetTeamPositions(f18_arg0:getOwner())
	end
	if f18_arg0.frontEndOnly then
		f18_local0 = Engine.GetTeamPositions(f18_arg0:getOwner(), Engine.GetAARScoreboard(f18_arg0:getOwner()).teamCount)
	end
	local f18_local1 = f18_arg0.teamElements
	local f18_local2 = f18_arg0.rows
	local f18_local3 = 1
	local f18_local4 = 1
	local f18_local5 = f0_local10 + f0_local32
	if not f18_arg0.frontEndOnly then
		f18_arg0.gameTimer:setAlpha(1)
	end
	f18_arg0.headerTitle:setText(f0_local50__K_a_I_q_n_Z(f18_arg0))
	f18_arg0.columnHeaderContainer:setAlpha(1)
	local f18_local6 = 0
	local f18_local7 = 0
	for f18_local11, f18_local12 in ipairs(f18_local0) do
		f18_local12.numClients = Engine.GetMatchScoreboardClientCount(f18_local12.team)
		if f18_local7 < f18_local12.numClients then
			f18_local7 = f18_local12.numClients
		end
		f18_local6 = f18_local6 + f18_local12.numClients
	end
	local f18_local8 = f0_local42
	local f18_local9 = CoD.MPZM(2, 4)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f18_local8 = f0_local43
	end
	local f18_local10 = math.floor(f18_local8 / #f18_local0)
	if f18_local7 <= f18_local10 then
		f18_local9 = math.max(f18_local9, f18_local7)
	end
	local f18_local11
	if not f18_arg0.frontEndOnly then
		f18_local11 = Engine.GetClientNum(f18_arg0:getOwner())
	end
	local f18_local12
	local f18_local13
	local f18_local14
	local f18_local15
	local f18_local16 = 1
	for f18_local20, f18_local21 in ipairs(f18_local0) do
		local f18_local22 = f18_local21.numClients
		if f18_local1[f18_local3] and f18_local22 > 0 then
			local f18_local23
			f18_local23 = Engine.GetFactionForTeam(f18_local21.team)
			if f18_arg0.frontEndOnly then
				f18_local23 = Engine.GetFactionForTeam(f18_local21.team, Engine.GetAARScoreboard(f18_arg0:getOwner()).mapName)
			end
			if f18_local23 then
				local f18_local24, f18_local25, f18_local26 = Engine.GetFactionColor(f18_local23)
				if f18_local21.team == CoD.TEAM_FREE then
					f18_local24 = CoD.offWhite.r
					f18_local25 = CoD.offWhite.g
					f18_local26 = CoD.offWhite.b
				end
				if CoD.isZombie == true then
					local f18_local27 = UIExpression.DvarString(nil, "ui_zm_gamemodegroup")
					if f18_local27 == CoD.Zombie.GAMETYPEGROUP_ZCLASSIC then
						f18_local24 = CoD.Zombie.SingleTeamColor.r
						f18_local25 = CoD.Zombie.SingleTeamColor.g
						f18_local26 = CoD.Zombie.SingleTeamColor.b
					elseif f18_local27 == CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
						if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED and f18_local21.team == CoD.TEAM_AXIS then
							f18_local24 = CoD.Zombie.SingleTeamColor.r
							f18_local25 = CoD.Zombie.SingleTeamColor.g
							f18_local26 = CoD.Zombie.SingleTeamColor.b
						elseif CoD.Zombie.IsSurvivalUsingCIAModel == true then
							f18_local24, f18_local25, f18_local26 = Engine.GetFactionColor("cia")
						end
					end
				end
				f0_local34(f18_local1[f18_local3], f18_local23, f18_local24, f18_local25, f18_local26, f18_local21, math.max(f18_local9, f18_local22), f18_local5)
				f18_local3 = f18_local3 + 1
				f18_local5 = f18_local5 + f0_local31
				for f18_local30 = 0, f18_local22 - 1 do
					local f18_local31 = f18_local2[f18_local4]
					f18_local5 = f18_local31:setClient(f18_local24, f18_local25, f18_local26, f18_local5, f18_arg0.mode, f18_local11, f18_local16, f18_local30, f18_local21, f18_arg0.frontEndOnly)
					if f18_local31.clientNum == f18_local11 then
						f18_local15 = f18_local31
					end
					if not f18_arg0.frontEndOnly then
						if f18_local16 == f18_arg0.focusableRowIndex then
							f18_local31:processEvent(LUI.UIButton.GainFocusEvent)
							f18_local14 = f18_local31
						elseif (f18_local15 ~= f18_local31 or f18_arg0.focusableRowIndex) and f18_local31:isInFocus() then
							f18_local31:processEvent(LUI.UIButton.LoseFocusEvent)
						end
					end
					f18_local31.navigation.up = f18_local13
					if f18_local13 then
						f18_local13.navigation.down = f18_local31
					end
					f18_local13 = f18_local31
					if not f18_local12 then
						f18_local12 = f18_local31
					end
					f18_local4 = f18_local4 + 1
					f18_local16 = f18_local16 + 1
				end
				for f18_local30 = f18_local22 + 1, f18_local9 do
					local f18_local31 = f18_local2[f18_local4]
					if f18_local31:isInFocus() and not f18_arg0.frontEndOnly then
						f18_local31:processEvent(LUI.UIButton.LoseFocusEvent)
					end
					f18_local5 = f18_local31:setClient(f18_local24, f18_local25, f18_local26, f18_local5, f18_arg0.mode)
					f18_local4 = f18_local4 + 1
				end
				f18_local5 = f18_local5 + f0_local32
			end
		end
	end
	if f18_local12 then
		if f18_local12 ~= f18_local13 then
			f18_local12.navigation.up = f18_local13
			f18_local13.navigation.down = f18_local12
		else
			f18_local13.navigation.up = nil
			f18_local13.navigation.down = nil
		end
	end
	if not f18_local14 and f18_local15 and not f18_arg0.frontEndOnly then
		f18_local15:processEvent(LUI.UIButton.GainFocusEvent)
	end
	while f18_local3 <= #f18_local1 do
		f18_local1[f18_local3]:setAlpha(0)
		f18_local3 = f18_local3 + 1
	end
	if Engine.IsSplitscreen() == false or f18_arg0.forcedFullscreen == true then
		if f18_local4 <= 13 then
			f18_arg0:setTopBottom(false, false, -f0_local36 / 2 + f0_local41, f0_local36 / 2)
		elseif not f18_arg0.frontEndOnly then
			f18_arg0:setTopBottom(false, false, -CoD.SDSafeHeight / 2 + f0_local41, CoD.SDSafeHeight / 2)
		end
	end
	while f18_local4 <= #f18_local2 do
		f18_local2[f18_local4]:setAlpha(0)
		f18_local4 = f18_local4 + 1
	end
	if not f18_arg0.frontEndOnly then
		f18_arg0.leftButtonPromptBar:setTopBottom(true, false, f18_local5, f18_local5 + CoD.ButtonPrompt.Height)
		f18_arg0.rightButtonPromptBar:setTopBottom(true, false, f18_local5, f18_local5 + CoD.ButtonPrompt.Height)
	end
	f0_local38(f18_arg0, f18_local11)
end
UpdateTheaterScoreboard = function (f19_arg0)
	local f19_local0 = f19_arg0.teamElements
	local f19_local1 = f19_arg0.rows
	local f19_local2 = 1
	local f19_local3 = 1
	local f19_local4 = f0_local10 + f0_local32
	local f19_local5
	local f19_local6
	local f19_local7
	if not frontEndOnly then
		f19_arg0.gameTimer:setAlpha(0)
	end
	f19_arg0.headerTitle:setText(f0_local50__K_a_I_q_n_Z(f19_arg0))
	f19_arg0.columnHeaderContainer:setAlpha(0)
	local f19_local8 = Engine.PartyGetPlayerCount()
	local f19_local9 = f19_local8
	local f19_local10 = CoD.MPZM(2, 4)
	f19_local10 = math.max(f19_local10, f19_local8)
	local f19_local11
	local f19_local12
	local f19_local13
	local f19_local14
	local f19_local15 = 1
	f19_local5 = CoD.offWhite.r
	f19_local6 = CoD.offWhite.g
	f19_local7 = CoD.offWhite.b
	if f19_arg0.focusableRowIndex == nil then
		f19_arg0.focusableRowIndex = f19_local15
	end
	if f19_local9 < f19_arg0.focusableRowIndex then
		f19_arg0.focusableRowIndex = f19_local9
	end
	local f19_local16 = Engine.GetPlayersInLobby()
	f0_local34(f19_local0[f19_local2], f19_local16[f19_arg0.focusableRowIndex].xuid, f19_local5, f19_local6, f19_local7, nil, math.max(f19_local10, f19_local9), f19_local4)
	f19_local2 = f19_local2 + 1
	f19_local4 = f19_local4 + f0_local32 - 2
	for f19_local20 = 0, f19_local9 - 1 do
		local f19_local21 = f19_local1[f19_local3]
		f19_local4 = f19_local21:setClient(f19_local5, f19_local6, f19_local7, f19_local4, f19_arg0.mode, clientNum, f19_local15, f19_local20, nil, f19_arg0.frontEndOnly)
		if f19_local3 == 1 then
			f19_local14 = f19_local21[f19_local3]
		end
		if not f19_arg0.frontEndOnly then
			if f19_local15 == f19_arg0.focusableRowIndex then
				f19_local21:processEvent(LUI.UIButton.GainFocusEvent)
				f19_local13 = f19_local21
			elseif (f19_local14 ~= f19_local21 or f19_arg0.focusableRowIndex) and f19_local21:isInFocus() then
				f19_local21:processEvent(LUI.UIButton.LoseFocusEvent)
			end
		end
		f19_local21.navigation.up = f19_local12
		if f19_local12 then
			f19_local12.navigation.down = f19_local21
		end
		f19_local12 = f19_local21
		if not f19_local11 then
			f19_local11 = f19_local21
		end
		f19_local3 = f19_local3 + 1
		f19_local15 = f19_local15 + 1
	end
	for f19_local20 = f19_local9 + 1, f19_local10 do
		local f19_local21 = f19_local1[f19_local3]
		if f19_local21:isInFocus() and not f19_arg0.frontEndOnly then
			f19_local21:processEvent(LUI.UIButton.LoseFocusEvent)
		end
		f19_local4 = f19_local21:setClient(f19_local5, f19_local6, f19_local7, f19_local4, f19_arg0.mode)
		f19_local3 = f19_local3 + 1
	end
	if f19_local11 then
		if f19_local11 ~= f19_local12 then
			f19_local11.navigation.up = f19_local12
			f19_local12.navigation.down = f19_local11
		else
			f19_local12.navigation.up = nil
			f19_local12.navigation.down = nil
		end
	end
	if not f19_local13 and f19_local14 and not f19_arg0.frontEndOnly then
		f19_local14:processEvent(LUI.UIButton.GainFocusEvent)
	end
	while f19_local2 <= #f19_local0 do
		f19_local0[f19_local2]:setAlpha(0)
		f19_local2 = f19_local2 + 1
	end
	if Engine.IsSplitscreen() == false or f19_arg0.forcedFullscreen ~= true then
		if f19_local3 <= 13 then
			f19_arg0:setTopBottom(false, false, -f0_local36 / 2 + f0_local41, f0_local36 / 2)
		elseif not f19_arg0.frontEndOnly then
			f19_arg0:setTopBottom(false, false, -CoD.SDSafeHeight / 2 + f0_local41, CoD.SDSafeHeight / 2)
		end
	end
	while f19_local3 <= #f19_local1 do
		f19_local1[f19_local3]:setAlpha(0)
		f19_local3 = f19_local3 + 1
	end
	if not f19_arg0.frontEndOnly then
		f19_arg0.leftButtonPromptBar:setTopBottom(true, false, f19_local4, f19_local4 + CoD.ButtonPrompt.Height)
		f19_arg0.rightButtonPromptBar:setTopBottom(true, false, f19_local4, f19_local4 + CoD.ButtonPrompt.Height)
	end
end
f0_local39 = function (f20_arg0)
	if f20_arg0.mode == "theater" and not f20_arg0.frontEndOnly then
		UpdateTheaterScoreboard(f20_arg0)
	else
		UpdateGameScoreboard(f20_arg0)
	end
end
f0_local34 = function (f21_arg0, f21_arg1, f21_arg2, f21_arg3, f21_arg4, f21_arg5, f21_arg6, f21_arg7)
	local f21_local0 = f21_arg6 * f0_local29 + (f21_arg6 + 1) * f0_local31
	f21_arg0:setTopBottom(true, false, f21_arg7, f21_arg7 + f21_local0)
	f21_arg0:setAlpha(1)
	if f21_arg5 == nil then
		if CoD.isZombie == false then
			f21_arg0.factionIcon:setupPlayerEmblemByXUID(f21_arg1)
			f21_arg0.factionIcon:setAlpha(1)
		else
			f21_arg0.factionIcon:setAlpha(0)
		end
		f21_arg0.factionName:setText("")
		f21_arg0.teamScore:setAlpha(0)
	elseif f21_arg5.team ~= CoD.TEAM_FREE then
		if f21_arg0.highlightGlow then
			f21_arg0.highlightGlow:setRGB(f21_arg2, f21_arg3, f21_arg4)
			f21_arg0.highlightGlow:setTopBottom(false, true, -2, -f21_local0 / 2)
		end
		if f21_arg5.leagueTeamID and f21_arg5.leagueTeamID ~= "0" then
			f21_arg0.factionIcon:setupLeagueEmblem(f21_arg5.leagueTeamID)
			f21_arg0.factionIcon:setAlpha(1)
		else
			local f21_local1 = "faction_" .. f21_arg1
			f21_arg0.factionIcon:setImage(RegisterMaterial(f21_local1))
			f21_arg0.factionIcon:setupUIImage()
			f21_arg0.factionIcon:setAlpha(1)
		end
		local f21_local1 = CoD.MPZM("MPUI_", "ZMUI_")
		local f21_local2 = Engine.Localize(f21_local1 .. f21_arg1 .. "_SHORT_CAPS")
		if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
			if f21_arg5.team == CoD.TEAM_ALLIES and Dvar.g_customTeamName_Allies:get() ~= "" then
				f21_local2 = UIExpression.ToUpper(nil, Dvar.g_customTeamName_Allies:get())
			elseif f21_arg5.team == CoD.TEAM_AXIS and Dvar.g_customTeamName_Axis:get() ~= "" then
				f21_local2 = UIExpression.ToUpper(nil, Dvar.g_customTeamName_Axis:get())
			end
		end
		f21_arg0.factionName:setText(f21_local2)
		f21_arg0.teamScore:setText(f21_arg5.score)
		if CoD.isZombie == true then
			local f21_local3 = UIExpression.DvarString(nil, "ui_zm_gamemodegroup")
			if f21_local3 == CoD.Zombie.GAMETYPEGROUP_ZCLASSIC then
				local f21_local4 = CoD.Zombie.GetUIMapName()
				if CoD.Zombie.MAP_ZM_TOMB == f21_local4 then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_tomb"))
				elseif CoD.Zombie.MAP_ZM_BURIED == f21_local4 then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_buried"))
				elseif CoD.Zombie.MAP_ZM_PRISON == f21_local4 then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_prison"))
				elseif CoD.Zombie.MAP_ZM_HIGHRISE == f21_local4 then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_highrise"))
				else
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_tranzit"))
				end
			elseif f21_local3 == CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
				if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED and f21_arg5.team == CoD.TEAM_AXIS then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_zombie"))
				elseif CoD.Zombie.IsSurvivalUsingCIAModel == true then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_cia"))
				end
			elseif f21_local3 == CoD.Zombie.GAMETYPEGROUP_ZENCOUNTER then
				if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED and f21_arg5.team == CoD.TEAM_AXIS then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_zombie"))
				elseif Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZMEAT and f21_arg5.team == CoD.TEAM_AXIS then
					f21_arg0.factionIcon:setImage(RegisterMaterial("faction_cia"))
				end
			end
			f21_arg0.factionName:setAlpha(0)
			f21_arg0.teamScore:setAlpha(0)
		end
	else
		local f21_local1 = CoD.MPZM(CoD.SCOREBOARD_SORT_DEFAULT, CoD.SCOREBOARD_SORT_CLIENTNUM)
		if CoD.isZombie and Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED then
			f21_local1 = CoD.SCOREBOARD_SORT_DEFAULT
		end
		local f21_local2, f21_local3 = Engine.GetMatchScoreboardIndexAndClientNumForTeam(0, f21_arg5.team, f21_local1)
		local f21_local4 = Engine.GetCalloutPlayerData(nil, f21_local3)
		if f21_arg0.highlightGlow then
			f21_arg0.highlightGlow:setRGB(f21_arg2, f21_arg3, f21_arg4)
			f21_arg0.highlightGlow:setTopBottom(false, true, -2, -f21_local0 / 2)
		end
		f21_arg0.factionIcon:setupPlayerEmblemServer(f21_local4.playerClientNum)
		f21_arg0.factionIcon:setAlpha(1)
		f21_arg0.factionName:setText(f21_local4.playerName)
		f21_arg0.teamScore:setAlpha(1)
		f21_arg0.teamScore:setText(Engine.GetScoreboardColumnForScoreboardIndex(f21_local2, 0))
	end
	f21_arg0.factionName:setRGB(f21_arg2, f21_arg3, f21_arg4)
end
function CoD.ScoreboardRow.GetRowTextColor(f22_arg0)
	if CoD.isZombie == true then
		local f22_local0 = (f22_arg0 - 1) % 4 + 1
		return CoD.Zombie.PlayerColors[f22_local0].r, CoD.Zombie.PlayerColors[f22_local0].g, CoD.Zombie.PlayerColors[f22_local0].b
	else
		return CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b
	end
end
function CoD.ScoreboardRow.new(f23_arg0, f23_arg1)
	local f23_local0, f23_local1, f23_local2 = CoD.ScoreboardRow.GetRowTextColor(f23_arg1)
	local f23_local3 = LUI.UIElement.new()
	f23_local3:setClass(CoD.ScoreboardRow)
	f23_local3:makeFocusable()
	f23_local3:setLeftRight(true, true, f0_local30, 0)
	f23_local3:setAlpha(0)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		local f23_local4 = LUI.UIImage.new()
		f23_local4:setLeftRight(true, true, f0_local26, f0_local27)
		f23_local4:setTopBottom(true, false, 0, 7)
		f23_local4:setImage(RegisterMaterial("white"))
		f23_local4:setAlpha(0.06)
		f23_local3:addElement(f23_local4)
	end
	local f23_local4 = 0
	f23_local3.statusIcon = LUI.UIImage.new()
	f23_local3.statusIcon:setLeftRight(true, false, f23_local4, f23_local4 + f0_local24)
	f23_local3.statusIcon:setTopBottom(false, false, -f0_local24 / 2, f0_local24 / 2)
	f23_local3.statusIcon:setAlpha(0)
	f23_local3:addElement(f23_local3.statusIcon)
	f23_local4 = f23_local4 + f0_local24
	local f23_local5 = CoD.textSize[f0_local28]
	local f23_local6 = CoD.fonts[f0_local28]
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false and not CoD.isZombie then
		f23_local3.rankText = LUI.UIText.new()
		f23_local3.rankText:setLeftRight(true, false, f23_local4, f23_local4 + f0_local25)
		f23_local3.rankText:setTopBottom(false, false, -f23_local5 / 2, f23_local5 / 2)
		f23_local3.rankText:setFont(f23_local6)
		f23_local3.rankText:setAlignment(LUI.Alignment.Right)
		f23_local3.rankText:setRGB(f23_local0, f23_local1, f23_local2)
		f23_local3:addElement(f23_local3.rankText)
		f23_local4 = f23_local4 + f0_local25 + 2
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		f23_local3.rankIcon = LUI.UIImage.new()
		f23_local3.rankIcon:setLeftRight(true, false, f23_local4, f23_local4 + f0_local24)
		f23_local3.rankIcon:setTopBottom(false, false, -f0_local24 / 2, f0_local24 / 2)
		f23_local3.rankIcon:setAlpha(0)
		f23_local3:addElement(f23_local3.rankIcon)
		f23_local4 = f23_local4 + f0_local24 + 4
	end
	local f23_local7 = f0_local16
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f23_local7 = f0_local17
	end
	f23_local3.playerName = LUI.UIText.new()
	f23_local3.playerName:setLeftRight(true, false, f23_local4, f23_local4 + f23_local7)
	f23_local3.playerName:setTopBottom(false, false, -f23_local5 / 2, f23_local5 / 2)
	f23_local3.playerName:setFont(f23_local6)
	f23_local3.playerName:setRGB(f23_local0, f23_local1, f23_local2)
	f23_local3:addElement(f23_local3.playerName)
	f23_local4 = f23_local4 + f23_local7
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		f23_local3.voipIcon = LUI.UIImage.new()
		f23_local3.voipIcon:setLeftRight(true, false, f23_local4, f23_local4 + f0_local24)
		f23_local3.voipIcon:setTopBottom(false, false, -f0_local24 / 2, f0_local24 / 2)
		f23_local3.voipIcon:setAlpha(0)
		f23_local3:addElement(f23_local3.voipIcon)
		f23_local4 = f23_local4 + f0_local24
	end
	f23_local3.columnBackgrounds = {}
	f23_local3.columns = {}
	f23_local4 = f0_local6
	local f23_local8 = f0_local12
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f23_local8 = f23_local8 - f0_local13
		f23_local4 = f23_local4 - f0_local25 - f0_local24 * 2 - f0_local17
	end
	for f23_local12 = 1, f23_local8 do
		if Engine.GetScoreBoardColumnName(f23_arg0, f23_local12 - 1) ~= "" then
			if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false and f23_local12 % 2 == 1 then
				local f23_local13 = LUI.UIImage.new()
				f23_local13:setLeftRight(true, false, f23_local4, f23_local4 + f0_local7)
				f23_local13:setTopBottom(true, true, 0, 0)
				f23_local13:setAlpha(f0_local5)
				f23_local3:addElement(f23_local13)
				table.insert(f23_local3.columnBackgrounds, f23_local13)
			end
			local f23_local13 = LUI.UIText.new()
			f23_local13:setLeftRight(true, false, f23_local4, f23_local4 + f0_local7)
			f23_local13:setTopBottom(false, false, -f23_local5 / 2, f23_local5 / 2)
			f23_local13:setFont(f23_local6)
			f23_local13:setAlignment(LUI.Alignment.Center)
			f23_local13:setRGB(f23_local0, f23_local1, f23_local2)
			f23_local3:addElement(f23_local13)
			f23_local3.columns[f23_local12] = f23_local13
		end
		f23_local4 = f23_local4 + f0_local7
	end
	f23_local4 = f23_local4 + 3
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		if CoD.isPC and Dvar.tu7_scoreboardPingAsNumbers:get() == true then
			f23_local3.pingValue = LUI.UIText.new()
			f23_local3.pingValue:setLeftRight(true, false, f23_local4, f23_local4 + f0_local24)
			f23_local3.pingValue:setTopBottom(false, false, -f23_local5 / 2, f23_local5 / 2)
			f23_local3.pingValue:setFont(f23_local6)
			f23_local3.pingValue:setAlignment(LUI.Alignment.Right)
			f23_local3.pingValue:setRGB(f23_local0, f23_local1, f23_local2)
			f23_local3:addElement(f23_local3.pingValue)
		else
			f23_local3.pingBars = LUI.UIImage.new()
			f23_local3.pingBars:setLeftRight(true, false, f23_local4, f23_local4 + f0_local24)
			f23_local3.pingBars:setTopBottom(false, false, -f0_local24 / 2, f0_local24 / 2)
			f23_local3:addElement(f23_local3.pingBars)
		end
		f23_local4 = f23_local4 + f0_local24
	end
	local f23_local9 = 2
	local f23_local10 = f0_local26 - f23_local9
	local f23_local11 = f0_local27 + f23_local9
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f23_local10 = 0
		f23_local11 = 0
	end
	f23_local3.border = CoD.Border.new(f23_local9, CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b, 1, -f23_local9)
	f23_local3.border:setLeftRight(true, true, f23_local10, f23_local11)
	f23_local3.border:setAlpha(0)
	f23_local3:addElement(f23_local3.border)
	return f23_local3
end
function CoD.ScoreboardRow.setClient(f24_arg0, f24_arg1, f24_arg2, f24_arg3, f24_arg4, f24_arg5, f24_arg6, f24_arg7, f24_arg8, f24_arg9, f24_arg10)
	local f24_local0 = f24_arg4
	local f24_local1 = f0_local33
	local f24_local2 = f24_arg5 == "theater"
	local f24_local3
	local f24_local4
	local f24_local5
	local f24_local6
	local f24_local7
	local f24_local8
	local f24_local9 = f0_local12
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		f24_local9 = f24_local9 - f0_local13
	end
	f24_arg0:beginAnimation("move_row")
	f24_arg0:setTopBottom(true, false, f24_local0, f24_local0 + f0_local29)
	f24_arg0:setAlpha(1)
	f24_local0 = f24_local0 + f0_local29 + f0_local31
	if f24_local2 then
		for f24_local13, f24_local14 in ipairs(f24_arg0.columnBackgrounds) do
			f24_local14:setAlpha(0)
		end
	else
		for f24_local13, f24_local14 in ipairs(f24_arg0.columnBackgrounds) do
			f24_local14:setRGB(f24_arg1, f24_arg2, f24_arg3)
			f24_local14:setAlpha(f0_local5)
		end
	end
	if f24_arg8 then
		if f24_local2 then
			local f24_local10 = Engine.GetPlayersInLobby()
			f24_arg0.clientNum = f24_local8
			f24_arg0.scoreboardIndex = nil
			f24_local3 = f24_local10[f24_arg7].rank
			f24_local5 = f24_local10[f24_arg7].prestige
			f24_local4 = f24_local10[f24_arg7].rankIcon
			f24_local6 = f24_local10[f24_arg7].clean_gamertag
			if f24_local10[f24_arg7].clantag ~= "" then
				f24_local6 = CoD.getClanTag(f24_local10[f24_arg7].clantag) .. f24_local6
			end
		else
			local f24_local10 = CoD.MPZM(CoD.SCOREBOARD_SORT_DEFAULT, CoD.SCOREBOARD_SORT_CLIENTNUM)
			if CoD.isZombie and Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED then
				f24_local10 = CoD.SCOREBOARD_SORT_DEFAULT
			end
			f24_local7, f24_local8 = Engine.GetMatchScoreboardIndexAndClientNumForTeam(f24_arg8, f24_arg9.team, f24_local10)
			f24_arg0.clientNum = f24_local8
			f24_arg0.scoreboardIndex = f24_local7
			if CoD.isOnlineGame() and not Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
				f24_local3 = Engine.GetRankForScoreboardIndex(f24_local7)
				f24_local4 = Engine.GetRankIconForScoreboardIndex(f24_local7)
				f24_local5 = Engine.GetPrestigeForScoreboardIndex(f24_local7)
			end
			f24_local6 = Engine.GetFullGamertagForScoreboardIndex(f24_local7)
		end
		f24_arg0.focusableRowIndex = f24_arg7
		if f24_local8 ~= nil and not f24_arg10 and not f24_local2 then
			local f24_local10 = Engine.GetStatusIconForClient(f24_local8)
			if f24_local10 then
				f24_arg0.statusIcon:setImage(f24_local10)
				f24_arg0.statusIcon:setAlpha(1)
			else
				f24_arg0.statusIcon:setAlpha(0)
			end
		else
			f24_arg0.statusIcon:setAlpha(0)
		end
		if f24_arg0.rankText ~= nil then
			if f24_local5 and f24_local5 == tonumber(CoD.MAX_PRESTIGE) then
				f24_arg0.rankText:setText("")
			elseif f24_local3 and f24_arg0.rankText ~= nil then
				f24_arg0.rankText:setText(f24_local3)
			end
		end
		if f24_arg0.rankIcon ~= nil then
			if f24_local4 then
				f24_arg0.rankIcon:setImage(f24_local4)
				f24_arg0.rankIcon:setAlpha(1)
			else
				f24_arg0.rankIcon:setAlpha(0)
			end
		end
		f24_arg0.playerName:setText(f24_local6)
		f24_arg0.playerName.gamertag = f24_local6
		if f24_local8 == f24_arg6 then
			f24_arg0.playerName:setRGB(CoD.playerYellow.r, CoD.playerYellow.g, CoD.playerYellow.b)
		else
			f24_arg0.playerName:setRGB(1, 1, 1)
		end
		if f24_local8 ~= nil and not f24_local2 then
			if f24_arg0.voipIcon ~= nil then
				if not f24_arg10 then
					f24_arg0.voipIcon:setupVoipImage(f24_local8)
					f24_arg0:addElement(f24_arg0.voipIcon)
				else
					f24_arg0.voipIcon:close()
				end
			end
			for f24_local13 = 1, f24_local9 do
				if f24_arg0.columns[f24_local13] then
					local f24_local14 = Engine.GetScoreboardColumnForScoreboardIndex(f24_local7, f24_local13 - 1)
					f24_arg0.columns[f24_local13]:setText(f24_local14)
				end
			end
			if f24_arg0.pingBars ~= nil then
				if not f24_arg10 then
					local f24_local10 = Engine.GetPingForScoreboardIndex(f24_local7)
					local f24_local11 = math.max(1, #f0_local15 - math.floor(f24_local10 / f24_local1))
					f24_arg0.pingBars:setImage(f0_local15[f24_local11])
					f24_arg0.pingBars:setAlpha(1)
				else
					f24_arg0.pingBars:setAlpha(0)
				end
			end
			if f24_arg0.pingValue ~= nil then
				if not f24_arg10 then
					local f24_local10 = Engine.GetPingForScoreboardIndex(f24_local7)
					if UIExpression.IsDemoPlaying(controller) == 1 then
						if f24_local10 == 0 then
							f24_local10 = 50
						elseif f24_local10 == 1 then
							f24_local10 = 100
						elseif f24_local10 == 2 then
							f24_local10 = 200
						elseif f24_local10 == 3 then
							f24_local10 = 300
						elseif f24_local10 < 7 then
							f24_local10 = 500
						elseif f24_local10 < 10 then
							f24_local10 = 999
						end
					end
					f24_arg0.pingValue:setText(f24_local10)
					f24_arg0.pingValue:setAlpha(1)
				else
					f24_arg0.pingValue:setAlpha(0)
				end
			end
		else
			if f24_arg0.voipIcon ~= nil then
				f24_arg0.voipIcon:close()
			end
			for f24_local13 = 1, f24_local9 do
				if f24_arg0.columns[f24_local13] then
					f24_arg0.columns[f24_local13]:setText("")
				end
			end
			if f24_arg0.pingBars ~= nil then
				f24_arg0.pingBars:setAlpha(0)
			end
			if f24_arg0.pingValue ~= nil then
				f24_arg0.pingValue:setAlpha(0)
			end
		end
	else
		f24_arg0.clientNum = nil
		f24_arg0.focusableRowIndex = nil
		f24_arg0.statusIcon:setAlpha(0)
		if f24_arg0.rankText ~= nil then
			f24_arg0.rankText:setText("")
		end
		if f24_arg0.rankIcon ~= nil then
			f24_arg0.rankIcon:setAlpha(0)
		end
		f24_arg0.playerName:setText("")
		if f24_arg0.voipIcon ~= nil then
			f24_arg0.voipIcon:close()
		end
		for f24_local13 = 1, f24_local9 do
			if f24_arg0.columns[f24_local13] then
				f24_arg0.columns[f24_local13]:setText("")
			end
		end
		if f24_arg0.pingBars ~= nil then
			f24_arg0.pingBars:setAlpha(0)
		end
		if f24_arg0.pingValue ~= nil then
			f24_arg0.pingValue:setAlpha(0)
		end
	end
	return f24_local0
end
CoD.ScoreboardRow.gainFocus = function (f25_arg0, f25_arg1)
	CoD.ScoreboardRow.super.gainFocus(f25_arg0, f25_arg1)
	f25_arg0.border:setAlpha(1)
	f25_arg0:dispatchEventToChildren(f25_arg1)
	f0_local22.row = f25_arg0
	f25_arg0:dispatchEventToParent(f0_local22)
end
CoD.ScoreboardRow.loseFocus = function (f26_arg0, f26_arg1)
	CoD.ScoreboardRow.super.loseFocus(f26_arg0, f26_arg1)
	f26_arg0.border:setAlpha(0)
	f26_arg0:dispatchEventToChildren(f26_arg1)
end
CoD.ScoreboardRow.focusClient = function (f27_arg0, f27_arg1)
	if f27_arg0.clientNum == f27_arg1.clientNum then
		f27_arg0:processEvent(LUI.UIButton.GainFocusEvent)
	elseif f27_arg0:isInFocus() then
		f27_arg0:processEvent(LUI.UIButton.LoseFocusEvent)
	end
end
CoD.ScoreboardRow:registerEventHandler("gain_focus", CoD.ScoreboardRow.gainFocus)
CoD.ScoreboardRow:registerEventHandler("lose_focus", CoD.ScoreboardRow.loseFocus)
CoD.ScoreboardRow:registerEventHandler("focus_client", CoD.ScoreboardRow.focusClient)
