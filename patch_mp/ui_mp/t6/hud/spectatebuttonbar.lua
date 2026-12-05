require("LUI.LUIHorizontalList")
CoD.SpectateButtonBar = InheritFrom(LUI.UIElement)
CoD.SpectateButtonBar.Height = 32
CoD.SpectateButtonBar.HorizontalPadding = 50
CoD.SpectateButtonBar.MODE_DEFAULT = 1
CoD.SpectateButtonBar.MODE_MAP = 2
CoD.SpectateButtonBar.MODE_SCOREBOARD = 3
CoD.SpectateButtonBar.Mode = -1
function CoD.SpectateButtonBar.ButtonEvent(f1_arg0, f1_arg1)
	f1_arg0:dispatchEventToParent(f1_arg1)
end
function CoD.SpectateButtonBar.Hide(f2_arg0, f2_arg1)
	f2_arg0:setAlpha(0)
end
function CoD.SpectateButtonBar.Show(f3_arg0, f3_arg1)
	if Engine.IsDemoShoutcaster() then
		return
	end
	f3_arg0:setAlpha(1)
end
function CoD.SpectateButtonBar.GetSpectatorString(f4_arg0)
	local f4_local0 = ""
	if UIExpression.IsVisibilityBitSet(f4_arg0, CoD.BIT_IS_THIRD_PERSON) == 1 then
		f4_local0 = "MPUI_FIRST_PERSON_VIEW"
	else
		f4_local0 = "MPUI_THIRD_PERSON_VIEW"
	end
	return f4_local0
end
function CoD.SpectateButtonBar.UpdateModeDefault(f5_arg0, f5_arg1)
	local f5_local0 = Engine.Localize(CoD.SpectateButtonBar.GetSpectatorString(f5_arg0.m_ownerController))
	CoD.ButtonPrompt.SetText(f5_arg0.viewToggleBtn, f5_local0)
end
function CoD.SpectateButtonBar.Update(f6_arg0, f6_arg1)
	if CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_DEFAULT then
		CoD.SpectateButtonBar.UpdateModeDefault(f6_arg0, f6_arg1)
	end
end
function CoD.SpectateButtonBar.SetModeInternal(f7_arg0)
	f7_arg0.leftButtonList:removeAllChildren()
	if f7_arg0.m_isFullscreen == true then
		if CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_DEFAULT then
			f7_arg0.leftButtonList:addElement(f7_arg0.scoreboardBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.overheadMapBtn)
			if Engine.IsDemoShoutcaster() == false then
				f7_arg0.leftButtonList:addElement(f7_arg0.viewToggleBtn)
			end
			f7_arg0.leftButtonList:addElement(f7_arg0.hudToggleBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.spectatorControlsBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.menuBtn)
		elseif CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_MAP then
			f7_arg0.leftButtonList:addElement(f7_arg0.overheadMapBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hudToggleBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.spectatorControlsBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.menuBtn)
		elseif CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_SCOREBOARD then
			f7_arg0.leftButtonList:addElement(f7_arg0.scoreboardBtn)
		end
	else
		if CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_DEFAULT then
			f7_arg0.leftButtonList:addElement(f7_arg0.overheadMapBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hudToggleBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hideSpectaterControlsBtn)
		elseif CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_MAP then
			f7_arg0.leftButtonList:addElement(f7_arg0.overheadMapBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hudToggleBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hideSpectaterControlsBtn)
		elseif CoD.SpectateButtonBar.Mode == CoD.SpectateButtonBar.MODE_SCOREBOARD then
			f7_arg0.leftButtonList:addElement(f7_arg0.scoreboardBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hudToggleBtn)
			f7_arg0.leftButtonList:addElement(f7_arg0.hideSpectaterControlsBtn)
		end
		f7_arg0.rightButtonList:removeAllChildren()
		if f7_arg0.m_selectedTab == CoD.SpectateSidePanel.DisplayOptionsTabIndex then
			if not CoD.isPC then
				f7_arg0.rightButtonList:addElement(f7_arg0.changeDisplayOptions)
				f7_arg0.rightButtonList:addElement(f7_arg0.selectDisplayOptions)
			end
		elseif f7_arg0.m_selectedTab == CoD.SpectateSidePanel.PlayersTabIndex then
			f7_arg0.rightButtonList:addElement(f7_arg0.spectatePlayerBtn)
			if Engine.IsDemoShoutcaster() == false then
				local f7_local0 = Engine.GetGametypeSetting("teamCount")
				if f7_local0 == 1 then
					f7_arg0.rightButtonList:addElement(f7_arg0.listenInBtnFFA)
				else
					f7_arg0.rightButtonList:addElement(f7_arg0.listenInBtn)
				end
			end
			if not CoD.isPC then
				f7_arg0.rightButtonList:addElement(f7_arg0.highlightPlayerBtn)
			end
		end
	end
end
function CoD.SpectateButtonBar.SetMode(f8_arg0, f8_arg1)
	CoD.SpectateButtonBar.Mode = f8_arg1
	CoD.SpectateButtonBar.SetModeInternal(f8_arg0)
end
function CoD.SpectateButtonBar.SetFullscreen(f9_arg0, f9_arg1, f9_arg2)
	CoD.SpectateButtonBar.m_isFullscreen = f9_arg1
	CoD.SpectateButtonBar.m_selectedTab = f9_arg2
	if CoD.SpectateButtonBar.Mode ~= -1 then
		f9_arg0:setMode(CoD.SpectateButtonBar.Mode)
	end
end
function CoD.SpectateButtonBar.PlayerSelected(f10_arg0, f10_arg1)
	if f10_arg0.m_waitingForPlayers == true and f10_arg1.info.teamID ~= CoD.TEAM_SPECTATOR then
		f10_arg0.m_inputDisabled = false
		CoD.SpectateButtonBar.Show(f10_arg0, f10_arg1)
		f10_arg0.m_waitingForPlayers = false
	elseif f10_arg1.info.teamID == CoD.TEAM_SPECTATOR then
		f10_arg0.m_inputDisabled = true
		CoD.SpectateButtonBar.Hide(f10_arg0, f10_arg1)
		f10_arg0.m_waitingForPlayers = true
	end
end
function CoD.SpectateButtonBar.UpdateButtonPrompts(f11_arg0, f11_arg1)
	if f11_arg1.invalidPlayer ~= nil and f11_arg1.invalidPlayer == true then
		f11_arg0.spectatePlayerBtn:setAlpha(0)
	else
		f11_arg0.spectatePlayerBtn:setAlpha(1)
		if CoD.isPC and not Engine.LastInput_Gamepad() then
			f11_arg0.spectatePlayerBtn:setAlpha(0)
		end
	end
end
function CoD.SpectateButtonBar.SlideLeft(f12_arg0, f12_arg1, f12_arg2)
	f12_arg0.leftButtonList:beginAnimation("moveLeftList", 200)
	f12_arg0.leftButtonList:setLeftRight(true, false, f12_arg1, f12_arg1 + f12_arg2)
	f12_arg0.rightButtonList:beginAnimation("moveRightList", 200)
	f12_arg0.rightButtonList:setLeftRight(false, true, -CoD.SpectateButtonBar.HorizontalPadding, -20)
	f12_arg0.rightButtonList:setAlpha(1)
end
function CoD.SpectateButtonBar.SlideRight(f13_arg0)
	f13_arg0.leftButtonList:beginAnimation("moveLeftList", 200)
	f13_arg0.leftButtonList:setLeftRight(true, true, 0, 0)
	f13_arg0.rightButtonList:beginAnimation("moveRightList", 200)
	f13_arg0.rightButtonList:setLeftRight(false, true, 0, CoD.SpectateButtonBar.HorizontalPadding)
	f13_arg0.rightButtonList:setAlpha(0)
end
function CoD.SpectateButtonBar.new(f14_arg0, f14_arg1, f14_arg2)
	local f14_local0 = LUI.UIElement.new()
	f14_local0:setLeftRight(true, true, 0, 0)
	f14_local0:setTopBottom(false, true, -CoD.SpectateButtonBar.Height, 0)
	f14_local0:setClass(CoD.SpectateButtonBar)
	f14_local0.m_ownerController = f14_arg0
	f14_local0.m_inputDisabled = false
	f14_local0.m_waitingForPlayers = true
	f14_local0.m_listening = false
	local f14_local1 = (f14_arg2 - f14_arg1) / 2
	f14_local0.bg = LUI.UIImage.new()
	f14_local0.bg:setLeftRight(true, true, -f14_local1, f14_local1)
	f14_local0.bg:setTopBottom(true, true, 0, 0)
	f14_local0.bg:setImage(RegisterMaterial("hud_shoutcasting_bar_stretch"))
	f14_local0.bg:setAlpha(CoD.SpectateHUD.BgAlpha)
	f14_local0.leftButtonList = LUI.UIHorizontalList.new()
	f14_local0.leftButtonList:setLeftRight(true, true, 0, 0)
	f14_local0.leftButtonList:setTopBottom(true, true, 0, 0)
	f14_local0.leftButtonList:setSpacing(5)
	f14_local0.leftButtonList:setAlignment(LUI.Alignment.Center)
	f14_local0.rightButtonList = LUI.UIHorizontalList.new()
	f14_local0.rightButtonList:setLeftRight(false, true, 0, CoD.SpectateButtonBar.HorizontalPadding)
	f14_local0.rightButtonList:setTopBottom(true, true, 0, 0)
	f14_local0.rightButtonList:setSpacing(5)
	f14_local0.rightButtonList:setAlignment(LUI.Alignment.Right)
	local f14_local2 = CoD.SpectateButtonBar.GetSpectatorString(f14_arg0)
	f14_local0.scoreboardBtn = CoD.ButtonPrompt.new("select", Engine.Localize("MPUI_SCOREBOARD"), f14_local0, "spectate_scoreboard", false, nil, false, nil, "TAB")
	f14_local0.overheadMapBtn = CoD.ButtonPrompt.new("alt1", Engine.Localize("MPUI_OVERHEAD_MAP"), f14_local0, "spectate_overhead_map", false, nil, false, nil, "M")
	f14_local0.viewToggleBtn = CoD.ButtonPrompt.new("alt2", Engine.Localize(f14_local2), f14_local0, "spectate_toggle_view", false, nil, false, "mouse3", nil)
	f14_local0.hudToggleBtn = CoD.ButtonPrompt.new("secondary", Engine.Localize("MPUI_TOGGLE_TOOLBAR"), f14_local0, "spectate_toggle_hud", false, nil, false, nil, "BACKSPACE")
	f14_local0.spectatorControlsBtn = CoD.ButtonPrompt.new("right_trigger", Engine.Localize("MPUI_SHOUTCASTER_CONTROLS"), f14_local0, "spectate_controls_open", false, nil, false, nil, "F")
	f14_local0.hideSpectaterControlsBtn = CoD.ButtonPrompt.new("right_trigger", Engine.Localize("MPUI_HIDE_SHOUTCASTER_CONTROLS"), f14_local0, "spectate_controls_close", false, nil, false, nil, "F")
	f14_local0.spectatePlayerBtn = CoD.ButtonPrompt.new("primary", Engine.Localize("MPUI_SPECTATE_PLAYER"))
	f14_local0.listenInBtn = CoD.ButtonPrompt.new("left", Engine.Localize("MPUI_TEAM_LISTEN_IN"), f14_local0, "spectate_listen_in", nil, "dpad", false, nil, "L")
	f14_local0.listenInBtnFFA = CoD.ButtonPrompt.new("left", Engine.Localize("MPUI_LISTEN_IN_ON"), f14_local0, "spectate_listen_in_ffa", nil, "dpad", false, nil, "L")
	f14_local0.menuBtn = CoD.ButtonPrompt.new("start", Engine.Localize("MPUI_MENU"), f14_local0, "spectate_menu", false, nil, false, "secondary")
	if not CoD.isPC then
		f14_local0.highlightPlayerBtn = CoD.ButtonPrompt.new("dpad_ud", Engine.Localize("MPUI_HIGHLIGHT_PLAYER"), f14_local0, "spectate_highlight_player")
		f14_local0.selectDisplayOptions = CoD.ButtonPrompt.new("dpad_ud", Engine.Localize("MPUI_SELECT_OPTION"))
		f14_local0.changeDisplayOptions = CoD.ButtonPrompt.new("dpad_lr", Engine.Localize("MPUI_CHANGE_SETTING"))
	else
		f14_local0.spectatePlayerBtn:registerEventHandler("input_source_changed", function (f15_arg0, f15_arg1)
			if f15_arg1.source ~= 0 then
				f15_arg0:setAlpha(0)
			else
				CoD.ButtonPrompt.InputSourceChanged(f15_arg0, f15_arg1)
			end
		end)
	end
	f14_local0.setMode = CoD.SpectateButtonBar.SetMode
	f14_local0.setFullscreen = CoD.SpectateButtonBar.SetFullscreen
	f14_local0.slideLeft = CoD.SpectateButtonBar.SlideLeft
	f14_local0.slideRight = CoD.SpectateButtonBar.SlideRight
	f14_local0:addElement(f14_local0.bg)
	f14_local0:addElement(f14_local0.leftButtonList)
	f14_local0:addElement(f14_local0.rightButtonList)
	f14_local0:setFullscreen(true)
	f14_local0:setMode(CoD.SpectateButtonBar.MODE_DEFAULT)
	f14_local0.m_inputDisabled = true
	f14_local0:setAlpha(0)
	return f14_local0
end
function CoD.SpectateButtonBar.DisableInput(f16_arg0, f16_arg1)
	f16_arg0.m_inputDisabled = true
end
function CoD.SpectateButtonBar.EnableInput(f17_arg0, f17_arg1)
	if f17_arg0.m_waitingForPlayers == false then
		f17_arg0.m_inputDisabled = false
	end
end
function CoD.SpectateButtonBar.ListenInFFA(f18_arg0, f18_arg1)
	if f18_arg0.m_listening == true then
		f18_arg0.m_listening = false
		CoD.ButtonPrompt.SetText(f18_arg0.listenInBtnFFA, Engine.Localize("MPUI_LISTEN_IN_ON"))
	else
		f18_arg0.m_listening = true
		CoD.ButtonPrompt.SetText(f18_arg0.listenInBtnFFA, Engine.Localize("MPUI_LISTEN_IN_OFF"))
	end
	f18_arg1.name = "spectate_listen_in"
	CoD.SpectateButtonBar.ButtonEvent(f18_arg0, f18_arg1)
end
CoD.SpectateButtonBar:registerEventHandler("spectate_scoreboard", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_overhead_map", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_toggle_view", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_toggle_hud", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_controls_open", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_controls_close", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_listen_in", CoD.SpectateButtonBar.ButtonEvent)
CoD.SpectateButtonBar:registerEventHandler("spectate_listen_in_ffa", CoD.SpectateButtonBar.ListenInFFA)
CoD.SpectateButtonBar:registerEventHandler("spectate_player_selected", CoD.SpectateButtonBar.PlayerSelected)
CoD.SpectateButtonBar:registerEventHandler("update_spectate_buttom_prompts", CoD.SpectateButtonBar.UpdateButtonPrompts)
CoD.SpectateButtonBar:registerEventHandler("spectate_disable_input", CoD.SpectateButtonBar.DisableInput)
CoD.SpectateButtonBar:registerEventHandler("spectate_enable_input", CoD.SpectateButtonBar.EnableInput)
CoD.SpectateButtonBar:registerEventHandler("update_spectate_hud", CoD.SpectateButtonBar.Update)
CoD.SpectateButtonBar:registerEventHandler("hide_spectate_hud", CoD.SpectateButtonBar.Hide)
CoD.SpectateButtonBar:registerEventHandler("show_spectate_hud", CoD.SpectateButtonBar.Show)
