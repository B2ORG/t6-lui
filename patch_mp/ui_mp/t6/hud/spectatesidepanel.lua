require("T6.MFTabManager")
require("T6.HUD.SpectatePlayerInfo")
require("T6.HUD.SpectateDisplayOptions")
CoD.SpectateSidePanel = InheritFrom(LUI.UIElement)
CoD.SpectateSidePanel.Width = 320
CoD.SpectateSidePanel.Padding = 5
CoD.SpectateSidePanel.PlayersTabIndex = 1
CoD.SpectateSidePanel.DisplayOptionsTabIndex = 2
CoD.SpectateSidePanel.TabPadding = -60
local function f0_local0__k_l_d_r_e_e(f1_arg0, f1_arg1)
	f1_arg0.tabContentPane.playerInfo:setAlpha(1)
	f1_arg0.tabContentPane.playerInfo:setMouseDisabled(false)
	f1_arg0.tabContentPane.playerInfo:processEvent({
		name = "slide_in"
	})
	f1_arg0.tabContentPane.displayOptions:saveState()
	f1_arg0.tabContentPane.displayOptions:setAlpha(0)
	f1_arg0.tabContentPane.displayOptions:setMouseDisabled(true)
	f1_arg0.tabContentPane.displayOptions:processEvent({
		name = "lose_focus"
	})
	local f1_local0 = f1_arg0:getParent()
	f1_local0:dispatchEventToParent({
		name = "spectate_sidepanel_tab_changed",
		controller = f1_arg1
	})
	f1_local0.optionsTabText:setRGB(0.3, 0.3, 0.3)
	f1_local0.playerTabText:setRGB(1, 1, 1)
	f1_local0.optionsTabTop:setAlpha(0)
	f1_local0.optionsTab:setAlpha(0.5)
	f1_local0.playerTabTop:setAlpha(1)
	f1_local0.playerTab:setAlpha(0)
end
local function f0_local1__S_i_m_a_x_l_t(f2_arg0, f2_arg1)
	f2_arg0.tabContentPane.playerInfo:setAlpha(0)
	f2_arg0.tabContentPane.playerInfo:setMouseDisabled(true)
	f2_arg0.tabContentPane.playerInfo:processEvent({
		name = "lose_focus"
	})
	f2_arg0.tabContentPane.displayOptions:setAlpha(1)
	f2_arg0.tabContentPane.displayOptions:setMouseDisabled(false)
	if not f2_arg0.tabContentPane.displayOptions:restoreState() then
		f2_arg0.tabContentPane.displayOptions:processEvent({
			name = "gain_focus"
		})
	end
	local f2_local0 = f2_arg0:getParent()
	f2_local0:dispatchEventToParent({
		name = "spectate_sidepanel_tab_changed",
		controller = f2_arg1
	})
	f2_local0.playerTabText:setRGB(0.3, 0.3, 0.3)
	f2_local0.optionsTabText:setRGB(1, 1, 1)
	f2_local0.optionsTabTop:setAlpha(1)
	f2_local0.optionsTab:setAlpha(0)
	f2_local0.playerTabTop:setAlpha(0)
	f2_local0.playerTab:setAlpha(0.5)
end
function CoD.SpectateSidePanel.SlideIn(f3_arg0, f3_arg1)
	f3_arg0:beginAnimation("spectate_sidepanel_slidein", 200)
	f3_arg0:setLeftRight(true, false, f3_arg1.safeX + f3_arg1.viewportWidth + CoD.SpectateSidePanel.Padding, f3_arg1.safeX + f3_arg1.viewportWidth + CoD.SpectateSidePanel.Padding + CoD.SpectateSidePanel.Width)
	f3_arg0:setAlpha(1)
	f3_arg0.tabManager:refreshTab(f3_arg1.controller)
	if f3_arg0.tabManager.tabSelected == CoD.SpectateSidePanel.DisplayOptionsTabIndex then
		f0_local1__S_i_m_a_x_l_t(f3_arg0.tabManager, f3_arg1.controller)
	else
		f0_local0__k_l_d_r_e_e(f3_arg0.tabManager, f3_arg1.controller)
	end
end
function CoD.SpectateSidePanel.SlideOut(f4_arg0, f4_arg1)
	f4_arg0:beginAnimation("spectate_sidepanel_slideout", 200)
	f4_arg0:setLeftRight(false, true, 0, CoD.SpectateSidePanel.Width)
	f4_arg0:setAlpha(0)
	f4_arg0.playerInfo:processEvent({
		name = "lose_focus"
	})
	f4_arg0.displayOptions:processEvent({
		name = "lose_focus"
	})
end
function CoD.SpectateSidePanel.updateSpectatePlayerInfo(f5_arg0, f5_arg1)
	f5_arg0.playerInfo:update()
end
function CoD.SpectateSidePanel.RowSelected(f6_arg0, f6_arg1)
	f6_arg0:dispatchEventToParent(f6_arg1)
end
function CoD.SpectateSidePanel.new(f7_arg0)
	local f7_local0 = LUI.UIElement.new()
	f7_local0:setLeftRight(false, true, 0, CoD.SpectateSidePanel.Width)
	f7_local0:setTopBottom(true, true, 0, 0)
	f7_local0.id = "SpectateSidePanel"
	f7_local0:setClass(CoD.SpectateSidePanel)
	f7_local0:setAlpha(0)
	f7_local0:registerAnimationState("sidepanel_slidein", {
		left = -CoD.SpectateSidePanel.Width,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f7_local0:registerAnimationState("sidepanel_slideout", {
		left = 0,
		top = 0,
		right = CoD.SpectateSidePanel.Width,
		bottom = 0,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f7_local0.m_ownerController = f7_arg0
	f7_local0.playerTab = LUI.UIImage.new()
	f7_local0.playerTab:setLeftRight(true, false, CoD.SpectateSidePanel.TabPadding, 512 + CoD.SpectateSidePanel.TabPadding)
	f7_local0.playerTab:setTopBottom(true, false, 0, 64)
	f7_local0.playerTab:setImage(RegisterMaterial("spectator_pip_scoretop"))
	f7_local0.playerTab:setAlpha(0)
	f7_local0.playerTabTop = LUI.UIImage.new()
	f7_local0.playerTabTop:setLeftRight(true, false, CoD.SpectateSidePanel.TabPadding, 512 + CoD.SpectateSidePanel.TabPadding)
	f7_local0.playerTabTop:setTopBottom(true, false, 0, 64)
	f7_local0.playerTabTop:setImage(RegisterMaterial("spectator_pip_scoretop"))
	f7_local0.playerTabTop:setAlpha(0)
	f7_local0.optionsTab = LUI.UIImage.new()
	f7_local0.optionsTab:setLeftRight(true, false, CoD.SpectateSidePanel.TabPadding, 512 + CoD.SpectateSidePanel.TabPadding)
	f7_local0.optionsTab:setTopBottom(true, false, 0, 64)
	f7_local0.optionsTab:setImage(RegisterMaterial("spectator_pip_scoretop_middle"))
	f7_local0.optionsTab:setAlpha(0)
	f7_local0.optionsTabTop = LUI.UIImage.new()
	f7_local0.optionsTabTop:setLeftRight(true, false, CoD.SpectateSidePanel.TabPadding, 512 + CoD.SpectateSidePanel.TabPadding)
	f7_local0.optionsTabTop:setTopBottom(true, false, 0, 64)
	f7_local0.optionsTabTop:setImage(RegisterMaterial("spectator_pip_scoretop_middle"))
	f7_local0.optionsTabTop:setAlpha(0)
	f7_local0:addElement(f7_local0.optionsTab)
	f7_local0:addElement(f7_local0.playerTab)
	f7_local0:addElement(f7_local0.optionsTabTop)
	f7_local0:addElement(f7_local0.playerTabTop)
	local f7_local1 = CoD.ButtonPrompt.new("shoulderl", "")
	local f7_local2 = CoD.ButtonPrompt.new("shoulderr", "")
	local f7_local3 = LUI.UIElement.new()
	f7_local3:setLeftRight(true, true, 10, 0)
	f7_local3:setTopBottom(true, false, 24, 64)
	f7_local3:addElement(f7_local1)
	f7_local0:addElement(f7_local3)
	local f7_local4 = LUI.UIElement.new()
	f7_local4:setLeftRight(true, true, 252, 0)
	f7_local4:setTopBottom(true, false, 24, 64)
	f7_local4:addElement(f7_local2)
	f7_local0:addElement(f7_local4)
	f7_local0.playerTabText = LUI.UIText.new()
	f7_local0.playerTabText:setLeftRight(true, true, 53, 0)
	f7_local0.playerTabText:setTopBottom(true, false, 34, 34 + CoD.textSize.ExtraSmall)
	f7_local0.playerTabText:setText(Engine.Localize("MPUI_SHOUTCASTER_PLAYERS"))
	f7_local0.playerTabText:setAlignment(LUI.Alignment.Left)
	f7_local0.playerTabText:setFont(CoD.fonts.ExtraSmall)
	f7_local0:addElement(f7_local0.playerTabText)
	f7_local0.optionsTabText = LUI.UIText.new()
	f7_local0.optionsTabText:setLeftRight(true, true, 158, 0)
	f7_local0.optionsTabText:setTopBottom(true, false, 34, 34 + CoD.textSize.ExtraSmall)
	f7_local0.optionsTabText:setText(Engine.Localize("MPUI_SHOUTCASTER_OPTIONS"))
	f7_local0.optionsTabText:setAlignment(LUI.Alignment.Left)
	f7_local0.optionsTabText:setFont(CoD.fonts.ExtraSmall)
	f7_local0:addElement(f7_local0.optionsTabText)
	f7_local0.playerInfo = CoD.SpectatePlayerInfo.new(f7_arg0)
	f7_local0:addElement(f7_local0.playerInfo)
	f7_local0.playerInfoTimer = LUI.UITimer.new(500, {
		name = "spectate_update_player_list",
		controller = f7_arg0
	}, false)
	f7_local0:addElement(f7_local0.playerInfoTimer)
	f7_local0.displayOptions = CoD.SpectateDisplayOptions.new(f7_arg0)
	f7_local0:addElement(f7_local0.displayOptions)
	local f7_local5 = {
		left = -CoD.SpectateSidePanel.Width + 30,
		top = 0,
		right = 0,
		bottom = 30 + CoD.ButtonPrompt.Height,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false
	}
	local f7_local6 = CoD.MFTabManager.new(f7_local0, f7_local5, true)
	f7_local6:keepRightBumperAlignedToHeader(true)
	f7_local6:disable()
	f7_local0.tabManager = f7_local6
	f7_local0:addElement(f7_local6)
	local f7_local7 = f7_local6:addTab(f7_arg0, "", f0_local0__k_l_d_r_e_e, true)
	local f7_local8 = f7_local6:addTab(f7_arg0, "", f0_local1__S_i_m_a_x_l_t, true)
	if CoD.useMouse then
		f7_local1:setHandleMouse(false)
		f7_local2:setHandleMouse(false)
		local f7_local9 = CoD.SpectateSidePanel.CreateMouseTabListener(f7_local7, 40)
		local f7_local10 = CoD.SpectateSidePanel.CreateMouseTabListener(f7_local8, 150)
		f7_local0:addElement(f7_local9)
		f7_local0:addElement(f7_local10)
	end
	f7_local0.listenIn = CoD.SpectateSidePanel.ListenIn
	return f7_local0
end
function CoD.SpectateSidePanel.ListenIn(f8_arg0, f8_arg1)
	f8_arg0.playerInfo:listenIn(f8_arg1)
end
function CoD.SpectateSidePanel.UpdateScores(f9_arg0, f9_arg1)
	f9_arg0:dispatchEventToChildren(f9_arg1)
end
function CoD.SpectateSidePanel.Update(f10_arg0, f10_arg1)
	f10_arg0:dispatchEventToChildren(f10_arg1)
end
CoD.SpectateSidePanel:registerEventHandler("spectate_dock", CoD.SpectateSidePanel.SlideIn)
CoD.SpectateSidePanel:registerEventHandler("spectate_undock", CoD.SpectateSidePanel.SlideOut)
CoD.SpectateSidePanel:registerEventHandler("spectate_update_player_list", CoD.SpectateSidePanel.updateSpectatePlayerInfo)
CoD.SpectateSidePanel:registerEventHandler("spectate_row_selected", CoD.SpectateSidePanel.RowSelected)
CoD.SpectateSidePanel:registerEventHandler("hud_update_scores", CoD.SpectateSidePanel.UpdateScores)
CoD.SpectateSidePanel:registerEventHandler("update_spectate_hud", CoD.SpectateSidePanel.Update)
function CoD.SpectateSidePanel.CreateMouseTabListener(f11_arg0, f11_arg1)
	local f11_local0 = 100
	local f11_local1 = 30
	local f11_local2 = 60
	local f11_local3 = LUI.UIElement.new()
	f11_local3:setLeftRight(true, false, f11_arg1, f11_arg1 + f11_local0)
	f11_local3:setTopBottom(true, false, f11_local2 - f11_local1, f11_local2)
	f11_local3:setHandleMouseButton(true)
	f11_local3.tabIndex = f11_arg0
	f11_local3:registerEventHandler("leftmousedown", CoD.NullFunction)
	f11_local3:registerEventHandler("leftmouseup", CoD.SpectateSidePanel.MouseListener_LeftMouseUp)
	return f11_local3
end
function CoD.SpectateSidePanel.MouseListener_LeftMouseUp(f12_arg0, f12_arg1)
	f12_arg0:dispatchEventToRoot({
		name = "tab_clicked",
		controller = f12_arg1.controller,
		tabIndex = f12_arg0.tabIndex
	})
end
