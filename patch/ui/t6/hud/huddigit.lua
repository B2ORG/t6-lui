CoD.HUDDigit = InheritFrom(LUI.UIElement)
CoD.HUDDigit.Width = 32
CoD.HUDDigit.Spacing = 22
CoD.HUDDigit.BigBottomNumbersY = -78
CoD.HUDDigit.BigNumbersHeight = 64
CoD.HUDDigit.SmallDigitScale = 0.75
CoD.HUDDigit.SmallDigitHeightOffset = 4
CoD.HUDDigit.SmallDigitHeightDifference = 12
CoD.HUDDigit.SmallNumbersHeight = CoD.HUDDigit.BigNumbersHeight * CoD.HUDDigit.SmallDigitScale
CoD.HUDDigit.Slash = 10
CoD.HUDDigit.Line = 11
CoD.HUDDigit.DefaultStyle = "twenties"
local f0_local0
local f0_local1
local f0_local2
local f0_local3 = 500
local f0_local4
local f0_local5
local f0_local6
function CoD.HUDDigit.new(f1_arg0)
	f0_local0()
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setClass(CoD.HUDDigit)
	f1_local0.foreground = LUI.UIImage.new()
	f1_local0.foreground:setLeftRight(true, true, 0, 0)
	f1_local0.foreground:setTopBottom(true, true, 0, 0)
	f1_local0.foreground:registerEventHandler("transition_complete_normal", f0_local4)
	f1_local0.foreground:registerEventHandler("transition_complete_pulse_red", f0_local6)
	f1_local0:addElement(f1_local0.foreground)
	f1_local0.background = LUI.UIImage.new()
	f1_local0.background:setLeftRight(true, true, 0, 0)
	f1_local0.background:setTopBottom(true, true, 0, 0)
	f1_local0.background:setRGB(CoD.visorBlue4.r, CoD.visorBlue4.g, CoD.visorBlue4.b)
	f1_local0.background:setAlpha(0.6)
	f1_local0.background:registerEventHandler("transition_complete_normal", f0_local4)
	f1_local0.background:registerEventHandler("transition_complete_pulse_red", f0_local5)
	f1_local0:addElement(f1_local0.background)
	if f1_arg0 then
		f1_local0.currentStyle = f1_arg0
	else
		f1_local0.currentStyle = CoD.HUDDigit.DefaultStyle
	end
	f1_local0:registerEventHandler("update_style", CoD.HUDDigit.UpdateStyle)
	return f1_local0
end
f0_local0 = function ()
	if not f0_local1 then
		f0_local1 = {}
		f0_local2 = {}
		f0_local1.twenties = {
			RegisterMaterial("hud_sp_num_big_0_white"),
			RegisterMaterial("hud_sp_num_big_1_white"),
			RegisterMaterial("hud_sp_num_big_2_white"),
			RegisterMaterial("hud_sp_num_big_3_white"),
			RegisterMaterial("hud_sp_num_big_4_white"),
			RegisterMaterial("hud_sp_num_big_5_white"),
			RegisterMaterial("hud_sp_num_big_6_white"),
			RegisterMaterial("hud_sp_num_big_7_white"),
			RegisterMaterial("hud_sp_num_big_8_white"),
			RegisterMaterial("hud_sp_num_big_9_white"),
			RegisterMaterial("hud_sp_num_big_slash_white"),
			RegisterMaterial("hud_sp_num_big_line_white")
		}
		f0_local2.twenties = {
			RegisterMaterial("hud_sp_num_big_0"),
			RegisterMaterial("hud_sp_num_big_1"),
			RegisterMaterial("hud_sp_num_big_2"),
			RegisterMaterial("hud_sp_num_big_3"),
			RegisterMaterial("hud_sp_num_big_4"),
			RegisterMaterial("hud_sp_num_big_5"),
			RegisterMaterial("hud_sp_num_big_6"),
			RegisterMaterial("hud_sp_num_big_7"),
			RegisterMaterial("hud_sp_num_big_8"),
			RegisterMaterial("hud_sp_num_big_9"),
			RegisterMaterial("hud_sp_num_big_slash"),
			RegisterMaterial("hud_sp_num_big_line")
		}
	end
end
function CoD.HUDDigit.setDigit(f3_arg0, f3_arg1, f3_arg2, f3_arg3)
	if f3_arg2 then
		if not f3_arg0.pulsing then
			f3_arg0.pulsing = true
			f0_local4(f3_arg0.background)
			f0_local4(f3_arg0.foreground)
		end
	elseif f3_arg0.pulsing then
		f3_arg0.pulsing = nil
		f0_local5(f3_arg0.background)
		f0_local6(f3_arg0.foreground)
	end
	if f3_arg0.currentStyle == "eighties" then
		if f3_arg1 ~= CoD.HUDDigit.Slash and f3_arg1 ~= CoD.HUDDigit.Line then
			f3_arg0.background:setAlpha(0.2)
			f3_arg0.background:setImage(f0_local2[f3_arg0.currentStyle][9])
		else
			f3_arg0.background:setAlpha(0)
		end
	else
		f3_arg0.background:setAlpha(0.6)
		f3_arg0.background:setImage(f0_local1[f3_arg0.currentStyle][f3_arg1 + 1])
	end
	if f3_arg3 then
		f3_arg0.foreground:setAlpha(0)
	else
		f3_arg0.foreground:setAlpha(1)
	end
	f3_arg0.foreground:setImage(f0_local2[f3_arg0.currentStyle][f3_arg1 + 1])
	f3_arg0:setAlpha(1)
end
function CoD.HUDDigit.UpdateStyle(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg1.style
	if f0_local2[f4_local0] == nil then
		if f4_local0 == nil then
			f4_local0 = "nil"
		end
		DebugPrint("LUI WARNING: Tried to change SP HUDDigit to unspecified style " .. f4_local0 .. ". Using Default style.")
		f4_local0 = CoD.HUDDigit.DefaultStyle
	end
	f4_arg0.currentStyle = f4_local0
end
f0_local4 = function (f5_arg0, f5_arg1)
	if f5_arg1 and f5_arg1.interrupted then
		return
	end
	f5_arg0:beginAnimation("pulse_red", f0_local3)
	f5_arg0:setRGB(1, 0, 0)
end
f0_local5 = function (f6_arg0, f6_arg1)
	if f6_arg1 and f6_arg1.interrupted then
		return
	elseif f6_arg1 then
		f6_arg0:beginAnimation("normal", f0_local3)
	else
		f6_arg0:completeAnimation()
	end
	f6_arg0:setRGB(CoD.visorBlue4.r, CoD.visorBlue4.g, CoD.visorBlue4.b)
end
f0_local6 = function (f7_arg0, f7_arg1)
	if f7_arg1 and f7_arg1.interrupted then
		return
	elseif f7_arg1 then
		f7_arg0:beginAnimation("normal", f0_local3)
	else
		f7_arg0:completeAnimation()
	end
	f7_arg0:setRGB(1, 1, 1)
end
