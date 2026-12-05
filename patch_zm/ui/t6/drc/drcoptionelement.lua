CoD.DrcOptionElement = {}
CoD.DrcOptionElement.Height = 96
CoD.DrcOptionElement.TextHeight = 40
CoD.DrcOptionElement.HorizontalGap = 300
CoD.DrcOptionElement.HighlightColor = {
	red = 1,
	green = 0.4,
	blue = 0,
	alpha = 1
}
CoD.DrcOptionElement.DefaultColor = {
	red = CoD.offWhite.r,
	green = CoD.offWhite.g,
	blue = CoD.offWhite.b,
	alpha = 1
}
function CoD.DrcOptionElement.SetupTextElement(f1_arg0)
	f1_arg0:registerAnimationState("highlight", CoD.DrcOptionElement.HighlightColor)
	f1_arg0:registerAnimationState("default", CoD.DrcOptionElement.DefaultColor)
end
function CoD.DrcOptionElement.GainFocus(f2_arg0, f2_arg1)
	LUI.UIElement.gainFocus(f2_arg0, f2_arg1)
	f2_arg0.label:animateToState("highlight")
end
function CoD.DrcOptionElement.LoseFocus(f3_arg0, f3_arg1)
	LUI.UIElement.loseFocus(f3_arg0, f3_arg1)
	f3_arg0.label:animateToState("default")
end
function CoD.DrcOptionElement.new(f4_arg0, f4_arg1, f4_arg2)
	local f4_local0 = LUI.UIElement.new(f4_arg2)
	f4_local0:makeFocusable()
	if f4_arg1 == nil then
		f4_arg1 = CoD.DrcOptionElement.HorizontalGap
	end
	f4_local0.horizontalGap = f4_arg1
	f4_local0.horizontalList = LUI.UIHorizontalList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f4_local0:addElement(f4_local0.horizontalList)
	f4_local0.label = LUI.UIText.new()
	f4_local0.label:setLeftRight(true, false, 0, f4_arg1)
	f4_local0.label:setTopBottom(false, false, -CoD.DrcOptionElement.TextHeight / 2, CoD.DrcOptionElement.TextHeight / 2)
	f4_local0.label:setFont(CoD.fonts.Condensed)
	f4_local0.label:setRGB(CoD.DrcOptionElement.DefaultColor.red, CoD.DrcOptionElement.DefaultColor.green, CoD.DrcOptionElement.DefaultColor.blue)
	CoD.DrcOptionElement.SetupTextElement(f4_local0.label)
	f4_local0.horizontalList:addElement(f4_local0.label)
	f4_local0.label:setText(f4_arg0)
	f4_local0:registerEventHandler("gain_focus", CoD.DrcOptionElement.GainFocus)
	f4_local0:registerEventHandler("lose_focus", CoD.DrcOptionElement.LoseFocus)
	return f4_local0
end
