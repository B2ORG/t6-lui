require("T6.Brackets")
CoD.BracketButton = {}
local f0_local0
local f0_local1
function CoD.BracketButton.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIButton.new(f1_arg0, f1_arg1)
	local f1_local1 = CoD.Brackets.new(12)
	f1_local1:processEvent({
		name = "fade",
		red = CoD.green.r,
		green = CoD.green.g,
		blue = CoD.green.b,
		alpha = 1
	})
	f1_local1:setPriority(100)
	f1_local0:addElement(f1_local1)
	LUI.UIButton.SetupElement(f1_local1)
	f1_local1:registerAnimationState("default", {
		alphaMultiplier = 0
	})
	f1_local1:animateToState("default")
	f1_local1:registerAnimationState("button_over", {
		alphaMultiplier = 1
	})
	f1_local0.brackets = f1_local1
	f1_local0.setHintText = CoD.BracketButton.SetHintText
	return f1_local0
end
function CoD.BracketButton.SetHintText(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = f2_arg0.hintTextListener
	if f2_local0 == nil then
		if f2_arg2 == nil then
			return
		end
		f2_local0 = LUI.UIElement.new()
		f2_arg0:addElement(f2_local0)
		f2_local0:registerEventHandler("gain_focus", f0_local0)
		f2_local0:registerEventHandler("lose_focus", f0_local1)
		f2_arg0.hintTextListener = f2_local0
	end
	if f2_arg2 ~= nil then
		f2_local0.hintTextElement = f2_arg2
	end
	if f2_arg1 ~= nil then
		f2_local0.hintText = f2_arg1
	end
end
f0_local0 = function (f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.hintTextElement
	local f3_local1 = f3_arg0.hintText
	if f3_local0 ~= nil and f3_local1 ~= nil then
		f3_local0:updateText(f3_local1)
	end
end
f0_local1 = function (f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.hintTextElement
	if f4_local0 ~= nil then
		f4_local0:removeText()
	end
end
