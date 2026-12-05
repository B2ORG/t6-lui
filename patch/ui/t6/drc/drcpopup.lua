require("T6.Drc.DrcPanelButton")
CoD.DrcPopup = {}
CoD.DrcPopup.ButtonLeftOffset = 150
CoD.DrcPopup.ButtonBottomOffset = 75
CoD.DrcPopup.ButtonWidth = 256
CoD.DrcPopup.ButtonHeight = 256
CoD.DrcPopup.ButtonSpacing = 50
CoD.DrcPopup.MODE_YESNO = 0
CoD.DrcPopup.MODE_OKCANCEL = 1
CoD.DrcPopup.Modes = {
	yesno = {
		{
			label = "YES",
			actionEventName = "drc_popup_yes"
		},
		{
			label = "NO",
			actionEventName = "drc_popup_no"
		}
	},
	okcancel = {
		{
			label = "OK",
			actionEventName = "drc_popup_ok"
		},
		{
			label = "Cancel",
			actionEventName = "drc_popup_cancel"
		}
	}
}
local function f0_local0__g_b_d_a_4_n_s(f1_arg0, f1_arg1)
	f1_arg0:processEvent({
		name = "button_over_down",
		controller = f1_arg1.controller
	})
end
local function f0_local1__S_c_u_g_c_f_o(f2_arg0, f2_arg1)
	f2_arg0:processEvent({
		name = "button_up",
		controller = f2_arg1.controller
	})
end
local function f0_local2__L_r_e_c_c_c_s(f3_arg0, f3_arg1, f3_arg2)
	local f3_local0 = {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = CoD.DrcPopup.ButtonWidth,
		top = 0,
		bottom = CoD.DrcPopup.ButtonHeight
	}
	local f3_local1 = CoD.DrcPanelButton.new(f3_local0, f3_arg1 .. "_pressed")
	f3_local1:setLabel(f3_arg1)
	f3_local1.delayedEvent = f3_arg2
	f3_local1.button:registerEventHandler("mouseenter", function (f4_arg0, f4_arg1)
		f4_arg0:processEvent({
			name = "button_over_down",
			controller = f4_arg1.controller
		})
	end)
	f3_local1.button:registerEventHandler("mouseleave", function (f5_arg0, f5_arg1)
		f5_arg0:processEvent({
			name = "button_up",
			controller = f5_arg1.controller
		})
	end)
	f3_local1.button:makeNotFocusable()
	local f3_local2 = CoD.Menu.TitleFont
	local f3_local3, f3_local4, f3_local5, f3_local6 = GetTextDimensions(f3_arg1, f3_local2, f3_local2)
	f3_local1.label:setFont(f3_local2)
	f3_local1.label:setLeftRight(false, false, -f3_local5 / 2, f3_local5 / 2)
	f3_local1.label:setTopBottom(false, false, -CoD.DrcPopup.ButtonHeight / 10, CoD.DrcPopup.ButtonHeight / 10)
	f3_local1:registerEventHandler(f3_arg1 .. "_pressed", function (f6_arg0)
		f3_local1:addElement(LUI.UITimer.new(500, {
			name = "drc_button_anim_up_finished"
		}, true, f3_local1))
	end)
	f3_local1:registerEventHandler("drc_button_anim_up_finished", function (f7_arg0)
		f7_arg0:dispatchEventToParent({
			name = f7_arg0.delayedEvent
		})
	end)
	f3_arg0:addElement(f3_local1)
	f3_local1.button.animDownTime = f3_local1.button.animDownTime * 0.5
	f3_local1.button.animUpTime = f3_local1.button.animUpTime * 0.5
	return f3_local1
end
function CoD.DrcPopup.Close(f8_arg0)
	local f8_local0 = f8_arg0:getParent()
	if f8_arg0.previousMenu then
		f8_local0:addElement(f8_arg0.previousMenu)
	end
	f8_local0:removeElement(f8_arg0)
end
function CoD.DrcPopup.New(f9_arg0, f9_arg1, f9_arg2, f9_arg3)
	local f9_local0 = LUI.UIHorizontalList.new()
	f9_local0:setLeftRight(true, true, CoD.DrcPopup.ButtonLeftOffset, 0)
	f9_local0:setTopBottom(true, true, CoD.DrcPopup.ButtonBottomOffset, CoD.DrcPopup.ButtonBottomOffset + CoD.DrcPopup.ButtonHeight)
	f9_local0:setSpacing(CoD.DrcPopup.ButtonSpacing)
	for f9_local4, f9_local5 in ipairs(CoD.DrcPopup.Modes[f9_arg2]) do
		f0_local2__L_r_e_c_c_c_s(f9_local0, f9_local5.label, f9_local5.actionEventName).debugName = f9_arg0 .. ".button." .. f9_local4
	end
	local f9_local1 = CoD.Menu.NewMediumPopup(f9_arg0)
	f9_local1:addTitle(f9_arg1, LUI.Alignment.Center)
	f9_local1:addElement(f9_local0)
	f9_local1.debugName = f9_arg0
	f9_local1:setOwner(0)
	f9_local1.drcPopupClose = CoD.DrcPopup.Close
	f9_local1.drcPrimaryDisplay = Engine.IsDrcPrimaryDisplay(f9_arg3)
	if not f9_local1.drcPrimaryDisplay then
		f9_local1.updateBlur = function ()
		end
	end
	return f9_local1
end
