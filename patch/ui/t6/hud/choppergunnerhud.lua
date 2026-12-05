CoD.ChopperGunnerHUD = {}
CoD.ChopperGunnerHUD.DefaultAlpha = 1
CoD.ChopperGunnerHUD.BaseColorBlue = CoD.greenBlue
CoD.ChopperGunnerHUD.BaseColor = {}
CoD.ChopperGunnerHUD.BaseColor.r = 1
CoD.ChopperGunnerHUD.BaseColor.g = 1
CoD.ChopperGunnerHUD.BaseColor.b = 1
CoD.ChopperGunnerHUD.AlphaEmpty = 1
CoD.ChopperGunnerHUD.ContainerHeight = 512
CoD.ChopperGunnerHUD.ContainerWidth = 700
CoD.ChopperGunnerHUD.PulseTime = 500
CoD.ChopperGunnerHUD.SliderArrowHeight = 16
CoD.ChopperGunnerHUD.SliderArrowWidth = CoD.ChopperGunnerHUD.SliderArrowHeight * 2
CoD.ChopperGunnerHUD.OverheatIconWidth = 16
CoD.ChopperGunnerHUD.OverheatIconHeight = CoD.ChopperGunnerHUD.OverheatIconWidth * 8
LUI.createMenu.ChopperGunnerHud = function (f1_arg0)
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(false, false, -CoD.ChopperGunnerHUD.ContainerWidth / 2, CoD.ChopperGunnerHUD.ContainerWidth / 2)
	f1_local0:setTopBottom(false, false, -CoD.ChopperGunnerHUD.ContainerHeight / 2, CoD.ChopperGunnerHUD.ContainerHeight / 2)
	CoD.ChopperGunnerHUD.AddBrackets(f1_local0)
	f1_local0.addMissiles = CoD.ChopperGunnerHUD.AddMissiles
	f1_local0.missilesOffline = CoD.ChopperGunnerHUD.MissilesOffline
	f1_local0.addMainTurret = CoD.ChopperGunnerHUD.AddMainTurret
	f1_local0.disableOverheatTurret = CoD.ChopperGunnerHUD.DisableOverheatTurret
	f1_local0:registerEventHandler("hud_update_refresh", CoD.ChopperGunnerHUD.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.ChopperGunnerHUD.UpdateVisibility)
	return f1_local0
end
function CoD.ChopperGunnerHUD.AddBrackets(f2_arg0)
	local f2_local0 = RegisterMaterial("mp_hud_wasp_bracket")
	local f2_local1 = 64
	local f2_local2 = 512
	local f2_local3 = LUI.UIImage.new()
	f2_local3:setLeftRight(true, false, 0, f2_local1)
	f2_local3:setTopBottom(false, false, -f2_local2 / 2, f2_local2 / 2)
	f2_local3:setImage(f2_local0)
	f2_local3:setXRot(180)
	f2_arg0:addElement(f2_local3)
	local f2_local4 = LUI.UIImage.new()
	f2_local4:setLeftRight(false, true, 0, -f2_local1)
	f2_local4:setTopBottom(false, false, -f2_local2 / 2, f2_local2 / 2)
	f2_local4:setImage(f2_local0)
	f2_arg0:addElement(f2_local4)
	local f2_local5 = 15
	local f2_local6 = LUI.UIElement.new()
	f2_local6:setLeftRight(false, false, -234, 234)
	f2_local6:setTopBottom(false, true, -f2_local5, 64 - f2_local5)
	f2_local6:setImage(RegisterMaterial("hud_horizontal_compass"))
	f2_local6:setShaderVector(0, 1, -0.5, 0, 0)
	f2_local6:setupHorizontalCompass()
	f2_arg0:addElement(f2_local6)
	local f2_local7 = LUI.UIImage.new()
	f2_local7:setupRollLevel(1)
	f2_local7:setLeftRight(false, false, -256, 256)
	f2_local7:setTopBottom(false, false, -128, 128)
	f2_local7:setImage(RegisterMaterial("mp_hud_wasp_inner"))
	f2_arg0:addElement(f2_local7)
	local f2_local8 = LUI.UIImage.new()
	f2_local8:setupRollLevel(-1)
	f2_local8:setLeftRight(false, false, -256, 256)
	f2_local8:setTopBottom(false, false, -256, 256)
	f2_local8:setImage(RegisterMaterial("mp_hud_wasp_outer"))
	f2_arg0:addElement(f2_local8)
	local f2_local9 = LUI.UIImage.new()
	f2_local9:setLeftRight(false, false, -32, 32)
	f2_local9:setTopBottom(false, false, -32, 32)
	f2_local9:setImage(RegisterMaterial("mp_hud_wasp_crosshair"))
	f2_arg0:addElement(f2_local9)
end
function CoD.ChopperGunnerHUD.AddMissiles(f3_arg0, f3_arg1)
	local f3_local0 = RegisterMaterial("hud_pak_drone_rocket")
	local f3_local1 = RegisterMaterial("hud_pak_drone_rocket_outline")
	if not f3_arg1 then
		f3_arg1 = 1
	end
	local f3_local2 = 25
	local f3_local3 = 90
	local f3_local4 = 55
	f3_arg0.missileStencilRight = {}
	f3_arg0.missileContainerRight = {}
	for f3_local8 = 1, f3_arg1 do
		f3_arg0.missileContainerRight[f3_local8] = LUI.UIElement.new()
		f3_arg0.missileContainerRight[f3_local8]:setLeftRight(false, true, f3_local2 * (f3_local8 - 1) - 5 * (f3_local8 - 1), f3_local2 * f3_local8 - 5 * (f3_local8 - 1))
		f3_arg0.missileContainerRight[f3_local8]:setTopBottom(false, true, -f3_local3 - f3_local4, -f3_local4)
		f3_arg0.missileContainerRight[f3_local8]:registerEventHandler("reload_done", CoD.ChopperGunnerHUD.MissileReloadDone)
		local f3_local9 = LUI.UIImage.new()
		f3_local9:setLeftRight(true, true, 0, 0)
		f3_local9:setTopBottom(true, true, 0, 0)
		f3_local9:setRGB(CoD.ChopperGunnerHUD.BaseColor.r, CoD.ChopperGunnerHUD.BaseColor.g, CoD.ChopperGunnerHUD.BaseColor.b)
		f3_local9:setImage(f3_local0)
		local f3_local10 = LUI.UIElement.new()
		f3_local10:setLeftRight(true, true, 0, 0)
		f3_local10:setTopBottom(true, true, 0, 0)
		f3_local10:setUseStencil(true)
		f3_arg0.missileStencilRight[f3_local8] = f3_local10
		local f3_local11 = LUI.UIImage.new()
		f3_local11:setLeftRight(true, true, 0, 0)
		f3_local11:setTopBottom(false, true, -f3_local3, 0)
		f3_local11:setRGB(CoD.ChopperGunnerHUD.BaseColor.r, CoD.ChopperGunnerHUD.BaseColor.g, CoD.ChopperGunnerHUD.BaseColor.b)
		f3_local11:setImage(f3_local1)
		f3_local10:addElement(f3_local11)
		f3_arg0.missileContainerRight[f3_local8]:addElement(f3_local9)
		f3_arg0.missileContainerRight[f3_local8]:addElement(f3_local10)
		f3_arg0:addElement(f3_arg0.missileContainerRight[f3_local8])
	end
	local f3_local5 = 50
	local f3_local6 = 35
	local f3_local7 = CoD.textSize.Default
	local f3_local8 = CoD.fonts.Default
	local f3_local9 = 50
	local f3_local10 = 20
	local f3_local11 = LUI.UIElement.new()
	f3_local11:setLeftRight(false, true, -f3_local9 + f3_local5, f3_local5)
	f3_local11:setTopBottom(false, true, -f3_local10 - f3_local6, -f3_local6)
	f3_local11:registerEventHandler("on", CoD.ChopperGunnerHUD.BlinkOn)
	f3_local11:registerEventHandler("off", CoD.ChopperGunnerHUD.BlinkOff)
	f3_arg0:addElement(f3_local11)
	f3_arg0.missileStatusRightTextContainer = f3_local11
	local f3_local12 = LUI.UIText.new()
	f3_local12:setLeftRight(true, true, 0, 0)
	f3_local12:setTopBottom(false, false, -f3_local7 / 2, f3_local7 / 2)
	f3_local12:setFont(f3_local8)
	f3_local12:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
	f3_local12:setAlpha(0.5)
	f3_local12:setAlignment(LUI.Alignment.Left)
	f3_local12:setText("RDY")
	f3_local12:registerEventHandler("reload_done", CoD.ChopperGunnerHUD.ReloadDone)
	f3_local11:addElement(f3_local12)
	f3_arg0.missileStatusRightText = f3_local12
	f3_arg0.missileStencilLeft = {}
	f3_arg0.missileContainerLeft = {}
	for f3_local16 = 1, f3_arg1 do
		f3_arg0.missileContainerLeft[f3_local16] = LUI.UIElement.new()
		f3_arg0.missileContainerLeft[f3_local16]:setLeftRight(true, false, -(f3_local2 * f3_local16) + 5 * (f3_local16 - 1), -f3_local2 * (f3_local16 - 1) + 5 * (f3_local16 - 1))
		f3_arg0.missileContainerLeft[f3_local16]:setTopBottom(false, true, -f3_local3 - f3_local4, -f3_local4)
		f3_arg0.missileContainerLeft[f3_local16]:registerEventHandler("reload_done", CoD.ChopperGunnerHUD.MissileReloadDone)
		local f3_local17 = LUI.UIImage.new()
		f3_local17:setLeftRight(true, true, 0, 0)
		f3_local17:setTopBottom(true, true, 0, 0)
		f3_local17:setRGB(CoD.ChopperGunnerHUD.BaseColor.r, CoD.ChopperGunnerHUD.BaseColor.g, CoD.ChopperGunnerHUD.BaseColor.b)
		f3_local17:setImage(f3_local0)
		local f3_local18 = LUI.UIElement.new()
		f3_local18:setLeftRight(true, true, 0, 0)
		f3_local18:setTopBottom(true, true, 0, 0)
		f3_local18:setUseStencil(true)
		f3_arg0.missileStencilLeft[f3_local16] = f3_local18
		local f3_local19 = LUI.UIImage.new()
		f3_local19:setLeftRight(true, true, 0, 0)
		f3_local19:setTopBottom(false, true, -f3_local3, 0)
		f3_local19:setRGB(CoD.ChopperGunnerHUD.BaseColor.r, CoD.ChopperGunnerHUD.BaseColor.g, CoD.ChopperGunnerHUD.BaseColor.b)
		f3_local19:setImage(f3_local1)
		f3_local18:addElement(f3_local19)
		f3_arg0.missileContainerLeft[f3_local16]:addElement(f3_local18)
		f3_arg0.missileContainerLeft[f3_local16]:addElement(f3_local17)
		f3_arg0:addElement(f3_arg0.missileContainerLeft[f3_local16])
	end
	local f3_local13 = LUI.UIElement.new()
	f3_local13:setLeftRight(true, false, -f3_local5, f3_local9 - f3_local5)
	f3_local13:setTopBottom(false, true, -f3_local10 - f3_local6, -f3_local6)
	f3_local13:registerEventHandler("on", CoD.ChopperGunnerHUD.BlinkOn)
	f3_local13:registerEventHandler("off", CoD.ChopperGunnerHUD.BlinkOff)
	f3_arg0:addElement(f3_local13)
	f3_arg0.missileStatusLeftTextContainer = f3_local13
	local f3_local14 = LUI.UIText.new()
	f3_local14:setLeftRight(true, true, 0, 0)
	f3_local14:setTopBottom(false, false, -f3_local7 / 2, f3_local7 / 2)
	f3_local14:setFont(f3_local8)
	f3_local14:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
	f3_local14:setAlpha(0.5)
	f3_local14:setAlignment(LUI.Alignment.Right)
	f3_local14:setText("RDY")
	f3_local14:registerEventHandler("reload_done", CoD.ChopperGunnerHUD.ReloadDone)
	f3_local13:addElement(f3_local14)
	f3_arg0.missileStatusLeftText = f3_local14
	f3_arg0:registerEventHandler("hud_gunner_missile_fire", CoD.ChopperGunnerHUD.UpdateMissiles)
end
function CoD.ChopperGunnerHUD.MissilesOffline(f4_arg0, f4_arg1)
	if not f4_arg1 then
		f4_arg1 = 1
	end
	for f4_local3 = 1, f4_arg1 do
		if f4_arg0.missileContainerRight[f4_local3] then
			f4_arg0.missileContainerRight[f4_local3]:setAlpha(0.5)
		end
		if f4_arg0.missileContainerLeft[f4_local3] then
			f4_arg0.missileContainerLeft[f4_local3]:setAlpha(0.5)
		end
	end
	f4_arg0.missileStatusRightText:setText("----")
	f4_arg0.missileStatusLeftText:setText("----")
end
function CoD.ChopperGunnerHUD.AddMainTurret(f5_arg0)
	local f5_local0 = "Default"
	local f5_local1 = 40
	local f5_local2 = 128
	local f5_local3 = 40
	local f5_local4 = LUI.UIElement.new()
	f5_local4:setLeftRight(false, false, -f5_local2 / 2, f5_local2 / 2)
	f5_local4:setTopBottom(true, false, -f5_local3, CoD.textSize[f5_local0] - f5_local3)
	f5_local4.id = f5_local4.id .. "TopArrowTextContainer"
	f5_local4:registerEventHandler("transition_complete_pulse_low", CoD.ChopperGunnerHUD.OverheatPulseLow)
	f5_local4:registerEventHandler("transition_complete_pulse_high", CoD.ChopperGunnerHUD.OverheatPulseHigh)
	f5_arg0:addElement(f5_local4)
	f5_arg0.topArrowTextContainer = f5_local4
	local f5_local5 = LUI.UIText.new()
	f5_local5:setLeftRight(true, true, 0, 0)
	f5_local5:setTopBottom(true, true, 0, 0)
	f5_local5:setFont(CoD.fonts[f5_local0])
	f5_local5:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
	f5_local5.id = f5_local5.id .. ".TopArrowText"
	f5_local4:addElement(f5_local5)
	f5_arg0.topArrowText = f5_local5
	local f5_local6 = "40MM CANNON"
	f5_local5:setText(f5_local6)
	local f5_local7 = CoD.ChopperGunnerHUD.SliderArrowHeight
	local f5_local8 = CoD.ChopperGunnerHUD.SliderArrowWidth
	local f5_local9 = CoD.ChopperGunnerHUD.OverheatIconWidth
	local f5_local10 = CoD.ChopperGunnerHUD.OverheatIconHeight
	local f5_local11 = -70
	local f5_local12 = LUI.UIElement.new()
	f5_local12:setLeftRight(false, false, -f5_local9 / 2, f5_local9 / 2)
	f5_local12:setTopBottom(true, false, f5_local11, f5_local10 + f5_local11)
	f5_local12:setZRot(-90)
	f5_local12.id = f5_local12.id .. ".CannonLeftContainer"
	f5_arg0:addElement(f5_local12)
	local f5_local13 = LUI.UIImage.new()
	f5_local13:setLeftRight(true, true, 0, 0)
	f5_local13:setTopBottom(true, true, 0, 0)
	f5_local13:setImage(RegisterMaterial("mech_flame_bar"))
	f5_local13.id = f5_local13.id .. ".CannonLeftLine"
	f5_local12:addElement(f5_local13)
	f5_arg0.overheatContainer = f5_local12
	local f5_local14 = LUI.UIImage.new()
	f5_local14:setLeftRight(true, true, 6, -6)
	f5_local14:setTopBottom(false, true, 0, 0)
	f5_local14:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
	f5_local14.id = f5_local14.id .. ".CannonLeftFill"
	f5_local12:addElement(f5_local14)
	f5_arg0.cannonLeftFill = f5_local14
	local f5_local15 = LUI.UIImage.new()
	f5_local15:setLeftRight(false, true, 0, f5_local8)
	f5_local15:setTopBottom(false, true, -f5_local7 / 2, f5_local7 / 2)
	f5_local15:setImage(RegisterMaterial("mech_flame_arrow_flipped"))
	f5_local15.id = f5_local15.id .. ".CannonLeftArrow"
	f5_local12:addElement(f5_local15)
	f5_arg0.cannonLeftArrow = f5_local15
	local f5_local16 = 26
	local f5_local17 = f5_local16
	local f5_local18 = RegisterMaterial("hud_sp_triangle")
	local f5_local19, f5_local20, f5_local21, f5_local22 = GetTextDimensions(f5_local6, CoD.fonts[f5_local0], CoD.textSize[f5_local0])
	local f5_local23 = 16
	local f5_local24 = f5_local21 - f5_local19 + f5_local16 + 20
	local f5_local25 = LUI.UIImage.new()
	f5_local25:setLeftRight(false, false, -f5_local16 / 2 - f5_local24 / 2, f5_local16 / 2 - f5_local24 / 2)
	f5_local25:setTopBottom(true, false, -f5_local17 - f5_local23, -f5_local23)
	f5_local25:setImage(f5_local18)
	f5_local25:setAlpha(0)
	f5_local25.id = f5_local25.id .. ".MainWeaponOverheatImageL"
	f5_local25:registerEventHandler("transition_complete_pulse_low", CoD.ChopperGunnerHUD.OverheatPulseLow)
	f5_local25:registerEventHandler("transition_complete_pulse_high", CoD.ChopperGunnerHUD.OverheatPulseHigh)
	f5_arg0:addElement(f5_local25)
	f5_arg0.mainWeaponOverheatL = f5_local25
	local f5_local26 = LUI.UIImage.new()
	f5_local26:setLeftRight(false, false, -f5_local16 / 2 + f5_local24 / 2, f5_local16 / 2 + f5_local24 / 2)
	f5_local26:setTopBottom(true, false, -f5_local17 - f5_local23, -f5_local23)
	f5_local26:setImage(f5_local18)
	f5_local26:setAlpha(0)
	f5_local26.id = f5_local26.id .. ".MainWeaponOverheatImageR"
	f5_local26:registerEventHandler("transition_complete_pulse_low", CoD.ChopperGunnerHUD.OverheatPulseLow)
	f5_local26:registerEventHandler("transition_complete_pulse_high", CoD.ChopperGunnerHUD.OverheatPulseHigh)
	f5_arg0:addElement(f5_local26)
	f5_arg0.mainWeaponOverheatR = f5_local26
	f5_arg0:registerEventHandler("hud_weapon_cg_heat", CoD.ChopperGunnerHUD.UpdateWeaponHeat)
end
function CoD.ChopperGunnerHUD.DisableOverheatTurret(f6_arg0, f6_arg1)
	if f6_arg0.overheatContainer then
		f6_arg0.overheatContainer:close()
	end
	if f6_arg0.mainWeaponOverheatL then
		f6_arg0.mainWeaponOverheatL:close()
	end
	if f6_arg0.mainWeaponOverheatR then
		f6_arg0.mainWeaponOverheatR:close()
	end
end
function CoD.ChopperGunnerHUD.UpdateWeaponHeat(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.data[1] / 100
	local f7_local1 = f7_arg1.data[2]
	local f7_local2 = CoD.ChopperGunnerHUD.OverheatIconHeight - 1
	local f7_local3 = CoD.ChopperGunnerHUD.SliderArrowHeight
	if f7_arg0.cannonLeftFill then
		f7_arg0.cannonLeftFill:beginAnimation("fill", 50, false, false)
		f7_arg0.cannonLeftFill:setTopBottom(false, true, -f7_local2 * f7_local0, -1)
	end
	if f7_arg0.cannonLeftArrow then
		f7_arg0.cannonLeftArrow:beginAnimation("fill", 50, false, false)
		f7_arg0.cannonLeftArrow:setTopBottom(false, true, -f7_local2 * f7_local0 - f7_local3 / 2, -f7_local2 * f7_local0 + f7_local3 / 2)
	end
	if f7_arg0.mainWeaponOverheatL and f7_arg0.mainWeaponOverheatR and f7_arg0.topArrowText then
		if f7_local1 == 1 and not f7_arg0.mainWeaponOverheatL.overheat then
			f7_arg0.mainWeaponOverheatL.overheat = true
			f7_arg0.mainWeaponOverheatL:beginAnimation("pulse_low")
			f7_arg0.mainWeaponOverheatL:setAlpha(0.2)
			f7_arg0.mainWeaponOverheatR:beginAnimation("pulse_low")
			f7_arg0.mainWeaponOverheatR:setAlpha(0.2)
			f7_arg0.topArrowTextContainer:beginAnimation("pulse_low")
			f7_arg0.topArrowTextContainer:setAlpha(0.2)
			f7_arg0.topArrowText:beginAnimation("red_alert")
			f7_arg0.topArrowText:setRGB(1, 0, 0)
			f7_arg0.cannonLeftFill:beginAnimation("red_alert")
			f7_arg0.cannonLeftFill:setRGB(1, 0, 0)
		elseif f7_local1 == 0 and f7_arg0.mainWeaponOverheatL.overheat == true then
			f7_arg0.mainWeaponOverheatL.overheat = nil
			f7_arg0.mainWeaponOverheatL:beginAnimation("hide")
			f7_arg0.mainWeaponOverheatL:setAlpha(0)
			f7_arg0.mainWeaponOverheatR:beginAnimation("hide")
			f7_arg0.mainWeaponOverheatR:setAlpha(0)
			f7_arg0.topArrowTextContainer:beginAnimation("default")
			f7_arg0.topArrowTextContainer:setAlpha(1)
			f7_arg0.topArrowText:beginAnimation("default", 250)
			f7_arg0.topArrowText:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
			f7_arg0.cannonLeftFill:beginAnimation("default")
			f7_arg0.cannonLeftFill:setTopBottom(false, true, 0, 0)
			f7_arg0.cannonLeftFill:setRGB(CoD.ChopperGunnerHUD.BaseColorBlue.r, CoD.ChopperGunnerHUD.BaseColorBlue.g, CoD.ChopperGunnerHUD.BaseColorBlue.b)
		end
	end
end
function CoD.ChopperGunnerHUD.OverheatPulseHigh(f8_arg0, f8_arg1)
	if f8_arg1.interrupted ~= true then
		f8_arg0:beginAnimation("pulse_low", CoD.ChopperGunnerHUD.PulseTime, true, false)
		f8_arg0:setAlpha(0.2)
	end
end
function CoD.ChopperGunnerHUD.OverheatPulseLow(f9_arg0, f9_arg1)
	if f9_arg1.interrupted ~= true then
		f9_arg0:beginAnimation("pulse_high", CoD.ChopperGunnerHUD.PulseTime, false, true)
		f9_arg0:setAlpha(0.7)
	end
end
function CoD.ChopperGunnerHUD.UpdateMissiles(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg1.data[1]
	if f10_local0 % 2 ~= 0 then
		f10_local0 = math.floor(f10_local0 / 2) + 1
		if f10_arg0.missileStencilRight[f10_local0] then
			f10_arg0.missileStencilRight[f10_local0]:beginAnimation("fired")
			f10_arg0.missileStencilRight[f10_local0]:setTopBottom(false, true, 0, 0)
			f10_arg0.missileStencilRight[f10_local0]:beginAnimation("reload", f10_arg1.data[2], true, true)
			f10_arg0.missileStencilRight[f10_local0]:setTopBottom(true, true, 0, 0)
		end
		if f10_arg0.missileContainerRight[f10_local0] then
			f10_arg0.missileContainerRight[f10_local0]:beginAnimation("fired")
			f10_arg0.missileContainerRight[f10_local0]:setAlpha(0.4)
			f10_arg0.missileContainerRight[f10_local0]:addElement(LUI.UITimer.new(f10_arg1.data[2], "reload_done", true))
		end
		if f10_arg0.missileStatusRightText and not f10_arg0.missileStatusRightText.reloading then
			f10_arg0.missileStatusRightText.reloading = true
			f10_arg0.missileStatusRightText:setText("WAIT")
			f10_arg0.missileStatusRightTextContainer:processEvent({
				name = "on"
			})
			f10_arg0.missileStatusRightTextContainer:addElement(LUI.UITimer.new(f10_arg1.data[2], "reload_done", true))
		end
		if f10_arg0.missileStencilLeft[f10_local0] then
			f10_arg0.missileStencilLeft[f10_local0]:beginAnimation("fired")
			f10_arg0.missileStencilLeft[f10_local0]:setTopBottom(false, true, 0, 0)
			f10_arg0.missileStencilLeft[f10_local0]:beginAnimation("reload", f10_arg1.data[2], true, true)
			f10_arg0.missileStencilLeft[f10_local0]:setTopBottom(true, true, 0, 0)
		end
		if f10_arg0.missileContainerLeft[f10_local0] then
			f10_arg0.missileContainerLeft[f10_local0]:beginAnimation("fired")
			f10_arg0.missileContainerLeft[f10_local0]:setAlpha(0.4)
			f10_arg0.missileContainerLeft[f10_local0]:addElement(LUI.UITimer.new(f10_arg1.data[2], "reload_done", true))
		end
		if f10_arg0.missileStatusLeftText and not f10_arg0.missileStatusLeftText.reloading then
			f10_arg0.missileStatusLeftText.reloading = true
			f10_arg0.missileStatusLeftText:setText("WAIT")
			f10_arg0.missileStatusLeftTextContainer:processEvent({
				name = "on"
			})
			f10_arg0.missileStatusLeftTextContainer:addElement(LUI.UITimer.new(f10_arg1.data[2], "reload_done", true))
		end
	end
end
function CoD.ChopperGunnerHUD.ReloadDone(f11_arg0, f11_arg1)
	f11_arg0:setText("RDY")
	f11_arg0:beginAnimation("on")
	f11_arg0:setAlpha(1)
	f11_arg0.reloading = nil
end
function CoD.ChopperGunnerHUD.MissileReloadDone(f12_arg0, f12_arg1)
	f12_arg0:beginAnimation("reload_done")
	f12_arg0:setAlpha(1)
end
function CoD.ChopperGunnerHUD.BlinkOn(f13_arg0, f13_arg1)
	if f13_arg0.reloading ~= nil then
		f13_arg0:beginAnimation("on")
		f13_arg0:setAlpha(1)
		f13_arg0:addElement(LUI.UITimer.new(250, "off", true))
	end
end
function CoD.ChopperGunnerHUD.BlinkOff(f14_arg0, f14_arg1)
	if f14_arg0.reloading ~= nil then
		f14_arg0:beginAnimation("off")
		f14_arg0:setAlpha(0)
		f14_arg0:addElement(LUI.UITimer.new(250, "on", true))
	end
end
function CoD.ChopperGunnerHUD.UpdateVisibility(f15_arg0, f15_arg1)
	local f15_local0 = f15_arg1.controller
	if UIExpression.IsVisibilityBitSet(f15_local0, CoD.BIT_UI_ACTIVE) == 0 then
		if f15_arg0.visible ~= true then
			f15_arg0:setAlpha(CoD.ChopperGunnerHUD.DefaultAlpha)
			f15_arg0.visible = true
		end
	elseif f15_arg0.visible == true then
		f15_arg0:setAlpha(0)
		f15_arg0.visible = nil
	end
	f15_arg0:dispatchEventToChildren(f15_arg1)
end
