require("T6.Drc.DrcPanelButton")
require("T6.Drc.DrcControlsPanel")
if CoD.isMultiplayer and not CoD.isZombie then
	require("T6.Drc.DrcChangeClass")
	require("T6.Drc.DrcRewardSelection")
	require("T6.Drc.DrcCompassPanel")
elseif CoD.isZombie then
	require("T6.Drc.DrcZMMainPanel")
elseif CoD.isSinglePlayer then
	require("T6.Drc.DrcObjectivesPanel")
end
CoD.DrcView = {}
CoD.DrcView.ViewWidth = 1280
CoD.DrcView.ViewHeight = 720
CoD.DrcView.SnapAnimationDuration = 100
CoD.DrcView.DragThreshold = 20
CoD.DrcView.ScrollFriction = 0.05
CoD.DrcView.DisableScrollEvent = {
	name = "disable_scrolling"
}
CoD.DrcView.LeftMouseDownEvent = {
	name = "leftmousedown",
	x = 0,
	y = 0,
	inside = true
}
CoD.DrcView.LeftMouseUpEvent = {
	name = "leftmouseup",
	x = 0,
	y = 0,
	inside = true
}
if CoD.isWIIU then
	CoD.DrcView.PanelCollapseExpandSpeed = 150
else
	CoD.DrcView.PanelCollapseExpandSpeed = 333
end
CoD.DrcView.ControllerIconMaterials = {
	remote = "wiiu_controllerselect_wiiremote",
	classic = "wiiu_controllerselect_ccp",
	drc = "wiiu_controllerselect_drc",
	uc = "wiiu_controllerselect_uc"
}
local function f0_local0_4_p_x_d_o_w_v(f1_arg0, f1_arg1)
	local f1_local0 = 0
	local f1_local1 = f1_arg0:getFirstChild()
	while f1_local1 ~= nil do
		f1_local1:setPriority(f1_local0)
		f1_local1 = f1_local1:getNextSibling()
		f1_local0 = f1_local0 + 10
	end
end
local function f0_local1_L_m_i_c_t_Z_(f2_arg0, f2_arg1)
	f2_arg0.width = f2_arg0.width + f2_arg1
	local f2_local0 = CoD.DrcView.ViewWidth / 2
	f2_arg0.snapScrollMin = -f2_arg0.width + f2_local0
	f2_arg0.snapScrollMax = -f2_local0
	f2_arg0.limitScrollMin = f2_arg0.snapScrollMin - f2_local0 / 5
	f2_arg0.limitScrollMax = f2_arg0.snapScrollMax + f2_local0 / 5
end
local function f0_local2_A_q_q_a_c_c_l(f3_arg0)
	local f3_local0 = f3_arg0.horizontalList
	if f3_local0.width <= CoD.DrcView.ViewWidth then
		f3_local0.left = -CoD.DrcView.ViewWidth / 2
		f3_local0:beginAnimation("snap", CoD.DrcView.SnapAnimationDuration, false, true)
		f3_local0:setLeftRight(false, false, f3_local0.left, f3_local0.left + f3_local0.width)
		f3_local0:setTopBottom(true, true, 0, 0)
		f3_arg0.snapAnim = true
		local f3_local1 = f3_local0:getFirstChild()
		while f3_local1 do
			f3_local1.m_inputDisabled = false
			f3_local1 = f3_local1:getNextSibling()
		end
	end
end
local function f0_local3_L_o_r_a_0_G_b(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.panelToCloseMsg
	local f4_local1 = f4_arg0.nextPanelToCloseMsg
	if f4_local0 and f4_local0 ~= f4_local1 then
		f4_arg0:processEvent({
			name = f4_local0
		})
	end
	f4_arg0.panelToCloseMsg = f4_local1
	f4_arg0.nextPanelToCloseMsg = nil
end
local function f0_local4_S_a_m_c_f_f_g(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg0.buttonPanel.buttons[f5_arg1.buttonName]
	if f5_local0 then
		f5_local0.button:processEvent(CoD.DrcView.LeftMouseDownEvent)
		f5_local0.button:processEvent(CoD.DrcView.LeftMouseUpEvent)
	end
end
local function f0_local5_g_k_i_a_n_v_g(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg0.panel.horizontalList
	local f6_local1 = f6_local0.view
	f6_local0:removeElement(f6_local1.changeClassPanel)
	f0_local1_L_m_i_c_t_Z_(f6_local0, -f6_local1.changeClassPanel.width)
	f6_local0:beginAnimation("collapse")
	f6_local0:setLeftRight(false, false, f6_local0.left, f6_local0.left + f6_local0.width)
	f6_local0:setTopBottom(true, true, 0, 0)
	f6_local1.changeClassPanel.open = false
	LUI.roots.UIRootDrc.drcChangeClassOpen = false
	f0_local2_A_q_q_a_c_c_l(f6_local1)
end
local function f0_local6_t_p_o_b_o_m_m(f7_arg0)
	local f7_local0 = f7_arg0.panel.horizontalList
	local f7_local1 = f7_local0.view
	local f7_local2 = f7_local1.changeClassPanel
	Engine.PlaySound(f7_local1.slideSFX)
	if f7_local2 and f7_local2.open then
		f7_local1:processEvent({
			name = "animatedClose_changeclass"
		})
		return
	end
	f0_local0_4_p_x_d_o_w_v(f7_local0)
	if not f7_local2 then
		f7_local2 = CoD.DrcChangeClass.new(f7_local1.controller)
	end
	f7_local2:setPriority(1)
	f7_local2:expand()
	f7_local2.open = true
	LUI.roots.UIRootDrc.drcChangeClassOpen = true
	f7_local1.changeClassPanel = f7_local2
	f7_local0:addElement(f7_local2)
	f0_local1_L_m_i_c_t_Z_(f7_local0, f7_local2.width)
	f7_local0:beginAnimation("expand", CoD.DrcView.PanelCollapseExpandSpeed)
	f7_local0:setLeftRight(false, false, f7_local0.left, f7_local0.left + f7_local0.width)
	f7_local0:setTopBottom(true, true, 0, 0)
	f7_local0.nextPanelToCloseMsg = "force_close_changeclass"
end
local function f0_local7_5_x_p_d_u_y_t(f8_arg0)
	f0_local3_L_o_r_a_0_G_b(f8_arg0.panel.horizontalList)
end
local f0_local8 = 600
local f0_local9 = {
	{
		name = "pulse_low_button_alert",
		anim = {
			alpha = 0.3
		}
	},
	{
		name = "pulse_high_button_alert",
		anim = {
			alpha = 1
		}
	}
}
local function f0_local10__O_c_w_j_f_c_g(f9_arg0)
	if f9_arg0.pulsing then
		f9_arg0:animateToState(f0_local9[1 + f9_arg0.pulseAnimationFrame].name, f0_local8)
		f9_arg0.pulseAnimationFrame = (f9_arg0.pulseAnimationFrame + 1) % 2
	end
end
local function f0_local11__h_Z_j_d_f_n(f10_arg0)
	local f10_local0 = f10_arg0.panel.friendsButton
	if f10_local0 and not f10_local0.alertImage.pulsing then
		f10_local0.alertImage:setAlpha(1)
		f10_local0.alertImage:animateToState(f0_local9[1 + f10_local0.alertImage.pulseAnimationFrame].name, f0_local8)
		f10_local0.alertImage.pulseAnimationFrame = (f10_local0.alertImage.pulseAnimationFrame + 1) % 2
		f10_local0.alertImage.pulsing = true
	end
end
local function f0_local12__P_o_z_f_y_j_p(f11_arg0)
	local f11_local0 = f11_arg0.panel.horizontalList
	local f11_local1 = f11_local0.view
	local f11_local2 = f11_local1.controller
	local f11_local3 = "UIRoot" .. f11_local2
	local f11_local4 = f11_arg0.panel.friendsButton
	f11_local4.alertImage.pulsing = false
	f11_local4.alertImage:completeAnimation()
	f11_local4.alertImage:setAlpha(0)
	local f11_local5 = LUI.roots["UIRoot" .. f11_local2]
	local f11_local6 = f11_local5.friendsMenu
	if f11_local6 then
		f11_local5.friendsMenu = nil
		CoD.FriendsList.CloseMenu(f11_local6, {
			controller = f11_local2,
			fromDrc = true
		})
	else
		local f11_local7 = f11_local5.ingameClassMenu
		if f11_local7 and f11_local7:getParent() then
			f11_local5.ingameClassMenu = nil
			CoD.Class.ButtonPromptFriendsMenu(f11_local7, {
				controller = f11_local2
			})
		else
			f11_local5:processEvent({
				name = "drc_toggle_friends",
				controller = f11_local2
			})
		end
	end
end
local function f0_local13__r_s_i_a_v_d_k(f12_arg0)
	local f12_local0 = LUI.UIImage.new()
	f12_local0:setLeftRight(true, true, 0, 0)
	f12_local0:setTopBottom(true, true, 0, 0)
	f12_local0:setAlpha(0)
	f12_local0.pulsing = false
	f12_local0.pulseAnimationFrame = 0
	f12_local0:setImage(RegisterMaterial(CoD.DrcPanelButton.Highlightmaterial))
	f12_local0:registerAnimationState(f0_local9[1].name, f0_local9[1].anim)
	f12_local0:registerAnimationState(f0_local9[2].name, f0_local9[2].anim)
	f12_local0:registerEventHandler("transition_complete_" .. f0_local9[1].name, f0_local10__O_c_w_j_f_c_g)
	f12_local0:registerEventHandler("transition_complete_" .. f0_local9[2].name, f0_local10__O_c_w_j_f_c_g)
	f12_arg0.alertImage = f12_local0
	f12_arg0:addElement(f12_local0)
end
local function f0_local14__x_h_j_e_u_a_r(f13_arg0)
	local f13_local0 = f13_arg0.panel.horizontalList
	local f13_local1 = f13_local0.view
	if f13_local1.controlsPanel and f13_local1.controlsPanel.closing then
		f13_local0:removeElement(f13_local1.controlsPanel)
		f0_local1_L_m_i_c_t_Z_(f13_local0, -f13_local1.controlsPanel.width)
		f13_local0:beginAnimation("collapse", CoD.DrcView.PanelCollapseExpandSpeed)
		f13_local0:setLeftRight(false, false, f13_local0.left, f13_local0.left + f13_local0.width)
		f13_local0:setTopBottom(true, true, 0, 0)
		f13_local1.controlsPanel:close()
		f13_local1.controlsPanel = nil
		f0_local2_A_q_q_a_c_c_l(f13_local1)
	end
end
local function f0_local15__Z_o_a_a_I_h_u(f14_arg0)
	local f14_local0 = f14_arg0.panel.horizontalList
	local f14_local1 = f14_local0.view
	if f14_local1.controlsPanel then
		if not f14_local1.controlsPanel.closing then
			f14_local1.controlsPanel:processEvent({
				name = "animated_close"
			})
		end
	else
		f0_local0_4_p_x_d_o_w_v(f14_local0)
		local f14_local2 = CoD.DrcControlsPanel.new(f14_local1, f14_local1.controller)
		f14_local2:setPriority(1)
		f14_local1.controlsPanel = f14_local2
		f14_local0:addElement(f14_local2)
		f0_local1_L_m_i_c_t_Z_(f14_local0, f14_local2.width)
		f14_local0:beginAnimation("expand", CoD.DrcView.PanelCollapseExpandSpeed)
		f14_local0:setLeftRight(false, false, f14_local0.left, f14_local0.left + f14_local0.width)
		f14_local0:setTopBottom(true, true, 0, 0)
		f14_local0.nextPanelToCloseMsg = "force_close_controls"
	end
	Engine.PlaySound(f14_local1.slideSFX)
end
local function f0_local16__A_p_g_d_e_m_u(f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4)
	local f15_local0 = {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 256,
		top = 0,
		bottom = 256
	}
	if not f15_arg3 then
		f15_arg3 = LUI.UITouchpadButton
	end
	local f15_local1 = CoD.DrcPanelButton.new(f15_local0, f15_arg2, f15_arg3, f15_arg4)
	f15_local1.debugName = f15_arg1
	f15_local1:setLabel(f15_arg1)
	f15_local1.label.downText = Engine.Localize("DRC_CLOSE")
	f15_local1.label.downColor = CoD.DrcOptionElement.HighlightColor
	f15_local1.label.upColor = CoD.DrcOptionElement.DefaultColor
	f15_arg0:addElement(f15_local1)
	local f15_local2, f15_local3, f15_local4, f15_local5 = GetTextDimensions(f15_arg1, CoD.fonts.Condensed, CoD.textSize.Condensed)
	local f15_local6 = f15_local5 - f15_local3
	f15_local1.label:registerAnimationState("focused", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -f15_local4 / 2,
		right = f15_local4 / 2,
		top = f15_local6 / 2 - 5,
		bottom = -f15_local6 / 2 - 5
	})
	if f15_arg0.gainFocusSFX ~= nil then
		f15_local1:setGainFocusSFX(f15_arg0.gainFocusSFX)
	end
	if f15_arg0.actionSFX ~= nil then
		f15_local1:setActionSFX(f15_arg0.actionSFX)
	end
	return f15_local1
end
local function f0_local17__6_q_p_e_x_a_1(f16_arg0)
	local f16_local0 = LUI.UIVerticalList.new({
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		spacing = -100
	})
	f16_local0.debugName = "DrcView.verticalList.buttonPanel.verticalList"
	f16_local0.width = 250
	f16_local0.controller = f16_arg0
	f16_local0:registerEventHandler("open_changeclass", f0_local6_t_p_o_b_o_m_m)
	f16_local0:registerEventHandler("close_changeclass", f0_local5_g_k_i_a_n_v_g)
	f16_local0:registerEventHandler("open_radar", f0_local7_5_x_p_d_u_y_t)
	f16_local0:registerEventHandler("show_game_on_drc", function (f17_arg0)
		if not f17_arg0.showGameOnDrcTimer then
			f17_arg0.showGameOnDrcTimer = LUI.UITimer.new(250, {
				name = "show_game_on_drc_now"
			}, true, f17_arg0)
			f17_arg0:addElement(f17_arg0.showGameOnDrcTimer)
		end
	end)
	f16_local0:registerEventHandler("show_game_on_drc_now", function (f18_arg0)
		f18_arg0:dispatchEventToParent({
			name = "open_drc_popup",
			popupName = "DrcOutputDevicePopup",
			controller = f18_arg0.controller
		})
		f18_arg0.showGameOnDrcTimer = nil
	end)
	f16_local0:registerEventHandler("toggle_controls", f0_local15__Z_o_a_a_I_h_u)
	f16_local0:registerEventHandler("close_controls", f0_local14__x_h_j_e_u_a_r)
	local f16_local1 = "DrcView.Panel"
	local f16_local2
	local f16_local3
	if CoD.gameMode == "MP" and not CoD.IsWagerMode() then
		f16_local2 = f0_local16__A_p_g_d_e_m_u(f16_local0, Engine.Localize("DRC_CLASSES"), "open_changeclass", LUI.UITouchpadRadioButton, f16_local1)
		local f16_local4 = f16_local2:setIcon("menu_mp_weapons_tar21")
		f16_local4:setLeftRight(true, true, 32, -32)
		f16_local4:setTopBottom(false, true, -160, -64)
		f16_local2:registerEventHandler("change_class_button_material", function (f19_arg0, f19_arg1)
			f19_arg0:setIcon(f19_arg1.material)
		end)
	end
	local f16_local4 = f0_local16__A_p_g_d_e_m_u(f16_local0, Engine.Localize("DRC_CONTROLS"), "toggle_controls", LUI.UITouchpadRadioButton, f16_local1)
	local f16_local5
	if not Engine.SessionModeIsMode(CoD.SESSIONMODE_OFFLINE) and not Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) then
		f16_local5 = f0_local16__A_p_g_d_e_m_u(f16_local0, Engine.Localize("DRC_FRIENDS"), "toggle_friends", LUI.UITouchpadRadioButton, "drcview_friends")
		if UIExpression.IsGuest(f16_arg0) == 0 then
			f0_local13__r_s_i_a_v_d_k(f16_local5)
		else
			f16_local5.m_inputDisabled = true
		end
		local f16_local6 = f16_local5:setIcon("wiiu_friend_icon")
		f16_local6:setLeftRight(true, false, 64, 160)
		f16_local6:setTopBottom(false, true, -160, -64)
		LUI.roots.UIRootDrc.friendsButton = f16_local5.drawnContainer
		f16_local0:registerEventHandler("friends_update_alert", f0_local11__h_Z_j_d_f_n)
		f16_local0:registerEventHandler("toggle_friends", f0_local12__P_o_z_f_y_j_p)
	end
	local f16_local6 = Engine.WiiUGetDisplayConfiguration(CoD.DrcOutput.DisplayTv)
	if f16_local6 ~= CoD.DrcOutput.ShowSplitScreen and Engine.IsHiDef() then
		local f16_local7 = f0_local16__A_p_g_d_e_m_u(f16_local0, Engine.Localize("DRC_DISPLAY"), "show_game_on_drc", LUI.UITouchpadButton)
		f16_local7.label.downText = nil
		local f16_local8 = f16_local7:setIcon("wiiu_controller_icon_drc_lit")
		f16_local8:setLeftRight(true, true, 72, -72)
		f16_local8:setTopBottom(true, true, 78, -66)
	end
	local f16_local7 = LUI.UIElement.new()
	f16_local7:setLeftRight(true, false, 0, f16_local0.width)
	f16_local7:setTopBottom(true, true, 0, 0)
	f16_local7:addElement(CoD.Border.new(3, 0.2, 0.23, 0.29, 1, 2))
	f16_local7:addElement(f16_local0)
	f16_local7.verticalList = f16_local0
	f16_local7.width = f16_local0.width
	f16_local7.debugName = "DrcView.list.buttonPanel"
	f16_local7.classButton = f16_local2
	f16_local7.controlsButton = f16_local4
	f16_local7.friendsButton = f16_local5
	f16_local7.buttons = {}
	f16_local7.buttons.change_class = f16_local2
	f16_local7.buttons.controls = f16_local4
	f16_local7.buttons.friends = f16_local5
	f16_local0.panel = f16_local7
	return f16_local7
end
local function f0_local18__8_v_m_b_b_r_h(f20_arg0)
	local f20_local0 = f20_arg0.compassPanel.width
	local f20_local1 = f20_arg0.compassPanel:toggleFullScreenMode()
	f0_local1_L_m_i_c_t_Z_(f20_arg0.horizontalList, f20_arg0.compassPanel.width - f20_local0)
	local f20_local2 = f20_arg0.horizontalList
	if f20_local1 then
		local f20_local3 = -665
		local f20_local4 = f20_local2:getFirstChild()
		while f20_local4 and f20_local4 ~= f20_arg0.compassPanel do
			f20_local3 = f20_local3 - f20_local4.width
			f20_local4 = f20_local4:getNextSibling()
		end
		f20_local2.left = f20_local3
		f20_arg0.compassPanel.border:setAlpha(0)
		f20_arg0.rewardPanel.border:setAlpha(0)
	else
		f20_local2.left = f20_local2.snapScrollMin
		f20_arg0.compassPanel.border:setAlpha(1)
		f20_arg0.rewardPanel.border:setAlpha(1)
	end
	f20_local2:beginAnimation("snap")
	f20_local2:setLeftRight(false, false, f20_local2.left, f20_local2.left + f20_local2.width)
	f20_local2:setTopBottom(true, true, 0, 0)
	f20_arg0.snapAnim = true
end
local function f0_local19__0_e_t_a_x_q_m(f21_arg0, f21_arg1)
	local f21_local0
	local f21_local1 = UIExpression.GetControllerType(f21_arg1.controller)
	if f21_local1:len() == 0 then
		f21_local1 = "drc"
	end
	local f21_local2 = CoD.DrcView.ControllerIconMaterials[f21_local1]
	local f21_local3 = f21_arg0.buttonPanel.controlsButton:setIcon(f21_local2)
	f21_local3:setLeftRight(true, true, 72, -72)
	f21_local3:setTopBottom(true, true, 78, -66)
	f21_arg0:dispatchEventToChildren(f21_arg1)
end
local function f0_local20__A_y_x_a_A_p_d(f22_arg0, f22_arg1)
	if f22_arg1.controller == f22_arg0.controller then
		f22_arg0.compassPanel:setAlpha(0)
		f22_arg0.rewardPanel:setAlpha(0)
	end
end
local function f0_local21__E_v_u_d_b_n_u(f23_arg0, f23_arg1)
	if f23_arg1.controller == f23_arg0.controller then
		f23_arg0.compassPanel:setAlpha(1)
		f23_arg0.rewardPanel:setAlpha(1)
	end
end
function CoD.DrcView.new(f24_arg0)
	local f24_local0 = f0_local17__6_q_p_e_x_a_1(f24_arg0)
	local f24_local1
	local f24_local2
	local f24_local3
	local f24_local4 = f24_local0.width
	local f24_local5
	local f24_local6 = CoD.gameMode
	if f24_local6 == "MP" then
		f24_local1 = CoD.DrcCompassPanel.new(f24_arg0)
		f24_local2 = CoD.RewardSelectionDrc.new(f24_arg0)
		f24_local4 = f24_local4 + f24_local2.width + f24_local1.width
	elseif f24_local6 == "ZM" then
		f24_local3 = CoD.DrcZMMainPanel.new(f24_arg0)
		f24_local4 = f24_local4 + f24_local3.width
	elseif f24_local6 == "SP" then
		f24_local5 = CoD.DrcObjectivesPanel.new(f24_arg0)
	end
	local f24_local7 = CoD.DrcView.ViewWidth / 2
	local f24_local8 = LUI.UIHorizontalList.new()
	f24_local8:setLeftRight(false, false, -f24_local7, f24_local7)
	f24_local8:setTopBottom(true, true, 0, 0)
	f24_local8:registerEventHandler("transition_complete_taper", function (f25_arg0, f25_arg1)
		TaperAnimation(f25_arg0)
	end)
	f24_local8:registerEventHandler("transition_complete_snap", function (f26_arg0, f26_arg1)
		f26_arg0.view.snapAnim = false
	end)
	f24_local8:registerEventHandler("transition_complete_expand", f0_local3_L_o_r_a_0_G_b)
	f24_local8:registerEventHandler("force_close_changeclass", function (f27_arg0)
		f27_arg0.view:processEvent({
			name = "animatedClose_changeclass"
		})
	end)
	f24_local8:registerEventHandler("force_close_controls", function (f28_arg0)
		local f28_local0 = f28_arg0.view.controlsPanel
		if f28_local0 then
			f28_local0:processEvent({
				name = "animated_close"
			})
		end
	end)
	f24_local8.width = 0
	f0_local1_L_m_i_c_t_Z_(f24_local8, f24_local4)
	f24_local8.left = -f24_local7
	f24_local8.velocityNumFrames = 0
	f24_local8.velocityCurFrame = 0
	f24_local8.velocityCache = {
		0,
		0,
		0,
		0
	}
	f24_local8.debugName = "DrcView.list"
	f24_local8:addElement(f24_local0)
	if f24_local6 == "MP" then
		f24_local8:addElement(f24_local1)
		f24_local8:addElement(f24_local2)
	elseif f24_local6 == "ZM" then
		f24_local8:addElement(f24_local3)
	elseif f24_local6 == "SP" then
		f24_local8:addElement(f24_local5)
	end
	f0_local0_4_p_x_d_o_w_v(f24_local8)
	f24_local0.horizontalList = f24_local8
	local f24_local9 = LUI.UIElement.new()
	f24_local9:setLeftRight(true, true, 0, 0)
	f24_local9:setTopBottom(true, true, 0, 0)
	f24_local9:setUseStencil(true)
	f24_local9:addElement(f24_local8)
	f24_local9.horizontalList = f24_local8
	f24_local9.buttonPanel = f24_local0
	f24_local9.compassPanel = f24_local1
	f24_local9.rewardPanel = f24_local2
	f24_local9.controller = f24_arg0
	f24_local9.zmMainPanel = f24_local3
	f24_local9.objectivesPanel = f24_local5
	f24_local9.cannotDrag = 0
	f24_local9.cannotDragSource = 0
	f24_local9.cannotDragBecauseVerticalThreshold = 0
	f24_local9.debugName = "DrcView"
	f24_local9.slideSFX = "uin_panel_slide_drc"
	f24_local9:registerEventHandler("toggle_fullscreen_compass", f0_local18__8_v_m_b_b_r_h)
	f24_local9:registerEventHandler("disable_scrolling", View_ButtonDownDisableDrag)
	f24_local9:registerEventHandler("controller_changed", f0_local19__0_e_t_a_x_q_m)
	f24_local9:registerEventHandler("press_view_panel_button", f0_local4_S_a_m_c_f_f_g)
	if f24_local6 == "MP" then
		f24_local9:registerEventHandler("killcam_open", f0_local20__A_y_x_a_A_p_d)
		f24_local9:registerEventHandler("killcam_close", f0_local21__E_v_u_d_b_n_u)
	end
	f24_local9:registerEventHandler("hud_update_bit_" .. CoD.BIT_EMP_ACTIVE, function (f29_arg0, f29_arg1)
		if f29_arg1.enabled then
			f0_local20__A_y_x_a_A_p_d(f29_arg0, f29_arg1)
		else
			f0_local21__E_v_u_d_b_n_u(f29_arg0, f29_arg1)
		end
	end)
	f24_local8.view = f24_local9
	f24_local0.view = f24_local9
	f24_local9:processEvent({
		name = "controller_changed",
		controller = f24_arg0
	})
	LUI.roots.UIRootDrc.view = f24_local9
	return f24_local9
end
