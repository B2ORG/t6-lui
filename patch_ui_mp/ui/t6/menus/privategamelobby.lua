require("T6.DualButtonPrompt")
require("T6.GameLobby")
require("T6.MapInfoImage")
require("T6.MapVoter")
require("T6.Menus.CustomClassGameOptions")
require("T6.Menus.EditDefaultClasses")
require("T6.Menus.EditGameOptionsPopup")
require("T6.Menus.EditGeneralOptionsMenu")
require("T6.Menus.EditModeSpecificOptionsMenu")
require("T6.Menus.ViewGameOptionsPopup")
CoD.PrivateGameLobby = {}
CoD.PrivateGameLobby.DefaultSetupGameFlyoutLeft = 140
require("T6.Menus.PrivateGameLobby_Project")
function CoD.PrivateGameLobby.UpdateButtonPaneButtonVisibility(f1_arg0)
	if f1_arg0 == nil or f1_arg0.body == nil then
		return
	end
	if f1_arg0.body.mapInfoImage ~= nil then
		f1_arg0.body.mapInfoImage:update(Dvar.ui_mapname:get(), Dvar.ui_gametype:get())
	end
end
function CoD.PrivateGameLobby.UpdateHostButtons(f2_arg0)
	f2_arg0:processEvent({
		name = "button_update"
	})
end
function CoD.PrivateGameLobby.Button_UpdateHostButton(f3_arg0)
	if Engine.PartyHostIsReadyToStart() == true then
		f3_arg0:disable()
	else
		f3_arg0:enable()
	end
end
function CoD.PrivateGameLobby.ShouldDisableStartButton_Zombie(f4_arg0, f4_arg1)
	local f4_local0 = false
	local f4_local1 = UIExpression.DvarString(nil, "ui_gametype")
	local f4_local2 = Engine.PartyGetPlayerCount()
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true and f4_local2 > 2 then
		if Dvar.r_dualPlayEnable:get() == true then
			f4_local0 = true
			f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_DUALVIEW_DISABLED_DESC", CoD.Zombie.GameTypeGroups[f4_local1].maxPlayers)
		elseif Dvar.r_stereo3DOn:get() == true then
			f4_local0 = true
			f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_STEREOSCOPIC3D_DISABLED_DESC", CoD.Zombie.GameTypeGroups[f4_local1].maxPlayers)
		else
			f4_arg0.hintText = Engine.Localize("MPUI_START_MATCH_DESC")
		end
		if f4_local0 == true then
			return f4_local0
		end
	end
	if f4_local1 == CoD.Zombie.GAMETYPE_ZGRIEF then
		local f4_local3 = Engine.PartyGetTeamMemberCount(CoD.TEAM_ALLIES)
		local f4_local4 = Engine.PartyGetTeamMemberCount(CoD.TEAM_AXIS)
		if CoD.Zombie.GameTypeGroups[f4_local1].maxTeamPlayers < f4_local3 or CoD.Zombie.GameTypeGroups[f4_local1].maxTeamPlayers < f4_local4 then
			f4_local0 = true
			f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_MAX_TEAM_PLAYERS_DESC", CoD.Zombie.GameTypeGroups[f4_local1].maxTeamPlayers)
		elseif f4_local3 < CoD.Zombie.GameTypeGroups[f4_local1].minTeamPlayers or f4_local4 < CoD.Zombie.GameTypeGroups[f4_local1].minTeamPlayers then
			f4_local0 = true
			f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_MIN_TEAM_PLAYERS_DESC")
		else
			f4_arg0.hintText = Engine.Localize("MPUI_START_MATCH_DESC")
		end
	elseif CoD.Zombie.GameTypeGroups[f4_local1].maxPlayers < f4_local2 then
		f4_local0 = true
		f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_MAX_TOTAL_PLAYERS_DESC", CoD.Zombie.GameTypeGroups[f4_local1].maxPlayers)
	elseif f4_local2 < CoD.Zombie.GameTypeGroups[f4_local1].minPlayers then
		f4_local0 = true
		f4_arg0.hintText = Engine.Localize("ZMUI_START_MATCH_MIN_TOTAL_PLAYERS_DESC", CoD.Zombie.GameTypeGroups[f4_local1].minPlayers)
	else
		f4_arg0.hintText = Engine.Localize("MPUI_START_MATCH_DESC")
	end
	return f4_local0
end
function CoD.PrivateGameLobby.Button_GameLobbyUpdate(f5_arg0, f5_arg1)
	local f5_local0 = Engine.PartyHostIsReadyToStart()
	local f5_local1 = Engine.DoesPartyHaveDLCForMap(Dvar.ui_mapname:get())
	if CoD.isZombie == true then
		f5_local0 = f5_local0 or not f5_local1 or CoD.PrivateGameLobby.ShouldDisableStartButton_Zombie(f5_arg0, f5_arg1)
	elseif not f5_local0 then
		f5_local0 = not f5_local1
	end
	if f5_local0 == true then
		f5_arg0:disable()
	else
		f5_arg0:enable()
	end
	if UIExpression.PrivatePartyHost() == 1 and (Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) or Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH)) then
		Engine.Exec(f5_arg1.controller, "getLatestWAD")
	end
	f5_arg0:dispatchEventToChildren(f5_arg1)
end
function CoD.PrivateGameLobby.IsHost(f6_arg0, f6_arg1)
	if UIExpression.InLobby(f6_arg1) ~= 1 then
		return true
	end
	if UIExpression.GameHost(f6_arg1) == 1 then
		return true
	end
	return false
end
function CoD.PrivateGameLobby.Button_StartMatchCanceled(f7_arg0, f7_arg1)
	f7_arg0:enable()
	if f7_arg0.checkGameTimer then
		f7_arg0.checkGameTimer:close()
		f7_arg0.checkGameTimer = nil
	end
end
function CoD.PrivateGameLobby.IsGameValid(f8_arg0, f8_arg1)
	local f8_local0 = false
	if CoD.isZombie then
		f8_local0 = CoD.PrivateGameLobby.ShouldDisableStartButton_Zombie({})
	end
	if f8_local0 then
		f8_arg0:dispatchEventToParent({
			name = "cancel_start_game"
		})
	end
end
function CoD.PrivateGameLobby.PopulateButtons(f9_arg0)
	if f9_arg0.body == nil then
		return
	end
	f9_arg0.body.buttonList:removeAllButtons()
	f9_arg0.body.widestButtonTextWidth = CoD.PrivateGameLobby.DefaultSetupGameFlyoutLeft
	local f9_local0 = CoD.PrivateGameLobby.IsHost(f9_arg0, f9_arg0.panelManager.m_ownerController)
	if f9_local0 == true then
		f9_arg0.body.startMatchButton = f9_arg0.body.buttonList:addButton(Engine.Localize("MPUI_START_MATCH_CAPS"))
		f9_arg0.body.startMatchButton.hintText = Engine.Localize("MPUI_START_MATCH_DESC")
		f9_arg0.body.startMatchButton:registerEventHandler("button_action", CoD.PrivateGameLobby.Button_StartMatch)
		f9_arg0.body.startMatchButton:registerEventHandler("start_game", f9_arg0.body.startMatchButton.disable)
		f9_arg0.body.startMatchButton:registerEventHandler("cancel_start_game", CoD.PrivateGameLobby.Button_StartMatchCanceled)
		f9_arg0.body.startMatchButton:registerEventHandler("gamelobby_update", CoD.PrivateGameLobby.Button_GameLobbyUpdate)
		f9_arg0.body.startMatchButton:registerEventHandler("check_game_is_valid", CoD.PrivateGameLobby.IsGameValid)
		f9_arg0.body.gameModeInfo = CoD.Lobby.CreateInfoPane()
		f9_arg0.defaultFocusButton = f9_arg0.body.startMatchButton
		local f9_local1 = Engine.DoesPartyHaveDLCForMap(Dvar.ui_mapname:get())
		if Engine.PartyHostIsReadyToStart() == true or f9_local1 ~= true then
			f9_arg0.body.startMatchButton:disable()
		else
			f9_arg0.body.startMatchButton:enable()
		end
	end
	CoD.PrivateGameLobby.PopulateButtons_Project(f9_arg0, f9_local0)
	if f9_local0 == false then
		f9_arg0.defaultFocusButton = f9_arg0.body.createAClassButton
	end
	CoD.PrivateGameLobby.UpdateHostButtons(f9_arg0)
	if f9_arg0.body.mapInfoImage ~= nil then
		f9_arg0.body.mapInfoImage:close()
	end
	local f9_local1 = 0
	local f9_local2 = 350 - CoD.CoD9Button.Height - f9_local1
	local f9_local3 = f9_local2 / CoD.MapInfoImage.AspectRatio
	f9_arg0.body.mapInfoImage = CoD.MapInfoImage.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f9_local2,
		topAnchor = false,
		bottomAnchor = true,
		top = -f9_local3 - CoD.ButtonPrompt.Height - 15,
		bottom = -CoD.ButtonPrompt.Height - 15
	})
	f9_arg0.body.mapInfoImage:setPriority(200)
	f9_arg0.body.mapInfoImage.controller = f9_arg0.controller
	f9_arg0.body:addElement(f9_arg0.body.mapInfoImage)
	CoD.PrivateGameLobby.AddDLCWarning(f9_arg0, f9_local0)
	CoD.GameLobby.PopulateButtons(f9_arg0, f9_local3)
	if not CoD.isZombie and not f9_arg0:restoreState() and CoD.useController == true and f9_arg0.defaultFocusButton ~= nil then
		f9_arg0.defaultFocusButton:processEvent({
			name = "gain_focus"
		})
	end
	CoD.PrivateGameLobby.UpdateButtonPaneButtonVisibility(f9_arg0)
end
function CoD.PrivateGameLobby.AddDLCWarning(f10_arg0, f10_arg1)
	if f10_arg0.body.mapInfoImage.dlcWarningContainer ~= nil then
		f10_arg0.body.mapInfoImage.dlcWarningContainer:close()
		f10_arg0.body.mapInfoImage.dlcWarningContainer = nil
	end
	local f10_local0 = 40
	local f10_local1 = LUI.UIElement.new()
	if CoD.isZombie == true then
		f10_local1:setLeftRight(true, false, CoD.MapInfoImage.MapImageLeft * 2, CoD.MapInfoImage.MapImageWidth - 2)
		f10_local1:setTopBottom(false, true, CoD.MapInfoImage.MapImageBottom - CoD.MapInfoImage.MapImageHeight + 6, CoD.MapInfoImage.MapImageBottom + f10_local0)
	else
		f10_local1:setLeftRight(true, false, CoD.MapInfoImage.MapImageLeft, CoD.MapInfoImage.MapImageLeft + CoD.MapInfoImage.MapImageWidth)
		f10_local1:setTopBottom(false, true, CoD.MapInfoImage.MapImageBottom - CoD.MapInfoImage.MapImageHeight, CoD.MapInfoImage.MapImageBottom)
	end
	f10_local1:setAlpha(0)
	f10_arg0.body.mapInfoImage:addElement(f10_local1)
	f10_arg0.body.mapInfoImage.dlcWarningContainer = f10_local1
	f10_local1.warningBG = LUI.UIImage.new()
	f10_local1.warningBG:setLeftRight(true, true, 0, 0)
	f10_local1.warningBG:setTopBottom(true, true, 0, 0)
	f10_local1.warningBG:setRGB(0, 0, 0)
	f10_local1.warningBG:setAlpha(0.8)
	f10_local1:addElement(f10_local1.warningBG)
	local f10_local2 = 32
	local f10_local3 = 5
	local f10_local4 = 30
	local f10_local5 = 5
	f10_local1.warningIcon = LUI.UIImage.new()
	f10_local1.warningIcon:setLeftRight(false, false, -f10_local2 / 2, f10_local2 / 2)
	f10_local1.warningIcon:setTopBottom(true, false, f10_local4, f10_local4 + f10_local2)
	f10_local1.warningIcon:setImage(RegisterMaterial("cac_restricted"))
	f10_local1:addElement(f10_local1.warningIcon)
	f10_local4 = f10_local4 + f10_local2
	local f10_local6 = "Default"
	local f10_local7 = CoD.fonts[f10_local6]
	local f10_local8 = CoD.textSize[f10_local6]
	f10_local1.warningLabel = LUI.UIText.new()
	f10_local1.warningLabel:setLeftRight(true, true, f10_local5, -f10_local5)
	f10_local1.warningLabel:setTopBottom(true, false, f10_local4, f10_local4 + f10_local8)
	f10_local1.warningLabel:setFont(f10_local7)
	f10_local1.warningLabel:setRGB(CoD.red.r, CoD.red.g, CoD.red.b)
	f10_local1.warningLabel:setAlignment(LUI.Alignment.Center)
	f10_local1:addElement(f10_local1.warningLabel)
	local f10_local9 = Dvar.ui_mapname:get()
	local f10_local10 = Engine.DoesPartyHaveDLCForMap(f10_local9)
	local f10_local11 = ""
	if f10_local10 == false and Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		f10_local1:setAlpha(1)
		if Engine.GameModeIsMode(CoD.GAMEMODE_THEATER) then
			f10_local11 = Engine.Localize("MPUI_DLC_WARNING_PARTY_MISSING_MAP_PACK_THEATER")
		else
			f10_local11 = Engine.Localize("MPUI_DLC_WARNING_PARTY_MISSING_MAP_PACK")
		end
	else
		f10_local1:setAlpha(0)
	end
	f10_local1.warningLabel:setText(f10_local11)
end
function CoD.PrivateGameLobby.AddSetupGameFlyout(f11_arg0)
	local f11_local0 = f11_arg0.body.widestButtonTextWidth + 10
	local f11_local1 = CoD.Menu.TitleHeight + CoD.CoD9Button.Height * 1 + 2
	local f11_local2 = CoD.CoD9Button.Height * 5
	local f11_local3 = CoD.ButtonList.DefaultWidth - 20
	f11_arg0.body.setupGameFlyoutBG = LUI.UIImage.new()
	f11_arg0.body.setupGameFlyoutBG:setLeftRight(true, false, -4, f11_local0)
	f11_arg0.body.setupGameFlyoutBG:setTopBottom(true, false, f11_local1, f11_local1 + CoD.CoD9Button.Height)
	f11_arg0.body.setupGameFlyoutBG:setRGB(0, 0, 0)
	f11_arg0.body.setupGameFlyoutBG:setAlpha(0.8)
	f11_arg0.body.setupGameFlyoutBG:setPriority(-100)
	f11_arg0.body:addElement(f11_arg0.body.setupGameFlyoutBG)
	f11_arg0.body.setupGameFlyoutContainer = LUI.UIElement.new()
	f11_arg0.body.setupGameFlyoutContainer:setLeftRight(true, false, f11_local0, f11_local0 + f11_local3)
	f11_arg0.body.setupGameFlyoutContainer:setTopBottom(true, false, f11_local1, f11_local1 + f11_local2)
	f11_arg0.body.setupGameFlyoutContainer:setPriority(1000)
	f11_arg0.body:addElement(f11_arg0.body.setupGameFlyoutContainer)
	local f11_local4 = LUI.UIImage.new()
	f11_local4:setLeftRight(true, true, 0, 0)
	f11_local4:setTopBottom(true, true, 0, 0)
	f11_local4:setRGB(0, 0, 0)
	f11_local4:setAlpha(0.8)
	f11_arg0.body.setupGameFlyoutContainer:addElement(f11_local4)
	f11_arg0.body.setupGameFlyoutContainer.buttonList = CoD.ButtonList.new()
	f11_arg0.body.setupGameFlyoutContainer.buttonList:setLeftRight(true, true, 4, 0)
	f11_arg0.body.setupGameFlyoutContainer.buttonList:setTopBottom(true, true, 0, 0)
	f11_arg0.body.setupGameFlyoutContainer:addElement(f11_arg0.body.setupGameFlyoutContainer.buttonList)
	if CoD.useMouse then
		f11_arg0.body.setupGameFlyoutContainer.buttonList:setHandleMouseButton(true)
		f11_arg0.body.setupGameFlyoutContainer.buttonList:registerEventHandler("leftmouseup_outside", CoD.MainMenu.FlyoutBack)
	end
	CoD.PrivateGameLobby.PopulateFlyoutButtons_Project_Multiplayer(f11_arg0)
end
function CoD.PrivateGameLobby.RemoveSetupGameFlyout(f12_arg0)
	if f12_arg0.body.setupGameFlyoutBG ~= nil then
		f12_arg0.body.setupGameFlyoutBG:close()
		f12_arg0.body.setupGameFlyoutBG = nil
	end
	if f12_arg0.body.setupGameFlyoutContainer ~= nil then
		f12_arg0.body.setupGameFlyoutContainer:close()
		f12_arg0.body.setupGameFlyoutContainer = nil
	end
end
function CoD.PrivateGameLobby.ButtonListButtonGainFocus(f13_arg0, f13_arg1)
	f13_arg0:dispatchEventToParent({
		name = "add_party_privacy_button"
	})
	CoD.Lobby.ButtonListButtonGainFocus(f13_arg0, f13_arg1)
end
function CoD.PrivateGameLobby.ButtonListAddButton(f14_arg0, f14_arg1, f14_arg2, f14_arg3)
	local f14_local0 = CoD.Lobby.ButtonListAddButton(f14_arg0, f14_arg1, f14_arg2, f14_arg3)
	f14_local0:registerEventHandler("gain_focus", CoD.PrivateGameLobby.ButtonListButtonGainFocus)
	return f14_local0
end
function CoD.PrivateGameLobby.AddButtonPaneElements(f15_arg0)
	CoD.LobbyPanes.addButtonPaneElements(f15_arg0)
	f15_arg0.body.buttonList.addButton = CoD.PrivateGameLobby.ButtonListAddButton
end
function CoD.PrivateGameLobby.PopulateButtonPaneElements(f16_arg0)
	CoD.PrivateGameLobby.PopulateButtons(f16_arg0)
end
function CoD.PrivateGameLobby.PopulateButtonPrompts(f17_arg0)
	if f17_arg0.friendsButton ~= nil then
		f17_arg0.friendsButton:close()
		f17_arg0.friendsButton = nil
	end
	if f17_arg0.partyPrivacyButton ~= nil then
		f17_arg0.partyPrivacyButton:close()
		f17_arg0.partyPrivacyButton = nil
	end
	if UIExpression.SessionMode_IsSystemlinkGame() == 0 and Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		f17_arg0:addFriendsButton()
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_THEATER) == false then
		CoD.PrivateGameLobby.PopulateButtonPrompts_Project(f17_arg0)
	end
	if UIExpression.SessionMode_IsSystemlinkGame() == 0 then
		f17_arg0:addPartyPrivacyButton()
		f17_arg0:addNATType()
	end
end
function CoD.PrivateGameLobby.AddLobbyPaneElements(f18_arg0, f18_arg1, f18_arg2)
	if f18_arg2 == nil then
		f18_arg2 = UIExpression.DvarInt(controller, "party_maxlocalplayers_privatematch")
	end
	CoD.LobbyPanes.addLobbyPaneElements(f18_arg0, f18_arg1, f18_arg2)
end
function CoD.PrivateGameLobby.GameLobbyUpdate(f19_arg0, f19_arg1)
	CoD.PrivateGameLobby.PopulateButtonPrompts(f19_arg0)
	f19_arg0:dispatchEventToChildren(f19_arg1)
end
local function f0_local0__l_e_Z_e_y_i_r()
	if Engine.GameModeIsMode(CoD.GAMEMODE_THEATER) then
		return
	end
	local f20_local0 = Dvar.ui_mapname:get()
	local f20_local1 = true
	if f20_local0 == "" then
		f20_local1 = false
	end
	if not Engine.IsMapValid(f20_local0) then
		f20_local1 = false
	end
	if not f20_local1 then
		f20_local0 = CoD.GetDefaultMap(nil)
		Dvar.ui_mapname:set(f20_local0)
		if CoD.isZombie then
			local f20_local2, f20_local3 = CoD.GetDefaultMapStartLocationGameType_Zombie(nil)
			Dvar.ui_gametype:set(f20_local3)
			Dvar.ui_zm_mapstartlocation:set(f20_local2)
		end
	end
end
local function f0_local1__v_d_b_b_e_c_r()
	if CoD.isZombie then
		return
	end
	local f21_local0 = UIExpression.DvarString(nil, "ui_gametype")
	local f21_local1 = Engine.GetGametypesBase()
	local f21_local2 = false
	for f21_local6, f21_local7 in pairs(f21_local1) do
		if f21_local7.gametype == f21_local0 then
			f21_local2 = true
			break
		end
	end
	if f21_local2 == false then
		Dvar.ui_gametype:set("tdm")
	end
end
function CoD.PrivateGameLobby.UpdateHost(f22_arg0, f22_arg1)
	local f22_local0 = f22_arg1.isHost
	if f22_local0 ~= f22_arg0.wasHost then
		f22_arg0.wasHost = f22_local0
		f22_arg0:saveState()
		f0_local0__l_e_Z_e_y_i_r()
		f0_local1__v_d_b_b_e_c_r()
		f22_arg0.populateButtons(f22_arg0.buttonPane)
		f22_arg0.populateButtonPrompts(f22_arg0)
	end
end
function CoD.PrivateGameLobby.UpdateButtons(f23_arg0, f23_arg1)
	f23_arg0:saveState()
	f23_arg0.populateButtons(f23_arg0.buttonPane)
	f23_arg0.populateButtonPrompts(f23_arg0)
	f23_arg0:dispatchEventToChildren(f23_arg1)
end
function CoD.PrivateGameLobby.GameTypeEvent(f24_arg0, f24_arg1)
	f24_arg0.populateButtonPrompts(f24_arg0)
	if CoD.isZombie and not Engine.GameModeIsMode(CoD.GAMEMODE_THEATER) then
		CoD.GameMapZombie.SwitchToMapDirect(2, true, 0)
	end
	if f24_arg0.buttonPane.body ~= nil and f24_arg1.isModified ~= nil then
		f24_arg0.buttonPane.body.mapInfoImage:setModifiedCustomGame(f24_arg1.isModified)
		Engine.SetDvar("bot_friends", 0)
		Engine.SetDvar("bot_enemies", 0)
		Engine.SetDvar("bot_difficulty", 1)
		Engine.SystemNeedsUpdate(nil, "game_options")
		Engine.SystemNeedsUpdate(nil, "lobby")
	end
	f24_arg0:dispatchEventToChildren(f24_arg1)
end
function CoD.PrivateGameLobby.ButtonBack(f25_arg0, f25_arg1)
	if not CoD.isPS3 and UIExpression.IsPrimaryLocalClient(f25_arg1.controller) == 0 then
		Engine.Exec(f25_arg1.controller, "signclientout")
		f25_arg0:processEvent({
			name = "controller_backed_out"
		})
		return
	end
	if CoD.Lobby.OpenSignOutPopup(f25_arg0, f25_arg1) == true then
		return
	end
	if not f25_arg0.m_inputDisabled then
		if Engine.PartyHostIsReadyToStart() then
			CoD.PrivateGameLobby.CancelStartGame(f25_arg0, f25_arg1)
		else
			CoD.Lobby.ConfirmLeaveGameLobby(f25_arg0, {
				controller = f25_arg1.controller,
				leaveLobbyHandler = CoD.PrivateGameLobby.LeaveLobby
			})
		end
	end
end
function CoD.PrivateGameLobby.LeaveLobby(f26_arg0, f26_arg1)
	if Engine.IsLivestreamEnabled() then
		Engine.LivestreamDisable(f26_arg1.controller)
	end
	CoD.PrivateGameLobby.LeaveLobby_Project(f26_arg0, f26_arg1)
	if CoD.isMultiplayer then
		Engine.Exec(f26_arg1.controller, "party_updateActiveMenu")
	end
end
function CoD.PrivateGameLobby.Button_StartMatch(f27_arg0, f27_arg1)
	f27_arg0:dispatchEventToParent({
		name = "start_game",
		controller = f27_arg1.controller
	})
	if f27_arg0.checkGameTimer then
		f27_arg0.checkGameTimer:close()
		f27_arg0.checkGameTimer = nil
	end
	f27_arg0.checkGameTimer = LUI.UITimer.new(100, "check_game_is_valid", false)
	f27_arg0:addElement(f27_arg0.checkGameTimer)
end
function CoD.PrivateGameLobby.OpenChangeMap(f28_arg0, f28_arg1)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_MAP)
	f28_arg0:openPopup("ChangeMap", f28_arg1.controller)
	Engine.PlaySound("cac_screen_fade")
end
function CoD.PrivateGameLobby.OpenChangeGameMode(f29_arg0, f29_arg1)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_GAMETYPE)
	f29_arg0:openPopup("ChangeGameMode", f29_arg1.controller)
	Engine.PlaySound("cac_screen_fade")
end
function CoD.PrivateGameLobby.StartGame(f30_arg0, f30_arg1)
	if CoD.PrivateGameLobby.IsHost(f30_arg0, f30_arg1.controller) then
		if Engine.GetGametypeSetting("autoTeamBalance") == 1 then
			Engine.PartyHostReassignTeams()
		end
		Engine.PartyHostToggleStart()
	end
	CoD.PrivateGameLobby.UpdateHostButtons(f30_arg0)
	f30_arg0:registerEventHandler("button_prompt_back", CoD.PrivateGameLobby.CancelStartGame)
	f30_arg0:dispatchEventToChildren(f30_arg1)
end
function CoD.PrivateGameLobby.CancelStartGameClear(f31_arg0, f31_arg1)
	if Engine.PartyGetHostUIState() == CoD.PARTYHOST_STATE_COUNTDOWN_CANCELLED then
		Engine.PartyHostClearUIState()
	end
end
function CoD.PrivateGameLobby.CancelStartGame(f32_arg0, f32_arg1)
	if f32_arg0.checkGameTimer then
		f32_arg0.checkGameTimer:close()
		f32_arg0.checkGameTimer = nil
	end
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_COUNTDOWN_CANCELLED)
	local f32_local0 = Engine.PartyHostCancelStartMatch()
	if f32_local0 == true then
		CoD.PrivateGameLobby.UpdateHostButtons(f32_arg0)
		local f32_local1 = LUI.UITimer.new(1500, "cancel_start_game_clear", true)
		f32_arg0:addElement(f32_local1)
		f32_arg0:registerEventHandler("button_prompt_back", CoD.PrivateGameLobby.ButtonBack)
		f32_arg0:dispatchEventToChildren({
			name = "cancel_start_game"
		})
	end
end
function CoD.PrivateGameLobby.New(f33_arg0, f33_arg1)
	local f33_local0 = CoD.GameLobby.new(f33_arg0, f33_arg1, false, nil, nil, true)
	f33_local0.buttonPane.menuName = f33_arg0
	f33_local0.buttonPane.controller = f33_arg1
	f33_local0.addButtonPaneElements = CoD.PrivateGameLobby.AddButtonPaneElements
	f33_local0.populateButtonPaneElements = CoD.PrivateGameLobby.PopulateButtonPaneElements
	f33_local0.addLobbyPaneElements = CoD.PrivateGameLobby.AddLobbyPaneElements
	f33_local0.populateButtons = CoD.PrivateGameLobby.PopulateButtons
	f33_local0.populateButtonPrompts = CoD.PrivateGameLobby.PopulateButtonPrompts
	f33_local0:updatePanelFunctions()
	f33_local0:registerEventHandler("button_prompt_back", CoD.PrivateGameLobby.ButtonBack)
	f33_local0:registerEventHandler("party_update_host", CoD.PrivateGameLobby.UpdateHost)
	f33_local0:registerEventHandler("party_joined", CoD.PrivateGameLobby.UpdateButtons)
	f33_local0:registerEventHandler("start_game", CoD.PrivateGameLobby.StartGame)
	f33_local0:registerEventHandler("cancel_start_game", CoD.PrivateGameLobby.CancelStartGame)
	f33_local0:registerEventHandler("cancel_start_game_clear", CoD.PrivateGameLobby.CancelStartGameClear)
	f33_local0:registerEventHandler("game_options_update", CoD.PrivateGameLobby.GameTypeEvent)
	f33_local0:registerEventHandler("gametype_update", CoD.PrivateGameLobby.GameTypeEvent)
	f33_local0:registerEventHandler("gamelobby_update", CoD.PrivateGameLobby.GameLobbyUpdate)
	f33_local0:registerEventHandler("button_prompt_team_prev", CoD.PrivateGameLobby.ButtonPrompt_TeamPrev)
	f33_local0:registerEventHandler("button_prompt_team_next", CoD.PrivateGameLobby.ButtonPrompt_TeamNext)
	f33_local0:registerEventHandler("zombie_settings_update", CoD.PrivateGameLobby.ZombieGameSettingsUpdate)
	CoD.PrivateGameLobby.RegisterEventHandler_Project(f33_local0)
	f33_local0.lobbyPane.body.lobbyList:setSplitscreenSignInAllowed(true)
	if CoD.isZombie == true then
		local f33_local1 = Dvar.ui_gametype:get()
		Engine.SetGametype(f33_local1)
		Engine.PartySetMaxPlayerCount(CoD.Zombie.GameTypeGroups[f33_local1].maxPlayers)
	end
	f33_local0.populateButtons(f33_local0.buttonPane)
	f33_local0.populateButtonPrompts(f33_local0)
	f0_local0__l_e_Z_e_y_i_r()
	f0_local1__v_d_b_b_e_c_r()
	f33_local0.buttonPane.body.mapInfoImage:update(Dvar.ui_mapname:get(), Dvar.ui_gametype:get())
	if CoD.isZombie then
		local f33_local1 = CoD.PrivateGameLobby.IsHost(f33_local0, f33_arg1)
		if not f33_local1 and Engine.GameModeIsMode(CoD.GAMEMODE_THEATER) == false then
			Engine.SetDvar("party_readyPercentRequired", 0)
		end
	end
	return f33_local0
end
