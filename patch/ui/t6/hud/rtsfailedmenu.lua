local f0_local0_E_m_f_c_s_m_u
local f0_local1_L_r_y_c_Z_q_o
local f0_local2_t_e_n_a_5_k_p
local f0_local3_m_y_m_a_c_a_q
local f0_local4_d_r_h_b_e_h_e
function f0_local2_t_e_n_a_5_k_p(f1_arg0, f1_arg1)
	if f1_arg0.disable ~= nil and f1_arg0.disable then
		return
	end
	DebugPrint("RTS Failure Menu: Mission retried")
	Engine.SendMenuResponse(f1_arg1.controller, "rts_action", "mission_failed_retry")
	Engine.LockInput(f1_arg1.controller, false)
	Engine.SetUIActive(f1_arg1.controller, false)
	f1_arg0:close()
	f1_arg0 = nil
end
function f0_local3_m_y_m_a_c_a_q(f2_arg0, f2_arg1)
	if f2_arg0.disable ~= nil and f2_arg0.disable then
		return
	end
	DebugPrint("RTS Failure Menu: Mission retried")
	Engine.SendMenuResponse(f2_arg1.controller, "rts_action", "mission_failed_quit")
	Engine.LockInput(f2_arg1.controller, false)
	Engine.SetUIActive(f2_arg1.controller, false)
	f2_arg0:close()
	f2_arg0 = nil
end
function f0_local4_d_r_h_b_e_h_e(f3_arg0, f3_arg1)
	f3_arg0.descText:setAlpha(f3_arg1)
	f3_arg0.titleText:setAlpha(f3_arg1)
	f3_arg0.buttonList:setAlpha(f3_arg1)
	if f3_arg0.unitsRemaining then
		f3_arg0.unitsRemaining:setAlpha(f3_arg1)
	end
end
function SetupMissionResult(f4_arg0)
	f4_arg0.descText:registerAnimationState("fade_in", {
		alpha = 1
	})
	f4_arg0.titleText:registerAnimationState("fade_in", {
		alpha = 1
	})
	f4_arg0.buttonList:registerAnimationState("fade_in", {
		alpha = 1
	})
	if f4_arg0.unitsRemaining then
		f4_arg0.unitsRemaining:registerAnimationState("fade_in", {
			alpha = 1
		})
	end
end
function ShowMenu(f5_arg0)
	f5_arg0.descText:animateToState("fade_in", 2000)
	f5_arg0.titleText:animateToState("fade_in", 2000)
	f5_arg0.buttonList:animateToState("fade_in", 2000)
	f5_arg0.leftButtonPromptBar:animateToState("fade_in", 2000)
	if f5_arg0.unitsRemaining then
		f5_arg0.unitsRemaining:animateToState("fade_in", 2000)
	end
	f0_local4_d_r_h_b_e_h_e(f5_arg0, 1)
end
function f0_local0_E_m_f_c_s_m_u(f6_arg0)
	local f6_local0 = 5000
	if f6_arg0.success then
		f6_local0 = 2000
	end
	f6_arg0.disable = true
	f6_arg0:addElement(LUI.UITimer.new(f6_local0, "hide_result", true, f6_arg0.resultText))
	if not f6_arg0.success then
		f6_arg0.resultText:registerEventHandler("hide_result", function (f8_arg0, f8_arg1)
			f8_arg0:animateToState("fade_out", 2000)
		end)
	end
	f6_arg0:addElement(LUI.UITimer.new(7500, "show_text", true, f6_arg0))
	f6_arg0:registerEventHandler("show_text", function (f9_arg0, f9_arg1)
		ShowMenu(f9_arg0)
		f9_arg0.disable = false
	end)
end
function f0_local1_L_r_y_c_Z_q_o(f10_arg0, f10_arg1)
	local f10_local0 = LUI.UIText.new()
	f10_local0:setLeftRight(true, true, CoD.InGamePopupMenu.SideAlign, -CoD.InGamePopupMenu.SideAlign)
	f10_local0:setTopBottom(false, false, -CoD.textSize.Big / 2, CoD.textSize.Big / 2)
	f10_local0:setFont(CoD.fonts.Big)
	f10_local0:setAlignment(LUI.Alignment.Center)
	if not f10_arg1 then
		f10_local0:setText(Engine.Localize("SO_RTS_MISSION_FAILED"))
		f10_local0:setRGB(CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b)
	else
		f10_local0:setText(Engine.Localize("SO_RTS_MISSION_SUCCESS"))
		f10_local0:setRGB(CoD.RTSColors.blue.r, CoD.RTSColors.blue.g, CoD.RTSColors.blue.b)
	end
	f10_local0:registerAnimationState("fade_out", {
		alpha = 0
	})
	f10_arg0:addElement(f10_local0)
	f10_arg0.resultText = f10_local0
end
LUI.createMenu.RTSFailedMenu = function (f11_arg0, f11_arg1)
	if f11_arg1 == nil then
		f11_arg1 = false
	end
	local f11_local0 = UIExpression.GetDStat(f11_arg0, "PlayerCareerStats", "unitsAvailable")
	local f11_local1 = Dvar.ui_singlemission:get() == 1
	local f11_local2
	if f11_arg1 then
		f11_local2 = CoD.InGamePopupMenu.New("MissionSuccess", f11_arg0, "default", "", "", {
			{
				text = Engine.Localize("MENU_CONFIRM_CAPS"),
				event = "rts_mission_failed_quit"
			}
		})
	elseif f11_local0 > 0 and not f11_local1 then
		f11_local2 = CoD.InGamePopupMenu.New("MissionFailed", f11_arg0, "default", Engine.Localize("SO_RTS_RETRY_MISSION"), Engine.Localize("SO_RTS_RETRY_MISSION_UNIT"), {
			{
				text = Engine.Localize("SO_RTS_CONTINUE_STORY_CAPS"),
				event = "rts_mission_failed_quit"
			},
			{
				text = Engine.Localize("SO_RTS_RETRY_CURRENT_MISSION_CAPS"),
				event = "rts_mission_failed_retry"
			}
		})
		f11_local2.titleText:setRGB(CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b)
		local f11_local3 = 20
		local f11_local4 = 120
		local f11_local5 = f11_local0 .. " " .. Engine.Localize("SO_RTS_UNITS_REMAINING")
		local f11_local6 = 10 + CoD.textSize.Default * Engine.GetNumTextLines(f11_local5, CoD.fonts.Default, CoD.textSize.Default, f11_local4)
		local f11_local7 = LUI.UIText.new()
		f11_local7:setLeftRight(false, false, CoD.InGamePopupMenu.PopupWidth / 2 - f11_local3 - f11_local4, CoD.InGamePopupMenu.PopupWidth / 2 - f11_local3)
		f11_local7:setTopBottom(false, false, CoD.InGamePopupMenu.PopupHeight / 2 - CoD.textSize.Default - f11_local6, CoD.InGamePopupMenu.PopupHeight / 2 - f11_local6)
		f11_local7:setFont(CoD.fonts.Default)
		f11_local7:setAlignment(LUI.Alignment.Center)
		f11_local7:setAlpha(1)
		f11_local7:setText(f11_local5)
		f11_local2:addElement(f11_local7)
		f11_local2.unitsRemaining = f11_local7
	else
		local f11_local3
		local f11_local4 = {}
		if f11_local1 then
			f11_local3 = Engine.Localize("SO_RTS_RETRY_MISSION_QUESTION")
			table.insert(f11_local4, {
				text = Engine.Localize("MENU_RETRY_MISSION_CAPS"),
				event = "rts_mission_failed_retry"
			})
			table.insert(f11_local4, {
				text = Engine.Localize("MENU_QUIT_CAPS"),
				event = "rts_mission_failed_quit"
			})
		else
			f11_local3 = Engine.Localize("SO_RTS_NO_UNITS_FAILURE")
			table.insert(f11_local4, {
				text = Engine.Localize("MENU_CONFIRM_CAPS"),
				event = "rts_mission_failed_quit"
			})
		end
		f11_local2 = CoD.InGamePopupMenu.New("MissionFailed", f11_arg0, "default", Engine.Localize("MENU_MISSION_FAILED"), f11_local3, f11_local4)
	end
	f11_local2:setLeftRight(false, false, -CoD.Menu.SmallPopupWidth / 2, CoD.Menu.SmallPopupWidth / 2)
	f11_local2:setTopBottom(false, false, -CoD.Menu.SmallPopupHeight / 2, CoD.Menu.SmallPopupHeight / 2)
	f11_local2.success = f11_arg1
	f11_local2:removeButtonPrompts()
	f11_local2:removeBackButton()
	f11_local2.leftButtonPromptBar:registerAnimationState("fade_in", {
		alpha = 1
	})
	f11_local2.leftButtonPromptBar:setAlpha(0)
	f11_local2.leftButtonPromptBar:setLeftRight(true, true, 0, 0)
	f11_local2.leftButtonPromptBar:setTopBottom(false, false, CoD.Menu.SmallPopupHeight / 2 + CoD.ButtonPrompt.Height / 2, CoD.Menu.SmallPopupHeight / 2 + CoD.ButtonPrompt.Height * 1.5)
	CoD.Menu.RemoveStartButtonPrompt(f11_local2)
	f11_local2:registerEventHandler("rts_mission_failed_retry", f0_local2_t_e_n_a_5_k_p)
	f11_local2:registerEventHandler("rts_mission_failed_quit", f0_local3_m_y_m_a_c_a_q)
	Engine.LockInput(f11_arg0, true)
	Engine.SetUIActive(f11_arg0, true)
	f11_local2.setTextAlpha = f0_local4_d_r_h_b_e_h_e
	f11_local2:setTextAlpha(0)
	f0_local1_L_r_y_c_Z_q_o(f11_local2, f11_local2.success)
	SetupMissionResult(f11_local2)
	f0_local0_E_m_f_c_s_m_u(f11_local2)
	return f11_local2
end
