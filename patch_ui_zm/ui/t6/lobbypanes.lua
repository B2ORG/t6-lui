require("T6.DisplayStatBox")
if CoD.isMultiplayer and not CoD.isZombie then
	require("T6.PlayerIdentity")
	require("T6.Menus.LeagueLeaderboard")
	require("T6.Menus.MiniIdentity")
end
CoD.LobbyPanes = {}
CoD.LobbyPanes.VoipOffset = 32
function CoD.LobbyPanes.addButtonPaneElements(f1_arg0)
	CoD.PanelManager.AddPanelElements(f1_arg0)
	f1_arg0.body.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.ButtonList.DefaultWidth,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.Menu.TitleHeight,
		bottom = 0,
		alpha = 1
	})
	f1_arg0.body.buttonList:registerAnimationState("disabled", {
		alpha = 0.5
	})
	f1_arg0.body.buttonList:setPriority(10)
	f1_arg0.body.buttonList.id = f1_arg0.id .. ".LobbyButtons"
	f1_arg0.body.buttonList.pane = f1_arg0
	f1_arg0.body.buttonList.addButton = CoD.Lobby.ButtonListAddButton
	f1_arg0.body.buttonList:registerEventHandler("gain_focus", CoD.Lobby.ButtonListGainFocus)
	f1_arg0.body.buttonList:registerEventHandler("lose_focus", CoD.Lobby.ButtonListLoseFocus)
	f1_arg0.body:addElement(f1_arg0.body.buttonList)
	f1_arg0:dispatchEventToParent({
		name = "add_select_button"
	})
end
function CoD.LobbyPanes.addLobbyPaneElements(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4)
	CoD.PanelManager.AddPanelElements(f2_arg0)
	if f2_arg1 ~= nil then
		f2_arg0.headerText = f2_arg1
	end
	if f2_arg2 ~= nil then
		f2_arg0.maxLocalPlayers = f2_arg2
	end
	if f2_arg3 ~= nil then
		f2_arg0.enableSearchingRows = f2_arg3
	end
	if f2_arg4 ~= nil then
		f2_arg0.showMissingDLC = f2_arg4
	end
	local f2_local0 = f2_arg0.m_ownerController
	local f2_local1 = {
		leftAnchor = true,
		rightAnchor = true,
		left = CoD.LobbyPanes.VoipOffset,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.Menu.TitleHeight,
		bottom = CoD.Menu.TitleHeight + 1000
	}
	f2_arg0.body.lobbyList = CoD.LobbyPlayerLists.New(f2_local1, f2_local0, f2_arg0.headerText, f2_arg0.id, f2_arg0.maxLocalPlayers, f2_arg0.enableSearchingRows, f2_arg0.showMissingDLC)
	f2_arg0.body.lobbyList.pane = f2_arg0
	f2_arg0.body:addElement(f2_arg0.body.lobbyList)
	if f2_arg0.splitscreenSignInAllowed == false then
		f2_arg0.body.lobbyList:setSplitscreenSignInAllowed(false)
	end
	f2_arg0:dispatchEventToParent({
		name = "add_select_button"
	})
end
function CoD.LobbyPanes.addOverviewPaneElements(f3_arg0)
	CoD.PanelManager.AddPanelElements(f3_arg0)
	f3_arg0:dispatchEventToParent({
		name = "add_select_button"
	})
end
function CoD.LobbyPanes.addStatsPaneElements(f4_arg0)
	CoD.PanelManager.AddPanelElements(f4_arg0)
	f4_arg0:dispatchEventToParent({
		name = "remove_select_button"
	})
end
function CoD.LobbyPanes.ButtonPaneSetFocus(f5_arg0)
	f5_arg0.body.buttonList:processEvent({
		name = "gain_focus"
	})
end
function CoD.LobbyPanes.LobbyPaneSetFocus(f6_arg0)
	CoD.LobbyPlayerLists.SetFocus(f6_arg0.body.lobbyList)
end
function CoD.LobbyPanes.OverviewPaneSetFocus(f7_arg0)
end
function CoD.LobbyPanes.StatsPaneSetFocus(f8_arg0)
end
function CoD.LobbyPanes.populateButtonPaneElements(f9_arg0)
end
function CoD.LobbyPanes.populateLobbyPaneElements(f10_arg0)
	CoD.Lobby.LobbyListUpdate(f10_arg0, Engine.GetPlayersInLobby())
end
function CoD.LobbyPanes.populateOverviewPaneElements(f11_arg0)
	if f11_arg0.body.overviewContainer ~= nil then
		f11_arg0.body.overviewContainer:removeAllChildren()
	end
	if f11_arg0.selectedPlayerXuid == nil then
		return
	end
	local f11_local0 = Engine.GetPlayerInfoByXuid(f11_arg0.controller, f11_arg0.selectedPlayerXuid)
	local f11_local1 = Engine.GetLeagueTeamInfo(f11_arg0.controller, f11_arg0.selectedLeagueTeamID)
	f11_local1.leagueTeamMemberCount = f11_arg0.leagueTeamMemberCount
	f11_arg0.body.overviewContainer = LUI.UIElement.new()
	f11_arg0.body.overviewContainer:setLeftRight(true, true, 0, 0)
	f11_arg0.body.overviewContainer:setTopBottom(true, true, CoD.Menu.TitleHeight, 0)
	f11_arg0.body:addElement(f11_arg0.body.overviewContainer)
	if CoD.isZombie == false then
		CoD.LobbyPanes.populateOverviewPaneElements_Multiplayer(f11_arg0, f11_local0, f11_local1)
	else
		CoD.LobbyPanes.populateOverviewPaneElements_Zombies(f11_arg0, f11_local0)
	end
end
function CoD.LobbyPanes.UpdateDirectionalAssistance(f12_arg0, f12_arg1, f12_arg2)
	local f12_local0 = 5
	local f12_local1 = CoD.textSize.Default
	local f12_local2, f12_local3, f12_local4, f12_local5 = GetTextDimensions(f12_arg1, CoD.fonts.Default, CoD.textSize.Default)
	f12_arg0.directionalAssistanceLabel:setText(f12_arg1)
	f12_arg0.leftArrow:setAlpha(0)
	f12_arg0.rightArrow:setAlpha(0)
	if f12_arg2 == LUI.Alignment.Left then
		f12_arg0.leftArrow:setLeftRight(false, false, -(f12_local4 / 2) - f12_local0, -(f12_local4 / 2) - f12_local0 - f12_local1)
		f12_arg0.leftArrow:setAlpha(1)
	elseif f12_arg2 == LUI.Alignment.Right then
		f12_arg0.rightArrow:setLeftRight(false, false, f12_local4 / 2 + f12_local0, f12_local4 / 2 + f12_local0 + f12_local1)
		f12_arg0.rightArrow:setAlpha(1)
	end
end
function CoD.LobbyPanes.OverviewSlideLeft(f13_arg0, f13_arg1)
	if f13_arg1.isCurrentPanel ~= nil and f13_arg1.isCurrentPanel == false then
		CoD.LobbyPanes.UpdateDirectionalAssistance(f13_arg0, Engine.Localize("MENU_CAREER_OVERVIEW"), LUI.Alignment.Right)
	end
end
function CoD.LobbyPanes.OverviewSlideRight(f14_arg0, f14_arg1)
	if f14_arg1.isCurrentPanel ~= nil and f14_arg1.isCurrentPanel == true then
		CoD.LobbyPanes.UpdateDirectionalAssistance(f14_arg0, Engine.Localize("MENU_LOBBY_LIST"), LUI.Alignment.Left)
	end
end
function CoD.LobbyPanes.populateOverviewPaneElements_Multiplayer(f15_arg0, f15_arg1, f15_arg2)
	local f15_local0 = 0
	local f15_local1 = 20
	local f15_local2 = CoD.Menu.Width / 2 - f15_local1 * 2
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		f15_arg0.titleText = Engine.Localize("MENU_X_LEAGUE_OVERVIEW", f15_arg0.selectedPlayerName)
	else
		f15_arg0.titleText = Engine.Localize("MENU_N_CAREER_OVERVIEW", f15_arg0.selectedPlayerName)
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == false then
		local f15_local3 = LUI.UIText.new()
		f15_local3:setLeftRight(true, false, f15_local1, f15_local1 + f15_local2)
		f15_local3:setTopBottom(true, false, f15_local0, f15_local0 + CoD.textSize.Default)
		f15_local3:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f15_local3:setAlpha(0.4)
		f15_local3:setFont(CoD.fonts.Default)
		f15_local3:setAlignment(LUI.Alignment.Left)
		f15_local3:setText(Engine.Localize("MENU_PLAYER_IDENTITY"))
		f15_arg0.body.overviewContainer:addElement(f15_local3)
	elseif f15_arg0.selectedPlayerShowTruePlayerInfo ~= false and f15_arg2.teamName then
		local f15_local3 = Engine.Localize("MENU_TEAM")
		local f15_local4 = LUI.UIText.new()
		f15_local4:setLeftRight(true, false, f15_local1, f15_local1 + f15_local2)
		f15_local4:setTopBottom(true, false, f15_local0, f15_local0 + CoD.textSize.Default)
		f15_local4:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f15_local4:setAlpha(0.4)
		f15_local4:setFont(CoD.fonts.Default)
		f15_local4:setAlignment(LUI.Alignment.Left)
		f15_local4:setText(f15_local3)
		f15_arg0.body.overviewContainer:addElement(f15_local4)
		local f15_local5, f15_local6, f15_local7, f15_local8 = GetTextDimensions(f15_local3, CoD.fonts.Default, CoD.textSize.Default)
		local f15_local9 = 5
		local f15_local10 = f15_local1 + f15_local7 + f15_local9
		local f15_local11 = LUI.UIText.new()
		f15_local11:setLeftRight(true, false, f15_local10, f15_local10 + f15_local2)
		f15_local11:setTopBottom(true, false, f15_local0, f15_local0 + CoD.textSize.Default)
		f15_local11:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f15_local11:setFont(CoD.fonts.Default)
		f15_local11:setAlignment(LUI.Alignment.Left)
		f15_local11:setText(f15_arg2.teamName)
		f15_arg0.body.overviewContainer:addElement(f15_local11)
	end
	f15_local0 = f15_local0 + CoD.textSize.Default
	local f15_local3 = CoD.PlayerIdentity.Default
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		f15_local3 = CoD.PlayerIdentity.League
	end
	local f15_local4 = not Engine.IsGameLobbyRunning() and f15_local3 ~= CoD.PlayerIdentity.League and UIExpression.GetXUID(controller) ~= f15_arg0.selectedPlayerXuid and f15_arg1.status ~= nil and f15_arg1.status ~= ""
	local f15_local5 = {
		leftAnchor = true,
		rightAnchor = false,
		left = f15_local1,
		right = f15_local1 + f15_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = f15_local0,
		bottom = 0
	}
	local f15_local6, f15_local7 = CoD.PlayerIdentity.New(f15_local5, f15_local2, f15_local3, f15_local4)
	f15_arg0.body.overviewContainer:addElement(f15_local6)
	f15_local6:update(f15_arg0.controller, f15_arg0.selectedPlayerShowTruePlayerInfo, f15_arg0.selectedPlayerXuid, f15_arg1, f15_arg2)
	f15_local0 = f15_local0 + f15_local7 + 15
	f15_arg0.body.overviewContainer.directionalAssistanceLabel = LUI.UIText.new()
	f15_arg0.body.overviewContainer.directionalAssistanceLabel:setLeftRight(true, true, 0, 0)
	f15_arg0.body.overviewContainer.directionalAssistanceLabel:setTopBottom(true, false, f15_local0, f15_local0 + CoD.textSize.Default)
	f15_arg0.body.overviewContainer.directionalAssistanceLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f15_arg0.body.overviewContainer.directionalAssistanceLabel:setFont(CoD.fonts.Default)
	f15_arg0.body.overviewContainer.directionalAssistanceLabel:setAlignment(LUI.Alignment.Center)
	f15_arg0.body.overviewContainer:addElement(f15_arg0.body.overviewContainer.directionalAssistanceLabel)
	local f15_local8 = CoD.textSize.Default
	f15_arg0.body.overviewContainer.leftArrow = LUI.UIImage.new()
	f15_arg0.body.overviewContainer.leftArrow:setLeftRight(false, false, 0, 0)
	f15_arg0.body.overviewContainer.leftArrow:setTopBottom(true, false, f15_local0, f15_local0 + f15_local8)
	f15_arg0.body.overviewContainer.leftArrow:setImage(RegisterMaterial("ui_arrow_right"))
	f15_arg0.body.overviewContainer.leftArrow:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f15_arg0.body.overviewContainer.leftArrow:setAlpha(0)
	f15_arg0.body.overviewContainer:addElement(f15_arg0.body.overviewContainer.leftArrow)
	f15_arg0.body.overviewContainer.rightArrow = LUI.UIImage.new()
	f15_arg0.body.overviewContainer.rightArrow:setLeftRight(false, false, 0, 0)
	f15_arg0.body.overviewContainer.rightArrow:setTopBottom(true, false, f15_local0, f15_local0 + f15_local8)
	f15_arg0.body.overviewContainer.rightArrow:setImage(RegisterMaterial("ui_arrow_right"))
	f15_arg0.body.overviewContainer.rightArrow:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f15_arg0.body.overviewContainer.rightArrow:setAlpha(0)
	f15_arg0.body.overviewContainer:addElement(f15_arg0.body.overviewContainer.rightArrow)
	local f15_local9 = Engine.Localize("MENU_CAREER_OVERVIEW")
	CoD.LobbyPanes.UpdateDirectionalAssistance(f15_arg0.body.overviewContainer, f15_local9, LUI.Alignment.Right)
	local f15_local10 = Engine.IsGameLobbyRunning()
	local f15_local11 = f15_local10 and Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH)
	local f15_local12 = f15_local10 and Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH)
	if CoD.isZombie == false and Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false and not f15_local11 and not f15_local12 then
		CoD.LobbyPanes.AddMissingDLCNames(f15_arg0, f15_arg1, f15_local1)
	end
	f15_arg0.body.overviewContainer:registerEventHandler("slide_left", CoD.LobbyPanes.OverviewSlideLeft)
	f15_arg0.body.overviewContainer:registerEventHandler("slide_right", CoD.LobbyPanes.OverviewSlideRight)
end
function CoD.LobbyPanes.populateOverviewPaneElements_Zombies(f16_arg0, f16_arg1)
	local f16_local0 = 200
	local f16_local1 = 200
	local f16_local2 = 25
	f16_arg0.body.emblemContainer = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f16_local0 / 2,
		right = f16_local0 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f16_local2,
		bottom = f16_local2 + f16_local1
	})
	f16_arg0.body.overviewContainer:addElement(f16_arg0.body.emblemContainer)
	f16_arg0.body.emblem = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	local f16_local3 = UIExpression.TableLookup(nil, CoD.rankIconTable, 0, f16_arg1.rank - 1, 3)
	if f16_arg1.daysPlayedInLast5Days == 5 then
		f16_local3 = UIExpression.TableLookup(nil, CoD.rankIconTable, 0, f16_arg1.rank - 1, 4)
	end
	if f16_local3 == "" then
		f16_local3 = "menu_zm_rank_1"
	end
	f16_arg0.body.emblem:setImage(RegisterMaterial(f16_local3))
	f16_arg0.body.emblemContainer:addElement(f16_arg0.body.emblem)
	local f16_local4 = 0.25
	local f16_local5 = f16_local0 + 50
	local f16_local6 = f16_local5 * f16_local4
	f16_arg0.body.backingContainer = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f16_local5 / 2,
		right = f16_local5 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f16_local2 + f16_local1,
		bottom = f16_local2 + f16_local1 + f16_local6
	})
	f16_arg0.body.overviewContainer:addElement(f16_arg0.body.backingContainer)
	local f16_local7 = RegisterMaterial("menu_zm_gamertag")
	f16_arg0.body.backing = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		material = f16_local7,
		alpha = 1
	})
	f16_arg0.body.backingContainer:addElement(f16_arg0.body.backing)
	local f16_local8 = CoD.textSize.Default
	local f16_local9 = ""
	if f16_arg1.clanTag ~= nil then
		f16_local9 = f16_arg1.clanTag
	end
	local f16_local10 = f16_arg0.selectedPlayerName
	if f16_arg1.name == nil then
		f16_local10 = f16_arg1.name
	end
	f16_arg0.body.gamerTag = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -1,
		right = 1,
		topAnchor = false,
		bottomAnchor = false,
		top = -f16_local8 / 2,
		bottom = f16_local8 / 2,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	f16_arg0.body.gamerTag:setText(CoD.getClanTag(f16_local9) .. f16_local10)
	f16_arg0.body.backingContainer:addElement(f16_arg0.body.gamerTag)
	local f16_local11 = 20
	f16_arg0.body.status = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f16_local5 / 2,
		right = f16_local5 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f16_local2 + f16_local1 + f16_local6 + f16_local11,
		bottom = f16_local2 + f16_local1 + f16_local6 + f16_local11 + f16_local8,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	local f16_local12 = ""
	if f16_arg1.status ~= nil then
		f16_local12 = f16_arg1.status
	end
	f16_arg0.body.status:setText(f16_local12)
	f16_arg0.body.overviewContainer:addElement(f16_arg0.body.status)
	local f16_local13 = LUI.UIElement.new()
	local f16_local14 = 150
	local f16_local15 = f16_local14 * 0.25
	f16_local13:setLeftRight(false, false, -f16_local14 / 2, f16_local14 / 2)
	f16_local13:setTopBottom(true, false, f16_local2 + f16_local1 + f16_local6 + f16_local11 + f16_local8, f16_local2 + f16_local1 + f16_local6 + f16_local11 + f16_local8 + f16_local15 + 10)
	f16_arg0.body.overviewContainer:addElement(f16_local13)
	local f16_local16 = "Condensed"
	local f16_local17 = CoD.fonts[f16_local16]
	local f16_local18 = CoD.textSize[f16_local16]
	local f16_local19 = 5
	local f16_local20 = f16_local18 + f16_local19 * 2
	local f16_local21 = LUI.UIText.new()
	f16_local21:setLeftRight(false, false, 0, 0)
	f16_local21:setTopBottom(true, false, 0, f16_local18)
	f16_local21:setFont(f16_local17)
	f16_local21:setAlignment(LUI.Alignment.Center)
	local f16_local22 = f16_local20 - f16_local19 * 2
	local f16_local23 = LUI.UIImage.new()
	f16_local23:setLeftRight(true, false, 0, f16_local22)
	f16_local23:setTopBottom(true, false, 0, f16_local22)
	f16_local23:setImage(RegisterMaterial("menu_mp_party_ease_icon"))
	f16_local23:setAlignment(LUI.Alignment.Left)
	f16_local13:addElement(f16_local23)
	f16_local13:addElement(f16_local21)
	local f16_local24 = Engine.IsPlayerJoinable(f16_arg0.controller, f16_arg1.xuid)
	if f16_local24.isJoinable then
		f16_local21:setText(Engine.Localize("MENU_JOINABLE"))
		f16_local23:setAlpha(1)
	else
		f16_local21:setText("")
		f16_local23:setAlpha(0)
	end
	if f16_arg1.rank ~= nil then
		if f16_arg1.rank == "0" then
			f16_arg1.rank = "1"
		end
		local f16_local25 = UIExpression.TableLookup(nil, CoD.rankIconTable, 0, f16_arg1.rank - 1, f16_arg1.daysPlayedInLast5Days + 5)
		local f16_local26 = f16_local0 / 4
		local f16_local27 = f16_local26
		f16_arg0.body.rankIconContainer = LUI.UIElement.new({
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			right = f16_local26,
			topAnchor = true,
			bottomAnchor = false,
			top = 0,
			bottom = f16_local27
		})
		f16_arg0.body.emblemContainer:addElement(f16_arg0.body.rankIconContainer)
		f16_arg0.body.rankIcon = LUI.UIImage.new({
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
			alpha = 1,
			material = RegisterMaterial(f16_local25)
		})
		f16_arg0.body.rankIconContainer:addElement(f16_arg0.body.rankIcon)
	end
end
function CoD.LobbyPanes.AddMissingDLCNames(f17_arg0, f17_arg1, f17_arg2)
	local f17_local0 = LUI.UIElement.new()
	f17_local0:setLeftRight(true, true, f17_arg2, -f17_arg2)
	f17_local0:setTopBottom(false, true, -(CoD.CoD9Button.Height * 3) - CoD.ButtonPrompt.Height, -CoD.ButtonPrompt.Height)
	f17_local0:setAlpha(0)
	f17_arg0.body.overviewContainer:addElement(f17_local0)
	local f17_local1 = 24
	local f17_local2 = 5
	f17_local0.warningIcon = LUI.UIImage.new()
	f17_local0.warningIcon:setLeftRight(true, false, 0, f17_local1)
	f17_local0.warningIcon:setTopBottom(true, false, 0, f17_local1)
	f17_local0.warningIcon:setImage(RegisterMaterial("cac_restricted"))
	f17_local0:addElement(f17_local0.warningIcon)
	local f17_local3 = "Default"
	local f17_local4 = CoD.fonts[f17_local3]
	local f17_local5 = CoD.textSize[f17_local3]
	f17_local0.warningLabel = LUI.UIText.new()
	f17_local0.warningLabel:setLeftRight(true, true, f17_local1 + f17_local2, 0)
	f17_local0.warningLabel:setTopBottom(true, false, 0, f17_local5)
	f17_local0.warningLabel:setFont(f17_local4)
	f17_local0.warningLabel:setRGB(CoD.red.r, CoD.red.g, CoD.red.b)
	f17_local0.warningLabel:setAlignment(LUI.Alignment.Left)
	f17_local0:addElement(f17_local0.warningLabel)
	local f17_local6 = 0
	local f17_local7 = ""
	local f17_local8 = Engine.PartyGetMissingMapPacks(f17_arg1.xuid)
	local f17_local9 = f17_local8 ~= nil and #f17_local8 > 0
	if f17_local9 then
		f17_local0:setAlpha(1)
		for f17_local13, f17_local14 in ipairs(f17_local8) do
			if f17_local6 >= 1 then
				f17_local7 = f17_local7 .. ", "
			end
			f17_local7 = f17_local7 .. Engine.Localize("MENU_" .. f17_local14 .. "_MAP_PACK_NAME")
			f17_local6 = f17_local6 + 1
		end
	else
		f17_local0:setAlpha(0)
	end
	if f17_local6 == 1 then
		f17_local0.warningLabel:setText(Engine.Localize("MPUI_MISSING_MAP_PACK") .. " " .. f17_local7)
	elseif f17_local6 > 1 then
		f17_local0.warningLabel:setText(Engine.Localize("MPUI_MISSING_MAP_PACKS") .. " " .. f17_local7)
	else
		f17_local0.warningLabel:setText("")
	end
end
function CoD.LobbyPanes.populateStatsPaneElements(f18_arg0, f18_arg1)
	if f18_arg0.body.statsContainer ~= nil then
		f18_arg0.body.statsContainer:removeAllChildren()
	end
	if f18_arg0.selectedPlayerXuid == nil then
		return
	end
	f18_arg0.body.statsContainer = LUI.UIElement.new()
	f18_arg0.body.statsContainer:setLeftRight(true, true, 0, 0)
	f18_arg0.body.statsContainer:setTopBottom(true, true, CoD.Menu.TitleHeight, 0)
	f18_arg0.body:addElement(f18_arg0.body.statsContainer)
	if CoD.isZombie == false then
		if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == false then
			local f18_local0 = Engine.GetPlayerInfoByXuid(f18_arg0.controller, f18_arg0.selectedPlayerXuid)
			CoD.LobbyPanes.populateStatsPaneElements_Multiplayer(f18_arg0, f18_local0)
		else
			local f18_local0 = Engine.GetLeagueTeamInfo(f18_arg0.controller, f18_arg0.selectedLeagueTeamID)
			CoD.LobbyPanes.populateStatsPaneElements_MultiplayerLeague(f18_arg0, f18_local0)
		end
	else
		CoD.LobbyPanes.populateStatsPaneElements_Zombies(f18_arg0)
	end
end
function CoD.LobbyPanes.populateStatsPaneElements_Multiplayer(f19_arg0, f19_arg1)
	local f19_local0 = 0
	local f19_local1 = 20
	local f19_local2 = 4
	local f19_local3 = CoD.Menu.Width / 2 - f19_local1 * 2
	local f19_local4 = f19_local3 * 0.66 + 4
	local f19_local5 = f19_local4 / 4
	local f19_local6 = f19_local5 * 5 - 1
	local f19_local7 = "Default"
	local f19_local8 = CoD.fonts[f19_local7]
	local f19_local9 = CoD.textSize[f19_local7]
	local f19_local10 = LUI.UIText.new()
	f19_local10:setLeftRight(true, false, f19_local1, f19_local1 + f19_local3)
	f19_local10:setTopBottom(true, false, f19_local0, f19_local0 + f19_local9)
	f19_local10:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f19_local10:setAlpha(0.4)
	f19_local10:setFont(f19_local8)
	f19_local10:setAlignment(LUI.Alignment.Left)
	f19_local10:setText(Engine.Localize("MENU_PUBLIC_MATCH_CAREER"))
	f19_arg0.body.statsContainer:addElement(f19_local10)
	f19_local0 = f19_local0 + f19_local9
	local f19_local11 = f19_local4 / 2
	local f19_local12 = f19_local6 / 2
	local f19_local13 = f19_local1
	local f19_local14 = LUI.UIElement.new()
	f19_local14:setLeftRight(true, false, f19_local13, f19_local13 + f19_local11)
	f19_local14:setTopBottom(true, false, f19_local0, f19_local0 + f19_local12)
	f19_arg0.body.statsContainer:addElement(f19_local14)
	local f19_local15 = LUI.UIImage.new()
	f19_local15:setLeftRight(true, true, 1, -1)
	f19_local15:setTopBottom(true, true, 1, -1)
	f19_local15:setRGB(0, 0, 0)
	f19_local15:setAlpha(0.4)
	f19_local14:addElement(f19_local15)
	local f19_local16 = LUI.UIImage.new()
	f19_local16:setLeftRight(true, true, f19_local2, -f19_local2)
	f19_local16:setTopBottom(true, false, f19_local2, 80)
	f19_local16:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f19_local16:setAlpha(0.1)
	f19_local14:addElement(f19_local16)
	if f19_arg1.kills then
		local f19_local17 = 10
		local f19_local18 = LUI.UIText.new()
		f19_local18:setLeftRight(true, true, 0, 0)
		f19_local18:setTopBottom(false, false, -f19_local17 - f19_local9, -f19_local17)
		f19_local18:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f19_local18:setAlpha(0.5)
		f19_local18:setAlignment(LUI.Alignment.Center)
		f19_local18:setText(Engine.Localize("MPUI_KILLS"))
		f19_local14:addElement(f19_local18)
		local f19_local19 = "Big"
		local f19_local20 = CoD.fonts[f19_local19]
		local f19_local21 = CoD.textSize[f19_local19]
		local f19_local22 = -10
		local f19_local23 = LUI.UIText.new()
		f19_local23:setLeftRight(true, true, 0, 0)
		f19_local23:setTopBottom(false, false, f19_local22, f19_local22 + f19_local21)
		f19_local23:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f19_local23:setFont(f19_local20)
		f19_local23:setAlignment(LUI.Alignment.Center)
		f19_local23:setText(f19_arg1.kills)
		f19_local14:addElement(f19_local23)
	end
	f19_local14.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f19_local14:addElement(f19_local14.border)
	f19_local13 = f19_local13 + f19_local11
	local f19_local17 = LUI.UIElement.new()
	f19_local17:setLeftRight(true, false, f19_local13, f19_local13 + f19_local11)
	f19_local17:setTopBottom(true, false, f19_local0, f19_local0 + f19_local12)
	f19_arg0.body.statsContainer:addElement(f19_local17)
	local f19_local18 = LUI.UIImage.new()
	f19_local18:setLeftRight(true, true, 1, -1)
	f19_local18:setTopBottom(true, true, 1, -1)
	f19_local18:setRGB(0, 0, 0)
	f19_local18:setAlpha(0.4)
	f19_local17:addElement(f19_local18)
	local f19_local19 = LUI.UIImage.new()
	f19_local19:setLeftRight(true, true, f19_local2 - 1, -f19_local2)
	f19_local19:setTopBottom(true, false, f19_local2, 80)
	f19_local19:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f19_local19:setAlpha(0.1)
	f19_local17:addElement(f19_local19)
	if f19_arg1.wins then
		local f19_local20 = 10
		local f19_local21 = LUI.UIText.new()
		f19_local21:setLeftRight(true, true, 0, 0)
		f19_local21:setTopBottom(false, false, -f19_local20 - f19_local9, -f19_local20)
		f19_local21:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f19_local21:setAlpha(0.5)
		f19_local21:setAlignment(LUI.Alignment.Center)
		f19_local21:setText(Engine.Localize("MPUI_WINS"))
		f19_local17:addElement(f19_local21)
		local f19_local22 = "Big"
		local f19_local23 = CoD.fonts[f19_local22]
		local f19_local24 = CoD.textSize[f19_local22]
		local f19_local25 = -10
		local f19_local26 = LUI.UIText.new()
		f19_local26:setLeftRight(true, true, 0, 0)
		f19_local26:setTopBottom(false, false, f19_local25, f19_local25 + f19_local24)
		f19_local26:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f19_local26:setFont(f19_local23)
		f19_local26:setAlignment(LUI.Alignment.Center)
		f19_local26:setText(f19_arg1.wins)
		f19_local17:addElement(f19_local26)
	end
	f19_local17.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f19_local17.border.leftBorder:close()
	f19_local17:addElement(f19_local17.border)
	f19_local0 = f19_local0 + f19_local12 + 20
	local f19_local20 = LUI.UIText.new()
	f19_local20:setLeftRight(true, false, f19_local1, f19_local1 + f19_local3)
	f19_local20:setTopBottom(true, false, f19_local0, f19_local0 + f19_local9)
	f19_local20:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f19_local20:setAlpha(0.4)
	f19_local20:setAlignment(LUI.Alignment.Left)
	f19_local20:setText(Engine.Localize("MENU_SHOWCASE"))
	f19_arg0.body.statsContainer:addElement(f19_local20)
	f19_local0 = f19_local0 + f19_local9
	local f19_local21 = 3
	local f19_local22 = 10
	for f19_local26 = 1, f19_local21 do
		local f19_local27 = LUI.UIElement.new()
		f19_local27:setLeftRight(true, false, f19_local1, f19_local1 + f19_local4)
		f19_local27:setTopBottom(true, false, f19_local0, f19_local0 + f19_local5)
		f19_arg0.body.statsContainer:addElement(f19_local27)
		local f19_local28 = LUI.UIImage.new()
		f19_local28:setLeftRight(true, true, 1, -1)
		f19_local28:setTopBottom(true, true, 1, -1)
		f19_local28:setRGB(0, 0, 0)
		f19_local28:setAlpha(0.4)
		f19_local27:addElement(f19_local28)
		local f19_local29 = LUI.UIImage.new()
		f19_local29:setLeftRight(true, true, f19_local2 - 1, -f19_local2)
		f19_local29:setTopBottom(true, false, f19_local2, f19_local5 * 0.4)
		f19_local29:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
		f19_local29:setAlpha(0.1)
		f19_local27:addElement(f19_local29)
		local f19_local30 = LUI.UIImage.new()
		f19_local30:setLeftRight(true, true, 2, -2)
		f19_local30:setTopBottom(true, true, 2, -2)
		f19_local30:setAlpha(0)
		f19_local27:addElement(f19_local30)
		local f19_local31 = 2
		local f19_local32 = LUI.UIText.new()
		f19_local32:setLeftRight(true, true, f19_local31 + 2, 0)
		f19_local32:setTopBottom(false, true, -f19_local31 - f19_local9, -f19_local31)
		f19_local32:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f19_local32:setAlignment(LUI.Alignment.Left)
		f19_local32:setText("")
		f19_local27:addElement(f19_local32)
		f19_local27.border = CoD.Border.new(1, 1, 1, 1, 0.1)
		f19_local27:addElement(f19_local27.border)
		local f19_local33
		if f19_arg0.selectedPlayerXuid and f19_arg0.selectedPlayerXuid ~= "" and f19_arg0.selectedPlayerXuid ~= "0" then
			f19_local33 = Engine.GetCombatRecordBackgroundId(f19_arg0.controller, f19_arg0.selectedPlayerXuid, f19_local26 - 1)
		end
		if f19_local33 and f19_local33 ~= 0 then
			f19_local30:setupDrawBackgroundById(f19_local33)
			f19_local30:setAlpha(1)
			local f19_local34 = CoD.EmblemBackgroundSelector.GetChallengeInformation(f19_arg0.controller, f19_local33)
			if f19_local34 and f19_local34.challengeName then
				f19_local32:setText(f19_local34.challengeName)
			else
				local f19_local35 = CoD.EmblemBackgroundSelector.GetDefaultBackgroundName(f19_arg0.controller, f19_local33)
				f19_local32:setText(Engine.Localize(f19_local35))
			end
		end
		f19_local0 = f19_local0 + f19_local5 + f19_local22
	end
end
function CoD.LobbyPanes.LeagueLB_ButtonCreator(f20_arg0, f20_arg1)
	f20_arg1.loading = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.textSize.Default / 2,
		bottom = CoD.textSize.Default / 2,
		font = CoD.fonts.Default,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		alignment = LUI.Alignment.Center
	})
	f20_arg1:addElement(f20_arg1.loading)
	f20_arg1.lbrank = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = CoD.LeagueLeaderboard.LBRANK_XLEFT + CoD.LeagueLeaderboard.PADDING,
		right = CoD.LeagueLeaderboard.LBRANK_XRIGHT - CoD.LeagueLeaderboard.PADDING,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.textSize.Default / 2,
		bottom = CoD.textSize.Default / 2,
		font = CoD.fonts.Default,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		alignment = LUI.Alignment.Right
	})
	f20_arg1:addElement(f20_arg1.lbrank)
	f20_arg1.name = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = CoD.LeagueLeaderboard.NAME_XLEFT + CoD.LeagueLeaderboard.PADDING,
		right = CoD.LeagueLeaderboard.NAME_XLEFT - CoD.LeagueLeaderboard.PADDING,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.textSize.Default / 2,
		bottom = CoD.textSize.Default / 2,
		font = CoD.fonts.Default,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		alignment = LUI.Alignment.Left
	})
	f20_arg1:addElement(f20_arg1.name)
	f20_arg1.dataCol = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = true,
		left = CoD.LeagueLeaderboard.NAME_XRIGHT + CoD.LeagueLeaderboard.PADDING,
		right = -20,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.textSize.Default / 2,
		bottom = CoD.textSize.Default / 2,
		font = CoD.fonts.Default,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		alignment = LUI.Alignment.Right
	})
	f20_arg1:addElement(f20_arg1.dataCol)
end
local function f0_local0__7_u_t_l_o_z(f21_arg0, f21_arg1)
	if f21_arg1.success and f21_arg0.leagueInfo and f21_arg0.leagueInfo.teamID and f21_arg1.teamID == f21_arg0.leagueInfo.teamID then
		CoD.LobbyPanes.populateStatsPaneElements_MultiplayerLeague(f21_arg0, f21_arg0.leagueInfo)
	end
end
function CoD.LobbyPanes.populateStatsPaneElements_MultiplayerLeague(f22_arg0, f22_arg1)
	if not f22_arg0 or not f22_arg0.body or not f22_arg0.body.statsContainer then
		return
	end
	local f22_local0 = CoD.textSize.Default - 8
	local f22_local1 = 20
	local f22_local2 = 4
	local f22_local3 = CoD.Menu.Width / 2 - f22_local1
	local f22_local4 = "Default"
	local f22_local5 = CoD.fonts[f22_local4]
	local f22_local6 = CoD.textSize[f22_local4]
	local f22_local7 = "Big"
	local f22_local8 = CoD.fonts[f22_local7]
	local f22_local9 = CoD.textSize[f22_local7]
	local f22_local10 = "ExtraSmall"
	local f22_local11 = CoD.fonts[f22_local10]
	local f22_local12 = CoD.textSize[f22_local10]
	local f22_local13 = Engine.GetLeague()
	local f22_local14 = f22_arg1.teamID
	local f22_local15 = f22_arg0.controller
	local f22_local16 = false
	local f22_local17 = false
	local f22_local18
	local f22_local19
	local f22_local20
	local f22_local21
	local f22_local22
	local f22_local23
	if not f22_local13 or not CoD.PlayerIdentity.ShowLeagueInfo(f22_arg1) then
		return
	end
	f22_arg0.leagueInfo = f22_arg1
	local f22_local24 = f22_local13.id
	f22_local17 = Engine.LeagueIsPreSeason(f22_local24)
	f22_arg0:registerEventHandler("league_team_all_info_fetched", f0_local0__7_u_t_l_o_z)
	f22_arg0:registerEventHandler("league_lb_data_fetched", f0_local0__7_u_t_l_o_z)
	local f22_local25 = 5
	local f22_local26 = Engine.FetchAllInfoForTeamInLeague(f22_local15, f22_local14, f22_local24, f22_local25)
	local f22_local27 = 128
	if not f22_arg0.spinner then
		f22_arg0.spinner = CoD.GetCenteredImage(f22_local27, f22_local27, "lui_loader")
		f22_arg0.body.statsContainer:addElement(f22_arg0.spinner)
	end
	if not f22_local26 then
		return
	end
	local f22_local28, f22_local29 = Engine.GetLeagueTeamSubdivisionInfos(f22_local15, f22_local14)
	if f22_local28 ~= "fetched" then
		return
	end
	if f22_local29 then
		f22_local23 = CoD.PlayerIdentity.FindTeamSubdivisionInfo(f22_local29, f22_local24)
		if not f22_local23 then
			f22_local16 = true
		end
	end
	f22_local19 = Engine.GetLeagueLbData(f22_local15)
	if f22_local19 then
		f22_local18 = CoD.PlayerIdentity.FindLeagueLbData(f22_local19, f22_local14)
	end
	local f22_local30 = ""
	if not f22_local17 and not f22_local16 and f22_local23 and f22_local23.subdivisionName then
		f22_local30 = Engine.Localize("MENU_SUBDIVISION_X", f22_local23.subdivisionName)
	end
	local f22_local31 = ""
	if f22_local17 then
		f22_local31 = Engine.Localize("LEAGUE_PRESEASON")
	elseif f22_local16 then
		f22_local31 = Engine.Localize("LEAGUE_AWAITING_PLACEMENT")
	elseif f22_local23 and f22_local23.divisionName then
		f22_local31 = UIExpression.ToUpper(nil, f22_local23.divisionName)
	end
	f22_arg0.spinner = nil
	f22_arg0.body.statsContainer:removeAllChildren()
	local f22_local32 = LUI.UIText.new()
	f22_local32:setLeftRight(true, false, f22_local1, f22_local1 + f22_local3)
	f22_local32:setTopBottom(true, false, f22_local0, f22_local0 + f22_local9)
	f22_local32:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local32:setFont(f22_local8)
	f22_local32:setAlignment(LUI.Alignment.Left)
	f22_local32:setText(f22_local31)
	f22_arg0.body.statsContainer:addElement(f22_local32)
	f22_local0 = f22_local0 + f22_local9
	local f22_local33 = LUI.UIText.new()
	f22_local33:setLeftRight(true, false, f22_local1, f22_local1 + f22_local3)
	f22_local33:setTopBottom(true, false, f22_local0, f22_local0 + f22_local12)
	f22_local33:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local33:setFont(f22_local11)
	f22_local33:setAlignment(LUI.Alignment.Left)
	f22_local33:setText(f22_local30)
	f22_arg0.body.statsContainer:addElement(f22_local33)
	f22_local0 = f22_local0 + 10
	f22_local0 = f22_local0 + CoD.textSize.Default
	local f22_local34 = 250
	local f22_local35 = LUI.UIElement.new()
	f22_local35:setLeftRight(true, false, f22_local1, f22_local1 + f22_local3)
	f22_local35:setTopBottom(true, false, f22_local0, f22_local0 + f22_local34)
	f22_arg0.body.statsContainer:addElement(f22_local35)
	local f22_local36 = LUI.UIElement.new()
	f22_local36:setLeftRight(true, true, 0, 0)
	f22_local36:setTopBottom(true, false, 0, CoD.textSize.Default)
	local f22_local37 = Engine.Localize("MENU_TEAM")
	if f22_local29 and f22_local29.valid and f22_local29.isSolo then
		f22_local37 = Engine.Localize("LEAGUE_SOLO_COMPETITOR")
	end
	local f22_local38 = 8
	local f22_local39 = 70
	local f22_local40 = CoD.LeagueLeaderboard.GetListBoxHeaderText(f22_local38, f22_local38, Engine.Localize("MENU_RANK"), "Left")
	local f22_local41 = CoD.LeagueLeaderboard.GetListBoxHeaderText(f22_local39, 0, f22_local37, "Left")
	local f22_local42 = CoD.LeagueLeaderboard.GetListBoxHeaderText(0, -8, Engine.Localize("MENU_RANK_POINTS"), "Right", true)
	f22_local40:setAlpha(0.4)
	f22_local41:setAlpha(0.4)
	f22_local42:setAlpha(0.4)
	f22_local36:addElement(f22_local40)
	f22_local36:addElement(f22_local41)
	f22_local36:addElement(f22_local42)
	f22_local35:addElement(f22_local36)
	local f22_local43 = LUI.UIImage.new()
	f22_local43:setLeftRight(true, true, 0, 0)
	f22_local43:setTopBottom(true, true, CoD.textSize.Default, 0)
	f22_local43:setRGB(0, 0, 0)
	f22_local43:setAlpha(0.25)
	f22_local35:addElement(f22_local43)
	local f22_local44 = 5
	local f22_local45 = f22_local34 / f22_local44
	local f22_local46 = {
		left = 0,
		top = CoD.textSize.Default,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	}
	if not f22_local16 and not f22_local17 then
		local f22_local47 = CoD.LeaderboardPreviewList.new(f22_local15, f22_local46, f22_local44, f22_local45, nil, nil, true)
		f22_local47:registerEventHandler("league_changed", CoD.NullFunction)
		f22_local47:processEvent({
			name = "league_lb_data_fetched",
			controller = f22_arg0.controller
		})
		f22_local35:addElement(f22_local47)
	elseif f22_local17 then
		f22_local35:addElement(CoD.GetTextElem("Default", Center, Engine.Localize("LEAGUE_PRESEASON_DESC"), CoD.gray, 50))
	elseif f22_local16 then
		f22_local35:addElement(CoD.GetTextElem("Default", Center, Engine.Localize("LEAGUE_IN_PLACEMENT_MATCHES"), CoD.gray, 50))
	end
	f22_local0 = f22_local0 + f22_local34 + 15
	f22_local0 = f22_local0 + f22_local6
	local f22_local47 = f22_local3 / 4
	local f22_local48 = 140
	local f22_local49 = f22_local1
	local f22_local50 = LUI.UIElement.new()
	f22_local50:setLeftRight(true, false, f22_local49, f22_local49 + f22_local47)
	f22_local50:setTopBottom(true, false, f22_local0, f22_local0 + f22_local48)
	f22_arg0.body.statsContainer:addElement(f22_local50)
	local f22_local51 = LUI.UIImage.new()
	f22_local51:setLeftRight(true, true, 1, -1)
	f22_local51:setTopBottom(true, true, 1, -1)
	f22_local51:setRGB(0, 0, 0)
	f22_local51:setAlpha(0.4)
	f22_local50:addElement(f22_local51)
	local f22_local52 = LUI.UIImage.new()
	f22_local52:setLeftRight(true, true, f22_local2, -f22_local2)
	f22_local52:setTopBottom(true, false, f22_local2, 80)
	f22_local52:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f22_local52:setAlpha(0.1)
	f22_local50:addElement(f22_local52)
	if f22_local18 and not f22_local16 and not f22_local17 then
		f22_local22 = Engine.GetLeagueDivisionIcon(f22_local23.divisionID, false, f22_local18.rank)
	end
	local f22_local53 = 10
	local f22_local54 = LUI.UIText.new()
	f22_local54:setLeftRight(true, true, 0, 0)
	f22_local54:setTopBottom(true, false, f22_local53, f22_local53 + CoD.textSize.ExtraSmall)
	f22_local54:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local54:setFont(CoD.fonts.ExtraSmall)
	f22_local54:setAlignment(LUI.Alignment.Center)
	if f22_local22 and f22_local22.bracketRankPosition > 0 then
		f22_local50:addElement(f22_local54)
		f22_local54:setText(Engine.Localize("MENU_LEAGUE_TOP_N", f22_local22.bracketRankPosition))
	end
	f22_local53 = f22_local53 + f22_local6
	local f22_local55 = f22_local47 - 8
	local f22_local56 = LUI.UIElement.new()
	f22_local56:setLeftRight(false, false, -f22_local55 / 2, f22_local55 / 2)
	f22_local56:setTopBottom(true, false, f22_local53, f22_local53 + f22_local55)
	f22_local50:addElement(f22_local56)
	if f22_local22 then
		local f22_local57 = {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
			material = f22_local22.divisionIcon,
			alpha = 1
		}
		local f22_local58 = LUI.UIStreamedImage.new(f22_local57)
		f22_local56:addElement(f22_local58)
	end
	f22_local50.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f22_local50:addElement(f22_local50.border)
	f22_local49 = f22_local49 + f22_local47
	local f22_local57 = LUI.UIElement.new()
	f22_local57:setLeftRight(true, false, f22_local49, f22_local49 + f22_local47)
	f22_local57:setTopBottom(true, false, f22_local0, f22_local0 + f22_local48)
	f22_arg0.body.statsContainer:addElement(f22_local57)
	local f22_local58 = LUI.UIImage.new()
	f22_local58:setLeftRight(true, true, 1, -1)
	f22_local58:setTopBottom(true, true, 1, -1)
	f22_local58:setRGB(0, 0, 0)
	f22_local58:setAlpha(0.4)
	f22_local57:addElement(f22_local58)
	local f22_local59 = LUI.UIImage.new()
	f22_local59:setLeftRight(true, true, f22_local2 - 1, -f22_local2)
	f22_local59:setTopBottom(true, false, f22_local2, 80)
	f22_local59:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f22_local59:setAlpha(0.1)
	f22_local57:addElement(f22_local59)
	local f22_local60 = 10
	local f22_local61 = LUI.UIText.new()
	f22_local61:setLeftRight(true, true, 0, 0)
	f22_local61:setTopBottom(false, false, -f22_local60 - f22_local6, -f22_local60)
	f22_local61:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local61:setAlpha(0.5)
	f22_local61:setAlignment(LUI.Alignment.Center)
	f22_local61:setText(Engine.Localize("MENU_WIN_STREAK"))
	if not CoD.isPC then
		f22_local57:addElement(f22_local61)
	end
	local f22_local62 = "--"
	if not f22_local16 and not f22_local17 and f22_local18 then
		f22_local62 = tonumber(f22_local18.ints[CoD.LeaguesData.LEAGUE_STAT_INT_STREAK])
		f22_local62 = math.max(0, f22_local62)
	end
	local f22_local63 = "Big"
	local f22_local64 = CoD.fonts[f22_local63]
	local f22_local65 = CoD.textSize[f22_local63]
	local f22_local66 = -10
	local f22_local67 = LUI.UIText.new()
	f22_local67:setLeftRight(true, true, 0, 0)
	f22_local67:setTopBottom(false, false, f22_local66, f22_local66 + f22_local65)
	f22_local67:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local67:setFont(f22_local64)
	f22_local67:setAlignment(LUI.Alignment.Center)
	f22_local67:setText(f22_local62)
	if not CoD.isPC then
		f22_local57:addElement(f22_local67)
	end
	f22_local57.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f22_local57.border.leftBorder:close()
	f22_local57:addElement(f22_local57.border)
	f22_local49 = f22_local49 + f22_local47
	local f22_local68 = LUI.UIElement.new()
	f22_local68:setLeftRight(true, false, f22_local49, f22_local49 + f22_local47)
	f22_local68:setTopBottom(true, false, f22_local0, f22_local0 + f22_local48)
	f22_arg0.body.statsContainer:addElement(f22_local68)
	local f22_local69 = LUI.UIImage.new()
	f22_local69:setLeftRight(true, true, 1, -1)
	f22_local69:setTopBottom(true, true, 1, -1)
	f22_local69:setRGB(0, 0, 0)
	f22_local69:setAlpha(0.4)
	f22_local68:addElement(f22_local69)
	local f22_local70 = LUI.UIImage.new()
	f22_local70:setLeftRight(true, true, f22_local2 - 1, -f22_local2)
	f22_local70:setTopBottom(true, false, f22_local2, 80)
	f22_local70:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f22_local70:setAlpha(0.1)
	f22_local68:addElement(f22_local70)
	local f22_local71 = 10
	local f22_local72 = LUI.UIText.new()
	f22_local72:setLeftRight(true, true, 0, 0)
	f22_local72:setTopBottom(false, false, -f22_local71 - f22_local6, -f22_local71)
	f22_local72:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local72:setAlpha(0.5)
	f22_local72:setAlignment(LUI.Alignment.Center)
	f22_local72:setText(Engine.Localize("MENU_SEASON_WINS"))
	f22_local68:addElement(f22_local72)
	local f22_local73 = "--"
	if f22_local18 and not f22_local16 and not f22_local17 then
		f22_local73 = f22_local18.ints[CoD.LeaguesData.LEAGUE_STAT_INT_WINS]
	end
	local f22_local74 = "Big"
	local f22_local75 = CoD.fonts[f22_local74]
	local f22_local76 = CoD.textSize[f22_local74]
	local f22_local77 = -10
	local f22_local78 = LUI.UIText.new()
	f22_local78:setLeftRight(true, true, 0, 0)
	f22_local78:setTopBottom(false, false, f22_local77, f22_local77 + f22_local76)
	f22_local78:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local78:setFont(f22_local75)
	f22_local78:setAlignment(LUI.Alignment.Center)
	f22_local78:setText(f22_local73)
	f22_local68:addElement(f22_local78)
	f22_local68.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f22_local68.border.leftBorder:close()
	f22_local68:addElement(f22_local68.border)
	f22_local49 = f22_local49 + f22_local47
	local f22_local79 = LUI.UIElement.new()
	f22_local79:setLeftRight(true, false, f22_local49, f22_local49 + f22_local47)
	f22_local79:setTopBottom(true, false, f22_local0, f22_local0 + f22_local48)
	f22_arg0.body.statsContainer:addElement(f22_local79)
	local f22_local80 = LUI.UIImage.new()
	f22_local80:setLeftRight(true, true, 1, -1)
	f22_local80:setTopBottom(true, true, 1, -1)
	f22_local80:setRGB(0, 0, 0)
	f22_local80:setAlpha(0.4)
	f22_local79:addElement(f22_local80)
	local f22_local81 = LUI.UIImage.new()
	f22_local81:setLeftRight(true, true, f22_local2 - 1, -f22_local2)
	f22_local81:setTopBottom(true, false, f22_local2, 80)
	f22_local81:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f22_local81:setAlpha(0.1)
	f22_local79:addElement(f22_local81)
	local f22_local82 = 10
	local f22_local83 = LUI.UIText.new()
	f22_local83:setLeftRight(true, true, 0, 0)
	f22_local83:setTopBottom(false, false, -f22_local82 - f22_local6, -f22_local82)
	f22_local83:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local83:setAlpha(0.5)
	f22_local83:setAlignment(LUI.Alignment.Center)
	f22_local83:setText(Engine.Localize("CH_LIFETIME_WINS"))
	f22_local79:addElement(f22_local83)
	local f22_local84 = "--"
	if f22_local18 then
		f22_local84 = f22_local18.ints[CoD.LeaguesData.LEAGUE_STAT_INT_CAREER_WINS]
	end
	local f22_local85 = "Big"
	local f22_local86 = CoD.fonts[f22_local85]
	local f22_local87 = CoD.textSize[f22_local85]
	local f22_local88 = -10
	local f22_local89 = LUI.UIText.new()
	f22_local89:setLeftRight(true, true, 0, 0)
	f22_local89:setTopBottom(false, false, f22_local88, f22_local88 + f22_local87)
	f22_local89:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f22_local89:setFont(f22_local86)
	f22_local89:setAlignment(LUI.Alignment.Center)
	f22_local89:setText(f22_local84)
	f22_local79:addElement(f22_local89)
	f22_local79.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f22_local79.border.leftBorder:close()
	f22_local79:addElement(f22_local79.border)
end
function CoD.LobbyPanes.GetFavoriteMapGameTypeLocation_Zombies(f23_arg0)
	local f23_local0 = Engine.GetPlayerStats(f23_arg0.controller)
	local f23_local1 = CoD.Zombie.MAP_ZM_TRANSIT
	local f23_local2 = CoD.Zombie.GAMETYPE_ZCLASSIC
	local f23_local3 = CoD.Zombie.START_LOCATION_TRANSIT
	local f23_local4 = 0
	local f23_local5 = 0
	local f23_local6
	local f23_local7
	local f23_local8
	for f23_local12 = 1, #CoD.Zombie.Maps do
		f23_local8 = Engine.GetStartLocsZombie(CoD.Zombie.Maps[f23_local12])
		for f23_local16, f23_local17 in pairs(f23_local8) do
			if f23_local0.PlayerStatsByStartLocation[f23_local17.ref] ~= nil then
				f23_local6 = f23_local0.PlayerStatsByStartLocation[f23_local17.ref].startLocationGameTypeStats
				f23_local7 = Engine.GetGamemodesZombie(CoD.Zombie.Maps[f23_local12], f23_local17.ref)
				for f23_local21, f23_local22 in pairs(f23_local7) do
					if f23_local6[f23_local22.ref] ~= nil then
						f23_local4 = f23_local6[f23_local22.ref].stats.TIME_PLAYED_TOTAL.statValue:get()
						if f23_local5 < f23_local4 then
							f23_local5 = f23_local4
							f23_local2 = f23_local22.ref
							f23_local3 = f23_local17.ref
							f23_local1 = CoD.Zombie.Maps[f23_local12]
						end
					end
				end
			end
		end
	end
	return f23_local1, f23_local2, f23_local3
end
function CoD.LobbyPanes.populateStatsPaneElements_Zombies(f24_arg0)
	local f24_local0 = 22
	local f24_local1 = 0
	f24_arg0.body.titleContainer = LUI.UIHorizontalList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f24_local1,
		right = 100,
		topAnchor = true,
		bottomAnchor = false,
		top = f24_local0,
		bottom = f24_local0 + CoD.textSize.Default
	})
	f24_arg0.body.statsContainer:addElement(f24_arg0.body.titleContainer)
	local f24_local2 = LUI.UITightText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.textSize.Default
	})
	f24_local2:setText(Engine.Localize("ZMUI_CAREER_STATS_VS_CAPS"))
	f24_arg0.body.titleContainer:addElement(f24_local2)
	local f24_local3 = math.random(0, 100)
	local f24_local4 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "KILLS", "StatValue")
	local f24_local5 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_kills", f24_local3, f24_local4, Engine.Localize("ZMUI_KILLS_CAPS"), 0, 0)
	f24_arg0.body.statsContainer:addElement(f24_local5)
	local f24_local6 = math.random(0, 100)
	local f24_local7 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "TOTAL_SHOTS", "StatValue")
	local f24_local8 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_bulletsfired", f24_local6, f24_local7, Engine.Localize("ZMUI_TOTAL_SHOTS_CAPS"), 1, 0)
	f24_arg0.body.statsContainer:addElement(f24_local8)
	local f24_local9 = math.random(0, 100)
	local f24_local10 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "DOWNS", "StatValue")
	local f24_local11 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_downs", f24_local9, f24_local10, Engine.Localize("ZMUI_DOWNS_CAPS"), 2, 0)
	f24_arg0.body.statsContainer:addElement(f24_local11)
	local f24_local12 = math.random(0, 100)
	local f24_local13 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "REVIVES", "StatValue")
	local f24_local14 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_revives", f24_local12, f24_local13, Engine.Localize("ZMUI_REVIVES_CAPS"), 3, 0)
	f24_arg0.body.statsContainer:addElement(f24_local14)
	local f24_local15 = math.random(0, 100)
	local f24_local16 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "GRENADE_KILLS", "StatValue")
	local f24_local17 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_grenadekills", f24_local15, f24_local16, Engine.Localize("ZMUI_GRENADE_KILLS_CAPS"), 0, 1)
	f24_arg0.body.statsContainer:addElement(f24_local17)
	local f24_local18 = math.random(0, 100)
	local f24_local19 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "HEADSHOTS", "StatValue")
	local f24_local20 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_headshots", f24_local18, f24_local19, Engine.Localize("ZMUI_HEADSHOTS_CAPS"), 1, 1)
	f24_arg0.body.statsContainer:addElement(f24_local20)
	local f24_local21 = math.random(0, 100)
	local f24_local22 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "DEATHS", "StatValue")
	local f24_local23 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_dealths", f24_local21, f24_local22, Engine.Localize("ZMUI_DEATHS_CAPS"), 2, 1)
	f24_arg0.body.statsContainer:addElement(f24_local23)
	local f24_local24 = math.random(0, 100)
	local f24_local25 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "GIBS", "StatValue")
	local f24_local26 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_gibs", f24_local24, f24_local25, Engine.Localize("ZMUI_GIBS_CAPS"), 3, 1)
	f24_arg0.body.statsContainer:addElement(f24_local26)
	local f24_local27 = math.random(0, 100)
	local f24_local28 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "PERKS_DRANK", "StatValue")
	local f24_local29 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_perksdrank", f24_local27, f24_local28, Engine.Localize("ZMUI_PERKS_DRANK_CAPS"), 0, 2)
	f24_arg0.body.statsContainer:addElement(f24_local29)
	local f24_local30 = math.random(0, 100)
	local f24_local31 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "DOORS_PURCHASED", "StatValue")
	local f24_local32 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_doorspurchased", f24_local30, f24_local31, Engine.Localize("ZMUI_DOORS_OPENED_CAPS"), 1, 2)
	f24_arg0.body.statsContainer:addElement(f24_local32)
	local f24_local33 = math.random(0, 100)
	local f24_local34 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "HITS", "StatValue")
	local f24_local35 = "0.00"
	if f24_local7 > 0 then
		f24_local35 = string.format("%.2f", f24_local34 / f24_local7)
	end
	local f24_local36 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_accuracy", f24_local33, f24_local35, Engine.Localize("ZMUI_ACCURACY_CAPS"), 2, 2)
	f24_arg0.body.statsContainer:addElement(f24_local36)
	local f24_local37 = math.random(0, 100)
	local f24_local38 = UIExpression.GetDStat(f24_arg0.controller, "PlayerStatsList", "DISTANCE_TRAVELED", "StatValue")
	local f24_local39 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_distancetraveled", f24_local37, f24_local38, Engine.Localize("ZMUI_DISTANCE_TRAVELED_CAPS"), 3, 2)
	f24_arg0.body.statsContainer:addElement(f24_local39)
	local f24_local40, f24_local41, f24_local42 = CoD.LobbyPanes.GetFavoriteMapGameTypeLocation_Zombies(f24_arg0)
	local f24_local43 = UIExpression.TableLookup(f24_arg0.controller, CoD.gametypesTable, 0, 0, 1, f24_local41, 9)
	local f24_local44 = 5
	local f24_local45 = CoD.DisplayStatBox.StatsPaneWidth / 2 - f24_local44
	local f24_local46 = 0.6
	local f24_local47 = f24_local45 * f24_local46
	local f24_local48 = 0
	local f24_local49 = 3
	local f24_local50 = 20
	local f24_local51 = CoD.DisplayStatBox.StatBoxY + CoD.DisplayStatBox.StatBoxYIncr * f24_local49 + CoD.textSize.Default + f24_local48
	local f24_local52 = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f24_local45 - f24_local44 + f24_local50,
		right = -f24_local44 + f24_local50,
		topAnchor = true,
		bottomAnchor = false,
		top = f24_local51,
		bottom = f24_local51 + f24_local47
	})
	f24_arg0.body.statsContainer:addElement(f24_local52)
	local f24_local53 = "menu_zm_popup"
	local f24_local54 = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 5,
		bottom = 5,
		material = RegisterMaterial(f24_local53)
	})
	f24_local52:addElement(f24_local54)
	local f24_local55 = "menu_" .. CoD.Zombie.GetMapName(f24_local40) .. "_" .. f24_local43 .. "_" .. f24_local42
	local f24_local56 = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 5,
		bottom = -20,
		material = RegisterMaterial(f24_local55)
	})
	f24_local52:addElement(f24_local56)
	local f24_local57 = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 1,
		topAnchor = true,
		bottomAnchor = false,
		top = -CoD.textSize.Default,
		bottom = 0
	})
	f24_local57:setText(Engine.Localize("ZMUI_FAVORITE_CAPS"))
	f24_local52:addElement(f24_local57)
	local f24_local58 = 20
	local f24_local59 = 25
	local f24_local60 = Dvar.loc_language:get()
	if f24_local60 == CoD.LANGUAGE_FULLJAPANESE or f24_local60 == CoD.LANGUAGE_JAPANESE then
		f24_local58 = f24_local58 * 0.65
		f24_local59 = f24_local59 * 0.65
	end
	local f24_local61 = -10
	local f24_local62 = f24_local61 - f24_local58
	local f24_local63 = f24_local62
	local f24_local64 = f24_local63 - f24_local59
	local f24_local65 = LUI.UIText.new()
	f24_local65:setLeftRight(false, true, -11, -10)
	f24_local65:setTopBottom(false, true, f24_local64, f24_local63)
	f24_local65:setFont(CoD.fonts.Condensed)
	f24_local65:setText(UIExpression.ToUpper(nil, Engine.Localize(UIExpression.TableLookup(nil, UIExpression.GetCurrentMapTableName(), 0, f24_local40, 3))))
	f24_local52:addElement(f24_local65)
	local f24_local66 = LUI.UIText.new()
	f24_local66:setLeftRight(false, true, -11, -10)
	f24_local66:setTopBottom(false, true, f24_local62, f24_local61)
	f24_local66:setFont(CoD.fonts.Condensed)
	local f24_local67
	if not CoD.isZombie then
		f24_local67 = Engine.Localize(UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f24_local41, 2))
	else
		f24_local67 = CoD.GetZombieGameTypeDescription(f24_local41, f24_local40)
	end
	local f24_local68 = Engine.Localize(UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 5, 3, f24_local42, 4))
	local f24_local69
	if f24_local41 == CoD.Zombie.GAMETYPE_ZCLASSIC then
		f24_local69 = f24_local67
	else
		f24_local69 = f24_local68 .. " / " .. f24_local67
	end
	f24_local66:setText(f24_local69)
	f24_local52:addElement(f24_local66)
end
function CoD.LobbyPanes.populateSurvivalStatsPaneElements(f25_arg0)
	CoD.LobbyPanes.populateZombieStatsPaneElements(f25_arg0, CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL)
end
function CoD.LobbyPanes.populateEncountersStatsPaneElements(f26_arg0)
	CoD.LobbyPanes.populateZombieStatsPaneElements(f26_arg0, CoD.Zombie.GAMETYPEGROUP_ZENCOUNTER)
end
function CoD.LobbyPanes.GetFavoriteWeaponByGameTypeGroup_Zombies(f27_arg0, f27_arg1)
	local f27_local0 = Engine.GetPlayerStats(f27_arg0.controller).ItemStats
	local f27_local1 = 7
	local f27_local2 = 0
	local f27_local3 = 0
	local f27_local4
	for f27_local8 = 0, #f27_local0 - 1 do
		f27_local2 = 0
		if f27_arg1 == CoD.Zombie.GAMETYPEGROUP_ZENCOUNTER then
			f27_local2 = f27_local0[f27_local8].itemStatsByGameTypeGroup[f27_arg1].stats.TIMEUSED.statValue:get()
		elseif f27_arg1 == CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
			f27_local2 = f27_local0[f27_local8].itemStatsByGameTypeGroup[f27_arg1].stats.TIMEUSED.statValue:get()
			f27_local2 = f27_local2 + f27_local0[f27_local8].itemStatsByGameTypeGroup[CoD.Zombie.GAMETYPEGROUP_ZCLASSIC].stats.TIMEUSED.statValue:get()
		end
		if f27_local3 < f27_local2 then
			f27_local3 = f27_local2
			f27_local1 = f27_local8
		end
	end
	return f27_local1
end
function CoD.LobbyPanes.populateZombieStatsPaneElements(f28_arg0, f28_arg1)
	if f28_arg0.body.zombieStatsContainer ~= nil then
		f28_arg0.body.zombieStatsContainer:removeAllChildren()
	end
	f28_arg0.body.zombieStatsContainer = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.Menu.TitleHeight,
		bottom = 0
	})
	f28_arg0.body:addElement(f28_arg0.body.zombieStatsContainer)
	local f28_local0 = 22
	local f28_local1 = 0
	f28_arg0.body.titleContainer = LUI.UIHorizontalList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f28_local1,
		right = 100,
		topAnchor = true,
		bottomAnchor = false,
		top = f28_local0,
		bottom = f28_local0 + CoD.textSize.Default
	})
	f28_arg0.body.zombieStatsContainer:addElement(f28_arg0.body.titleContainer)
	local f28_local2 = LUI.UITightText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.textSize.Default
	})
	if f28_arg1 == CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
		f28_local2:setText(Engine.Localize("ZMUI_COOP_STATS_VS_CAPS"))
	else
		f28_local2:setText(Engine.Localize("ZMUI_VERSUS_STATS_VS_CAPS"))
	end
	f28_arg0.body.titleContainer:addElement(f28_local2)
	local f28_local3 = math.random(0, 100)
	local f28_local4 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "KILLS", "StatValue")
	local f28_local5 = math.random(0, 100)
	local f28_local6 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "GRENADE_KILLS", "StatValue")
	local f28_local7 = math.random(0, 100)
	local f28_local8 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "PERKS_DRANK", "StatValue")
	local f28_local9 = math.random(0, 100)
	local f28_local10 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "HEADSHOTS", "StatValue")
	local f28_local11 = math.random(0, 100)
	local f28_local12 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "DOWNS", "StatValue")
	local f28_local13 = math.random(0, 100)
	local f28_local14 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "DOORS_PURCHASED", "StatValue")
	local f28_local15 = math.random(0, 100)
	local f28_local16 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "TOTAL_SHOTS", "StatValue")
	local f28_local17 = math.random(0, 100)
	local f28_local18 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "HITS", "StatValue")
	local f28_local19 = math.random(0, 100)
	local f28_local20 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "GIBS", "StatValue")
	local f28_local21 = math.random(0, 100)
	local f28_local22 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "REVIVES", "StatValue")
	local f28_local23 = math.random(0, 100)
	local f28_local24 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "DEATHS", "StatValue")
	local f28_local25 = math.random(0, 100)
	local f28_local26 = UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", f28_arg1, "DISTANCE_TRAVELED", "StatValue")
	if f28_arg1 == CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
		f28_local4 = f28_local4 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "KILLS", "StatValue")
		f28_local6 = f28_local6 + f28_local6 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "GRENADE_KILLS", "StatValue")
		f28_local8 = f28_local8 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "PERKS_DRANK", "StatValue")
		f28_local10 = f28_local10 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "HEADSHOTS", "StatValue")
		f28_local12 = f28_local12 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "DOWNS", "StatValue")
		f28_local14 = f28_local14 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "DOORS_PURCHASED", "StatValue")
		f28_local16 = f28_local16 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "TOTAL_SHOTS", "StatValue")
		f28_local18 = f28_local18 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "HITS", "StatValue")
		f28_local20 = f28_local20 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "GIBS", "StatValue")
		f28_local22 = f28_local22 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "REVIVES", "StatValue")
		f28_local24 = f28_local24 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "DEATHS", "StatValue")
		f28_local26 = f28_local26 + UIExpression.GetDStat(f28_arg0.controller, "PlayerStatsByGameTypeGroup", CoD.Zombie.GAMETYPEGROUP_ZCLASSIC, "DISTANCE_TRAVELED", "StatValue")
	end
	local f28_local27 = "0.00"
	if f28_local16 > 0 then
		f28_local27 = string.format("%.2f", f28_local18 / f28_local16)
	end
	local f28_local28 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_kills", f28_local3, f28_local4, Engine.Localize("ZMUI_KILLS_CAPS"), 0, 0)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local28)
	local f28_local29 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_bulletsfired", f28_local15, f28_local16, Engine.Localize("ZMUI_TOTAL_SHOTS_CAPS"), 1, 0)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local29)
	local f28_local30 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_downs", f28_local11, f28_local12, Engine.Localize("ZMUI_DOWNS_CAPS"), 2, 0)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local30)
	local f28_local31 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_revives", f28_local21, f28_local22, Engine.Localize("ZMUI_REVIVES_CAPS"), 3, 0)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local31)
	local f28_local32 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_grenadekills", f28_local5, f28_local6, Engine.Localize("ZMUI_GRENADE_KILLS_CAPS"), 0, 1)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local32)
	local f28_local33 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_headshots", f28_local9, f28_local10, Engine.Localize("ZMUI_HEADSHOTS_CAPS"), 1, 1)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local33)
	local f28_local34 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_dealths", f28_local23, f28_local24, Engine.Localize("ZMUI_DEATHS_CAPS"), 2, 1)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local34)
	local f28_local35 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_gibs", f28_local19, f28_local20, Engine.Localize("ZMUI_GIBS_CAPS"), 3, 1)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local35)
	local f28_local36 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_perksdrank", f28_local7, f28_local8, Engine.Localize("ZMUI_PERKS_DRANK_CAPS"), 0, 2)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local36)
	local f28_local37 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_doorspurchased", f28_local13, f28_local14, Engine.Localize("ZMUI_DOORS_OPENED_CAPS"), 1, 2)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local37)
	local f28_local38 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_accuracy", f28_local17, f28_local27, Engine.Localize("ZMUI_ACCURACY_CAPS"), 2, 2)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local38)
	local f28_local39 = CoD.DisplayStatBox.New("menu_zm_lobby_aar_icons_distancetraveled", f28_local25, f28_local26, Engine.Localize("ZMUI_DISTANCE_TRAVELED_CAPS"), 3, 2)
	f28_arg0.body.zombieStatsContainer:addElement(f28_local39)
	local f28_local40 = 5
	local f28_local41 = CoD.DisplayStatBox.StatsPaneWidth / 2 - f28_local40
	local f28_local42 = 0.6
	local f28_local43 = f28_local41 * f28_local42
	local f28_local44 = 0
	local f28_local45 = 3
	local f28_local46 = 20
	local f28_local47 = CoD.DisplayStatBox.StatBoxY + CoD.DisplayStatBox.StatBoxYIncr * f28_local45 + CoD.textSize.Default + f28_local44
	local f28_local48 = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f28_local41 - f28_local40 + f28_local46,
		right = -f28_local40 + f28_local46,
		topAnchor = true,
		bottomAnchor = false,
		top = f28_local47,
		bottom = f28_local47 + f28_local43
	})
	f28_arg0.body.zombieStatsContainer:addElement(f28_local48)
	local f28_local49 = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 5,
		bottom = 5
	})
	f28_local49:setImage(RegisterMaterial("menu_zm_popup"))
	f28_local48:addElement(f28_local49)
	local f28_local50 = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 1,
		topAnchor = true,
		bottomAnchor = false,
		top = -CoD.textSize.Default,
		bottom = 0
	})
	f28_local50:setText(Engine.Localize("ZMUI_FAVORITE_WEAPON_CAPS"))
	f28_local48:addElement(f28_local50)
	local f28_local51 = CoD.LobbyPanes.GetFavoriteWeaponByGameTypeGroup_Zombies(f28_arg0, f28_arg1)
	if f28_local51 > 0 then
		local f28_local52 = UIExpression.ToUpper(controller, Engine.Localize(UIExpression.GetItemName(f28_arg0.controller, f28_local51)))
		local f28_local53 = UIExpression.GetItemImage(f28_arg0.controller, f28_local51)
		local f28_local54 = RegisterMaterial(f28_local53)
		local f28_local55 = 2 * f28_local43 / 3
		local f28_local56 = 5 * f28_local41 / 6
		local f28_local57 = LUI.UIImage.new({
			leftAnchor = true,
			rightAnchor = false,
			left = 10,
			right = 10 + f28_local56,
			topAnchor = true,
			bottomAnchor = false,
			top = f28_local43 / 9,
			bottom = f28_local43 / 9 + f28_local55,
			material = f28_local54
		})
		f28_local48:addElement(f28_local57)
	end
end
