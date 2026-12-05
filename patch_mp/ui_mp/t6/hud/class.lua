require("T6.HUD.InGameMenus")
require("T6.UnifiedFriends")
if CoD.isMultiplayer and not CoD.isZombie then
	require("T6.XPBar")
end
if CoD.isWIIU then
	require("T6.WiiUControllerSettings")
end
CoD.Class = {}
function CoD.Class.DisableChooseTeam()
	return not CoD.IsTeamChangeAllowed() and not CoD.IsSpectatingAllowed()
end
function CoD.Class.DisableChooseClass()
	return Engine.GetGametypeSetting("disableClassSelection") == 1
end
function CoD.Class.AddButton(f3_arg0, f3_arg1, f3_arg2, f3_arg3)
	local f3_local0 = f3_arg0.buttonList:addButton(f3_arg1)
	f3_local0:setActionEventName(f3_arg2)
	if f3_arg3 == true then
		f3_local0:disable()
	end
	return f3_local0
end
function CoD.Class.ChooseClassButtonPressed(f4_arg0, f4_arg1)
	f4_arg0:saveState()
	f4_arg0:openMenu("changeclass", f4_arg1.controller)
	f4_arg0:close()
end
function CoD.Class.ControlsButtonPressed(f5_arg0, f5_arg1)
	f5_arg0:saveState()
	local f5_local0 = f5_arg0:openMenu("WiiUControllerSettings", f5_arg1.controller, true)
	f5_local0:setPreviousMenu("class")
	f5_arg0:close()
end
function CoD.Class.OptionsButtonPressed(f6_arg0, f6_arg1)
	f6_arg0:saveState()
	f6_arg0:openMenu("OptionsMenu", f6_arg1.controller)
	f6_arg0:close()
end
function CoD.Class.EndGameButtonPressed(f7_arg0, f7_arg1)
	f7_arg0:openPopup("EndGamePopup", f7_arg1.controller)
end
function CoD.Class.ResumeGameButtonPressed(f8_arg0, f8_arg1)
	f8_arg0:processEvent({
		name = "button_prompt_back",
		controller = f8_arg1.controller
	})
end
function CoD.Class.RestartGameButtonPressed(f9_arg0, f9_arg1)
	f9_arg0:openPopup("RestartGamePopup", f9_arg1.controller)
end
function CoD.Class.ChooseTeamButtonPressed(f10_arg0, f10_arg1)
	f10_arg0:saveState()
	f10_arg0:openMenu("team_marinesopfor", f10_arg1.controller)
	f10_arg0:close()
end
function CoD.Class.ButtonPromptFriendsMenu(f11_arg0, f11_arg1)
	f11_arg0:saveState()
	local f11_local0 = f11_arg0:openMenu("FriendsList", f11_arg1.controller)
	f11_local0:setPreviousMenu("class")
	f11_arg0:close()
end
function CoD.Class.PrepareClassButtonList(f12_arg0, f12_arg1)
	local f12_local0 = CoD.SplitscreenScaler.new(nil, 1.5)
	f12_local0:setLeftRight(true, false, 0, 0)
	f12_local0:setTopBottom(true, false, 0, 0)
	f12_arg1:addElement(f12_local0)
	local f12_local1 = 0
	if UIExpression.IsInGame() == 1 and Engine.IsSplitscreen() == true then
		f12_local1 = CoD.Menu.SplitscreenSideOffset
	end
	f12_arg1.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f12_local1,
		right = f12_local1 + CoD.ButtonList.DefaultWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.Menu.TitleHeight,
		bottom = CoD.Menu.TitleHeight + 720
	})
	f12_local0:addElement(f12_arg1.buttonList)
	if CoD.isZombie == true then
		if CoD.isWIIU then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_CONTROLLER_SETTINGS_CAPS"), "open_controls")
		end
		if Engine.CanPauseZombiesGame() and CoD.canLeaveGame(f12_arg0) then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_RESUMEGAME_CAPS"), "soloResumeGame")
			local f12_local2 = Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) == true
			local f12_local3 = Engine.SessionModeIsMode(CoD.SESSIONMODE_OFFLINE) == true
			if f12_local2 or f12_local3 then
				CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_RESTART_LEVEL_CAPS"), "openRestartGamePopup")
			end
		end
		CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_OPTIONS_CAPS"), "open_options")
	else
		local f12_local2 = UIExpression.Team(f12_arg0, "name")
		if f12_local2 ~= "TEAM_SPECTATOR" and CoD.IsWagerMode() == false then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MPUI_CHOOSE_CLASS_BUTTON_CAPS"), "open_chooseClass", CoD.Class.DisableChooseClass())
		end
		if Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH) == false and Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == false and UIExpression.IsVisibilityBitSet(f12_arg0, CoD.BIT_ROUND_END_KILLCAM) == 0 and UIExpression.IsVisibilityBitSet(f12_arg0, CoD.BIT_FINAL_KILLCAM) == 0 and CoD.IsGametypeTeamBased() == true then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MPUI_CHANGE_TEAM_BUTTON_CAPS"), "open_chooseTeam", CoD.Class.DisableChooseTeam())
		end
		if CoD.isWIIU then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_CONTROLLER_SETTINGS_CAPS"), "open_controls")
		end
		CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_OPTIONS_CAPS"), "open_options")
	end
	if CoD.canLeaveGame(f12_arg0) then
		if not CoD.isRankedGame() and CoD.isHost() then
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_END_GAME_CAPS"), "open_endGamePopup")
		else
			CoD.Class.AddButton(f12_arg1, Engine.Localize("MENU_LEAVE_GAME_CAPS"), "open_endGamePopup")
		end
	end
	if not f12_arg1:restoreState() then
		f12_arg1.buttonList:processEvent({
			name = "gain_focus_skip_disabled"
		})
	end
end
LUI.createMenu.class = function (f13_arg0)
	local f13_local0 = "MPUI_PAUSE_MENU"
	if CoD.isZombie == true then
		f13_local0 = "MENU_ZOMBIES_CAPS"
	end
	if CoD.isWIIU then
		LUI.roots.UIRootDrc:processEvent({
			name = "collapse_drc_dead_zones_button"
		})
	end
	local f13_local1 = UIExpression.ToUpper(nil, Engine.Localize(f13_local0))
	local f13_local2 = CoD.InGameMenu.New("class", f13_arg0, f13_local1)
	local f13_local3 = not Engine.SessionModeIsMode(CoD.SESSIONMODE_OFFLINE) and not Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK)
	if UIExpression.IsInGame() == 1 and Engine.IsSplitscreen() == true then
		f13_local2:sizeToSafeArea(f13_arg0)
		f13_local2:updateTitleForSplitscreen()
		f13_local2:updateButtonPromptBarsForSplitscreen()
	end
	Engine.PlaySound("uin_main_pause")
	f13_local2:addButtonPrompts()
	CoD.Class.PrepareClassButtonList(f13_arg0, f13_local2)
	f13_local2:registerEventHandler("open_chooseClass", CoD.Class.ChooseClassButtonPressed)
	f13_local2:registerEventHandler("open_chooseTeam", CoD.Class.ChooseTeamButtonPressed)
	if CoD.isWIIU then
		LUI.roots["UIRoot" .. f13_arg0].ingameClassMenu = f13_local2
		f13_local2:registerEventHandler("button_prompt_back", function (f14_arg0, f14_arg1)
			LUI.roots["UIRoot" .. f14_arg1.controller].ingameClassMenu = nil
			CoD.InGameMenu.BackButtonPressed(f14_arg0, f14_arg1)
		end)
	end
	if CoD.isWIIU then
		if UIExpression.IsGuest(f13_arg0) == 0 and f13_local3 then
			f13_local2:addFriendsButton()
			f13_local2:registerEventHandler("open_friends_menu", CoD.Class.ButtonPromptFriendsMenu)
			f13_local2:registerEventHandler("button_prompt_friends", function (f15_arg0, f15_arg1)
				local f15_local0 = LUI.roots.UIRootDrc
				if f15_local0 and f15_local0.friendsButton and not f15_local0.friendsButton.m_down then
					f15_local0:processEvent({
						name = "press_view_panel_button",
						buttonName = "friends"
					})
				else
					CoD.Class.ButtonPromptFriendsMenu(f15_arg0, f15_arg1)
				end
			end)
		end
		f13_local2:registerEventHandler("open_controls", CoD.Class.ControlsButtonPressed)
	end
	if f13_local3 and (CoD.isXBOX or CoD.isPS3 or CoD.isPC) and UIExpression.IsGuest(f13_arg0) == 0 and (not CoD.isPS3 or UIExpression.IsSubUser(f13_arg0) ~= 1) and Engine.IsSplitscreen() == false then
		f13_local2:addFriendsButton()
		f13_local2:registerEventHandler("button_prompt_friends", CoD.Class.ButtonPromptFriendsMenu)
	end
	f13_local2:registerEventHandler("open_options", CoD.Class.OptionsButtonPressed)
	f13_local2:registerEventHandler("open_endGamePopup", CoD.Class.EndGameButtonPressed)
	if CoD.isZombie == true then
		f13_local2:registerEventHandler("soloResumeGame", CoD.Class.ResumeGameButtonPressed)
		f13_local2:registerEventHandler("openRestartGamePopup", CoD.Class.RestartGameButtonPressed)
	end
	local f13_local4 = UIExpression.TableLookup(f13_arg0, UIExpression.GetCurrentMapTableName(), 0, UIExpression.DvarString(nil, "mapname"), 3)
	local f13_local5 = 300
	local f13_local6 = f13_local5
	local f13_local7 = 0
	local f13_local8 = 4
	local f13_local9 = Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN)
	local f13_local10 = CoD.SplitscreenMultiplier
	if f13_local9 then
		f13_local10 = 1.8
		f13_local5 = 280
		f13_local6 = f13_local5
	end
	local f13_local11 = CoD.SplitscreenScaler.new(nil, f13_local10)
	f13_local11:setLeftRight(false, true, 0, 0)
	f13_local11:setTopBottom(true, true, CoD.Menu.TitleHeight, -CoD.Menu.TitleHeight)
	f13_local2:addElement(f13_local11)
	if CoD.isZombie == false and not Engine.IsShoutcaster(f13_arg0) then
		local f13_local12 = 0
		if Engine.IsSplitscreen() then
			f13_local12 = 130
		end
		local f13_local13 = LUI.UIText.new()
		f13_local13:setLeftRight(false, true, f13_local7 - f13_local5, f13_local7)
		f13_local13:setTopBottom(true, false, f13_local12, f13_local12 + CoD.textSize.Condensed)
		f13_local13:setFont(CoD.fonts.Condensed)
		f13_local13:setAlignment(LUI.Alignment.Left)
		f13_local13:setRGB(CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b)
		f13_local13:setText(Engine.Localize(f13_local4 .. "_CAPS"))
		f13_local11:addElement(f13_local13)
		local f13_local14 = f13_local12 + CoD.textSize.Condensed
		if not Engine.IsSplitscreen() then
			local f13_local15 = LUI.UIText.new()
			f13_local15:setLeftRight(false, true, f13_local7 - f13_local5, f13_local7)
			f13_local15:setTopBottom(true, false, f13_local14, f13_local14 + CoD.textSize.Default)
			f13_local15:setFont(CoD.fonts.Default)
			f13_local15:setAlignment(LUI.Alignment.Left)
			f13_local15:setText(Engine.Localize(f13_local4 .. "_LOC"))
			f13_local11:addElement(f13_local15)
		end
		local f13_local15 = f13_local14 + CoD.textSize.Default
		if Engine.IsSplitscreen() then
			f13_local15 = f13_local15 - 50
		end
		local f13_local16 = {
			leftAnchor = false,
			rightAnchor = true,
			left = f13_local7 - f13_local5,
			right = f13_local7,
			topAnchor = true,
			bottomAnchor = false,
			top = f13_local15,
			bottom = f13_local15 + f13_local6
		}
		CoD.Compass.AddInGameMap(f13_local11, f13_arg0, f13_local16)
		local f13_local17 = f13_local15 + f13_local6
		if f13_local9 then
			f13_local17 = f13_local17 - 25
		end
		local f13_local18 = LUI.UIText.new()
		f13_local18:setLeftRight(false, true, f13_local7 - f13_local5, f13_local7)
		f13_local18:setTopBottom(true, false, f13_local17, f13_local17 + CoD.textSize.Condensed)
		f13_local18:setFont(CoD.fonts.Condensed)
		f13_local18:setAlignment(LUI.Alignment.Left)
		f13_local18:setText(UIExpression.GametypeName())
		f13_local18:setRGB(CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b)
		f13_local11:addElement(f13_local18)
		if not Engine.IsSplitscreen() then
			local f13_local19 = f13_local17 + CoD.textSize.Condensed
			local f13_local20 = LUI.UIText.new()
			f13_local20:setLeftRight(false, true, f13_local7 - f13_local5, f13_local7)
			f13_local20:setTopBottom(true, false, f13_local19, f13_local19 + CoD.textSize.Default)
			f13_local20:setFont(CoD.fonts.Default)
			f13_local20:setAlignment(LUI.Alignment.Left)
			f13_local20:setText(UIExpression.GametypeDescription())
			f13_local11:addElement(f13_local20)
		end
	end
	if CoD.isZombie == false and not Engine.IsShoutcaster(f13_arg0) and UIExpression.IsGuest(f13_arg0) == 0 and Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH) == true and Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == false and not Engine.IsSplitscreen() and CoD.CanRankUp(f13_arg0) == true then
		local f13_local12 = 0
		local f13_local13 = CoD.Menu.Width - f13_local12
		local f13_local14 = 40
		local f13_local15 = -10 - CoD.ButtonPrompt.Height
		local f13_local16 = LUI.UIElement.new()
		f13_local16:setLeftRight(false, false, f13_local12 + -(f13_local13 / 2), f13_local12 + f13_local13 / 2)
		f13_local16:setTopBottom(false, true, f13_local15 - f13_local14, f13_local15)
		f13_local2:addElement(f13_local16)
		local f13_local17 = LUI.UIImage.new()
		f13_local17:setLeftRight(true, true, 1, -1)
		f13_local17:setTopBottom(true, true, 1, -1)
		f13_local17:setRGB(0, 0, 0)
		f13_local17:setAlpha(0.6)
		f13_local16:addElement(f13_local17)
		f13_local16.border = CoD.Border.new(1, 1, 1, 1, 0.1)
		f13_local16:addElement(f13_local16.border)
		local f13_local18 = 10
		local f13_local19 = CoD.XPBar.New(nil, f13_arg0, f13_local13 - f13_local18 * 2)
		f13_local19:setLeftRight(true, true, f13_local18, -f13_local18)
		f13_local19:setTopBottom(true, true, 0, 0)
		f13_local16:addElement(f13_local19)
		f13_local19:processEvent({
			name = "animate_xp_bar",
			duration = 0
		})
	end
	return f13_local2
end
