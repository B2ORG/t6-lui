require("T6.Drc.DrcProfileDiscreteLeftRightSlider")
require("T6.Drc.DrcProfileToggle")
require("T6.Drc.DrcRadioButtonList")
require("T6.BorderFrame")
CoD.DrcExpandableButton = {}
CoD.DrcExpandableButton.ButtonHeight = 112
CoD.DrcExpandableButton.TextItemWidth = 1000
CoD.DrcExpandableButton.TextHeight = CoD.DrcOptionElement.TextHeight
CoD.DrcExpandableButton.ButtonIconSize = 88
CoD.DrcExpandableButton.ItemLeft = 32
CoD.DrcExpandableButton.ButtonIconMaterial = RegisterMaterial("wiiu_drc_expandable_button")
CoD.DrcExpandableButton.ResizeAnimateTime = 200
CoD.DrcExpandableButton.HintTextHeight = 32
CoD.DrcExpandableButton.HintTextBoxHeight = CoD.DrcExpandableButton.HintTextHeight * 3
CoD.DrcExpandableButton.TapDistThreshold = 16
function CoD.DrcExpandableButton.Control_HintTextListener_GainFocus(f1_arg0, f1_arg1)
	local f1_local0 = f1_arg0:getParent()
	local f1_local1 = f1_local0.hintTextOwner
	if f1_local1 ~= nil and f1_local1.hintText ~= nil then
		if f1_local0.hintText ~= nil then
			f1_local1.hintText:updateText(f1_local0.hintText)
		else
			f1_local1.hintText:removeText()
		end
	end
end
function CoD.DrcExpandableButton.Control_HintTextListener_LoseFocus(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg0:getParent()
	local f2_local1 = f2_local0.hintTextOwner
	if f2_local1 ~= nil and f2_local1.hintText ~= nil then
		f2_local1.hintText:removeText()
	end
end
function CoD.DrcExpandableButton.AssociateHintTextListenerToButton(f3_arg0, f3_arg1)
	local f3_local0 = LUI.UIElement.new()
	f3_arg1:addElement(f3_local0)
	f3_arg1.hintTextOwner = f3_arg0
	f3_local0:registerEventHandler("gain_focus", CoD.DrcExpandableButton.Control_HintTextListener_GainFocus)
	f3_local0:registerEventHandler("lose_focus", CoD.DrcExpandableButton.Control_HintTextListener_LoseFocus)
end
function CoD.DrcExpandableButton.AddDiscreteLeftRightSlider(f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5, f4_arg6)
	local f4_local0 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.DrcOptionElement.Height
	}
	local f4_local1 = CoD.DrcDiscreteLeftRightSlider.new(f4_arg1, f4_arg5, nil, f4_arg2, f4_arg3, f4_local0)
	f4_local1.hintText = f4_arg4
	f4_local1:setPriority(f4_arg6)
	f4_arg0:addElement(f4_local1)
	CoD.DrcExpandableButton.AssociateHintTextListenerToButton(f4_arg0, f4_local1)
	return f4_local1
end
function CoD.DrcExpandableButton.AddProfileDiscreteLeftRightSlider(f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5, f5_arg6, f5_arg7, f5_arg8, f5_arg9, f5_arg10)
	local f5_local0 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.DrcOptionElement.Height
	}
	local f5_local1 = CoD.DrcProfileDiscreteLeftRightSlider.new(f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5, f5_arg7, f5_arg8, f5_arg9, f5_local0)
	f5_local1.hintText = f5_arg6
	f5_local1:setPriority(f5_arg10)
	f5_arg0:addElement(f5_local1)
	CoD.DrcExpandableButton.AssociateHintTextListenerToButton(f5_arg0, f5_local1)
	return f5_local1
end
function CoD.DrcExpandableButton.AddProfileToggle(f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6)
	local f6_local0 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.DrcOptionElement.Height
	}
	local f6_local1 = CoD.DrcProfileToggle.new(f6_arg1, f6_arg2, f6_arg3, f6_arg5, f6_local0)
	f6_local1.hintText = f6_arg4
	f6_local1:setPriority(f6_arg6)
	f6_arg0:addElement(f6_local1)
	CoD.DrcExpandableButton.AssociateHintTextListenerToButton(f6_arg0, f6_local1)
	return f6_local1
end
function CoD.DrcExpandableButton.AddRadioButtonList(f7_arg0, f7_arg1, f7_arg2)
	local f7_local0 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	}
	local f7_local1 = CoD.DrcRadioButtonList.new(f7_arg1, f7_local0)
	f7_local1.hintText = f7_arg0.hintText
	f7_local1:setPriority(f7_arg2)
	f7_arg0:addElement(f7_local1, f7_local1.typeParams.itemHeight)
	return f7_local1
end
function CoD.DrcExpandableButton.AddElement(f8_arg0, f8_arg1, f8_arg2)
	if f8_arg2 == nil then
		f8_arg2 = CoD.DrcOptionElement.Height
	end
	f8_arg0.verticalList:addElement(f8_arg1)
	f8_arg0.expandedHeight = f8_arg0.expandedHeight + f8_arg2
	local f8_local0 = f8_arg0.expandedHeight - CoD.DrcExpandableButton.HintTextBoxHeight
	local f8_local1 = f8_local0 + CoD.DrcExpandableButton.HintTextHeight
	f8_arg0.hintText:setTopBottom(true, false, f8_local0, f8_local1)
end
function CoD.DrcExpandableButton.TapTimerExpired(f9_arg0, f9_arg1)
	if f9_arg0.tapTimer then
		f9_arg0.tapTimer:close()
		f9_arg0.tapTimer = nil
	end
	f9_arg0:dispatchEventToChildren(f9_arg1)
end
function CoD.DrcExpandableButton.TouchpadDown(f10_arg0, f10_arg1)
	local f10_local0, f10_local1 = ProjectRootCoordinate(f10_arg1.rootName, f10_arg1.x, f10_arg1.y)
	f10_arg0.downX = f10_local0
	f10_arg0.downY = f10_local1
	if f10_arg0.tapTimer then
		f10_arg0.tapTimer:close()
		f10_arg0.tapTimer = nil
	end
	f10_arg0.tapTimer = LUI.UITimer.new(CoD.Wiiu.DRAG_DISABLED_AFTER, "tap_timer_expired", true, f10_arg0)
	LUI.UIElement.addElement(f10_arg0, f10_arg0.tapTimer)
	if f10_arg0.expanded then
		f10_arg0:dispatchEventToChildren(f10_arg1)
	end
end
function CoD.DrcExpandableButton.TouchpadUp(f11_arg0, f11_arg1)
	if f11_arg0.tapTimer then
		local f11_local0, f11_local1 = ProjectRootCoordinate(f11_arg1.rootName, f11_arg1.x, f11_arg1.y)
		local f11_local2 = math.abs(f11_arg0.downX - f11_local0)
		local f11_local3 = math.abs(f11_arg0.downY - f11_local1)
		local f11_local4 = math.sqrt(f11_local2 * f11_local2 + f11_local3 * f11_local3)
		if f11_local4 < CoD.DrcExpandableButton.TapDistThreshold then
			local f11_local5 = f11_arg0.expandRect
			if f11_arg0.expanded then
				f11_local5 = f11_arg0.buttonIcon
			end
			local f11_local6, f11_local7, f11_local8, f11_local9 = f11_local5:getRect()
			if f11_local6 <= f11_local0 and f11_local0 <= f11_local8 and f11_local1 <= f11_local9 and f11_local7 <= f11_local1 and f11_arg1.button == "left" then
				if f11_arg0.expanded then
					f11_arg0:processEvent({
						name = "collapse",
						controller = f11_arg1.controller
					})
				else
					f11_arg0:processEvent({
						name = "expand",
						controller = f11_arg1.controller
					})
				end
			end
		end
		f11_arg0.tapTimer:close()
		f11_arg0.tapTimer = nil
	end
	if f11_arg0.expanded then
		f11_arg0:dispatchEventToChildren(f11_arg1)
	end
end
function CoD.DrcExpandableButton.TransitionComplete_ExpandOrCollapse(f12_arg0, f12_arg1)
	f12_arg0.owner.buttonList:finishAddingElements()
end
function CoD.DrcExpandableButton.Expand(f13_arg0, f13_arg1)
	f13_arg0.expanded = true
	f13_arg0.buttonIcon:setZRot(-90)
	f13_arg0:beginAnimation("expand", CoD.DrcExpandableButton.ResizeAnimateTime)
	f13_arg0:setTopBottom(true, false, 0, f13_arg0.expandedHeight)
	f13_arg0.owner:processEvent({
		name = "button_expanded",
		resizeAnimTime = CoD.DrcExpandableButton.ResizeAnimateTime
	})
end
function CoD.DrcExpandableButton.Collapse(f14_arg0, f14_arg1)
	f14_arg0.expanded = false
	f14_arg0.buttonIcon:setZRot(0)
	f14_arg0:beginAnimation("collapse", CoD.DrcExpandableButton.ResizeAnimateTime)
	f14_arg0:setTopBottom(true, false, 0, CoD.DrcExpandableButton.ButtonHeight)
	f14_arg0.owner:processEvent({
		name = "button_collapsed",
		button = f14_arg0
	})
	f14_arg0:saveState()
end
function CoD.DrcExpandableButton.new(f15_arg0, f15_arg1, f15_arg2)
	local f15_local0 = LUI.UIElement.new()
	f15_local0:setLeftRight(true, true, 0, 0)
	f15_local0:setTopBottom(true, false, 0, CoD.DrcExpandableButton.ButtonHeight)
	f15_local0:setUseStencil(true)
	f15_local0.controller = f15_arg1
	f15_local0.expanded = false
	f15_local0.expandedHeight = CoD.DrcExpandableButton.ButtonHeight + CoD.DrcExpandableButton.HintTextBoxHeight
	f15_local0.downX = 0
	f15_local0.downY = 0
	f15_local0.owner = f15_arg0
	f15_local0:addElement(CoD.BorderFrame.new(0.24, 0.24, 0.24, 1, 2))
	local f15_local1 = LUI.UIImage.new()
	f15_local1:setLeftRight(true, false, 0, CoD.DrcExpandableButton.ButtonIconSize)
	local f15_local2 = (CoD.DrcExpandableButton.ButtonHeight - CoD.DrcExpandableButton.ButtonIconSize) / 2
	f15_local1:setTopBottom(true, false, f15_local2, f15_local2 + CoD.DrcExpandableButton.ButtonIconSize)
	f15_local1:setImage(CoD.DrcExpandableButton.ButtonIconMaterial)
	f15_local1:setRGB(CoD.DrcOptionElement.DefaultColor.red, CoD.DrcOptionElement.DefaultColor.green, CoD.DrcOptionElement.DefaultColor.blue)
	f15_local0.buttonIcon = f15_local1
	f15_local0:addElement(f15_local1)
	local f15_local3 = LUI.UIElement.new()
	f15_local3:setLeftRight(true, true, 0, 0)
	f15_local3:setTopBottom(true, false, f15_local2, f15_local2 + CoD.DrcExpandableButton.ButtonIconSize)
	f15_local0.expandRect = f15_local3
	f15_local0:addElement(f15_local3)
	local f15_local4 = LUI.UIText.new()
	f15_local4:setAlignment(LUI.Alignment.Left)
	f15_local4:setLeftRight(true, false, CoD.DrcExpandableButton.ButtonIconSize, CoD.DrcExpandableButton.ButtonIconSize + CoD.DrcExpandableButton.TextItemWidth)
	local f15_local5 = (CoD.DrcExpandableButton.ButtonHeight - CoD.DrcExpandableButton.TextHeight) / 2
	f15_local4:setTopBottom(true, false, f15_local5, f15_local5 + CoD.DrcExpandableButton.TextHeight)
	f15_local4:setFont(CoD.fonts.Condensed)
	f15_local4:setText(f15_arg2)
	f15_local4:setRGB(CoD.DrcOptionElement.DefaultColor.red, CoD.DrcOptionElement.DefaultColor.green, CoD.DrcOptionElement.DefaultColor.blue)
	f15_local0:addElement(f15_local4)
	local f15_local6 = LUI.UIVerticalList.new()
	f15_local6:setLeftRight(true, true, CoD.DrcExpandableButton.ItemLeft, 0)
	local f15_local7 = 4096
	f15_local6:setTopBottom(true, false, CoD.DrcExpandableButton.ButtonHeight, CoD.DrcExpandableButton.ButtonHeight + f15_local7)
	f15_local0:addElement(f15_local6)
	f15_local0.verticalList = f15_local6
	local f15_local8 = {
		leftAnchor = true,
		rightAnchor = false,
		left = CoD.DrcExpandableButton.ItemLeft,
		right = CoD.DrcExpandableButton.TextItemWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.DrcExpandableButton.HintTextHeight
	}
	f15_local0.hintText = CoD.HintText.new(f15_local8)
	local f15_local9 = CoD.DrcExpandableButton.HintTextHeight - 8
	local f15_local10 = -5
	f15_local0.hintText.hintArrow:setLeftRight(true, false, f15_local10, f15_local10 + f15_local9)
	f15_local0.hintText.hintArrow:setTopBottom(false, false, -f15_local9 / 2, f15_local9 / 2)
	f15_local10 = f15_local10 + f15_local9
	f15_local0.hintText.hint:setLeftRight(true, true, f15_local10, 0)
	f15_local0.hintText.hint:setTopBottom(true, false, 0, CoD.DrcExpandableButton.HintTextHeight)
	f15_local0.hintText:setPriority(100)
	f15_local0:addElement(f15_local0.hintText)
	f15_local0.addElement = CoD.DrcExpandableButton.AddElement
	f15_local0.addDiscreteLeftRightSlider = CoD.DrcExpandableButton.AddDiscreteLeftRightSlider
	f15_local0.addProfileDiscreteLeftRightSlider = CoD.DrcExpandableButton.AddProfileDiscreteLeftRightSlider
	f15_local0.addProfileToggle = CoD.DrcExpandableButton.AddProfileToggle
	f15_local0.addRadioButtonList = CoD.DrcExpandableButton.AddRadioButtonList
	f15_local0:registerEventHandler("touchpad_down", CoD.DrcExpandableButton.TouchpadDown)
	f15_local0:registerEventHandler("touchpad_up", CoD.DrcExpandableButton.TouchpadUp)
	f15_local0:registerEventHandler("tap_timer_expired", CoD.DrcExpandableButton.TapTimerExpired)
	f15_local0:registerEventHandler("transition_complete_expand", CoD.DrcExpandableButton.TransitionComplete_ExpandOrCollapse)
	f15_local0:registerEventHandler("transition_complete_collapse", CoD.DrcExpandableButton.TransitionComplete_ExpandOrCollapse)
	f15_local0:registerEventHandler("expand", CoD.DrcExpandableButton.Expand)
	f15_local0:registerEventHandler("collapse", CoD.DrcExpandableButton.Collapse)
	return f15_local0
end
