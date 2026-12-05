CoD.DrcButton = {}
CoD.DrcButton.EnabledMaterial = "wiiu_drc_button_frame"
CoD.DrcButton.DisabledMaterial = "menu_mp_cac_wcard_line"
CoD.DrcButton.GlowMaterial = "menu_mp_cac_wcard_wc"
CoD.DrcButton.Highlightmaterial = "menu_mp_cac_wcard_hl"
CoD.DrcButton.AnimateUp = 100
CoD.DrcButton.AnimateDown = 225
CoD.DrcButton.WedgeWidth = 108
CoD.DrcButton.WedgeHeight = 68
CoD.DrcButton.WedgeColorUp = {
	red = 0.2,
	green = 0.23,
	blue = 0.29,
	alpha = 1
}
CoD.DrcButton.WedgeColorDown = {
	red = 1,
	green = 0.4,
	blue = 0,
	alpha = 1
}
CoD.DrcButton.Height = 256
CoD.DrcButton.Materials = {
	"menu_mp_bonuscard_primary_gunfighter",
	"menu_mp_bonuscard_secondary_gunfighter",
	"menu_mp_bonuscard_overkill",
	"menu_mp_bonuscard_danger_close",
	"menu_mp_bonuscard_perk_1_greed",
	"menu_mp_bonuscard_perk_2_greed",
	"menu_mp_bonuscard_perk_3_greed"
}
function CoD.DrcButton.SetLabel(f1_arg0, f1_arg1)
	f1_arg0.label.prevText = f1_arg0.label.text
	f1_arg0.label.text = f1_arg1
	f1_arg0.label:setText(f1_arg1)
end
function CoD.DrcButton.GainFocus(f2_arg0, f2_arg1)
	if f2_arg0.focusedLabelText then
		f2_arg0.label:setText(f2_arg0.focusedLabelText)
	end
	f2_arg0.wedge:animateToState("button_over")
	f2_arg0.button.drawnContainer:animateToState("press_animation_grow", CoD.DrcButton.AnimateUp)
	f2_arg0.label:animateToState("focused", 0)
	if f2_arg0.icon then
		f2_arg0.icon:setAlpha(0)
	end
end
function CoD.DrcButton.LoseFocus(f3_arg0, f3_arg1)
	if f3_arg0.unfocusedLabelText then
		f3_arg0.label:setText(f3_arg0.unfocusedLabelText)
	end
	f3_arg0.wedge:animateToState("visible", 0)
	f3_arg0.button.drawnContainer:animateToState("default", CoD.DrcButton.AnimateUp)
	f3_arg0.label:animateToState("default", 0)
	if f3_arg0.icon then
		f3_arg0.icon:setAlpha(1)
	end
end
function CoD.DrcButton.SetupLabelFocusedAndUnfocused(f4_arg0, f4_arg1, f4_arg2)
	f4_arg0.focusedLabelText = f4_arg1
	f4_arg0.unfocusedLabelText = f4_arg2
end
function CoD.DrcButton.ButtonAction(f5_arg0, f5_arg1)
	LUI.UIButton.buttonAction(f5_arg0, f5_arg1)
end
function CoD.DrcButton.PressAnimationGrowComplete(f6_arg0, f6_arg1)
end
function CoD.DrcButton.PressAnimationShrinkComplete(f7_arg0, f7_arg1)
end
function CoD.DrcButton.SetIcon(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg0.icon
	if not f8_local0 then
		f8_local0 = LUI.UIImage.new()
		f8_arg0:addElement(f8_local0)
		f8_arg0.icon = f8_local0
	end
	f8_local0:setImage(RegisterMaterial(f8_arg1))
	return f8_local0
end
function CoD.DrcButton.MouseEnter(f9_arg0, f9_arg1)
	f9_arg0.drawnContainer.wedge:animateToState("button_over")
	LUI.UIButton.MouseEnter(f9_arg0, f9_arg1)
end
function CoD.DrcButton.MouseLeave(f10_arg0, f10_arg1)
	f10_arg0.drawnContainer.wedge:animateToState("visible")
	LUI.UIButton.MouseLeave(f10_arg0, f10_arg1)
end
function CoD.DrcButton.new(f11_arg0, f11_arg1, f11_arg2)
	local f11_local0 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0
	}
	local f11_local1 = LUI.UIImage.new(f11_local0)
	f11_local1:setRGB(CoD.DrcButton.WedgeColorUp.red, CoD.DrcButton.WedgeColorUp.green, CoD.DrcButton.WedgeColorUp.blue)
	f11_local1.debugName = "DrcButton.wedge"
	f11_local1:setImage(RegisterMaterial(CoD.DrcButton.EnabledMaterial))
	f11_local1:registerAnimationState("button_over", CoD.DrcButton.WedgeColorDown)
	f11_local1:registerAnimationState("visible", CoD.DrcButton.WedgeColorUp)
	local f11_local2 = {
		leftAnchor = true,
		rightAnchor = false,
		left = 32,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 64,
		bottom = 64 + CoD.CoD9Button.TextHeight,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		alpha = 1,
		font = CoD.fonts.Condensed
	}
	local f11_local3 = LUI.UIText.new(f11_local2)
	f11_local3.debugName = "DrcButton.text"
	local f11_local4 = LUI.UIElement.new(f11_local0)
	f11_local4:addElement(f11_local1)
	f11_local4:addElement(f11_local3)
	local f11_local5 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 8,
		right = 8,
		top = 8,
		bottom = 8
	}
	f11_local4:registerAnimationState("press_animation_grow", f11_local5)
	f11_local4:registerEventHandler("transition_complete_press_animation_grow", CoD.DrcButton.PressAnimationGrowComplete)
	f11_local4:registerEventHandler("transition_complete_default", CoD.DrcButton.PressAnimationShrinkComplete)
	f11_local4.wedge = f11_local1
	f11_local4.label = f11_local3
	local f11_local6 = LUI.UIButton.new({
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 25,
		right = -28,
		top = 65,
		bottom = -65
	}, f11_arg1)
	if f11_arg2 then
		f11_local6.debugName = "button.UIButton." .. f11_arg2
	end
	f11_local6:registerEventHandler("mouseleave", CoD.DrcButton.MouseLeave)
	f11_local6:registerEventHandler("button_action", CoD.DrcButton.ButtonAction)
	f11_local6.actionSFX = "uin_button_press_drc"
	f11_local6.drawnContainer = f11_local4
	f11_local6:setHandleMouseButton(true)
	if f11_arg0 == nil then
		f11_arg0 = {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = 0,
			right = 256,
			top = 0,
			bottom = 256
		}
	end
	local f11_local7 = LUI.UIElement.new(f11_arg0)
	f11_local7:addElement(f11_local4)
	f11_local7:addElement(f11_local6)
	f11_local7.wedge = f11_local1
	f11_local7.label = f11_local3
	f11_local7.button = f11_local6
	f11_local7.setLabel = CoD.DrcButton.SetLabel
	f11_local7.setIcon = CoD.DrcButton.SetIcon
	f11_local7.setupLabelFocusedAndUnfocused = CoD.DrcButton.SetupLabelFocusedAndUnfocused
	f11_local7.setActionEventName = function (f12_arg0, f12_arg1)
		f12_arg0.button.actionEventName = f12_arg1
	end
	local f11_local8 = function (f13_arg0, f13_arg1)
	end
	f11_local7.gainFocus = f11_local8
	f11_local7.loseFocus = f11_local8
	f11_local6.container = f11_local7
	f11_local7:registerEventHandler("gain_focus", CoD.DrcButton.GainFocus)
	f11_local7:registerEventHandler("lose_focus", CoD.DrcButton.LoseFocus)
	return f11_local7
end
