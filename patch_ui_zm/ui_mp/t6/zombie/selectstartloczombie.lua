CoD.SelectStartLocZombie = {}
CoD.SelectStartLocZombie.StartLocInfoWidth = 400
CoD.SelectStartLocZombie.StartLocInfoHeight = 200
CoD.SelectStartLocZombie.StartLocInfoNewWidth = 64
CoD.SelectStartLocZombie.StartLocInfoNewHeight = 32
CoD.SelectStartLocZombie.StartLocInfoNewMaterial = "menu_mp_lobby_new_small"
CoD.SelectStartLocZombie.StartLocIconPulseDurationMax = 800
CoD.SelectStartLocZombie.StartLocIconPulseDurationMin = 400
CoD.SelectStartLocZombie.StartLocIconPulseAlphaHighMin = 0.7
CoD.SelectStartLocZombie.StartLocIconPulseAlphaLowMax = 0.3
CoD.SelectStartLocZombie.StartLocOptionInfoWidth = 225
CoD.SelectStartLocZombie.StartLocOptionInfoHeight = 200
if CoD.Zombie.miniGameDisabled == false then
	CoD.SelectStartLocZombie.ZombieDotCount = 60
	CoD.SelectStartLocZombie.ZombieDotLeftMax = 600
	CoD.SelectStartLocZombie.ZombieDotTopMax = 300
	CoD.SelectStartLocZombie.ZombieDotWidth = 6
	CoD.SelectStartLocZombie.ZombieDotHeight = 6
	CoD.SelectStartLocZombie.ZombieDotMovingSpeed = 0.005
	CoD.SelectStartLocZombie.ZombieDotMovingDirMax = 180
	CoD.SelectStartLocZombie.ZombieDotPathNodeCount = 10
	CoD.SelectStartLocZombie.ZombieDotPathNodes = {}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[1] = {
		left = -350,
		top = -100,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[2] = {
		left = -350,
		top = 100,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[3] = {
		left = -100,
		top = 188,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[4] = {
		left = 100,
		top = 188,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[5] = {
		left = 350,
		top = 100,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[6] = {
		left = 350,
		top = -100,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[7] = {
		left = 150,
		top = -200,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[8] = {
		left = -150,
		top = -200,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[9] = {
		left = 150,
		top = 0,
		radius = 30
	}
	CoD.SelectStartLocZombie.ZombieDotPathNodes[10] = {
		left = -150,
		top = 0,
		radius = 30
	}
end
LUI.createMenu.SelectStartLocZM = function (f1_arg0)
	CoD.Fog.SetGameMap(f1_arg0, Dvar.ui_mapname:get())
	local f1_local0 = CoD.Zombie.GetUIMapName()
	if f1_local0 == CoD.Zombie.MAP_ZM_HIGHRISE then
		CoD.SelectStartLocZombie.StartLocInfoWidth = 1280
		CoD.SelectStartLocZombie.StartLocInfoHeight = 720
	elseif f1_local0 == CoD.Zombie.MAP_ZM_PRISON then
		CoD.SelectStartLocZombie.StartLocInfoWidth = 640
		CoD.SelectStartLocZombie.StartLocInfoHeight = 360
	elseif f1_local0 == CoD.Zombie.MAP_ZM_BURIED then
		CoD.SelectStartLocZombie.StartLocInfoWidth = 426
		CoD.SelectStartLocZombie.StartLocInfoHeight = 426
	else
		CoD.SelectStartLocZombie.StartLocInfoWidth = 400
		CoD.SelectStartLocZombie.StartLocInfoHeight = 200
	end
	local f1_local1 = CoD.Menu.New("SelectStartLocZM")
	f1_local1.m_ownerController = f1_arg0
	f1_local1:setPreviousMenu("SelectMapZM")
	f1_local1:registerEventHandler("open_menu", CoD.SelectStartLocZombie.OpenMenu)
	f1_local1:registerEventHandler("startloc_option_selected", CoD.SelectStartLocZombie.StartLocOptionSelected)
	f1_local1.isPublicMatch = Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH)
	if f1_local1.isPublicMatch then
		f1_local1:registerEventHandler("partylobby_update", CoD.SelectStartLocZombie.PartyLobbyUpdate)
	end
	if CoD.useMouse then
		f1_local1:registerEventHandler("startloc_mouseover", CoD.SelectStartLocZombie.StartLocMouseOver)
		f1_local1:registerEventHandler("startloc_mouseclick", CoD.SelectStartLocZombie.StartLocMouseClick)
	end
	f1_local1:registerEventHandler("button_prompt_search_preferences", CoD.SelectStartLocZombie.ButtonPromptSearchPreferences)
	f1_local1.addSearchPreferencesButton = CoD.SelectStartLocZombie.AddSearchPreferencesButtonPrompt
	f1_local1:addSelectButton()
	f1_local1:addBackButton()
	if f1_local1.isPublicMatch and CoD.PlaylistCategoryFilter ~= CoD.Zombie.PLAYLIST_CATEGORY_FILTER_SOLOMATCH then
		f1_local1:addSearchPreferencesButton()
	end
	f1_local1:registerEventHandler("button_prompt_back", CoD.SelectStartLocZombie.BackButton)
	if not f1_local1.isPublicMatch or Engine.PartyGetMemberCount() > 0 then
		CoD.SelectStartLocZombie.PopulateStartLocs(f1_local1, f1_arg0)
	end
	CoD.GameGlobeZombie.gameGlobe.currentMenu = f1_local1
	CoD.GameMapZombie.gameMap.currentMenu = f1_local1
	if CoD.Zombie.miniGameDisabled == false then
		f1_local1.zombieDots = {}
		f1_local1.zombieDotContainer = LUI.UIElement.new()
		f1_local1.zombieDotContainer:setAlpha(0)
		f1_local1.zombieDotContainer:setLeftRight(true, true, 0, 0)
		f1_local1.zombieDotContainer:setTopBottom(true, true, 0, 0)
		f1_local1:addElement(f1_local1.zombieDotContainer)
		local f1_local2 = RegisterMaterial("menu_zm_map_zombie_dot")
		for f1_local6 = 1, CoD.SelectStartLocZombie.ZombieDotCount do
			local f1_local7 = math.random(-CoD.SelectStartLocZombie.ZombieDotLeftMax, CoD.SelectStartLocZombie.ZombieDotLeftMax)
			local f1_local8 = math.random(-CoD.SelectStartLocZombie.ZombieDotTopMax, CoD.SelectStartLocZombie.ZombieDotTopMax)
			local f1_local9 = LUI.UIImage.new()
			f1_local9:setLeftRight(false, false, f1_local7, f1_local7 + CoD.SelectStartLocZombie.ZombieDotWidth)
			f1_local9:setTopBottom(false, false, f1_local8, f1_local8 + CoD.SelectStartLocZombie.ZombieDotHeight)
			f1_local9:setImage(f1_local2)
			f1_local9.currentPathNodeIndex = CoD.SelectStartLocZombie.ZombieMoveFindClosestNodeIndex(f1_local7, f1_local8)
			f1_local9:registerEventHandler("transition_complete_zombie_move", CoD.SelectStartLocZombie.ZombieMoveFinish)
			f1_local1.zombieDotContainer:addElement(f1_local9)
			f1_local1.zombieDots[f1_local6] = f1_local9
		end
	end
	return f1_local1
end
function CoD.SelectStartLocZombie.ButtonPromptSearchPreferences(f2_arg0, f2_arg1)
	f2_arg0:openPopup("SearchPreferences", f2_arg1.controller)
end
function CoD.SelectStartLocZombie.AddSearchPreferencesButtonPrompt(f3_arg0)
	f3_arg0.searchPreferencesButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("MPUI_SEARCH_PREFERENCES"), f3_arg0, "button_prompt_search_preferences", false, nil, false, nil, "S")
	f3_arg0:addRightButtonPrompt(f3_arg0.searchPreferencesButton)
end
function CoD.SelectStartLocZombie.OpenMenu(f4_arg0, f4_arg1)
	if f4_arg1.menuName ~= nil and CoD.Zombie.OpenMenuEventMenuNames[f4_arg1.menuName] == 1 then
		if f4_arg0.skipOpenMenuEvent == true then
			if f4_arg1.menuName == "MainLobby" and f4_arg0.isPublicMatch == true then
				CoD.SwitchToPlayerMatchLobby(f4_arg1.controller)
			end
		else
			CoD.GameGlobeZombie.MoveToCornerFromUp(f4_arg1.controller)
			CoD.Lobby.OpenMenu(f4_arg0, f4_arg1)
		end
	end
	f4_arg0.skipOpenMenuEvent = nil
end
function CoD.SelectStartLocZombie.PartyLobbyUpdate(f5_arg0, f5_arg1)
	if f5_arg0 == nil then
		return
	end
	if f5_arg1 ~= nil and f5_arg1.actualPartyMemberCount ~= nil and f5_arg1.actualPartyMemberCount > 0 and not f5_arg0.startLocsPopulated then
		CoD.SwitchToPlayerMatchLobby(f5_arg1.controller)
		CoD.SelectStartLocZombie.PopulateStartLocs(f5_arg0, f5_arg1.controller)
		CoD.SelectStartLocZombie.GoToPreChoices(f5_arg0, f5_arg1)
	end
	f5_arg0:dispatchEventToChildren(f5_arg1)
end
function CoD.SelectStartLocZombie.PopulateStartLocs(f6_arg0, f6_arg1)
	f6_arg0.startLocsPopulated = true
	if f6_arg0.isPublicMatch then
		f6_arg0.totalStartLocationPlayerCount = 0
		f6_arg0.totalStartLocationOptionPlayerCount = 0
		if CoD.PlaylistCategoryFilter == nil then
			local f6_local0 = Engine.GetPlaylistID()
			CoD.PlaylistCategoryFilter = Engine.GetPlaylistCategoryFilter(f6_arg1, f6_local0)
		end
	end
	f6_arg0.startLocInfos = {}
	local f6_local0 = CoD.SelectStartLocZombie.GetStartLocs(f6_arg0, f6_arg1)
	f6_arg0.startLocCount = 0
	local f6_local1 = {
		leftAnchor = false,
		rightAnchor = false,
		left = -CoD.Menu.Width * 0.5,
		right = CoD.Menu.Width * 0.5,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.Menu.Height * 0.5,
		bottom = CoD.Menu.Height * 0.5
	}
	local f6_local2 = LUI.UIElement.new(f6_local1)
	f6_arg0:addElement(f6_local2)
	f6_local2.handleGamepadButton = CoD.SelectStartLocZombie.StartLocGamepadButton
	f6_arg0.startLocContainer = f6_local2
	f6_arg0.startLocContainer.currentMenu = f6_arg0
	local f6_local3 = LUI.UIElement.new(f6_local1)
	f6_local3:setAlpha(0)
	f6_arg0:addElement(f6_local3)
	f6_arg0.startLocNewOverlayContainer = f6_local3
	f6_local3:registerAnimationState("show", {
		alpha = 1
	})
	f6_local3:registerAnimationState("hide", {
		alpha = 0
	})
	local f6_local4
	for f6_local8, f6_local9 in pairs(f6_local0) do
		if not f6_arg0.isPublicMatch or f6_local9.filter == CoD.PlaylistCategoryFilter then
			f6_local9.ref, f6_local4 = string.gsub(f6_local9.ref, "_solo", "", 1)
			local f6_local10 = tonumber(UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 8))
			local f6_local11 = tonumber(UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 9))
			local f6_local12 = tonumber(UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 17))
			local f6_local13 = tonumber(UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 18))
			local f6_local14 = {
				leftAnchor = false,
				rightAnchor = false,
				left = -CoD.SelectStartLocZombie.StartLocInfoWidth * 0.5 + f6_local10,
				right = CoD.SelectStartLocZombie.StartLocInfoWidth * 0.5 + f6_local10,
				topAnchor = false,
				bottomAnchor = false,
				top = -CoD.SelectStartLocZombie.StartLocInfoHeight * 0.5 + f6_local11,
				bottom = CoD.SelectStartLocZombie.StartLocInfoHeight * 0.5 + f6_local11,
				alpha = 0
			}
			local f6_local15 = LUI.UIElement.new(f6_local14)
			f6_local2:addElement(f6_local15)
			f6_local15.startLocIcon = LUI.UIStreamedImage.new({
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				topAnchor = true,
				bottomAnchor = true,
				top = 0,
				bottom = 0,
				alpha = 0
			})
			f6_local15:addElement(f6_local15.startLocIcon)
			f6_local15.newImage = LUI.UIImage.new()
			f6_local15.newImage:setLeftRight(false, false, -CoD.SelectStartLocZombie.StartLocInfoNewWidth * 0.5 + f6_local12, CoD.SelectStartLocZombie.StartLocInfoNewWidth * 0.5 + f6_local12)
			f6_local15.newImage:setTopBottom(false, false, -CoD.SelectStartLocZombie.StartLocInfoNewHeight * 0.5 + f6_local13, CoD.SelectStartLocZombie.StartLocInfoNewHeight * 0.5 + f6_local13)
			f6_local15.newImage:setAlpha(1)
			f6_local15.newImage:setRGB(1, 1, 1)
			f6_local15.newImage:setImage(RegisterMaterial(CoD.SelectStartLocZombie.StartLocInfoNewMaterial))
			f6_local3:addElement(f6_local15.newImage)
			if CoD.SelectStartLocZombie.SeenStartLocation(f6_arg1, CoD.Zombie.GetUIMapName(), f6_local9.ref) then
				f6_local15.newImage:setAlpha(0)
			end
			f6_local15:registerAnimationState("hide", {
				alpha = 0
			})
			f6_local15:registerAnimationState("show", {
				alpha = 1
			})
			f6_local15:registerAnimationState("disabled", {
				alpha = 0.1
			})
			local f6_local16 = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 6)
			local f6_local17 = RegisterMaterial(f6_local16)
			f6_local15.startLocIcon:setImage(f6_local17)
			f6_local15.startLocIcon:setAlpha(0)
			f6_local15.startLocIcon:setupUIStreamedImage(0)
			f6_local15.startLocIcon:registerAnimationState("show_default", {
				alpha = 0
			})
			f6_local15.startLocIcon:registerAnimationState("show_selected", {
				alpha = 1
			})
			f6_local15.startLocIcon:registerEventHandler("transition_complete_selected_pulse_high", CoD.SelectStartLocZombie.StartLocIconPulseHighFinish)
			f6_local15.startLocIcon:registerEventHandler("transition_complete_selected_pulse_low", CoD.SelectStartLocZombie.StartLocIconPulseLowFinish)
			f6_local15.name = f6_local9.name
			f6_local15.ref = f6_local9.ref
			f6_local15.description = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 5)
			f6_local15.image = RegisterMaterial(UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 6))
			f6_local15.startLocX = f6_local10
			f6_local15.startLocY = f6_local11
			f6_local15.startLocOptionX = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 10)
			f6_local15.startLocOptionY = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 11)
			f6_local15.leftStartLoc = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 12)
			f6_local15.rightStartLoc = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 13)
			f6_local15.upStartLoc = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 14)
			f6_local15.downStartLoc = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 15)
			if f6_arg0.isPublicMatch then
				f6_local15.playlists = f6_local9.playlists
				if CoD.PlaylistCategoryFilter == "playermatch" then
					f6_local15.playerCount = f6_local9.playerCount
					f6_arg0.totalStartLocationPlayerCount = f6_arg0.totalStartLocationPlayerCount + f6_local9.playerCount
				end
			end
			f6_local15.currentMenu = f6_arg0
			f6_arg0.startLocCount = f6_arg0.startLocCount + 1
			f6_local15.index = f6_arg0.startLocCount
			f6_arg0.startLocInfos[f6_arg0.startLocCount] = f6_local15
			if CoD.Zombie.miniGameDisabled == false then
				CoD.SelectStartLocZombie.ZombieDotPathNodeCount = CoD.SelectStartLocZombie.ZombieDotPathNodeCount + 1
				CoD.SelectStartLocZombie.ZombieDotPathNodes[CoD.SelectStartLocZombie.ZombieDotPathNodeCount] = {
					left = f6_local10,
					top = f6_local11,
					radius = 50
				}
			end
			if CoD.useMouse then
				local f6_local18 = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 19)
				local f6_local19 = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 20)
				local f6_local20 = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 21)
				local f6_local21 = UIExpression.TableLookup(f6_arg1, CoD.gametypesTable, 0, 5, 3, f6_local9.ref, 22)
				local f6_local22 = LUI.UIElement.new()
				if f6_local18 ~= "" and f6_local19 ~= "" and f6_local20 ~= "" and f6_local21 ~= "" then
					f6_local22:setLeftRight(false, false, -f6_local20 * 0.5 + f6_local18, f6_local20 * 0.5 + f6_local18)
					f6_local22:setTopBottom(false, false, -f6_local21 * 0.5 + f6_local19, f6_local21 * 0.5 + f6_local19)
				else
					f6_local22:setLeftRight(true, true, 0, 0)
					f6_local22:setTopBottom(true, true, 0, 0)
				end
				f6_local22.startLocInfo = f6_local15
				f6_local22:setHandleMouse(true)
				f6_local22:registerEventHandler("mouseenter", CoD.SelectStartLocZombie.StartLocInfoMouseListener_MouseEnter)
				f6_local22:registerEventHandler("leftmouseup", CoD.SelectStartLocZombie.StartLocInfoMouseListener_LeftMouseUp)
				f6_local22:registerEventHandler("leftmousedown", CoD.NullFunction)
				f6_local15:addElement(f6_local22)
			end
		end
	end
	local f6_local5 = {
		leftAnchor = false,
		rightAnchor = false,
		left = -CoD.SelectStartLocZombie.StartLocOptionInfoWidth * 0.5,
		right = CoD.SelectStartLocZombie.StartLocOptionInfoWidth * 0.5,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.SelectStartLocZombie.StartLocOptionInfoHeight * 0.5,
		bottom = CoD.SelectStartLocZombie.StartLocOptionInfoHeight * 0.5,
		alpha = 0
	}
	f6_arg0.startLocOptionInfo = LUI.UIElement.new(f6_local5)
	f6_arg0.startLocOptionInfo:registerAnimationState("hide", {
		alpha = 0
	})
	f6_arg0.startLocOptionInfo.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.SelectStartLocZombie.StartLocOptionInfoWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.SelectStartLocZombie.StartLocOptionInfoHeight
	})
	f6_arg0.startLocOptionInfo:addElement(f6_arg0.startLocOptionInfo.buttonList)
	f6_arg0:addElement(f6_arg0.startLocOptionInfo)
	if f6_arg0.isPublicMatch and CoD.PlaylistCategoryFilter == "playermatch" then
		f6_local2.playerCount = LUI.UIText.new()
		f6_local2.playerCount:setLeftRight(true, false, 0, 0)
		f6_local2.playerCount:setTopBottom(false, true, -30 - CoD.textSize.Big, -30)
		f6_local2.playerCount:setFont(CoD.fonts.Big)
		f6_local2.playerCount:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f6_local2:addElement(f6_local2.playerCount)
	end
	CoD.SelectStartLocZombie.SetCurrentStartLocInfoIndex(f6_arg0)
	f6_arg0.isGameTypeListOpenned = false
	f6_arg0.isBackToStartLoc = false
	f6_arg0.m_inputDisabled = true
end
function CoD.SelectStartLocZombie.GetStartLocs(f7_arg0, f7_arg1, f7_arg2)
	if f7_arg0 and f7_arg0.isPublicMatch == true then
		if CoD.Zombie.PlayListCurrentSuperCategoryIndex == nil then
			local f7_local0 = Engine.GetPlaylistID()
			CoD.Zombie.PlayListCurrentSuperCategoryIndex = Engine.GetPlaylistSuperCategoryID(f7_local0)
		end
		return Engine.GetPlaylistCategories(CoD.Zombie.PlayListCurrentSuperCategoryIndex)
	else
		local f7_local0 = CoD.Zombie.GetUIMapName()
		if f7_arg2 then
			f7_local0 = f7_arg2
		end
		local f7_local1 = Engine.GetStartLocsZombie(f7_local0)
		for f7_local5, f7_local6 in pairs(f7_local1) do
			local f7_local7 = Engine.GetGamemodesZombie(f7_local0, f7_local6.ref)
			local f7_local8 = false
			for f7_local12, f7_local13 in pairs(f7_local7) do
				if Engine.HasDLCContent(UIExpression.TableLookup(nil, CoD.gametypesTable, 2, f7_local0, 3, f7_local6.ref, 4, f7_local13.ref, 5)) then
					f7_local8 = true
					break
				end
			end
			if not f7_local8 then
				f7_local1[f7_local5] = nil
			end
		end
		return f7_local1
	end
end
function CoD.SelectStartLocZombie.StartLocInfoSelectedFromMap(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg0.startLocInfos[f8_arg0.currentStartLocIndex]
	f8_arg0.selectedMapStartLocation = f8_local0.ref
	Engine.Exec(f8_arg1.controller, "xupdatepartystate")
	f8_local0.startLocIcon:completeAnimation()
	f8_local0.startLocIcon:setAlpha(1)
	CoD.SelectStartLocZombie.ShowStartLocOptionList(f8_arg0, f8_arg0.currentStartLocIndex, f8_arg1)
	CoD.GameMapZombie.SwitchToMapDirect(2, true, 500)
	CoD.SelectStartLocZombie.DisableNonSelectedStartLoc(f8_arg0)
	CoD.Fog.Hide(500)
end
function CoD.SelectStartLocZombie.StartLocGamepadButton(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg0.currentMenu
	if f9_local0.m_inputDisabled or f9_local0.m_ownerController ~= f9_arg1.controller then
		return
	end
	local f9_local1 = true
	if f9_arg1.down == true then
		local f9_local2 = f9_local0.currentStartLocIndex
		local f9_local3
		if f9_arg1.button == "primary" then
			Engine.PlaySound("zmb_ui_map_level_select")
			CoD.SelectStartLocZombie.StartLocInfoSelectedFromMap(f9_local0, f9_arg1)
			if f9_local0.startLocNewOverlayContainer then
				f9_local0.startLocNewOverlayContainer:animateToState("hide")
			end
		else
			f9_local3 = CoD.SelectStartLocZombie.GetNextStartLoc(f9_local0, f9_arg1)
		end
		if f9_local3 ~= nil and f9_local2 ~= f9_local0.currentStartLocIndex then
			CoD.SelectStartLocZombie.GoToStartLoc(f9_local0, f9_local2, f9_local0.currentStartLocIndex)
		end
	end
	if CoD.isPC and f9_arg1.button == "key_shortcut" and f9_arg1.key == "F9" then
		return f9_arg0:dispatchEventToChildren(f9_arg1)
	end
	return true
end
function CoD.SelectStartLocZombie.DisableNonSelectedStartLoc(f10_arg0)
	for f10_local3 = 1, f10_arg0.startLocCount do
		if f10_local3 ~= f10_arg0.currentStartLocIndex then
			local f10_local4 = f10_arg0.startLocInfos[f10_local3]
			f10_local4:animateToState("disabled", 300)
		end
	end
	if CoD.Zombie.miniGameDisabled == false then
		f10_arg0.zombieDotContainer:setAlpha(0)
	end
end
function CoD.SelectStartLocZombie.SetCurrentStartLocInfoIndex(f11_arg0)
	local f11_local0 = Dvar.ui_zm_mapstartlocation:get()
	local f11_local1
	if f11_local0 == "" then
		f11_local0 = CoD.Zombie.START_LOCATION_TRANSIT
	end
	f11_arg0.selectedMapStartLocation = f11_local0
	for f11_local5 = 1, f11_arg0.startLocCount do
		f11_local1 = f11_arg0.startLocInfos[f11_local5]
		if f11_local0 == f11_local1.ref then
			f11_arg0.currentStartLocIndex = f11_local5
			break
		end
	end
	if f11_arg0.currentStartLocIndex == nil then
		f11_arg0.currentStartLocIndex = 1
	end
end
function CoD.SelectStartLocZombie.GetNextStartLoc(f12_arg0, f12_arg1)
	local f12_local0 = f12_arg0.startLocInfos[f12_arg0.currentStartLocIndex]
	local f12_local1
	local f12_local2
	local f12_local3 = 0
	if f12_arg1.button == "left" then
		f12_local1 = f12_local0.leftStartLoc
	elseif f12_arg1.button == "right" then
		f12_local1 = f12_local0.rightStartLoc
	elseif f12_arg1.button == "up" then
		f12_local1 = f12_local0.upStartLoc
	elseif f12_arg1.button == "down" then
		f12_local1 = f12_local0.downStartLoc
	end
	if f12_local1 ~= "none" then
		for f12_local7 = 1, f12_arg0.startLocCount do
			f12_local2 = f12_arg0.startLocInfos[f12_local7]
			if f12_local2.ref == f12_local1 then
				f12_local3 = f12_local7
			end
		end
		if f12_local3 > 0 then
			f12_arg0.currentStartLocIndex = f12_local3
		end
	end
	return f12_arg0.startLocInfos[f12_arg0.currentStartLocIndex]
end
function CoD.SelectStartLocZombie.BackButton(f13_arg0, f13_arg1)
	if f13_arg0.m_ownerController ~= f13_arg1.controller then
		return true
	end
	if not f13_arg0.m_inputDisabled then
		if f13_arg0.isBackToStartLoc == true then
			f13_arg0.startLocOptionInfo:animateToState("hide")
			f13_arg0.startLocContainer.m_inputDisabled = false
			f13_arg0.startLocOptionInfo.m_inputDisabled = true
			f13_arg0.isBackToStartLoc = false
			CoD.GameMapZombie.SwitchToMapDirect(2, false, 500)
			CoD.SelectStartLocZombie.ShowStartLoc(f13_arg0)
			CoD.Fog.Show(500)
			if f13_arg0.startLocNewOverlayContainer ~= nil then
				f13_arg0.startLocNewOverlayContainer:animateToState("show")
			end
			if CoD.useMouse then
				f13_arg0.startLocOptionInfo.buttonList:registerEventHandler("leftmouseup_outside", nil)
			end
		else
			CoD.GameGlobeZombie.MoveDownShow(f13_arg1.controller)
			CoD.SelectStartLocZombie.HideStartLoc(f13_arg0)
			if f13_arg0.startLocNewOverlayContainer ~= nil then
				f13_arg0.startLocNewOverlayContainer:animateToState("hide")
			end
		end
	end
end
function CoD.SelectStartLocZombie.GetStartLocOptions(f14_arg0, f14_arg1)
	if f14_arg0.isPublicMatch == true then
		return f14_arg0.startLocInfos[f14_arg1].playlists
	else
		local f14_local0 = CoD.Zombie.GetUIMapName()
		return Engine.GetGamemodesZombie(f14_local0, f14_arg0.selectedMapStartLocation)
	end
end
function CoD.SelectStartLocZombie.ShowStartLocOptionList(f15_arg0, f15_arg1, f15_arg2)
	local f15_local0 = f15_arg2.controller
	local f15_local1 = f15_arg0.startLocInfos[f15_arg1]
	local f15_local2 = f15_arg0.startLocOptionInfo
	f15_local2.buttonList:removeAllButtons()
	local f15_local3
	if f15_arg0.isPublicMatch == true then
		f15_local3 = UIExpression.ProfileInt(f15_local0, "playlist_" .. CoD.PlaylistCategoryFilter)
		f15_arg0.totalStartLocationOptionPlayerCount = 0
	else
		f15_local3 = UIExpression.DvarString(nil, "ui_gametype")
	end
	local f15_local4
	local f15_local5 = CoD.SelectStartLocZombie.GetStartLocOptions(f15_arg0, f15_arg1)
	local f15_local6 = 0
	for f15_local10, f15_local11 in ipairs(f15_local5) do
		local f15_local12 = f15_local11.name
		if f15_local11.ref == CoD.Zombie.GAMETYPE_ZCLASSIC then
			f15_local12 = "ZMUI_" .. f15_local11.ref .. "_" .. CoD.Zombie.GetUIMapName() .. "_CAPS"
		end
		local f15_local13 = f15_local2.buttonList:addButton(Engine.Localize(f15_local12))
		f15_local13.name = f15_local12
		if f15_arg0.isPublicMatch == true then
			f15_local13.ref = f15_local11.index
			f15_local13.hintText = Engine.Localize(f15_local11.description)
			f15_local13.image = f15_local11.icon
			if CoD.PlaylistCategoryFilter == "playermatch" then
				f15_local13.playerCount = f15_local11.playerCount
				f15_arg0.totalStartLocationOptionPlayerCount = f15_arg0.totalStartLocationOptionPlayerCount + f15_local11.playerCount
			end
		else
			f15_local13.ref = f15_local11.ref
			f15_local13.gameTypeGroup = UIExpression.TableLookup(f15_local0, CoD.gametypesTable, 0, 0, 1, f15_local11.ref, 9)
			f15_local13.hintText = Engine.Localize(UIExpression.TableLookup(f15_local0, CoD.gametypesTable, 0, 0, 1, f15_local11.ref, 3) .. "_" .. f15_local1.ref)
			f15_local13.image = RegisterMaterial(UIExpression.TableLookup(f15_local0, CoD.gametypesTable, 0, 0, 1, f15_local11.ref, 4))
		end
		f15_local13.startLocation = f15_local1.ref
		local f15_local14
		if f15_arg0.isPublicMatch then
			f15_local14 = Engine.GetPlaylistGameType(f15_local0, f15_local11.index)
		else
			f15_local14 = f15_local11.ref
		end
		f15_local13.gameType = f15_local14
		local f15_local15 = UIExpression.TableLookup(f15_local0, CoD.gametypesTable, 2, CoD.Zombie.GetUIMapName(), 3, f15_local1.ref, 4, f15_local14, 6)
		local f15_local16 = CoD.SelectStartLocZombie.SeenGameModeMap(f15_local0, CoD.Zombie.GetUIMapName(), f15_local1.ref, f15_local14)
		if f15_local15 == "left" then
			f15_local13:showZMNewIcon(not f15_local16, nil, true)
		elseif f15_local15 == "right" then
			f15_local13:showZMNewIcon(not f15_local16, nil, false)
		end
		f15_local13:registerEventHandler("button_action", CoD.SelectStartLocZombie.StartLocOptionButton)
		f15_local13:registerEventHandler("gain_focus", CoD.SelectStartLocZombie.StartLocOptionButtonGainFocus)
		f15_local13.currentMenu = f15_arg0
		if f15_local4 == nil then
			f15_local4 = f15_local13
		end
		if f15_local3 == f15_local13.ref then
			f15_local4 = f15_local13
		end
		f15_local6 = f15_local6 + 1
		if f15_arg0.isPublicMatch == false then
			if Engine.PartyGetPlayerCount() > CoD.Zombie.GameTypeGroups[f15_local13.gameType].maxPlayers then
				f15_local13:disable()
			end
		else
			local f15_local17 = CoD.Zombie.GameTypeGroups[f15_local13.gameType].maxTeamPlayers
			if f15_local17 and f15_local17 < Engine.PartyGetPlayerCount() then
				f15_local13:disable()
			end
		end
	end
	if CoD.useController then
		f15_local4:processEvent({
			name = "gain_focus"
		})
	end
	local f15_local7 = f15_local1.startLocOptionX
	local f15_local8 = f15_local7 + CoD.SelectStartLocZombie.StartLocOptionInfoWidth
	local f15_local9 = f15_local1.startLocOptionY
	local f15_local10 = f15_local9 + (CoD.CoD9Button.Height + CoD.ButtonList.ButtonSpacing) * f15_local6
	local f15_local11 = {
		leftAnchor = false,
		rightAnchor = false,
		left = f15_local7,
		right = f15_local8,
		topAnchor = false,
		bottomAnchor = false,
		top = f15_local9,
		bottom = f15_local10,
		alpha = 1
	}
	f15_local2:registerAnimationState("show", f15_local11)
	f15_local2:animateToState("show")
	f15_arg0.startLocContainer.m_inputDisabled = true
	f15_local2.m_inputDisabled = false
	f15_arg0.isBackToStartLoc = true
	f15_arg0.isGameTypeListOpenned = true
	if CoD.useMouse then
		f15_local2.buttonList:setHandleMouseButton(true)
		f15_local2.buttonList:registerEventHandler("setup_flyout_back", CoD.SelectStartLocZombie.SetupFlyoutBack)
		local f15_local12 = LUI.UITimer.new(25, {
			name = "setup_flyout_back",
			controller = f15_arg2.controller
		}, true)
		f15_local2.buttonList:addElement(f15_local12)
	end
end
function CoD.SelectStartLocZombie.SetupFlyoutBack(f16_arg0, f16_arg1)
	f16_arg0:registerEventHandler("leftmouseup_outside", CoD.SelectStartLocZombie.FlyoutBack)
end
function CoD.SelectStartLocZombie.FlyoutBack(f17_arg0, f17_arg1)
	f17_arg0:registerEventHandler("leftmouseup_outside", nil)
	f17_arg0:dispatchEventToParent({
		name = "button_prompt_back",
		controller = f17_arg1.controller
	})
end
function CoD.SelectStartLocZombie.StartLocOptionButtonGainFocus(f18_arg0, f18_arg1)
	CoD.CoD9Button.GainFocus(f18_arg0, f18_arg1)
	if f18_arg0.currentMenu.isPublicMatch and CoD.PlaylistCategoryFilter == "playermatch" then
		local f18_local0 = UIExpression.FormatNumberWithCommas(nil, f18_arg0.playerCount)
		local f18_local1 = UIExpression.FormatNumberWithCommas(nil, f18_arg0.currentMenu.totalStartLocationOptionPlayerCount)
		f18_arg0.currentMenu.startLocContainer.playerCount:setText(Engine.Localize("ZMUI_GAMETYPE_USER_COUNT", f18_local0, f18_local1, f18_arg0.name))
	end
end
function CoD.SelectStartLocZombie.GoToStartLoc(f19_arg0, f19_arg1, f19_arg2)
	if f19_arg1 > 0 then
		local f19_local0 = f19_arg0.startLocInfos[f19_arg1]
		f19_local0.startLocIcon:animateToState("show_default")
		f19_local0.newImage:animateToState("show_default")
	end
	local f19_local0 = f19_arg0.startLocInfos[f19_arg2]
	f19_local0.startLocIcon:animateToState("show_selected")
	f19_local0.newImage:animateToState("show_selected")
	CoD.SelectStartLocZombie.StartLocIconStartPulse(f19_local0.startLocIcon)
	f19_arg0.startLocNewOverlayContainer:animateToState("show")
	if f19_arg0.isPublicMatch == true and CoD.PlaylistCategoryFilter == "playermatch" then
		local f19_local1 = UIExpression.FormatNumberWithCommas(nil, f19_local0.playerCount)
		local f19_local2 = UIExpression.FormatNumberWithCommas(nil, f19_arg0.totalStartLocationPlayerCount)
		f19_arg0.startLocContainer.playerCount:setText(Engine.Localize("ZMUI_START_LOCATION_USER_COUNT", f19_local1, f19_local2, f19_local0.name))
	end
	f19_arg0.startLocOptionInfo:animateToState("hide")
	f19_arg0.isGameTypeListOpenned = false
	f19_arg0.startLocOptionInfo.m_inputDisabled = true
	f19_arg0.startLocContainer.m_inputDisabled = false
	Engine.PlaySound("zmb_ui_map_level_switch")
end
function CoD.SelectStartLocZombie.StartLocOptionButton(f20_arg0, f20_arg1)
	if f20_arg0.currentMenu.isGameTypeListOpenned == true then
		CoD.SelectStartLocZombie.SawGameModeMap(f20_arg1.controller, CoD.Zombie.GetUIMapName(), f20_arg0.startLocation, f20_arg0.gameType)
		f20_arg0:dispatchEventToParent({
			name = "startloc_option_selected",
			controller = f20_arg1.controller,
			ref = f20_arg0.ref,
			group = f20_arg0.gameTypeGroup
		})
	end
end
function CoD.SelectStartLocZombie.SetUIMapName(f21_arg0, f21_arg1)
	local f21_local0 = Dvar.ui_mapname:get()
	local f21_local1 = Dvar.ui_zm_mapstartlocation:get()
	local f21_local2 = Dvar.ui_gametype:get()
	if f21_local0 ~= "" and string.find(f21_local0, CoD.Zombie.MAP_ZM_TRANSIT) ~= nil then
		if f21_local1 == CoD.Zombie.START_LOCATION_DINER and f21_local2 == CoD.Zombie.GAMETYPE_ZCLEANSED then
			Engine.SetDvar("ui_mapname", CoD.Zombie.MAP_ZM_TRANSIT_DR)
		elseif f21_local1 == CoD.Zombie.START_LOCATION_FARM and f21_local2 == CoD.Zombie.GAMETYPE_ZCLEANSED then
			Engine.SetDvar("ui_mapname", CoD.Zombie.MAP_ZM_TRANSIT_TM)
		elseif f21_local1 == CoD.Zombie.START_LOCATION_TOWN and f21_local2 == CoD.Zombie.GAMETYPE_ZMEAT then
			Engine.SetDvar("ui_mapname", CoD.Zombie.MAP_ZM_TRANSIT_TM)
		elseif f21_local1 == CoD.Zombie.START_LOCATION_TUNNEL and f21_local2 == CoD.Zombie.GAMETYPE_ZMEAT then
			Engine.SetDvar("ui_mapname", CoD.Zombie.MAP_ZM_TRANSIT_TM)
		else
			Engine.SetDvar("ui_mapname", CoD.Zombie.MAP_ZM_TRANSIT)
		end
	end
end
function CoD.SelectStartLocZombie.GameTypeSelected(f22_arg0, f22_arg1)
	local f22_local0 = Dvar.ui_gametype:get()
	Engine.Exec(f22_arg1.controller, "resetCustomGametype")
	Engine.SetGametype(f22_arg1.ref)
	Engine.SetDvar("ui_gametype", f22_arg1.ref)
	Engine.SetDvar("ui_zm_gamemodegroup", f22_arg1.group)
	Engine.SetDvar("ui_zm_mapstartlocation", f22_arg0.selectedMapStartLocation)
	Engine.Exec(f22_arg1.controller, "xupdatepartystate")
	Engine.SetProfileVar(f22_arg1.controller, CoD.profileKey_gametype, f22_arg1.ref)
	Engine.PartyHostClearUIState()
	Engine.CommitProfileChanges(f22_arg0.m_ownerController)
	CoD.SelectStartLocZombie.SetUIMapName(f22_arg0, f22_arg1)
	if f22_local0 ~= f22_arg1.ref then
		Engine.PartyHostReassignTeams()
	end
	Engine.PartySetMaxPlayerCount(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxPlayers)
	local f22_local1
	if UIExpression.SessionMode_IsSystemlinkGame() == 1 then
		f22_local1 = f22_arg0:openMenu("PrivateLocalGameLobby", f22_arg1.controller)
		f22_local1:setPreviousMenu("MainMenu")
		Dvar.party_maxplayers_systemlink:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxPlayers)
		Dvar.party_maxlocalplayers_systemlink:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxLocalPlayers)
	elseif Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true then
		if CoD.isWIIU then
			local f22_local2 = UIExpression.DvarInt(nil, "party_maxlocalplayers_privatematch")
			if f22_local2 < CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxPlayers then
				Dvar.party_maxplayers:set(f22_local2)
			end
		end
		f22_local1 = f22_arg0:openMenu("SplitscreenGameLobby", f22_arg1.controller)
		f22_local1:setPreviousMenu("MainMenu")
		Dvar.party_maxplayers_local_splitscreen:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxLocalSplitScreenPlayers)
		Dvar.party_maxlocalplayers_local_splitscreen:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxLocalSplitScreenPlayers)
	else
		f22_local1 = f22_arg0:openMenu("PrivateOnlineGameLobby", f22_arg1.controller)
		f22_local1:setPreviousMenu("MainLobby")
		f22_local1:registerAnimationState("hide", {
			alpha = 0
		})
		f22_local1:animateToState("hide")
		f22_local1:registerAnimationState("show", {
			alpha = 1
		})
		f22_local1:animateToState("show", 500)
		Dvar.party_maxplayers_privatematch:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxPlayers)
		Dvar.party_maxlocalplayers_privatematch:set(CoD.Zombie.GameTypeGroups[f22_arg1.ref].maxLocalPlayers)
	end
	Engine.Exec(f22_arg0.partyHostcontroller, "xsessionupdate")
	f22_arg0:close()
	if f22_local1 ~= nil and UIExpression.ProfileInt(f22_arg1.controller, "com_first_time_privategame_host_zm") == 1 and f22_arg1.ref ~= "zcleansed" then
		f22_local1:openPopup("SelectDifficultyLevelZM", f22_arg1.controller)
	end
end
function CoD.SelectStartLocZombie.PlaylistSelected(f23_arg0, f23_arg1)
	Engine.SetPlaylistID(f23_arg1.ref)
	Engine.SetProfileVar(f23_arg1.controller, "playlist_" .. CoD.PlaylistCategoryFilter, tostring(f23_arg1.ref))
	Engine.PartyHostClearUIState()
	if CoD.PlaylistCategoryFilter == CoD.Zombie.PLAYLIST_CATEGORY_FILTER_SOLOMATCH then
		Engine.ExecNow(f23_arg1.controller, "xstartpartyhost")
	else
		Engine.Exec(f23_arg1.controller, "xstartparty")
	end
	Engine.Exec(f23_arg1.controller, "updategamerprofile")
	local f23_local0 = f23_arg0:openMenu("PublicGameLobby", f23_arg1.controller)
	f23_local0:setPreviousMenu("MainLobby")
	f23_local0:setAlpha(0)
	f23_local0:beginAnimation("show", 500)
	f23_local0:setAlpha(1)
	f23_arg0:close()
end
function CoD.SelectStartLocZombie.StartLocOptionSelected(f24_arg0, f24_arg1)
	Engine.PlaySound("zmb_ui_map_level_select")
	if f24_arg0.isPublicMatch == true then
		CoD.SelectStartLocZombie.PlaylistSelected(f24_arg0, f24_arg1)
	else
		CoD.SelectStartLocZombie.GameTypeSelected(f24_arg0, f24_arg1)
	end
end
function CoD.SelectStartLocZombie.GoToPreChoices(f25_arg0, f25_arg1)
	CoD.SelectStartLocZombie.SetCurrentStartLocInfoIndex(f25_arg0)
	local f25_local0
	for f25_local4 = 1, f25_arg0.startLocCount do
		f25_local0 = f25_arg0.startLocInfos[f25_local4]
		if f25_arg0.currentStartLocIndex == f25_local4 then
			f25_local0.startLocIcon:animateToState("show_selected")
			CoD.SelectStartLocZombie.ShowStartLocOptionList(f25_arg0, f25_local4, f25_arg1)
			f25_local0:setAlpha(1)
		else
			f25_local0:animateToState("disabled", 300)
		end
	end
	f25_arg0.m_inputDisabled = false
end
function CoD.SelectStartLocZombie.ShowStartLoc(f26_arg0)
	if f26_arg0.startLocCount == nil then
		return
	end
	for f26_local3 = 1, f26_arg0.startLocCount do
		local f26_local4 = f26_arg0.startLocInfos[f26_local3]
		f26_local4:animateToState("show", 300)
	end
	f26_arg0.m_inputDisabled = false
	CoD.SelectStartLocZombie.GoToStartLoc(f26_arg0, 0, f26_arg0.currentStartLocIndex)
	if CoD.Zombie.miniGameDisabled == false then
		CoD.SelectStartLocZombie.ZombieMoveStart(f26_arg0)
	end
end
function CoD.SelectStartLocZombie.HideStartLoc(f27_arg0)
	if f27_arg0.startLocCount == nil then
		return
	end
	for f27_local3 = 1, f27_arg0.startLocCount do
		local f27_local4 = f27_arg0.startLocInfos[f27_local3]
		f27_local4:animateToState("hide")
	end
	f27_arg0.startLocOptionInfo:animateToState("hide")
	if CoD.Zombie.miniGameDisabled == false then
		f27_arg0.zombieDotContainer:setAlpha(0)
	end
end
function CoD.SelectStartLocZombie.StartLocIconStartPulse(f28_arg0)
	local f28_local0 = math.random(CoD.SelectStartLocZombie.StartLocIconPulseDurationMin, CoD.SelectStartLocZombie.StartLocIconPulseDurationMax)
	f28_arg0:beginAnimation("selected_pulse_high", f28_local0)
	local f28_local1 = math.max(math.random(), CoD.SelectStartLocZombie.StartLocIconPulseAlphaHighMin)
	f28_arg0:setAlpha(f28_local1)
end
function CoD.SelectStartLocZombie.StartLocIconPulseHighFinish(f29_arg0, f29_arg1)
	if f29_arg1.interrupted == nil then
		local f29_local0 = math.random(CoD.SelectStartLocZombie.StartLocIconPulseDurationMin, CoD.SelectStartLocZombie.StartLocIconPulseDurationMax)
		f29_arg0:beginAnimation("selected_pulse_low", f29_local0)
		local f29_local1 = math.min(math.random(), CoD.SelectStartLocZombie.StartLocIconPulseAlphaLowMax)
		f29_arg0:setAlpha(f29_local1)
	end
end
function CoD.SelectStartLocZombie.StartLocIconPulseLowFinish(f30_arg0, f30_arg1)
	if f30_arg1.interrupted == nil then
		local f30_local0 = math.random(CoD.SelectStartLocZombie.StartLocIconPulseDurationMin, CoD.SelectStartLocZombie.StartLocIconPulseDurationMax)
		f30_arg0:beginAnimation("selected_pulse_high", f30_local0)
		local f30_local1 = math.max(math.random(), CoD.SelectStartLocZombie.StartLocIconPulseAlphaHighMin)
		f30_arg0:setAlpha(f30_local1)
	end
end
if CoD.Zombie.miniGameDisabled == false then
	function CoD.SelectStartLocZombie.ZombieMoveFindClosestNodeIndex(f32_arg0, f32_arg1)
		local f32_local0 = 0
		local f32_local1 = 0
		local f32_local2 = 0
		local f32_local3 = 100000000
		local f32_local4 = 1
		for f32_local8 = 1, CoD.SelectStartLocZombie.ZombieDotPathNodeCount do
			f32_local0 = CoD.SelectStartLocZombie.ZombieDotPathNodes[f32_local8].left - f32_arg0
			f32_local1 = CoD.SelectStartLocZombie.ZombieDotPathNodes[f32_local8].top - f32_arg1
			f32_local2 = f32_local0 * f32_local0 + f32_local1 * f32_local1
			if f32_local2 < f32_local3 then
				f32_local3 = f32_local2
				f32_local4 = f32_local8
			end
		end
		return f32_local4
	end
	function CoD.SelectStartLocZombie.ZombieMoveStart(f33_arg0)
		f33_arg0.zombieDotContainer:setAlpha(1)
		for f33_local3 = 1, CoD.SelectStartLocZombie.ZombieDotCount do
			CoD.SelectStartLocZombie.ZombieMoveToNext(f33_arg0.zombieDots[f33_local3])
		end
	end
	function CoD.SelectStartLocZombie.ZombieMoveToNext(f34_arg0)
		local f34_local0 = CoD.SelectStartLocZombie.ZombieDotPathNodes[f34_arg0.currentPathNodeIndex]
		local f34_local1 = math.random(1, CoD.SelectStartLocZombie.ZombieDotPathNodeCount)
		while f34_local1 == f34_arg0.currentPathNodeIndex do
			f34_local1 = math.random(1, CoD.SelectStartLocZombie.ZombieDotPathNodeCount)
		end
		f34_arg0.currentPathNodeIndex = f34_local1
		local f34_local2 = CoD.SelectStartLocZombie.ZombieDotPathNodes[f34_local1]
		local f34_local3 = math.random(-CoD.SelectStartLocZombie.ZombieDotMovingDirMax, CoD.SelectStartLocZombie.ZombieDotMovingDirMax) * CoD.GameGlobeZombie.DegreesToRadiansScale
		local f34_local4 = f34_local2.radius * math.cos(f34_local3)
		local f34_local5 = f34_local2.radius * math.sin(f34_local3)
		local f34_local6 = f34_local2.left + f34_local4
		local f34_local7 = f34_local2.top + f34_local5
		local f34_local8 = f34_local6 - f34_local0.left
		local f34_local9 = f34_local7 - f34_local0.top
		local f34_local10 = math.sqrt(f34_local8 * f34_local8 + f34_local9 * f34_local9)
		f34_arg0:beginAnimation("zombie_move", f34_local10 / CoD.SelectStartLocZombie.ZombieDotMovingSpeed)
		f34_arg0:setLeftRight(false, false, f34_local6, f34_local6 + CoD.SelectStartLocZombie.ZombieDotWidth)
		f34_arg0:setTopBottom(false, false, f34_local7, f34_local7 + CoD.SelectStartLocZombie.ZombieDotHeight)
	end
	function CoD.SelectStartLocZombie.ZombieMoveFinish(f35_arg0, f35_arg1)
		if f35_arg1.interrupted == nil then
			CoD.SelectStartLocZombie.ZombieMoveToNext(f35_arg0)
		end
	end
end
function CoD.SelectStartLocZombie.StartLocMouseOver(f36_arg0, f36_arg1)
	CoD.SelectStartLocZombie.GoToStartLoc(f36_arg0, f36_arg0.currentStartLocIndex, f36_arg1.index)
	f36_arg0.currentStartLocIndex = f36_arg1.index
end
function CoD.SelectStartLocZombie.StartLocMouseClick(f37_arg0, f37_arg1)
	if f37_arg0.currentStartLocIndex ~= f37_arg1.index then
		CoD.SelectStartLocZombie.GoToStartLoc(f37_arg0, f37_arg0.currentStartLocIndex, f37_arg1.index)
		f37_arg0.currentStartLocIndex = f37_arg1.index
	end
	CoD.SelectStartLocZombie.StartLocInfoSelectedFromMap(f37_arg0, f37_arg1)
end
function CoD.SelectStartLocZombie.StartLocInfoMouseListener_MouseEnter(f38_arg0, f38_arg1)
	f38_arg0:dispatchEventToParent({
		name = "startloc_mouseover",
		controller = f38_arg1.controller,
		index = f38_arg0.startLocInfo.index
	})
end
function CoD.SelectStartLocZombie.StartLocInfoMouseListener_LeftMouseUp(f39_arg0, f39_arg1)
	f39_arg0:dispatchEventToParent({
		name = "startloc_mouseclick",
		controller = f39_arg1.controller,
		index = f39_arg0.startLocInfo.index
	})
end
local function f0_local0__u_f_r_a_i_n_i(f40_arg0)
	return CoD.BaseN(tonumber(f40_arg0, 10), 2)
end
local function f0_local1__F_u_e_b_b_d_q(f41_arg0)
	return CoD.BaseN(tonumber(f41_arg0, 2), 10)
end
local function f0_local2__Z_c_d_b_x_t_a(f42_arg0)
	local f42_local0 = {}
	for f42_local4 = 1, string.len(f42_arg0) do
		f42_local0[f42_local4] = tonumber(string.sub(f42_arg0, -f42_local4, -f42_local4))
	end
	for f42_local4 = string.len(f42_arg0) + 1, 32 do
		f42_local0[f42_local4] = 0
	end
	return f42_local0
end
local function f0_local3__2_w_w_b_f_i_l(f43_arg0)
	return string.reverse(table.concat(f43_arg0, ""))
end
function CoD.SelectStartLocZombie.SeenStartMap(f44_arg0, f44_arg1)
	if f44_arg1 == nil then
		return nil
	end
	local f44_local0 = CoD.SelectStartLocZombie.GetStartLocs(nil, f44_arg0, f44_arg1)
	for f44_local4, f44_local5 in pairs(f44_local0) do
		if not CoD.SelectStartLocZombie.SeenStartLocation(f44_arg0, f44_arg1, f44_local5.ref) then
			return false
		end
	end
	return true
end
function CoD.SelectStartLocZombie.SeenStartLocation(f45_arg0, f45_arg1, f45_arg2)
	if f45_arg1 == nil or f45_arg2 == nil then
		return nil
	end
	local f45_local0 = Engine.GetGamemodesZombie(f45_arg1, f45_arg2)
	for f45_local4, f45_local5 in pairs(f45_local0) do
		local f45_local6 = Engine.HasDLCContent(UIExpression.TableLookup(nil, CoD.gametypesTable, 2, f45_arg1, 3, f45_arg2, 4, f45_local5.ref, 5))
		if not CoD.SelectStartLocZombie.SeenGameModeMap(f45_arg0, f45_arg1, f45_arg2, f45_local5.ref) and f45_local6 then
			return false
		end
	end
	return true
end
function CoD.SelectStartLocZombie.SawGameModeMap(f46_arg0, f46_arg1, f46_arg2, f46_arg3)
	local f46_local0 = UIExpression.ProfileValueAsString(f46_arg0, "unlock_crumbs_zm")
	local f46_local1 = f0_local2__Z_c_d_b_x_t_a(f0_local0__u_f_r_a_i_n_i(f46_local0))
	local f46_local2 = tonumber(UIExpression.TableLookup(f46_arg0, CoD.gametypesTable, 2, f46_arg1, 3, f46_arg2, 4, f46_arg3, 1))
	if f46_local2 == nil then
		return nil
	end
	f46_local1[f46_local2 + 1] = 1
	Engine.SetProfileVar(f46_arg0, "unlock_crumbs_zm", f0_local1__F_u_e_b_b_d_q(f0_local3__2_w_w_b_f_i_l(f46_local1)))
end
function CoD.SelectStartLocZombie.SeenGameModeMap(f47_arg0, f47_arg1, f47_arg2, f47_arg3)
	local f47_local0 = UIExpression.ProfileValueAsString(f47_arg0, "unlock_crumbs_zm")
	local f47_local1 = f0_local2__Z_c_d_b_x_t_a(f0_local0__u_f_r_a_i_n_i(f47_local0))
	if CoD.Zombie.GameTypeGroups[f47_arg3] then
		local f47_local2 = Dvar.party_maxplayers:get()
		local f47_local3 = CoD.Zombie.GameTypeGroups[f47_arg3].minPlayers
		if f47_local2 < f47_local3 then
			return true
		end
	end
	local f47_local2 = tonumber(UIExpression.TableLookup(f47_arg0, CoD.gametypesTable, 2, f47_arg1, 3, f47_arg2, 4, f47_arg3, 1))
	if f47_local2 == nil then
		return nil
	end
	if f47_local2 <= 11 then
		return true
	end
	if f47_local1[f47_local2 + 1] == 1 then
		return true
	end
	return false
end
