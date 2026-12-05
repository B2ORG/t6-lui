local f0_local0 = {
	"vcs/pitfall2.bin",
	"vcs/hero.bin",
	"vcs/kaboom.bin",
	"vcs/riverraid.bin"
}
local function f0_local1_E_p_e_x_x_q_(f1_arg0)
	f1_arg0.buttonPromptHolder:setAlpha(0)
	f1_arg0.buttonPromptHolder:beginAnimation("animate_popup_in", 1000, false, true)
	f1_arg0.buttonPromptHolder:setAlpha(1)
end
local function f0_local2_P_t_x_e_s_d_d(f2_arg0)
	Engine.Exec(f2_arg0:getOwner(), "vcs_stop")
	Engine.Exec(f2_arg0:getOwner(), "vcs_start " .. f0_local0[f2_arg0.currentGame] .. " 1")
end
local function f0_local3_D_k_d_a_X_o_e(f3_arg0)
	Engine.Exec(f3_arg0:getOwner(), "vcs_stop")
	Engine.SendMenuResponse(f3_arg0:getOwner(), "vcs", "vcs_stop")
	CoD.Menu.close(f3_arg0)
end
local function f0_local4_T_o_m_a_m_d_w(f4_arg0, f4_arg1)
	f4_arg0.updateBlur = CoD.Menu.updateBlur
	f4_arg0.updateIngamePopupBg = CoD.Menu.updateIngamePopupBg
	f4_arg0:goBack(f4_arg0:getOwner())
end
local function f0_local5_Q_m_d_a_S_f_q(f5_arg0, f5_arg1)
	f5_arg0.currentGame = f5_arg0.currentGame - 1
	if f5_arg0.currentGame < 1 then
		f5_arg0.currentGame = #f0_local0
	end
	f0_local2_P_t_x_e_s_d_d(f5_arg0)
end
local function f0_local6_G_v_k_a_d_d_l(f6_arg0, f6_arg1)
	f6_arg0.currentGame = f6_arg0.currentGame + 1
	if f6_arg0.currentGame > #f0_local0 then
		f6_arg0.currentGame = 1
	end
	f0_local2_P_t_x_e_s_d_d(f6_arg0)
end
local function f0_local7_u_i_Z_c_i_t_q(f7_arg0, f7_arg1)
	if f7_arg0.m_inputDisabled then
		return
	end
	if UIExpression.IsControllerBeingUsed(f7_arg1.controller) == 1 and f7_arg0.m_ownerController == f7_arg1.controller then
		if f7_arg1.down then
			if f7_arg1.button == "up" or f7_arg1.button == "left" or f7_arg1.button == "right" or f7_arg1.button == "down" then
				f7_arg0.joystickDirection = f7_arg1.button
				f7_arg0.joystickImage:setImage(RegisterMaterial("vcs_joystick_" .. f7_arg1.button))
			elseif f7_arg1.button == "primary" or f7_arg1.button == "start" or f7_arg1.button == "select" then
				f7_arg0.joystickButtonPressed = f7_arg1.button
				f7_arg0.joystickButtonImage:setImage(RegisterMaterial("vcs_joystick_button_down"))
			end
		elseif f7_arg1.button == f7_arg0.joystickDirection then
			f7_arg0.joystickDirection = nil
			f7_arg0.joystickImage:setImage(RegisterMaterial("vcs_joystick_center"))
		elseif f7_arg1.button == f7_arg0.joystickButtonPressed then
			f7_arg0.joystickButtonPressed = nil
			f7_arg0.joystickButtonImage:setImage(RegisterMaterial("vcs_joystick_button_up"))
		end
		return f7_arg0:dispatchEventToChildren(f7_arg1)
	end
end
LUI.createMenu.vcs = function (f8_arg0)
	local f8_local0 = CoD.Menu.NewFromState("vcs")
	f8_local0:setLeftRight(true, true, 0, 0)
	f8_local0:setTopBottom(true, true, 0, 0)
	f8_local0:setOwner(f8_arg0)
	f8_local0.animateIn = f0_local1_E_p_e_x_x_q_
	f8_local0.close = f0_local3_D_k_d_a_X_o_e
	f8_local0.updateBlur = CoD.NullFunction
	f8_local0.updateIngamePopupBg = CoD.NullFunction
	f8_local0.currentGame = 1
	Engine.SetUIActive(f8_arg0, true)
	Engine.LockInput(f8_arg0, true)
	f0_local2_P_t_x_e_s_d_d(f8_local0)
	local f8_local1 = LUI.UIElement.new()
	f8_local1:sizeToSafeArea(f8_arg0)
	f8_local0:addElement(f8_local1)
	local f8_local2 = 768
	local f8_local3 = 384
	local f8_local4 = LUI.UIElement.new()
	f8_local4:setLeftRight(false, false, -f8_local2 / 2, f8_local2 / 2)
	f8_local4:setTopBottom(false, true, 0, f8_local3)
	if UIExpression.DvarBool(nil, "disable_vcs_viewmodel") == 1 then
		f8_local4:setAlpha(0)
	end
	f8_local0:addElement(f8_local4)
	f8_local0.viewmodel = f8_local4
	f8_local4:beginAnimation("viewmodel_raise", 500, true, true)
	f8_local4:setTopBottom(false, true, -f8_local3, 0)
	f8_local0:registerEventHandler("vcs_stop_playing", function (f9_arg0, f9_arg1)
		f9_arg0.viewmodel:beginAnimation("viewmodel_lower", 500, true, false)
		f9_arg0.viewmodel:setTopBottom(false, true, 0, f8_local3)
	end)
	f8_local0.viewmodel:registerEventHandler("transition_complete_viewmodel_lower", function (f10_arg0, f10_arg1)
		f10_arg0:dispatchEventToParent({
			name = "vcs_shutdown"
		})
	end)
	local f8_local5 = LUI.UIImage.new()
	f8_local5:setLeftRight(true, true, 0, 0)
	f8_local5:setTopBottom(true, true, 0, 0)
	f8_local5:setImage(RegisterMaterial("vcs_joystick_button_up"))
	f8_local4:addElement(f8_local5)
	f8_local0.joystickButtonImage = f8_local5
	local f8_local6 = LUI.UIImage.new()
	f8_local6:setLeftRight(true, true, 0, 0)
	f8_local6:setTopBottom(true, true, 0, 0)
	f8_local6:setImage(RegisterMaterial("vcs_joystick_center"))
	f8_local4:addElement(f8_local6)
	f8_local0.joystickImage = f8_local6
	local f8_local7 = LUI.UIVerticalList.new()
	f8_local7:setLeftRight(true, true, 0, 0)
	f8_local7:setTopBottom(false, true, -CoD.ButtonPrompt.Height - 7200, -10)
	f8_local7:setAlignment(LUI.Alignment.Bottom)
	f8_local1:addElement(f8_local7)
	f8_local0.buttonPromptHolder = f8_local7
	local f8_local8 = CoD.ButtonPrompt.new("alt1", Engine.Localize("MPUI_VCS_STOP_PLAYING"), f8_local0, "vcs_stop_playing", false, nil, false, nil, "F", nil)
	f8_local7:addElement(f8_local8)
	f8_local8 = CoD.ButtonPrompt.new("shoulderr", Engine.Localize("MPUI_VCS_NEXT_GAME"), f8_local0, "vcs_next_game", false, nil, false, nil, "N", nil)
	f8_local7:addElement(f8_local8)
	f8_local8 = CoD.ButtonPrompt.new("shoulderl", Engine.Localize("MPUI_VCS_PREV_GAME"), f8_local0, "vcs_prev_game", false, nil, false, nil, "P", nil)
	f8_local7:addElement(f8_local8)
	f8_local8 = CoD.ButtonPrompt.new("primary", Engine.Localize("MPUI_VCS_FIRE"), f8_local0, nil, false, nil, false, "space", nil, nil)
	f8_local7:addElement(f8_local8)
	f8_local8 = CoD.ButtonPrompt.new("select", Engine.Localize("MPUI_VCS_SELECT"), f8_local0, nil, false, nil, false, "backspace", nil, nil)
	f8_local7:addElement(f8_local8)
	f8_local8 = CoD.ButtonPrompt.new("start", Engine.Localize("MPUI_VCS_START_GAME"), f8_local0, nil, false, nil, false, "primary", nil, nil)
	f8_local7:addElement(f8_local8)
	f8_local0:registerEventHandler("gamepad_button", f0_local7_u_i_Z_c_i_t_q)
	f8_local0:registerEventHandler("vcs_prev_game", f0_local5_Q_m_d_a_S_f_q)
	f8_local0:registerEventHandler("vcs_next_game", f0_local6_G_v_k_a_d_d_l)
	f8_local0:registerEventHandler("vcs_shutdown", f0_local4_T_o_m_a_m_d_w)
	f8_local0:registerEventHandler("close_all_ingame_menus", f0_local4_T_o_m_a_m_d_w)
	f8_local0:registerEventHandler("first_snapshot", f0_local4_T_o_m_a_m_d_w)
	return f8_local0
end
