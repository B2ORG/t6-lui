require("T6.DrcButton")
require("T6.Drc.DrcPopup")
CoD.DrcOutput = {}
CoD.DrcOutput.DisplayTv = 0
CoD.DrcOutput.DisplayDrc = 1
CoD.DrcOutput.ShowSingleClient = 0
CoD.DrcOutput.ShowSplitScreen = 1
CoD.DrcOutput.ShowSecondScreen = 2
CoD.DrcOutput.ShowLUIDrcRoot = 3
CoD.DrcOutput.ShowDisabled = 4
local function f0_local0_U_p_z_a_0_z_b(f1_arg0, f1_arg1)
	if f1_arg1 then
		local f1_local0
		if Engine.IsSplitscreen() then
			f1_local0 = CoD.DrcOutput.ShowSecondScreen
		else
			f1_local0 = CoD.DrcOutput.ShowSingleClient
		end
		local f1_local1, f1_local2 = Engine.WiiUGetDisplayConfiguration(CoD.DrcOutput.DisplayDrc)
		Engine.WiiUDisplayConfigure(CoD.DrcOutput.DisplayDrc, f1_local0, f1_local2)
	end
	f1_arg0:drcPopupClose()
end
LUI.createMenu.DrcOutputDevicePopup = function (f2_arg0)
	local f2_local0 = LUI.UIText.new()
	f2_local0:setLeftRight(true, true, 0, 0)
	f2_local0:setTopBottom(false, true, -(-120 + CoD.Menu.TitleHeight), 120)
	f2_local0:setRGB(CoD.visorBlue2.r, CoD.visorBlue2.g, CoD.visorBlue2.b)
	f2_local0:setFont(CoD.Menu.TitleFont)
	f2_local0:setText(Engine.Localize("DRC_EXPLAIN_FULL_SCREEN_DRC"))
	local f2_local1 = CoD.DrcPopup.New("DrcOutputDevicePopup", Engine.Localize("DRC_TOUCHSCREEN_DISPLAY"), "yesno")
	f2_local1.controller = f2_arg0
	f2_local1:registerEventHandler("drc_popup_yes", function (f3_arg0, f3_arg1)
		f0_local0_U_p_z_a_0_z_b(f3_arg0, true)
	end)
	f2_local1:registerEventHandler("drc_popup_no", function (f4_arg0, f4_arg1)
		f0_local0_U_p_z_a_0_z_b(f4_arg0, false)
	end)
	f2_local1:addElement(f2_local0)
	return f2_local1
end
function CoD.DrcOutput.OpenDrcOuputDevicePopup(f5_arg0)
	f5_arg0:dispatchEventToParent({
		name = "open_drc_popup",
		popupName = "DrcOutputDevicePopup",
		controller = 0
	})
end
local function f0_local1_T_u_g_b_f_f_q(f6_arg0, f6_arg1)
	if f6_arg1 then
		local f6_local0, f6_local1 = Engine.WiiUGetDisplayConfiguration(CoD.DrcOutput.DisplayDrc)
		Engine.WiiUDisplayConfigure(CoD.DrcOutput.DisplayDrc, CoD.DrcOutput.ShowLUIDrcRoot, f6_local1)
	end
	f6_arg0:drcPopupClose()
end
local function f0_local2_o_a_4_h_q_r_Z(f7_arg0, f7_arg1)
	if f7_arg1.popupName == "TVOutputDevicePopup" then
		return true
	end
	return CoD.Menu.OpenPopup(f7_arg0, f7_arg1)
end
LUI.createMenu.TVOutputDevicePopup = function (f8_arg0)
	local f8_local0 = CoD.DrcPopup.New("TVOutputDevicePopup", Engine.Localize("DRC_GADGET_DISPLAY"), "yesno")
	f8_local0.controller = f8_arg0
	f8_local0:registerEventHandler("drc_popup_yes", function (f9_arg0)
		f0_local1_T_u_g_b_f_f_q(f9_arg0, true)
	end)
	f8_local0:registerEventHandler("drc_popup_no", function (f10_arg0)
		f0_local1_T_u_g_b_f_f_q(f10_arg0, false)
	end)
	f8_local0:registerEventHandler("open_popup", f0_local2_o_a_4_h_q_r_Z)
	return f8_local0
end
function CoD.DrcOutput.CreateDrcOutputButton(f11_arg0)
	if not f11_arg0 then
		f11_arg0 = {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = 0,
			right = CoD.DrcPopup.ButtonWidth,
			top = 0,
			bottom = CoD.DrcPopup.ButtonHeight
		}
	end
	local f11_local0 = CoD.DrcPanelButton.new(f11_arg0, "drc_output_button_pressed")
	local f11_local1 = Engine.Localize("DRC_DISPLAY")
	f11_local0:setLabel(f11_local1)
	f11_local0.drawnContainer.actionDelay = 500
	f11_local0.button:registerEventHandler("mouseenter", function (f12_arg0, f12_arg1)
		f12_arg0:processEvent({
			name = "button_over_down",
			controller = f12_arg1.controller
		})
	end)
	f11_local0.button:registerEventHandler("mouseleave", function (f13_arg0, f13_arg1)
		f13_arg0:processEvent({
			name = "button_over",
			controller = f13_arg1.controller
		})
	end)
	f11_local0.button:makeNotFocusable()
	f11_local0:registerEventHandler("drc_output_button_pressed", function (f14_arg0)
		if not f11_local0.buttonUpTimer then
			f11_local0.buttonUpTimer = LUI.UITimer.new(400, {
				name = "drc_output_button_up"
			}, true, f11_local0)
			f11_local0:addElement(f11_local0.buttonUpTimer)
		end
	end)
	f11_local0:registerEventHandler("drc_output_button_up", function (f15_arg0)
		f15_arg0:dispatchEventToParent({
			name = "open_drc_popup",
			popupName = "DrcOutputDevicePopup",
			controller = 0
		})
		f15_arg0.buttonUpTimer = nil
	end)
	local f11_local2 = CoD.Menu.TitleFont
	local f11_local3, f11_local4, f11_local5, f11_local6 = GetTextDimensions(f11_local1, f11_local2, f11_local2)
	f11_local0.label:setFont(f11_local2)
	f11_local0.label:setLeftRight(false, false, -f11_local5 / 2, f11_local5 / 2)
	f11_local0.label:setTopBottom(false, false, -CoD.DrcPopup.ButtonHeight / 10, CoD.DrcPopup.ButtonHeight / 10)
	f11_local0.button.animDownTime = f11_local0.button.animDownTime * 0.5
	f11_local0.button.animUpTime = f11_local0.button.animUpTime * 0.5
	return f11_local0
end
