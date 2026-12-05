CoD.HUDDigit = InheritFrom(LUI.UIElement)
CoD.HUDDigit.Width = 32
CoD.HUDDigit.Spacing = 22
CoD.HUDDigit.BigBottomNumbersY = -87
CoD.HUDDigit.BigNumbersHeight = 64
CoD.HUDDigit.SmallDigitScale = 0.75
CoD.HUDDigit.SmallDigitHeightOffset = 4
CoD.HUDDigit.SmallDigitHeightDifference = 12
CoD.HUDDigit.SmallNumbersHeight = CoD.HUDDigit.BigNumbersHeight * CoD.HUDDigit.SmallDigitScale
CoD.HUDDigit.Slash = 10
CoD.HUDDigit.Line = 11
local f0_local0
local f0_local1
local f0_local2
local f0_local3 = 500
local f0_local4
local f0_local5
local f0_local6
function CoD.HUDDigit.new()
	f0_local0()
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setClass(CoD.HUDDigit)
	f1_local0.foreground = LUI.UIImage.new()
	f1_local0.foreground:setLeftRight(true, true, 0, 0)
	f1_local0.foreground:setTopBottom(true, true, 0, 0)
	f1_local0.foreground:registerEventHandler("transition_complete_normal", f0_local4)
	f1_local0.foreground:registerEventHandler("transition_complete_pulse_red", f0_local6)
	f1_local0:addElement(f1_local0.foreground)
	if CoD.isZombie == false then
		f1_local0.background = LUI.UIImage.new()
		f1_local0.background:setLeftRight(true, true, 0, 0)
		f1_local0.background:setTopBottom(true, true, 0, 0)
		f1_local0.background:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f1_local0.background:setAlpha(0.6)
		f1_local0.background:registerEventHandler("transition_complete_normal", f0_local4)
		f1_local0.background:registerEventHandler("transition_complete_pulse_red", f0_local5)
		f1_local0:addElement(f1_local0.background)
	end
	return f1_local0
end
f0_local0 = function ()
	if not f0_local1 then
		if CoD.isZombie == true then
			local f2_local0 = ""
			if CoD.Zombie.IsDLCMap(CoD.Zombie.DLC2Maps) then
				f2_local0 = "hell_"
			elseif CoD.Zombie.IsDLCMap(CoD.Zombie.DLC3Maps) then
				f2_local0 = "buried_"
			elseif CoD.Zombie.IsDLCMap(CoD.Zombie.DLC4Maps) then
				f2_local0 = "tomb_"
			end
			f0_local1 = {}
			f0_local2 = {
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "0"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "1"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "2"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "3"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "4"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "5"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "6"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "7"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "8"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "9"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "slash"),
				RegisterMaterial("hud_zm_num_" .. f2_local0 .. "line")
			}
		else
			f0_local1 = {
				RegisterMaterial("hud_mp_num_big_0_white"),
				RegisterMaterial("hud_mp_num_big_1_white"),
				RegisterMaterial("hud_mp_num_big_2_white"),
				RegisterMaterial("hud_mp_num_big_3_white"),
				RegisterMaterial("hud_mp_num_big_4_white"),
				RegisterMaterial("hud_mp_num_big_5_white"),
				RegisterMaterial("hud_mp_num_big_6_white"),
				RegisterMaterial("hud_mp_num_big_7_white"),
				RegisterMaterial("hud_mp_num_big_8_white"),
				RegisterMaterial("hud_mp_num_big_9_white"),
				RegisterMaterial("hud_mp_num_big_slash_white"),
				RegisterMaterial("hud_mp_num_big_line_white")
			}
			f0_local2 = {
				RegisterMaterial("hud_mp_num_big_0"),
				RegisterMaterial("hud_mp_num_big_1"),
				RegisterMaterial("hud_mp_num_big_2"),
				RegisterMaterial("hud_mp_num_big_3"),
				RegisterMaterial("hud_mp_num_big_4"),
				RegisterMaterial("hud_mp_num_big_5"),
				RegisterMaterial("hud_mp_num_big_6"),
				RegisterMaterial("hud_mp_num_big_7"),
				RegisterMaterial("hud_mp_num_big_8"),
				RegisterMaterial("hud_mp_num_big_9"),
				RegisterMaterial("hud_mp_num_big_slash"),
				RegisterMaterial("hud_mp_num_big_line")
			}
		end
	end
end
function CoD.HUDDigit.setDigit(f3_arg0, f3_arg1, f3_arg2)
	if f3_arg2 then
		if not f3_arg0.pulsing then
			f3_arg0.pulsing = true
			if f3_arg0.background then
				f0_local4(f3_arg0.background)
			end
			f0_local4(f3_arg0.foreground)
		end
	elseif f3_arg0.pulsing then
		f3_arg0.pulsing = nil
		if f3_arg0.background then
			f0_local5(f3_arg0.background)
		end
		f0_local6(f3_arg0.foreground)
	end
	if f3_arg0.background then
		f3_arg0.background:setImage(f0_local1[f3_arg1 + 1])
	end
	f3_arg0.foreground:setImage(f0_local2[f3_arg1 + 1])
	f3_arg0:setAlpha(1)
end
f0_local4 = function (f4_arg0, f4_arg1)
	if f4_arg1 and f4_arg1.interrupted then
		return
	end
	f4_arg0:beginAnimation("pulse_red", f0_local3)
	f4_arg0:setRGB(1, 0, 0)
end
f0_local5 = function (f5_arg0, f5_arg1)
	if f5_arg1 and f5_arg1.interrupted then
		return
	elseif f5_arg1 then
		f5_arg0:beginAnimation("normal", f0_local3)
	else
		f5_arg0:completeAnimation()
	end
	f5_arg0:setRGB(1, 1, 1)
end
f0_local6 = function (f6_arg0, f6_arg1)
	if f6_arg1 and f6_arg1.interrupted then
		return
	elseif f6_arg1 then
		f6_arg0:beginAnimation("normal", f0_local3)
	else
		f6_arg0:completeAnimation()
	end
	f6_arg0:setRGB(1, 1, 1)
end
