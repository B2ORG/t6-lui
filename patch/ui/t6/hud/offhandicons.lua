CoD.OffhandIcons = {}
CoD.OffhandIcons.LethalOffset = -24
CoD.OffhandIcons.LethalDockOffset = -33
CoD.OffhandIcons.TacticalOffset = -34
CoD.OffhandIcons.Size = 25
CoD.OffhandIcons.AltFireOffset = -220
CoD.OffhandIcons.AltFireDockOffset = -66
CoD.OffhandIcons.BracketWidth = CoD.OffhandIcons.Size
CoD.OffhandIcons.BracketHeight = CoD.OffhandIcons.Size
CoD.OffhandIcons.Spacing = 0.25
CoD.OffhandIcons.AlphaMultiplier = 0.75
CoD.OffhandIcons.DefaultAlpha = 1
CoD.OffhandIcons.Width = 67
CoD.OffhandIcons.EightiesWidth = 72
CoD.OffhandIcons.BracketMaterialName = "menu_vis_bracket_skew_small"
CoD.OffhandIcons.BracketOffset = 8
CoD.OffhandIcons.BootupAppearDuration = 500
CoD.OffhandIcons.BootupExpandDuration = 500
CoD.OffhandIcons.BootupShrinkDuration = 500
CoD.OffhandIcons.BootupDockDuration = 500
CoD.OffhandIcons.BracketColorValue = 0.3
CoD.OffhandIcons.BracketFrontendColorValue = 0.1
CoD.OffhandIcons.MaxBottomOffset = -50
CoD.OffhandIcons.DefaultStyle = "twenties"
CoD.OffhandIcons.EightiesAlpha = 1
CoD.OffhandIcons.EightiesBacking_Medium = "hud_sp_rectangle_mid_80s"
CoD.OffhandIcons.EightiesBacking_Small = "hud_sp_rectangle_small_80s"
function CoD.OffhandIcons.new(f1_arg0)
	local f1_local0
	local f1_local1, f1_local2 = Engine.GetUserSafeArea()
	local f1_local3 = math.min((f1_local2 - 720) / 2, CoD.OffhandIcons.MaxBottomOffset)
	f1_local0 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.OffhandIcons.BracketWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.OffhandIcons.BracketHeight
	})
	f1_local0.twentiesExpand = {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.OffhandIcons.Width,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.OffhandIcons.BracketHeight
	}
	f1_local0.eightiesExpand = {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.OffhandIcons.EightiesWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.OffhandIcons.BracketHeight + 8
	}
	f1_local0:registerAnimationState("expand", f1_local0.twentiesExpand)
	f1_local0:registerAnimationState("dock", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.OffhandIcons.BracketWidth
	})
	f1_local0:registerAnimationState("appear", {
		alpha = CoD.OffhandIcons.DefaultAlpha
	})
	f1_local0:registerAnimationState("disappear", {
		alpha = 0
	})
	f1_local0:animateToState("disappear")
	f1_local0:registerEventHandler("bootup_appear", CoD.OffhandIcons.BootupAppear)
	f1_local0:registerEventHandler("bootup_expand", CoD.OffhandIcons.BootupExpand)
	f1_local0:registerEventHandler("bootup_shrink", CoD.OffhandIcons.BootupShrink)
	f1_local0:registerEventHandler("bootup_dock", CoD.OffhandIcons.BootupDock)
	f1_local0:registerEventHandler("bootup_switch_to_hud", CoD.OffhandIcons.BootupSwitchToHUD)
	f1_local0:registerEventHandler("bootup_sequence", CoD.OffhandIcons.BootupSequence)
	f1_local0:registerEventHandler("update_style", CoD.OffhandIcons.UpdateStyle)
	f1_local0.background = LUI.UIImage.new()
	f1_local0.background:setLeftRight(true, true, 0, 0)
	f1_local0.background:setTopBottom(true, true, 0, 0)
	f1_local0.background:setAlpha(0)
	f1_local0:addElement(f1_local0.background)
	f1_local0.bracketContainer = LUI.UIElement.new()
	f1_local0.bracketContainer:setLeftRight(true, true, 0, 0)
	f1_local0.bracketContainer:setTopBottom(true, true, 0, 0)
	f1_local0:addElement(f1_local0.bracketContainer)
	f1_local0.leftBracket = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = false,
		left = -CoD.OffhandIcons.BracketOffset,
		right = -CoD.OffhandIcons.BracketOffset + CoD.OffhandIcons.Size,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.OffhandIcons.Size / 2,
		bottom = CoD.OffhandIcons.Size / 2,
		material = RegisterMaterial(CoD.OffhandIcons.BracketMaterialName),
		zRot = 180,
		red = CoD.OffhandIcons.BracketColorValue,
		green = CoD.OffhandIcons.BracketColorValue,
		blue = CoD.OffhandIcons.BracketColorValue,
		alpha = CoD.AmmoCounter.BracketAlpha
	})
	f1_local0.bracketContainer:addElement(f1_local0.leftBracket)
	f1_local0.leftBracket:registerAnimationState("dim", {
		red = CoD.OffhandIcons.BracketFrontendColorValue,
		green = CoD.OffhandIcons.BracketFrontendColorValue,
		blue = CoD.OffhandIcons.BracketFrontendColorValue
	})
	f1_local0.leftBracket:registerAnimationState("fade_out", {
		alpha = 0
	})
	f1_local0.rightBracket = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = true,
		left = CoD.OffhandIcons.BracketOffset - CoD.OffhandIcons.Size,
		right = CoD.OffhandIcons.BracketOffset,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.OffhandIcons.Size / 2,
		bottom = CoD.OffhandIcons.Size / 2,
		material = RegisterMaterial(CoD.OffhandIcons.BracketMaterialName),
		red = CoD.OffhandIcons.BracketColorValue,
		green = CoD.OffhandIcons.BracketColorValue,
		blue = CoD.OffhandIcons.BracketColorValue,
		alpha = CoD.AmmoCounter.BracketAlpha
	})
	f1_local0.bracketContainer:addElement(f1_local0.rightBracket)
	f1_local0.rightBracket:registerAnimationState("dim", {
		red = CoD.OffhandIcons.BracketFrontendColorValue,
		green = CoD.OffhandIcons.BracketFrontendColorValue,
		blue = CoD.OffhandIcons.BracketFrontendColorValue
	})
	f1_local0.rightBracket:registerAnimationState("fade_out", {
		alpha = 0
	})
	f1_local0.currentStyle = CoD.OffhandIcons.DefaultStyle
	f1_local0.type = f1_arg0
	f1_local0.setMaterialAndQuantity = CoD.OffhandIcons.SetMaterialAndQuantity
	if f1_arg0 == "altfire" and not f1_local0.arrow then
		local f1_local4 = 28
		local f1_local5 = 56
		local f1_local6 = CoD.OffhandIcons.BracketWidth + 15
		f1_local0.arrow = LUI.UIImage.new()
		f1_local0.arrow:setLeftRight(true, false, -f1_local6, f1_local5 - f1_local6)
		f1_local0.arrow:setTopBottom(false, false, -f1_local4 / 2, f1_local4 / 2)
		f1_local0.arrow:setImage(RegisterMaterial("hud_mp_vis_ks_dpad_arrow"))
		f1_local0.arrow:setZRot(180)
		f1_local0:addElement(f1_local0.arrow)
		if CoD.isPC then
			f1_local0.altFireKeyPrompt = LUI.UIText.new()
			f1_local0.altFireKeyPrompt:setLeftRight(false, true, -2 * f1_local6 - 160, -2 * f1_local6)
			f1_local0.altFireKeyPrompt:setTopBottom(false, false, -(CoD.textSize.Default - 4) / 2, (CoD.textSize.Default - 4) / 2)
			f1_local0.altFireKeyPrompt:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
			f1_local0.altFireKeyPrompt:setFont(CoD.fonts.Condensed)
			f1_local0.altFireKeyPrompt:setAlignment(LUI.Alignment.Right)
			f1_local0:addElement(f1_local0.altFireKeyPrompt)
			f1_local0:registerEventHandler("input_source_changed", CoD.OffhandIcons.InputSourceChanged)
			if CoD.useController and Engine.LastInput_Gamepad() then
				CoD.OffhandIcons.InputSourceChanged(f1_local0, {
					source = 0
				})
			else
				CoD.OffhandIcons.InputSourceChanged(f1_local0, {
					source = 1
				})
			end
		end
	end
	return f1_local0
end
function CoD.OffhandIcons.UpdateStyle(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.style
	if f2_local0 == nil then
		f2_local0 = CoD.OffhandIcons.DefaultStyle
		f2_arg1.style = f2_local0
	end
	if f2_arg0.currentStyle == f2_local0 then
		return
	end
	if f2_local0 == "eighties" then
		f2_arg0:registerAnimationState("expand", f2_arg0.eightiesExpand)
		f2_arg0.background:setAlpha(CoD.OffhandIcons.EightiesAlpha)
		f2_arg0.bracketContainer:setAlpha(0)
	else
		f2_arg0:registerAnimationState("expand", f2_arg0.twentiesExpand)
		f2_arg0.background:setAlpha(0)
		f2_arg0.bracketContainer:setAlpha(1)
	end
	f2_arg0.currentStyle = f2_local0
end
function CoD.OffhandIcons.HUDUpdateVehicle(f3_arg0, f3_arg1)
end
function CoD.OffhandIcons.HUDMissileFire(f4_arg0, f4_arg1)
	if f4_arg0.f35Text then
		f4_arg0.f35Text:animateToState("hide")
		f4_arg0.f35Text:animateToState("show", 1000)
	end
end
function CoD.OffhandIcons.SetMaterialAndQuantity(f5_arg0, f5_arg1, f5_arg2, f5_arg3)
	local f5_local0
	if f5_arg0.icons == nil then
		f5_local0 = {}
		f5_arg0.icons = f5_local0
	else
		f5_local0 = f5_arg0.icons
	end
	if f5_arg3 == nil then
		f5_arg3 = 1
	end
	local f5_local1 = CoD.OffhandIcons.Size
	local f5_local2 = f5_local1 * f5_arg3
	local f5_local3 = f5_local2 * CoD.OffhandIcons.Spacing
	local f5_local4 = -CoD.OffhandIcons.Width / 2 + (f5_local2 + f5_local3 * (f5_arg2 - 1)) / 2
	local f5_local5 = CoD.OffhandIcons.AlphaMultiplier
	local f5_local6 = CoD.HUDAlphaFull * math.pow(f5_local5, f5_arg2 - 1)
	for f5_local10 = 1, f5_arg2 do
		local f5_local11 = f5_local0[f5_local10]
		local f5_local12 = CoD.HUDAlphaFull * f5_local10 / f5_arg2
		local f5_local13 = {
			left = f5_local4 - f5_local2,
			top = -f5_local1 / 2,
			right = f5_local4,
			bottom = f5_local1 / 2,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = false,
			red = CoD.HUDBaseColor.r,
			green = CoD.HUDBaseColor.g,
			blue = CoD.HUDBaseColor.b,
			alpha = f5_local12,
			material = f5_arg1
		}
		if f5_local11 ~= nil then
			f5_local11:registerAnimationState("default", f5_local13)
			f5_local11:animateToState("default")
		else
			f5_local11 = LUI.UIImage.new(f5_local13)
			f5_local0[f5_local10] = f5_local11
			f5_arg0:addElement(f5_local11)
		end
		f5_local11:registerAnimationState("hide", {
			alpha = 0
		})
		f5_local11:registerAnimationState("show", {
			alpha = f5_local12
		})
		if CoD.ShadesHud.InScriptedAnimation == true then
			f5_local11:animateToState("hide")
		end
		f5_local4 = f5_local4 - f5_local3
		f5_local6 = f5_local6 / f5_local5
	end
	local f5_local7 = #f5_local0
	for f5_local11 = f5_arg2 + 1, f5_local7 do
		f5_local0[f5_local11]:close()
		f5_local0[f5_local11] = nil
	end
end
function CoD.OffhandIcons.UpdateOffhand(f6_arg0, f6_arg1)
	if f6_arg0.type == "altfire" then
		return
	end
	local f6_local0 = f6_arg1[f6_arg0.type]
	if f6_local0 == nil then
		f6_arg0:setMaterialAndQuantity(nil, 0)
	else
		f6_arg0:setMaterialAndQuantity(f6_local0.material, f6_local0.ammo, f6_local0.aspectRatio)
	end
end
function CoD.OffhandIcons.UpdateActionSlots(f7_arg0, f7_arg1)
	if f7_arg0.type ~= "altfire" then
		return
	end
	local f7_local0 = CoD.HUD.DPadOrder.left
	local f7_local1 = f7_arg1.actionSlotData
	if f7_local1[f7_local0] then
		local f7_local2 = f7_local1[f7_local0]
		f7_arg0:setMaterialAndQuantity(f7_local2.material, 1, f7_local2.aspectRatio)
		f7_arg0:setAlpha(1)
	else
		f7_arg0:setAlpha(0)
	end
end
function CoD.OffhandIcons.BootupAppear(f8_arg0, f8_arg1)
	f8_arg0:animateToState("appear", CoD.OffhandIcons.BootupAppearDuration)
end
function CoD.OffhandIcons.BootupExpand(f9_arg0, f9_arg1)
	f9_arg0:animateToState("expand", CoD.OffhandIcons.BootupExpandDuration, true, true)
end
function CoD.OffhandIcons.BootupShrink(f10_arg0, f10_arg1)
	f10_arg0:animateToState("default", CoD.OffhandIcons.BootupShrinkDuration, true, true)
end
function CoD.OffhandIcons.BootupDock(f11_arg0, f11_arg1)
	f11_arg0:animateToState("dock", CoD.OffhandIcons.BootupDockDuration, true, true)
end
function CoD.OffhandIcons.BootupSequence(f12_arg0, f12_arg1)
	f12_arg0:animateToState("default")
	f12_arg0:animateToState("appear", CoD.AmmoCounter.BootupExpandDuration)
	local f12_local0 = CoD.AmmoCounter.BootupExpandDuration
	if f12_arg0.type == "tactical" then
		f12_arg0:addElement(LUI.UITimer.new(f12_local0, "bootup_expand", true, f12_arg0))
	end
	f12_local0 = f12_local0 + CoD.OffhandIcons.BootupExpandDuration / 2
	if f12_arg0.type == "lethal" then
		f12_arg0:addElement(LUI.UITimer.new(f12_local0, "bootup_expand", true, f12_arg0))
	end
	f12_local0 = f12_local0 + CoD.OffhandIcons.BootupExpandDuration / 2
	if f12_arg0.type == "tactical" then
		f12_arg0:addElement(LUI.UITimer.new(f12_local0, "bootup_shrink", true, f12_arg0))
	end
	f12_local0 = f12_local0 + CoD.AmmoCounter.BootupShrinkDuration / 2
	if f12_arg0.type == "lethal" then
		f12_arg0:addElement(LUI.UITimer.new(f12_local0, "bootup_shrink", true, f12_arg0))
	end
	f12_local0 = f12_local0 + CoD.AmmoCounter.BootupShrinkDuration / 2
	if f12_arg0.type == "tactical" then
		f12_arg0:addElement(LUI.UITimer.new(f12_local0, "bootup_dock", true, f12_arg0))
	end
end
function CoD.OffhandIcons.BootupSwitchToHUD(f13_arg0, f13_arg1)
	f13_arg0:animateToState("appear")
	if f13_arg1.isFrontEnd ~= true then
		f13_arg0:animateToState("expand")
	else
		f13_arg0.leftBracket:animateToState("dim")
		f13_arg0.rightBracket:animateToState("dim")
		if f13_arg0.type == "tactical" then
			f13_arg0:animateToState("dock")
		end
		f13_arg0.leftBracket:animateToState("fade_out", 250)
		f13_arg0.rightBracket:animateToState("fade_out", 250)
	end
	if f13_arg0.type == "altfire" then
		f13_arg0:registerEventHandler("hud_update_actionslots", CoD.OffhandIcons.UpdateActionSlots)
	else
		f13_arg0:registerEventHandler("hud_update_offhand", CoD.OffhandIcons.UpdateOffhand)
	end
end
function CoD.OffhandIcons.SetKeyBind(f14_arg0)
	local f14_local0
	local f14_local1
	if f14_arg0.altFireKeyPrompt ~= nil then
		f14_local1 = "+actionslot 3"
		if f14_local1 ~= nil then
			f14_local0 = Engine.GetKeyBindingLocalizedString(0, f14_local1, 0)
			f14_arg0.altFireKeyPrompt:setText(f14_local0)
		end
	end
end
function CoD.OffhandIcons.InputSourceChanged(f15_arg0, f15_arg1)
	if CoD.isPC then
		if CoD.useController and f15_arg1.source == 0 then
			if f15_arg0.altFireKeyPrompt ~= nil then
				f15_arg0.altFireKeyPrompt:setAlpha(0)
			end
			if f15_arg0.arrow ~= nil then
				f15_arg0.arrow:setAlpha(1)
			end
		else
			CoD.OffhandIcons.SetKeyBind(f15_arg0)
			if f15_arg0.altFireKeyPrompt ~= nil then
				f15_arg0.altFireKeyPrompt:setAlpha(1)
			end
			if f15_arg0.arrow ~= nil then
				f15_arg0.arrow:setAlpha(0)
			end
		end
	end
end
