CoD.WeaponLabel = {}
CoD.WeaponLabel.FontName = "ExtraSmall"
CoD.WeaponLabel.SquareSize = CoD.textSize[CoD.WeaponLabel.FontName]
CoD.WeaponLabel.HalfSquareSize = CoD.WeaponLabel.SquareSize / 2
CoD.WeaponLabel.CloseSquaresElapsedTime = 2000
CoD.WeaponLabel.CloseSquaresTimerInterval = 500
CoD.WeaponLabel.CloseSquaresCountLimit = CoD.WeaponLabel.CloseSquaresElapsedTime / CoD.WeaponLabel.CloseSquaresTimerInterval
CoD.WeaponLabel.DefaultAlpha = 1
CoD.WeaponLabel.ColorValue = {}
CoD.WeaponLabel.ColorValue.r = 0.75
CoD.WeaponLabel.ColorValue.b = 0.75
CoD.WeaponLabel.ColorValue.g = 0.75
CoD.WeaponLabel.ColorValue.alpha = 0.75
CoD.WeaponLabel.Blue = CoD.visorBlue3
CoD.WeaponLabel.DefaultStyle = "twenties"
function CoD.WeaponLabel.new(f1_arg0)
	local f1_local0 = CoD.textSize[CoD.WeaponLabel.FontName]
	local f1_local1 = -55
	local f1_local2 = -CoD.OffhandIcons.Size - CoD.AmmoCounter.BracketHeight - 10
	local f1_local3 = LUI.UIElement.new()
	f1_local3:setLeftRight(false, true, f1_local1 - 100, f1_local1)
	f1_local3:setTopBottom(false, true, f1_local2 - f1_local0, f1_local2)
	f1_local3:setAlpha(0)
	f1_local3.id = f1_local3.id .. ".WeaponLabel"
	f1_local3:registerEventHandler("update_style", CoD.WeaponLabel.UpdateStyle)
	f1_local3:registerEventHandler("hud_update_weapon_select", CoD.WeaponLabel.UpdateWeapon)
	f1_local3:registerEventHandler("close_squares_timer", CoD.WeaponLabel.CloseSquaresTimer)
	f1_local3:registerEventHandler("bootup_fade_in", CoD.WeaponLabel.BootupFadeIn)
	f1_local3:registerEventHandler("bootup_switch_to_hud", CoD.WeaponLabel.BootupSwitchToHUD)
	local f1_local4 = LUI.UIHorizontalList.new()
	f1_local4:setLeftRight(true, true, 0, 0)
	f1_local4:setTopBottom(true, true, 0, 0)
	f1_local4:setAlignment(LUI.Alignment.Right)
	f1_local4.id = f1_local4.id .. ".WeaponLabelHorizontalList"
	f1_local3:addElement(f1_local4)
	CoD.WeaponLabel.HalfSquareMaterial = RegisterMaterial("menu_vis_half_square")
	local f1_local5 = CoD.WeaponLabel.HalfSquare(CoD.WeaponLabel.HalfSquareSize, 0, -90)
	f1_local5.id = f1_local5.id .. ".LeftHalfSquare"
	f1_local4:addElement(f1_local5)
	local f1_local6 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f1_local6.id = f1_local6.id .. ".WeaponLabelTextHolder"
	f1_local6:setUseStencil(true)
	f1_local4:addElement(f1_local6)
	f1_local6:registerAnimationState("close_squares", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0
	})
	f1_local6:registerEventHandler("transition_complete_default", CoD.WeaponLabel.NewTextLength)
	local f1_local7 = CoD.textSize[CoD.WeaponLabel.FontName]
	local f1_local8 = LUI.UIText.new()
	f1_local8:setLeftRight(true, true, 0, 0)
	f1_local8:setTopBottom(false, false, -f1_local7 / 2, f1_local7 / 2)
	f1_local8:setFont(CoD.fonts[CoD.WeaponLabel.FontName])
	f1_local8:setRGB(CoD.WeaponLabel.Blue.r, CoD.WeaponLabel.Blue.g, CoD.WeaponLabel.Blue.b)
	f1_local8:setAlpha(CoD.WeaponLabel.DefaultAlpha)
	f1_local8.id = f1_local8.id .. ".WeaponLabelTextElement"
	f1_local6:addElement(f1_local8)
	f1_local6.textElement = f1_local8
	f1_local6:registerEventHandler("transition_complete_slow_show_text", CoD.WeaponLabel.TextShownComplete)
	f1_local6:registerEventHandler("text_wait_complete", CoD.WeaponLabel.TextWaitComplete)
	local f1_local9 = CoD.WeaponLabel.HalfSquare(CoD.WeaponLabel.HalfSquareSize, 90, 180)
	f1_local9.id = f1_local9.id .. ".RightHalfSquare"
	f1_local4:addElement(f1_local9)
	f1_local3.setNewWeaponLabel = CoD.WeaponLabel.SetNewWeaponLabel
	f1_local3.horizontalList = f1_local4
	f1_local3.leftHalfSquare = f1_local5
	f1_local3.textHolder = f1_local6
	f1_local3.rightHalfSquare = f1_local9
	return f1_local3
end
function CoD.WeaponLabel.HalfSquare(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(true, false, 0, f2_arg0)
	f2_local0:setTopBottom(true, true, 0, 0)
	f2_local0:setAlpha(CoD.WeaponLabel.DefaultAlpha)
	local f2_local1 = CoD.WeaponLabel.HalfSquareMaterial
	local f2_local2 = LUI.UIImage.new()
	f2_local2:setLeftRight(false, false, -f2_arg0 / 2, f2_arg0 / 2)
	f2_local2:setTopBottom(true, false, 0, f2_arg0)
	f2_local2:setImage(f2_local1)
	f2_local2:setRGB(CoD.VisorImage.ColorValue.r, CoD.VisorImage.ColorValue.g, CoD.VisorImage.ColorValue.b)
	f2_local2:setAlpha(CoD.WeaponLabel.DefaultAlpha)
	f2_local2:setZRot(f2_arg1)
	f2_local0:addElement(f2_local2)
	local f2_local3 = LUI.UIImage.new()
	f2_local3:setLeftRight(false, false, -f2_arg0 / 2, f2_arg0 / 2)
	f2_local3:setTopBottom(false, true, -f2_arg0, 0)
	f2_local3:setImage(f2_local1)
	f2_local3:setRGB(CoD.VisorImage.ColorValue.r, CoD.VisorImage.ColorValue.g, CoD.VisorImage.ColorValue.b)
	f2_local3:setAlpha(CoD.WeaponLabel.DefaultAlpha)
	f2_local3:setZRot(f2_arg2)
	f2_local0:addElement(f2_local3)
	f2_local0:registerEventHandler("active_squares", CoD.WeaponLabel.ActiveSquares)
	f2_local0:registerEventHandler("inactive_squares", CoD.WeaponLabel.InActiveSquares)
	f2_local0.topHalf = f2_local2
	f2_local0.bottomHalf = f2_local3
	return f2_local0
end
function CoD.WeaponLabel.ActiveSquares(f3_arg0, f3_arg1)
	f3_arg0.topHalf:beginAnimation("active")
	f3_arg0.topHalf:setRGB(CoD.WeaponLabel.ColorValue.r, CoD.WeaponLabel.ColorValue.g, CoD.WeaponLabel.ColorValue.b)
	f3_arg0.bottomHalf:beginAnimation("active")
	f3_arg0.bottomHalf:setRGB(CoD.WeaponLabel.ColorValue.r, CoD.WeaponLabel.ColorValue.g, CoD.WeaponLabel.ColorValue.b)
end
function CoD.WeaponLabel.InActiveSquares(f4_arg0, f4_arg1)
	f4_arg0.topHalf:beginAnimation("inactive")
	f4_arg0.topHalf:setRGB(CoD.VisorImage.ColorValue.r, CoD.VisorImage.ColorValue.g, CoD.VisorImage.ColorValue.b)
	f4_arg0.bottomHalf:beginAnimation("inactive")
	f4_arg0.bottomHalf:setRGB(CoD.VisorImage.ColorValue.r, CoD.VisorImage.ColorValue.g, CoD.VisorImage.ColorValue.b)
end
function CoD.WeaponLabel.BootupFadeIn(f5_arg0, f5_arg1)
	f5_arg0:beginAnimation("show", 500)
	f5_arg0:setAlpha(CoD.WeaponLabel.DefaultAlpha)
end
function CoD.WeaponLabel.CloseSquaresTimer(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg0.textHolder.textElement
	local f6_local1 = 250
	if f6_arg0.closeSquaresCounter >= CoD.WeaponLabel.CloseSquaresCountLimit then
		f6_arg0.textTimer:close()
		f6_arg0.textTimer = nil
		f6_arg0.textHolder:animateToState("close_squares", f6_local1)
		f6_arg0:addElement(LUI.UITimer.new(f6_local1, "inactive_squares", true, f6_arg0))
		return
	else
		f6_arg0.closeSquaresCounter = f6_arg0.closeSquaresCounter + 1
	end
end
function CoD.WeaponLabel.UpdateStyle(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.style
	if f7_local0 == nil then
		f7_local0 = CoD.WeaponLabel.DefaultStyle
		f7_arg1.style = f7_local0
	end
	if f7_arg0.currentStyle == f7_local0 then
		return
	end
	if f7_local0 == "eighties" then
		f7_arg0.leftHalfSquare:setAlpha(0)
		f7_arg0.rightHalfSquare:setAlpha(0)
		f7_arg0:registerEventHandler("hud_update_weapon_select", CoD.WeaponLabel.UpdateWeapon80s)
		f7_arg0.setNewWeaponLabel = CoD.WeaponLabel.SetNewWeaponLabel80s
		f7_arg0.textHolder:setUseStencil(false)
	else
		f7_arg0.leftHalfSquare:setAlpha(1)
		f7_arg0.rightHalfSquare:setAlpha(1)
		f7_arg0:registerEventHandler("hud_update_weapon_select", CoD.WeaponLabel.UpdateWeapon)
		f7_arg0.setNewWeaponLabel = CoD.WeaponLabel.SetNewWeaponLabel
		f7_arg0.textHolder:setUseStencil(true)
	end
end
function CoD.WeaponLabel.UpdateWeapon(f8_arg0, f8_arg1)
	if UIExpression.InVehicle() == 1 then
		return
	end
	local f8_local0 = UIExpression.ToUpper(nil, Engine.Localize(f8_arg1.weaponDisplayName))
	local f8_local1 = ""
	local f8_local2 = ""
	local f8_local3 = ""
	if f8_arg1.attachment1DisplayName ~= nil then
		f8_local1 = UIExpression.ToUpper(nil, Engine.Localize(f8_arg1.attachment1DisplayName))
	end
	if f8_arg1.attachment2DisplayName ~= nil then
		f8_local2 = UIExpression.ToUpper(nil, Engine.Localize(f8_arg1.attachment2DisplayName))
	end
	if f8_arg1.attachment3DisplayName ~= nil then
		f8_local3 = UIExpression.ToUpper(nil, Engine.Localize(f8_arg1.attachment3DisplayName))
	end
	if f8_arg0.localizedWeaponName ~= f8_local0 or f8_arg0.localizedAttachment1Name ~= f8_local1 or f8_arg0.localizedAttachment2Name ~= f8_local2 or f8_arg0.localizedAttachment3Name ~= f8_local3 then
		f8_arg0.localizedWeaponName = f8_local0
		f8_arg0.localizedAttachment1Name = f8_local1
		f8_arg0.localizedAttachment2Name = f8_local2
		f8_arg0.localizedAttachment3Name = f8_local3
		if f8_local2 ~= "" then
			f8_local1 = Engine.Localize("MENU_CUSTOMIZED_CAPS")
			f8_local2 = ""
			f8_local3 = ""
		end
		if f8_local1 ~= "" then
			f8_local0 = f8_local0 .. " " .. f8_local1
		end
		if f8_local2 ~= "" then
			f8_local0 = f8_local0 .. " " .. f8_local2
		end
		if f8_local3 ~= "" then
			f8_local0 = f8_local0 .. " " .. f8_local3
		end
		if f8_arg0.textHolder.textElement.text ~= f8_local0 then
			f8_arg0:setNewWeaponLabel(f8_local0)
			f8_arg0.closeSquaresCounter = 0
			if f8_arg0.textTimer == nil then
				f8_arg0.textTimer = LUI.UITimer.new(CoD.WeaponLabel.CloseSquaresTimerInterval, "close_squares_timer", false)
				f8_arg0:addElement(f8_arg0.textTimer)
			end
		end
	end
end
function CoD.WeaponLabel.UpdateWeapon80s(f9_arg0, f9_arg1)
	if UIExpression.InVehicle() == 1 then
		return
	end
	local f9_local0 = UIExpression.ToUpper(nil, Engine.Localize(f9_arg1.weaponDisplayName))
	if f9_arg0.textHolder.textElement.text ~= f9_local0 then
		f9_arg0:setNewWeaponLabel(f9_local0)
	end
end
function CoD.WeaponLabel.SetNewWeaponLabel(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg0.textHolder.textElement
	f10_local0.text = f10_arg1
	local f10_local1, f10_local2, f10_local3, f10_local4 = GetTextDimensions(f10_arg1, CoD.fonts[CoD.WeaponLabel.FontName], CoD.textSize[CoD.WeaponLabel.FontName])
	local f10_local5 = f10_local3 + f10_local1
	local f10_local6 = 10
	if f10_arg1 == "" then
		f10_local6 = 0
	end
	f10_arg0.textHolder:registerAnimationState("next_state_length", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f10_local5 + f10_local6,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f10_arg0.textHolder:animateToState("default", 250)
	f10_arg0:dispatchEventToChildren({
		name = "active_squares"
	})
end
function CoD.WeaponLabel.SetNewWeaponLabel80s(f11_arg0, f11_arg1)
	local f11_local0 = f11_arg0.textHolder.textElement
	f11_local0.text = f11_arg1
	local f11_local1, f11_local2, f11_local3, f11_local4 = GetTextDimensions(f11_arg1, CoD.fonts[CoD.WeaponLabel.FontName], CoD.textSize[CoD.WeaponLabel.FontName])
	local f11_local5 = f11_local3 + f11_local1
	local f11_local6 = 10
	if f11_arg1 == "" then
		f11_local6 = 0
	end
	f11_arg0.textHolder:setLeftRight(true, false, 0, f11_local5 + f11_local6)
	f11_local0:setText(f11_local0.text)
	f11_arg0.textHolder:beginAnimation("instant_hide")
	f11_arg0.textHolder:setAlpha(0)
	f11_arg0.textHolder:beginAnimation("slow_show_text", 500)
	f11_arg0.textHolder:setAlpha(1)
end
function CoD.WeaponLabel.NewTextLength(f12_arg0, f12_arg1)
	if f12_arg0.textElement.text ~= nil then
		f12_arg0:animateToState("next_state_length", 250)
		f12_arg0.textElement:setText(f12_arg0.textElement.text)
	end
end
function CoD.WeaponLabel.BootupSwitchToHUD(f13_arg0, f13_arg1)
	f13_arg0:setAlpha(CoD.WeaponLabel.DefaultAlpha)
end
function CoD.WeaponLabel.TextShownComplete(f14_arg0, f14_arg1)
	f14_arg0:addElement(LUI.UITimer.new(1000, "text_wait_complete", true, f14_arg0))
end
function CoD.WeaponLabel.TextWaitComplete(f15_arg0, f15_arg1)
	f15_arg0:beginAnimation("slow_hide_text", 500)
	f15_arg0:setAlpha(0)
end
