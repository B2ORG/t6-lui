require("T6.HUD.DPadSelection")
require("T6.HUD.DPadArea")
CoD.AmmoCounter = {}
CoD.AmmoCounter.BootupAppearDuration = 500
CoD.AmmoCounter.BootupExpandDuration = 500
CoD.AmmoCounter.BootupTestDuration = 500
CoD.AmmoCounter.BootupShrinkDuration = 500
CoD.AmmoCounter.BracketWidth = 64
CoD.AmmoCounter.BracketHeight = 64
CoD.AmmoCounter.BracketMaterialName = "menu_vis_bracket_skew"
CoD.AmmoCounter.BracketLeftMaterialName = "menu_vis_bracket_skew_left"
CoD.AmmoCounter.AmmoHexMaterial = "menu_vis_ammo_hex"
CoD.AmmoCounter.FullWidth = 158
CoD.AmmoCounter.Width = 180
CoD.AmmoCounter.FontName = "Big"
CoD.AmmoCounter.LowAmmoFadeTime = 500
CoD.AmmoCounter.PulseDuration = 500
CoD.AmmoCounter.DefaultAlpha = 1
CoD.AmmoCounter.BracketAlpha = 1
CoD.AmmoCounter.BracketColorValue = 0.3
CoD.AmmoCounter.BracketFrontendColorValue = 0.1
CoD.AmmoCounter.BracketOffset = 21
CoD.AmmoCounter.TextAlpha = 0.75
CoD.AmmoCounter.NumbersBottom = -15
CoD.AmmoCounter.NumbersRight = -10
CoD.AmmoCounter.DefaultStyle = "twenties"
CoD.AmmoCounter.EightiesAlpha = 1
CoD.AmmoCounter.EightiesBacking_Large = "hud_sp_rectangle_large_80s"
CoD.AmmoCounter.EightiesBacking_Medium = "hud_sp_rectangle_mid_80s"
CoD.AmmoCounter.EightiesBacking_Small = "hud_sp_rectangle_small_80s"
CoD.AmmoCounter.EightiesBacking_Bracket = "hud_sp_white_bracket_80s"
function CoD.AmmoCounter.new(f1_arg0)
	local f1_local0 = -CoD.OffhandIcons.Size
	local f1_local1 = -63
	local f1_local2 = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = true,
		left = f1_local1 - CoD.AmmoCounter.BracketWidth,
		right = f1_local1,
		topAnchor = false,
		bottomAnchor = true,
		top = f1_local0 - CoD.AmmoCounter.BracketHeight,
		bottom = f1_local0
	})
	f1_local2:registerAnimationState("expand", {
		leftAnchor = false,
		rightAnchor = true,
		left = f1_local1 - CoD.AmmoCounter.FullWidth,
		right = f1_local1
	})
	f1_local2.id = f1_local2.id .. ".AmmoCounter"
	f1_local2.hexBg = LUI.UIImage.new()
	f1_local2.hexBg:setLeftRight(true, true, 0, 0)
	f1_local2.hexBg:setTopBottom(true, true, 0, 0)
	f1_local2.hexBg:setImage(RegisterMaterial(CoD.AmmoCounter.AmmoHexMaterial))
	f1_local2.hexBg:setRGB(0, 0, 0)
	f1_local2.hexBg.id = f1_local2.hexBg.id .. ".HexBg"
	f1_local2:addElement(f1_local2.hexBg)
	f1_local2.background = LUI.UIImage.new()
	f1_local2.background:setLeftRight(true, true, 0, 0)
	f1_local2.background:setTopBottom(true, true, 0, 0)
	f1_local2.background:setAlpha(0)
	f1_local2:addElement(f1_local2.background)
	f1_local2.bracketContainer = LUI.UIElement.new()
	f1_local2.bracketContainer:setLeftRight(true, true, 0, 0)
	f1_local2.bracketContainer:setTopBottom(true, true, 0, 0)
	f1_local2:addElement(f1_local2.bracketContainer)
	f1_local2.leftBracket = LUI.UIImage.new()
	f1_local2.leftBracket:setLeftRight(true, false, -CoD.AmmoCounter.BracketOffset, -CoD.AmmoCounter.BracketOffset + CoD.AmmoCounter.BracketWidth)
	f1_local2.leftBracket:setTopBottom(false, false, -CoD.AmmoCounter.BracketHeight / 2, CoD.AmmoCounter.BracketHeight / 2)
	f1_local2.leftBracket:setImage(RegisterMaterial(CoD.AmmoCounter.BracketLeftMaterialName))
	f1_local2.leftBracket:setRGB(CoD.AmmoCounter.BracketColorValue, CoD.AmmoCounter.BracketColorValue, CoD.AmmoCounter.BracketColorValue)
	f1_local2.leftBracket:setAlpha(CoD.AmmoCounter.BracketAlpha)
	f1_local2.leftBracket:registerAnimationState("fade_out", {
		alpha = 0
	})
	f1_local2.leftBracket.id = f1_local2.leftBracket.id .. ".LeftBracket"
	f1_local2.bracketContainer:addElement(f1_local2.leftBracket)
	f1_local2.rightBracket = LUI.UIImage.new()
	f1_local2.rightBracket:setLeftRight(false, true, CoD.AmmoCounter.BracketOffset - CoD.AmmoCounter.BracketWidth, CoD.AmmoCounter.BracketOffset)
	f1_local2.rightBracket:setTopBottom(false, false, -CoD.AmmoCounter.BracketHeight / 2, CoD.AmmoCounter.BracketHeight / 2)
	f1_local2.rightBracket:setImage(RegisterMaterial(CoD.AmmoCounter.BracketMaterialName))
	f1_local2.rightBracket:setRGB(CoD.AmmoCounter.BracketColorValue, CoD.AmmoCounter.BracketColorValue, CoD.AmmoCounter.BracketColorValue)
	f1_local2.rightBracket:setAlpha(CoD.AmmoCounter.BracketAlpha)
	f1_local2.rightBracket:registerAnimationState("fade_out", {
		alpha = 0
	})
	f1_local2.rightBracket.id = f1_local2.rightBracket.id .. ".RightBracket"
	f1_local2.bracketContainer:addElement(f1_local2.rightBracket)
	local f1_local3 = CoD.HUDDigit.BigBottomNumbersY
	local f1_local4 = CoD.HUDDigit.Width
	local f1_local5 = CoD.HUDDigit.BigNumbersHeight
	local f1_local6 = CoD.HUDDigit.Spacing
	f1_local2.ammoDigits = {}
	for f1_local10 = 1, 11 do
		local f1_local11 = CoD.HUDDigit.new()
		f1_local11:setLeftRight(false, true, -f1_local4, 0)
		f1_local11:setTopBottom(false, true, f1_local3, f1_local3 + f1_local5)
		f1_local11:setAlpha(0)
		f1_local2:addElement(f1_local11)
		table.insert(f1_local2.ammoDigits, f1_local11)
	end
	f1_local2.visibleDigitCount = 0
	f1_local2.currentStyle = nil
	f1_local2.setStyle = CoD.AmmoCounter.SetStyle
	f1_local2:registerEventHandler("test_advance", CoD.AmmoCounter.BootupTestAdvance)
	f1_local2:registerEventHandler("test_retreat", CoD.AmmoCounter.BootupTestRetreat)
	f1_local2:registerEventHandler("bootup_appear", CoD.AmmoCounter.BootupAppear)
	f1_local2:registerEventHandler("bootup_expand", CoD.AmmoCounter.BootupExpand)
	f1_local2:registerEventHandler("bootup_test_up", CoD.AmmoCounter.BootupTestUp)
	f1_local2:registerEventHandler("bootup_test_down", CoD.AmmoCounter.BootupTestDown)
	f1_local2:registerEventHandler("bootup_sequence", CoD.AmmoCounter.BootupSequence)
	f1_local2:registerEventHandler("bootup_shrink", CoD.AmmoCounter.BootupShrink)
	f1_local2:registerEventHandler("bootup_switch_to_hud", CoD.AmmoCounter.BootupSwitchToHUD)
	f1_local2:registerEventHandler("hud_update_ammo", CoD.AmmoCounter.UpdateAmmo)
	f1_local2:registerEventHandler("showAmmo", CoD.AmmoCounter.AmmoText_ShowAnimEvent)
	f1_local2:registerEventHandler("hideAmmo", CoD.AmmoCounter.AmmoText_HideAnimEvent)
	f1_local2:registerEventHandler("update_style", CoD.AmmoCounter.UpdateStyle)
	f1_local2:addElement(CoD.DPadSelection.new())
	return f1_local2
end
function CoD.AmmoCounter.UpdateStyle(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.style
	if f2_local0 == nil then
		f2_local0 = CoD.AmmoCounter.DefaultStyle
		f2_arg1.style = f2_local0
	end
	f2_arg0:dispatchEventToChildren(f2_arg1)
	if f2_local0 == f2_arg0.currentStyle then
		return
	end
	if f2_local0 == "eighties" then
		f2_arg0.background:setAlpha(CoD.AmmoCounter.EightiesAlpha)
		f2_arg0.bracketContainer:setAlpha(0)
	else
		f2_arg0.bracketContainer:setAlpha(1)
		f2_arg0.background:setAlpha(0)
	end
	f2_arg0.currentStyle = f2_local0
end
function CoD.AmmoCounter.GetThreeDigits(f3_arg0)
	local f3_local0 = math.floor(f3_arg0 / 100)
	f3_arg0 = f3_arg0 - f3_local0 * 100
	local f3_local1 = math.floor(f3_arg0 / 10)
	f3_arg0 = f3_arg0 - f3_local1 * 10
	local f3_local2 = f3_local0 == 0
	local f3_local3 = f3_local2 and f3_local1 == 0
	return f3_local0, f3_local1, f3_arg0, f3_local2, f3_local3
end
function CoD.AmmoCounter.UpdateWeapon(f4_arg0, f4_arg1)
	if f4_arg1.fireType then
		if f4_arg1.weapon and (Engine.IsWeaponType(f4_arg1.weapon, "melee") or Engine.IsWeaponType(f4_arg1.weapon, "riotshield") or Engine.IsWeaponType(f4_arg1.weapon, "grenade")) then
			f4_arg0.fireType = nil
			f4_arg0.hideAmmo = true
		else
			f4_arg0.fireType = f4_arg1.fireType
			f4_arg0.hideAmmo = nil
		end
	end
	CoD.AmmoCounter.UpdateVisibility(f4_arg0, f4_arg1)
	f4_arg0:dispatchEventToChildren(f4_arg1)
end
function CoD.AmmoCounter.UpdateAmmo(f5_arg0, f5_arg1)
	local f5_local0 = #f5_arg0.ammoDigits
	if f5_arg0.hideAmmo or UIExpression.InVehicle() == 1 then
		for f5_local4 = 1, f5_local0 do
			f5_arg0.ammoDigits[f5_local4]:setAlpha(0)
		end
		return
	end
	local f5_local1 = f5_arg1.lowClip
	local f5_local2 = CoD.AmmoCounter.NumbersRight
	local f5_local3 = CoD.HUDDigit.Width
	local f5_local4 = CoD.HUDDigit.Spacing
	local f5_local5 = CoD.HUDDigit.BigBottomNumbersY - CoD.AmmoCounter.NumbersBottom
	local f5_local6 = CoD.HUDDigit.BigNumbersHeight
	local f5_local7 = f5_local3 * CoD.HUDDigit.SmallDigitScale
	local f5_local8 = f5_local4 * CoD.HUDDigit.SmallDigitScale
	local f5_local9 = f5_local5 + CoD.HUDDigit.SmallDigitHeightDifference
	local f5_local10 = f5_local6 * CoD.HUDDigit.SmallDigitScale
	if f5_arg0.currentStyle == "eighties" then
		f5_local7 = f5_local3
		f5_local8 = f5_local4
		f5_local9 = f5_local5
		f5_local10 = f5_local6
	end
	local f5_local11, f5_local12, f5_local13, f5_local14, f5_local15 = CoD.AmmoCounter.GetThreeDigits(f5_arg1.ammoStock)
	local f5_local16 = 1
	f5_arg0.ammoDigits[1]:setDigit(f5_local13)
	f5_arg0.ammoDigits[1]:setLeftRight(false, true, f5_local2 - f5_local7, f5_local2)
	f5_arg0.ammoDigits[1]:setTopBottom(false, true, f5_local9, f5_local9 + f5_local10)
	f5_local2 = f5_local2 - f5_local8
	if f5_arg0.currentStyle == "eighties" or not f5_local15 then
		f5_arg0.ammoDigits[2]:setDigit(f5_local12, nil, f5_local15)
		f5_arg0.ammoDigits[2]:setLeftRight(false, true, f5_local2 - f5_local7, f5_local2)
		f5_arg0.ammoDigits[2]:setTopBottom(false, true, f5_local9, f5_local9 + f5_local10)
		f5_local2 = f5_local2 - f5_local8
		f5_local16 = 2
	end
	if f5_arg0.currentStyle == "eighties" or not f5_local14 then
		f5_arg0.ammoDigits[3]:setDigit(f5_local11, nil, f5_local14)
		f5_arg0.ammoDigits[3]:setLeftRight(false, true, f5_local2 - f5_local7, f5_local2)
		f5_arg0.ammoDigits[3]:setTopBottom(false, true, f5_local9, f5_local9 + f5_local10)
		f5_local2 = f5_local2 - f5_local8
		f5_local16 = 3
	end
	f5_local16 = f5_local16 + 1
	f5_arg0.ammoDigits[f5_local16]:setDigit(CoD.HUDDigit.Slash)
	f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local7, f5_local2)
	f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local9, f5_local9 + f5_local10)
	f5_local2 = f5_local2 - f5_local8
	f5_local16 = f5_local16 + 1
	f5_local11, f5_local12, f5_local13, f5_local14, f5_local15 = CoD.AmmoCounter.GetThreeDigits(f5_arg1.ammoInClip)
	f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local13, f5_local1)
	f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
	f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
	f5_local2 = f5_local2 - f5_local4
	if f5_arg0.currentStyle == "eighties" or not f5_local15 then
		f5_local16 = f5_local16 + 1
		f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local12, f5_local1, f5_local15)
		f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
		f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
		f5_local2 = f5_local2 - f5_local4
	end
	if f5_arg0.currentStyle ~= "eighties" and not f5_local14 then
		f5_local16 = f5_local16 + 1
		f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local11, f5_local1, f5_local14)
		f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
		f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
		f5_local2 = f5_local2 - f5_local4
	end
	if f5_arg1.ammoInDWClip then
		f5_local16 = f5_local16 + 1
		f5_arg0.ammoDigits[f5_local16]:setDigit(CoD.HUDDigit.Line)
		f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
		f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
		f5_local2 = f5_local2 - f5_local4
		local f5_local17 = f5_arg1.lowDWClip
		f5_local16 = f5_local16 + 1
		f5_local11, f5_local12, f5_local13, f5_local14, f5_local15 = CoD.AmmoCounter.GetThreeDigits(f5_arg1.ammoInDWClip)
		f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local13, f5_local17)
		f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
		f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
		f5_local2 = f5_local2 - f5_local4
		if f5_arg0.currentStyle == "eighties" or not f5_local15 then
			f5_local16 = f5_local16 + 1
			f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local12, f5_local17, f5_local15)
			f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
			f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
			f5_local2 = f5_local2 - f5_local4
		end
		if f5_arg0.currentStyle ~= "eighties" and not f5_local14 then
			f5_local16 = f5_local16 + 1
			f5_arg0.ammoDigits[f5_local16]:setDigit(f5_local11, f5_local17, f5_local14)
			f5_arg0.ammoDigits[f5_local16]:setLeftRight(false, true, f5_local2 - f5_local3, f5_local2)
			f5_arg0.ammoDigits[f5_local16]:setTopBottom(false, true, f5_local5, f5_local5 + f5_local6)
			f5_local2 = f5_local2 - f5_local4
		end
	end
	f5_arg0.visibleDigitCount = f5_local16
	for f5_local20 = f5_local16 + 1, f5_local0 do
		f5_arg0.ammoDigits[f5_local20]:setAlpha(0)
	end
	f5_arg0:dispatchEventToChildren(f5_arg1)
end
function CoD.AmmoCounter.UpdateVisibility(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.controller
	if f6_arg1.weapon then
		f6_arg0.weapon = f6_arg1.weapon
	end
	if UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IN_VEHICLE) == 0 and f6_arg0.weapon and Engine.IsWeaponType(f6_arg0.weapon, "melee") == false then
		if f6_arg0.visible ~= true then
			f6_arg0:setAlpha(1)
			f6_arg0.visible = true
		end
	elseif f6_arg0.visible == true then
		f6_arg0:setAlpha(0)
		f6_arg0.visible = nil
	end
end
function CoD.AmmoCounter.Ammo_PulseHigh(f7_arg0, f7_arg1)
	if f7_arg1.interrupted ~= true then
		f7_arg0:beginAnimation("pulse_low", CoD.AmmoCounter.LowAmmoFadeTime, true, false)
		f7_arg0:setRGB(1, 0.5, 0.5)
	end
end
function CoD.AmmoCounter.Ammo_PulseLow(f8_arg0, f8_arg1)
	if f8_arg1.interrupted ~= true then
		f8_arg0:beginAnimation("pulse_high", CoD.AmmoCounter.LowAmmoFadeTime, false, true)
		f8_arg0:setRGB(1, 0, 0)
	end
end
function CoD.AmmoCounter.BootupAppear(f9_arg0, f9_arg1)
	f9_arg0:beginAnimation("appear", CoD.AmmoCounter.BootupAppearDuration)
	f9_arg0:setAlpha(CoD.AmmoCounter.DefaultAlpha)
end
function CoD.AmmoCounter.BootupExpand(f10_arg0, f10_arg1)
	f10_arg0:animateToState("expand", CoD.AmmoCounter.BootupExpandDuration, true, true)
	CoD.AmmoCounter.HexBg_AppearAnim(f10_arg0.hexBg, CoD.AmmoCounter.BootupExpandDuration, true, true)
end
function CoD.AmmoCounter.BootupTestUp(f11_arg0, f11_arg1)
	CoD.AmmoCounter.UpdateAmmo(f11_arg0, {
		ammoStock = 0,
		ammoInClip = 0
	})
	f11_arg0.testTime = 0
	local f11_local0 = LUI.UITimer.new(33, "test_advance", false, f11_arg0)
	f11_arg0:addElement(f11_local0)
end
function CoD.AmmoCounter.BootupTestDown(f12_arg0, f12_arg1)
	CoD.AmmoCounter.UpdateAmmo(f12_arg0, {
		ammoStock = 999,
		ammoInClip = 999
	})
	f12_arg0.testTime = 0
	local f12_local0 = LUI.UITimer.new(33, "test_retreat", false, f12_arg0)
	f12_arg0:addElement(f12_local0)
end
function CoD.AmmoCounter.BootupTestAdvance(f13_arg0, f13_arg1)
	f13_arg0.testTime = f13_arg0.testTime + f13_arg1.timeElapsed
	local f13_local0 = f13_arg0.testTime / CoD.AmmoCounter.BootupTestDuration
	if f13_local0 > 1 then
		f13_arg1.timer:close()
		f13_local0 = 1
		CoD.AmmoCounter.UpdateAmmo(f13_arg0, {
			ammoStock = 999,
			ammoInClip = 999
		})
	end
	local f13_local1 = math.floor(999 * f13_local0)
	local f13_local2 = math.min(999, f13_local1 + 3)
	CoD.AmmoCounter.UpdateAmmo(f13_arg0, {
		ammoStock = f13_local1,
		ammoInClip = f13_local2
	})
end
function CoD.AmmoCounter.BootupTestRetreat(f14_arg0, f14_arg1)
	f14_arg0.testTime = f14_arg0.testTime + f14_arg1.timeElapsed
	local f14_local0 = 1 - f14_arg0.testTime / CoD.AmmoCounter.BootupTestDuration
	if f14_local0 < 0 then
		f14_arg1.timer:close()
		f14_local0 = 0
		f14_arg0.hideAmmo = true
		CoD.AmmoCounter.UpdateAmmo(f14_arg0)
		return
	end
	local f14_local1 = math.floor(999 * f14_local0)
	local f14_local2 = math.min(999, f14_local1 + 3)
	CoD.AmmoCounter.UpdateAmmo(f14_arg0, {
		ammoStock = f14_local1,
		ammoInClip = f14_local2
	})
end
function CoD.AmmoCounter.BootupSequence(f15_arg0, f15_arg1)
	f15_arg0:animateToState("default")
	f15_arg0:animateToState("expand")
	f15_arg0:beginAnimation("appear", CoD.AmmoCounter.BootupExpandDuration)
	f15_arg0:setAlpha(CoD.AmmoCounter.DefaultAlpha)
	local f15_local0 = CoD.AmmoCounter.BootupExpandDuration
	f15_arg0:addElement(LUI.UITimer.new(f15_local0, "bootup_test_up", true, f15_arg0))
	f15_arg0:addElement(LUI.UITimer.new(f15_local0 + CoD.AmmoCounter.BootupTestDuration, "bootup_test_down", true, f15_arg0))
	f15_local0 = f15_local0 + CoD.OffhandIcons.BootupExpandDuration + CoD.OffhandIcons.BootupShrinkDuration
	f15_arg0:addElement(LUI.UITimer.new(f15_local0, "bootup_shrink", true, f15_arg0))
end
function CoD.AmmoCounter.BootupShrink(f16_arg0, f16_arg1)
	f16_arg0:animateToState("default", CoD.AmmoCounter.BootupShrinkDuration, true, true)
	CoD.AmmoCounter.HexBg_DefaultAnim(f16_arg0.hexBg, CoD.AmmoCounter.BootupShrinkDuration, true, true)
end
function CoD.AmmoCounter.BootupSwitchToHUD(f17_arg0, f17_arg1)
	f17_arg0:setAlpha(CoD.AmmoCounter.DefaultAlpha)
	if f17_arg1.isFrontEnd ~= true then
		f17_arg0:animateToState("expand")
		CoD.AmmoCounter.HexBg_AppearAnim(f17_arg0.hexBg, 0, nil, nil)
		f17_arg0:registerEventHandler("hud_update_refresh", CoD.AmmoCounter.UpdateVisibility)
		f17_arg0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_VEHICLE, CoD.AmmoCounter.UpdateVisibility)
		f17_arg0:registerEventHandler("hud_update_weapon", CoD.AmmoCounter.UpdateVisibility)
		f17_arg0:registerEventHandler("hud_update_ammo", CoD.AmmoCounter.UpdateAmmo)
	else
		CoD.AmmoCounter.Bracket_DimAnim(f17_arg0.leftBracket)
		CoD.AmmoCounter.Bracket_DimAnim(f17_arg0.rightBracket)
	end
end
function CoD.AmmoCounter.HexBg_DefaultAnim(f18_arg0, f18_arg1, f18_arg2, f18_arg3)
	f18_arg0:beginAnimation("default", f18_arg1, f18_arg2, f18_arg3)
	f18_arg0:setRGB(0, 0, 0)
end
function CoD.AmmoCounter.HexBg_AppearAnim(f19_arg0, f19_arg1, f19_arg2, f19_arg3)
	f19_arg0:beginAnimation("appear", f19_arg1, f19_arg2, f19_arg3)
	f19_arg0:setRGB(1, 1, 1)
end
function CoD.AmmoCounter.Bracket_DimAnim(f20_arg0)
	local f20_local0 = CoD.AmmoCounter.BracketFrontendColorValue
	f20_arg0:setRGB(f20_local0, f20_local0, f20_local0)
	f20_arg0:animateToState("fade_out", 250)
end
function CoD.AmmoCounter.AmmoText_HideAnimEvent(f21_arg0, f21_arg1)
	CoD.AmmoCounter.AmmoText_HideAnim(f21_arg0, f21_arg1.duration, f21_arg1.easeIn, f21_arg1.easeOut)
end
function CoD.AmmoCounter.AmmoText_HideAnim(f22_arg0, f22_arg1, f22_arg2, f22_arg3)
	f22_arg0.hideAmmo = true
	for f22_local3, f22_local4 in ipairs(f22_arg0.ammoDigits) do
		if f22_local4 then
			f22_local4:beginAnimation("hide", f22_arg1, f22_arg2, f22_arg3)
			f22_local4:setAlpha(0)
		end
	end
end
function CoD.AmmoCounter.AmmoText_ShowAnimEvent(f23_arg0, f23_arg1)
	local f23_local0 = f23_arg1.duration
	local f23_local1 = f23_arg1.easeIn
	local f23_local2 = f23_arg1.easeOut
	f23_arg0.hideAmmo = false
	for f23_local6, f23_local7 in ipairs(f23_arg0.ammoDigits) do
		if f23_local7 and f23_local6 <= f23_arg0.visibleDigitCount then
			f23_local7:beginAnimation("show", f23_local0, f23_local1, f23_local2)
			f23_local7:setAlpha(CoD.AmmoCounter.TextAlpha)
		end
	end
end
