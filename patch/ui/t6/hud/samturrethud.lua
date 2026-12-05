CoD.SamHud = {}
CoD.SamHud.BaseColorOrange = CoD.orange
CoD.SamHud.BaseColor = {}
CoD.SamHud.BaseColor.r = 1
CoD.SamHud.BaseColor.g = 1
CoD.SamHud.BaseColor.b = 1
CoD.SamHud.AlphaEmpty = 1
CoD.SamHud.DefaultAlpha = 1
CoD.SamHud.BracketContainerHeight = 500
CoD.SamHud.BracketContainerWidth = 750
CoD.SamHud.BracketContainerZoom = 75
CoD.SamHud.BracketWidth = 40
CoD.SamHud.TopBarHeight = 64
CoD.SamHud.ArrowHeight = 16
CoD.SamHud.ArrowWidth = CoD.SamHud.ArrowHeight * 2
LUI.createMenu.SamTurretHud = function (f1_arg0)
	local f1_local0 = CoD.Menu.NewSafeAreaFromState("SamTurretHud", f1_arg0)
	CoD.SamHud.BracketMaterial = RegisterMaterial("hud_sam_right")
	CoD.SamHud.MissileKeyLineMaterial = RegisterMaterial("hud_sam_rocketfill")
	CoD.SamHud.MissileFillMaterial = RegisterMaterial("hud_sam_rocketlines")
	CoD.SamHud.GPSMaterial = RegisterMaterial("hud_sam_plane")
	CoD.SamHud.GPSBackgroundMaterial = RegisterMaterial("hud_sam_grid_glow")
	CoD.SamHud.ArrowMaterial = RegisterMaterial("ui_arrow_right")
	CoD.SamHud.GlowMaterial = RegisterMaterial("hud_sam_glow")
	CoD.SamHud.SliderArrow = RegisterMaterial("hud_sam_slider_arrow")
	local f1_local1 = LUI.UIImage.new()
	f1_local1:setLeftRight(false, false, -640, 640)
	f1_local1:setTopBottom(false, false, -360, 360)
	f1_local1:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
	f1_local1:setImage(CoD.SamHud.GlowMaterial)
	f1_local0:addElement(f1_local1)
	local f1_local2 = CoD.SamHud.CreateBracket(f1_local0)
	f1_local0:addElement(f1_local2)
	f1_local0.bracketContainer = f1_local2
	f1_local0:registerEventHandler("hud_missile_fire", CoD.SamHud.UpdateMissiles)
	f1_local0:registerEventHandler("hud_turret_zoom", CoD.SamHud.UpdateZoom)
	f1_local0:registerEventHandler("hud_update_vehicledata", CoD.SamHud.UpdateVehicleData)
	f1_local0:registerEventHandler("hud_update_refresh", CoD.SamHud.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.SamHud.UpdateVisibility)
	return f1_local0
end
function CoD.SamHud.CreateBracket(f2_arg0)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(false, false, -CoD.SamHud.BracketContainerWidth / 2, CoD.SamHud.BracketContainerWidth / 2)
	f2_local0:setTopBottom(false, false, -CoD.SamHud.BracketContainerHeight / 2, CoD.SamHud.BracketContainerHeight / 2)
	CoD.SamHud.AddCompass(f2_local0)
	local f2_local1 = 1
	local f2_local2 = -13
	local f2_local3 = -87
	local f2_local4 = LUI.UIElement.new()
	f2_local4:setLeftRight(false, true, -CoD.SamHud.BracketWidth + f2_local3, f2_local3)
	f2_local4:setTopBottom(true, true, -f2_local2, f2_local2)
	f2_local0:addElement(f2_local4)
	local f2_local5 = LUI.UIImage.new()
	f2_local5:setLeftRight(true, true, 0, 0)
	f2_local5:setTopBottom(true, true, 0, 0)
	f2_local5:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
	f2_local5:setAlpha(f2_local1)
	f2_local5:setImage(CoD.SamHud.BracketMaterial)
	f2_local5:setYRot(180)
	f2_local5:setZRot(180)
	f2_local4:addElement(f2_local5)
	local f2_local6 = CoD.SamHud.BracketWidth / 2 - 2
	local f2_local7 = LUI.UIImage.new()
	f2_local7:setLeftRight(false, true, -CoD.SamHud.ArrowWidth - f2_local6, -f2_local6)
	f2_local7:setTopBottom(false, false, -CoD.SamHud.ArrowHeight / 2, CoD.SamHud.ArrowHeight / 2)
	f2_local7:setRGB(1, 1, 1)
	f2_local7:setImage(CoD.SamHud.SliderArrow)
	f2_local4:addElement(f2_local7)
	f2_local0.rightBarArrow = f2_local7
	local f2_local8 = 25
	local f2_local9 = 90
	local f2_local10 = -80
	local f2_local11 = -13
	f2_arg0.missileStencilRight = {}
	f2_arg0.missileContainerRight = {}
	for f2_local15 = 1, 3 do
		f2_arg0.missileContainerRight[f2_local15] = LUI.UIElement.new()
		f2_arg0.missileContainerRight[f2_local15]:setLeftRight(false, true, f2_local10 + f2_local8 * (f2_local15 - 1) - 5 * (f2_local15 - 1), f2_local10 + f2_local8 * f2_local15 - 5 * (f2_local15 - 1))
		f2_arg0.missileContainerRight[f2_local15]:setTopBottom(false, true, -f2_local11 - f2_local9, -f2_local11)
		f2_arg0.missileContainerRight[f2_local15]:registerEventHandler("reload_done", CoD.SamHud.MissileReloadDone)
		local f2_local16 = LUI.UIImage.new()
		f2_local16:setLeftRight(true, true, 0, 0)
		f2_local16:setTopBottom(true, true, 0, 0)
		f2_local16:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
		f2_local16:setAlpha(CoD.HUDAlphaFull)
		f2_local16:setImage(CoD.SamHud.MissileFillMaterial)
		local f2_local17 = LUI.UIElement.new()
		f2_local17:setLeftRight(true, true, 0, 0)
		f2_local17:setTopBottom(true, true, 0, 0)
		f2_local17:setUseStencil(true)
		f2_arg0.missileStencilRight[f2_local15] = f2_local17
		local f2_local18 = LUI.UIImage.new()
		f2_local18:setLeftRight(true, true, 0, 0)
		f2_local18:setTopBottom(false, true, -f2_local9, 0)
		f2_local18:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
		f2_local18:setImage(CoD.SamHud.MissileKeyLineMaterial)
		f2_local17:addElement(f2_local18)
		f2_arg0.missileContainerRight[f2_local15]:addElement(f2_local17)
		f2_arg0.missileContainerRight[f2_local15]:addElement(f2_local16)
		f2_local0:addElement(f2_arg0.missileContainerRight[f2_local15])
	end
	local f2_local12 = 80
	local f2_local13 = 70
	local f2_local14 = LUI.UIText.new()
	f2_local14:setLeftRight(false, true, -f2_local12, -f2_local12)
	f2_local14:setTopBottom(false, true, -f2_local13 - 20, -f2_local13)
	f2_local14:setRGB(CoD.SamHud.BaseColorOrange.r, CoD.SamHud.BaseColorOrange.g, CoD.SamHud.BaseColorOrange.b)
	f2_local14:setAlpha(0.5)
	f2_local14:setAlignment(LUI.Alignment.Left)
	f2_local14:setText("RDY")
	f2_local14:registerEventHandler("reload_done", CoD.SamHud.ReloadDone)
	f2_local14:registerEventHandler("on", CoD.SamHud.BlinkOn)
	f2_local14:registerEventHandler("off", CoD.SamHud.BlinkOff)
	f2_local0:addElement(f2_local14)
	f2_arg0.missileStatusRightText = f2_local14
	local f2_local15 = -92
	local f2_local16 = LUI.UIElement.new()
	f2_local16:setLeftRight(true, false, -f2_local15, CoD.SamHud.BracketWidth - f2_local15)
	f2_local16:setTopBottom(true, true, -f2_local2, f2_local2)
	f2_local0:addElement(f2_local16)
	local f2_local17 = LUI.UIImage.new()
	f2_local17:setLeftRight(true, true, 0, 0)
	f2_local17:setTopBottom(true, true, 0, 0)
	f2_local17:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
	f2_local17:setAlpha(f2_local1)
	f2_local17:setImage(CoD.SamHud.BracketMaterial)
	f2_local17:setZRot(180)
	f2_local16:addElement(f2_local17)
	local f2_local18 = LUI.UIImage.new()
	f2_local18:setLeftRight(true, false, f2_local6, CoD.SamHud.ArrowWidth + f2_local6)
	f2_local18:setTopBottom(false, false, -CoD.SamHud.ArrowHeight / 2, CoD.SamHud.ArrowHeight / 2)
	f2_local18:setRGB(1, 1, 1)
	f2_local18:setImage(CoD.SamHud.SliderArrow)
	f2_local18:setZRot(180)
	f2_local16:addElement(f2_local18)
	f2_local0.leftBarArrow = f2_local18
	f2_arg0.missileStencilLeft = {}
	f2_arg0.missileContainerLeft = {}
	local f2_local19 = 85
	for f2_local23 = 1, 3 do
		f2_arg0.missileContainerLeft[f2_local23] = LUI.UIElement.new()
		f2_arg0.missileContainerLeft[f2_local23]:setLeftRight(true, false, f2_local19 - f2_local8 * f2_local23 + 5 * (f2_local23 - 1), f2_local19 - f2_local8 * (f2_local23 - 1) + 5 * (f2_local23 - 1))
		f2_arg0.missileContainerLeft[f2_local23]:setTopBottom(false, true, -f2_local11 - f2_local9, -f2_local11)
		f2_arg0.missileContainerLeft[f2_local23]:registerEventHandler("reload_done", CoD.SamHud.MissileReloadDone)
		local f2_local24 = LUI.UIImage.new()
		f2_local24:setLeftRight(true, true, 0, 0)
		f2_local24:setTopBottom(true, true, 0, 0)
		f2_local24:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
		f2_local24:setAlpha(CoD.HUDAlphaFull)
		f2_local24:setImage(CoD.SamHud.MissileFillMaterial)
		local f2_local25 = LUI.UIElement.new()
		f2_local25:setLeftRight(true, true, 0, 0)
		f2_local25:setTopBottom(true, true, 0, 0)
		f2_local25:setUseStencil(true)
		f2_arg0.missileStencilLeft[f2_local23] = f2_local25
		local f2_local26 = LUI.UIImage.new()
		f2_local26:setLeftRight(true, true, 0, 0)
		f2_local26:setTopBottom(false, true, -f2_local9, 0)
		f2_local26:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
		f2_local26:setImage(CoD.SamHud.MissileKeyLineMaterial)
		f2_local25:addElement(f2_local26)
		f2_arg0.missileContainerLeft[f2_local23]:addElement(f2_local25)
		f2_arg0.missileContainerLeft[f2_local23]:addElement(f2_local24)
		f2_local0:addElement(f2_arg0.missileContainerLeft[f2_local23])
	end
	local f2_local20 = LUI.UIText.new()
	f2_local20:setLeftRight(true, false, f2_local12, f2_local12)
	f2_local20:setTopBottom(false, true, -f2_local13 - 20, -f2_local13)
	f2_local20:setRGB(CoD.SamHud.BaseColorOrange.r, CoD.SamHud.BaseColorOrange.g, CoD.SamHud.BaseColorOrange.b)
	f2_local20:setAlpha(0.5)
	f2_local20:setAlignment(LUI.Alignment.Right)
	f2_local20:setText("RDY")
	f2_local20:registerEventHandler("reload_done", CoD.SamHud.ReloadDone)
	f2_local20:registerEventHandler("on", CoD.SamHud.BlinkOn)
	f2_local20:registerEventHandler("off", CoD.SamHud.BlinkOff)
	f2_local0:addElement(f2_local20)
	f2_arg0.missileStatusLeftText = f2_local20
	local f2_local21 = 60
	local f2_local22 = LUI.UIImage.new()
	f2_local22:setLeftRight(true, true, CoD.SamHud.BracketWidth, -CoD.SamHud.BracketWidth)
	f2_local22:setTopBottom(false, true, -f2_local21 - 14, 14)
	f2_local22:setRGB(1, 1, 1)
	f2_local22:setImage(CoD.SamHud.GPSMaterial)
	f2_local22:setShaderVector(0, 40, 2.75, 0, 0)
	f2_local22:setShaderVector(1, 0, 0, 0, 0)
	f2_local22:setShaderVector(2, 0.5, 0.215, 0, 0)
	f2_local0:addElement(f2_local22)
	local f2_local23 = LUI.UIText.new()
	f2_local23:setLeftRight(false, false, 0, 1)
	f2_local23:setTopBottom(false, true, -f2_local13 - (CoD.textSize.Condensed + 5), -f2_local13)
	f2_local23:setRGB(CoD.SamHud.BaseColor.r, CoD.SamHud.BaseColor.g, CoD.SamHud.BaseColor.b)
	f2_local23:setAlpha(0)
	f2_local23:setText("ZOOM X10")
	f2_local0:addElement(f2_local23)
	f2_local0.zoomText = f2_local23
	return f2_local0
end
function CoD.SamHud.AddCompass(f3_arg0)
	local f3_local0 = -CoD.SamHud.TopBarHeight / 4
	local f3_local1 = LUI.UIElement.new()
	f3_local1:setLeftRight(false, false, -234, 234)
	f3_local1:setTopBottom(true, false, f3_local0, f3_local0 + CoD.SamHud.TopBarHeight)
	f3_local1:setAlpha(0.5)
	f3_local1:setImage(RegisterMaterial("hud_sam_compass"))
	f3_local1:setShaderVector(0, 1, -0.5, 0, 0)
	f3_local1:setupHorizontalCompass()
	f3_arg0:addElement(f3_local1)
	local f3_local2 = LUI.UIElement.new()
	f3_local2:setLeftRight(false, false, -234, 234)
	f3_local2:setTopBottom(true, false, f3_local0 + 7, CoD.SamHud.TopBarHeight + f3_local0 + 1)
	f3_arg0:addElement(f3_local2)
	local f3_local3 = LUI.UIImage.new()
	f3_local3:setLeftRight(false, false, -CoD.SamHud.ArrowWidth / 2, CoD.SamHud.ArrowWidth / 2)
	f3_local3:setTopBottom(false, true, -CoD.SamHud.ArrowHeight + 20, 20)
	f3_local3:setRGB(CoD.SamHud.BaseColorOrange.r, CoD.SamHud.BaseColorOrange.g, CoD.SamHud.BaseColorOrange.b)
	f3_local3:setImage(CoD.SamHud.SliderArrow)
	f3_local3:setZRot(90)
	f3_local2:addElement(f3_local3)
end
function CoD.SamHud.UpdateMissiles(f4_arg0, f4_arg1)
	if f4_arg1 ~= nil and f4_arg1.data ~= nil then
		local f4_local0 = f4_arg1.data[1]
		if f4_local0 % 2 ~= 0 then
			f4_local0 = math.floor(f4_local0 / 2) + 1
			if f4_arg0.missileStencilRight[f4_local0] ~= nil then
				f4_arg0.missileStencilRight[f4_local0]:beginAnimation("fired")
				f4_arg0.missileStencilRight[f4_local0]:setTopBottom(false, true, 0, 0)
				f4_arg0.missileStencilRight[f4_local0]:beginAnimation("reload", f4_arg1.data[2], true, true)
				f4_arg0.missileStencilRight[f4_local0]:setTopBottom(true, true, 0, 0)
			end
			if f4_arg0.missileContainerRight[f4_local0] ~= nil then
				f4_arg0.missileContainerRight[f4_local0]:beginAnimation("fired")
				f4_arg0.missileContainerRight[f4_local0]:setAlpha(0.4)
				f4_arg0.missileContainerRight[f4_local0]:addElement(LUI.UITimer.new(f4_arg1.data[2], "reload_done", true))
			end
			if f4_arg0.missileStatusRightText ~= nil and f4_arg0.missileStatusRightText.reloading == nil then
				f4_arg0.missileStatusRightText.reloading = true
				f4_arg0.missileStatusRightText:setText("WAIT")
				f4_arg0.missileStatusRightText:processEvent({
					name = "on"
				})
				f4_arg0.missileStatusRightText:addElement(LUI.UITimer.new(f4_arg1.data[2], "reload_done", true))
			end
		else
			f4_local0 = f4_local0 / 2
			if f4_arg0.missileStencilLeft[f4_local0] ~= nil then
				f4_arg0.missileStencilLeft[f4_local0]:beginAnimation("fired")
				f4_arg0.missileStencilLeft[f4_local0]:setTopBottom(false, true, 0, 0)
				f4_arg0.missileStencilLeft[f4_local0]:beginAnimation("reload", f4_arg1.data[2], true, true)
				f4_arg0.missileStencilLeft[f4_local0]:setTopBottom(true, true, 0, 0)
			end
			if f4_arg0.missileContainerLeft[f4_local0] ~= nil then
				f4_arg0.missileContainerLeft[f4_local0]:beginAnimation("fired")
				f4_arg0.missileContainerLeft[f4_local0]:setAlpha(0.4)
				f4_arg0.missileContainerLeft[f4_local0]:addElement(LUI.UITimer.new(f4_arg1.data[2], "reload_done", true))
			end
			if f4_arg0.missileStatusLeftText ~= nil and f4_arg0.missileStatusLeftText.reloading == nil then
				f4_arg0.missileStatusLeftText.reloading = true
				f4_arg0.missileStatusLeftText:setText("WAIT")
				f4_arg0.missileStatusLeftText:processEvent({
					name = "on"
				})
				f4_arg0.missileStatusLeftText:addElement(LUI.UITimer.new(f4_arg1.data[2], "reload_done", true))
			end
		end
	end
end
function CoD.SamHud.ReloadDone(f5_arg0, f5_arg1)
	f5_arg0:setText("RDY")
	f5_arg0:beginAnimation("on")
	f5_arg0:setAlpha(1)
	f5_arg0.reloading = nil
end
function CoD.SamHud.MissileReloadDone(f6_arg0, f6_arg1)
	f6_arg0:beginAnimation("reload_done")
	f6_arg0:setAlpha(1)
end
function CoD.SamHud.UpdateZoom(f7_arg0, f7_arg1)
	if f7_arg1 ~= nil then
		local f7_local0 = f7_arg0.bracketContainer
		local f7_local1 = f7_local0.zoomText
		if f7_arg1.data[1] == 1 then
			f7_local0:beginAnimation("zoom", 50, true, true)
			f7_local0:setLeftRight(false, false, -CoD.SamHud.BracketContainerWidth / 2 - CoD.SamHud.BracketContainerZoom, CoD.SamHud.BracketContainerWidth / 2 + CoD.SamHud.BracketContainerZoom)
			f7_local1:setAlpha(1)
		elseif f7_arg1.data[1] == 0 then
			f7_local0:beginAnimation("default", 50, true, true)
			f7_local0:setLeftRight(false, false, -CoD.SamHud.BracketContainerWidth / 2, CoD.SamHud.BracketContainerWidth / 2)
			f7_local1:setAlpha(0)
		end
	end
end
function CoD.SamHud.BlinkOn(f8_arg0, f8_arg1)
	if f8_arg0.reloading ~= nil then
		f8_arg0:beginAnimation("on")
		f8_arg0:setAlpha(1)
		f8_arg0:addElement(LUI.UITimer.new(250, "off", true))
	end
end
function CoD.SamHud.BlinkOff(f9_arg0, f9_arg1)
	if f9_arg0.reloading ~= nil then
		f9_arg0:beginAnimation("off")
		f9_arg0:setAlpha(0)
		f9_arg0:addElement(LUI.UITimer.new(250, "on", true))
	end
end
function CoD.SamHud.UpdateVehicleData(f10_arg0, f10_arg1)
	if f10_arg1 ~= nil and f10_arg1.pitch ~= nil then
		if f10_arg0.pitch == nil then
			f10_arg0.pitch = f10_arg1.pitch
		end
		local f10_local0 = (f10_arg1.pitch - f10_arg0.pitch) / 20
		if f10_local0 > 1 then
			f10_local0 = 1
		elseif f10_local0 < -1 then
			f10_local0 = -1
		end
		f10_arg0.pitch = CoD.SamHud.DiffTrack(f10_arg1.pitch, f10_arg0.pitch, 5, 0.1)
		local f10_local1 = CoD.SamHud.BracketContainerHeight / 2 - 60
		local f10_local2 = 40
		local f10_local3 = -46
		local f10_local4 = CoD.SamHud.ScalePitch(f10_local3, f10_local2, -f10_local1, f10_local1, f10_arg1.pitch)
		f10_arg0.bracketContainer.rightBarArrow:beginAnimation("pitch", 50, true, true)
		f10_arg0.bracketContainer.rightBarArrow:setTopBottom(false, false, -CoD.SamHud.ArrowHeight / 2 + f10_local4, CoD.SamHud.ArrowHeight / 2 + f10_local4)
		f10_arg0.bracketContainer.leftBarArrow:beginAnimation("pitch", 50, true, true)
		f10_arg0.bracketContainer.leftBarArrow:setTopBottom(false, false, -CoD.SamHud.ArrowHeight / 2 + f10_local4, CoD.SamHud.ArrowHeight / 2 + f10_local4)
	end
end
function CoD.SamHud.ScalePitch(f11_arg0, f11_arg1, f11_arg2, f11_arg3, f11_arg4)
	if f11_arg4 < f11_arg0 then
		f11_arg4 = f11_arg0
	end
	if f11_arg1 < f11_arg4 then
		f11_arg4 = f11_arg1
	end
	local f11_local0 = f11_arg1 - f11_arg0
	local f11_local1 = (f11_arg4 - f11_arg0) / f11_local0
	local f11_local2 = f11_arg3 - f11_arg2
	return f11_local1 * f11_local2 + f11_arg2
end
function CoD.SamHud.DiffTrack(f12_arg0, f12_arg1, f12_arg2, f12_arg3)
	local f12_local0
	local f12_local1
	f12_local0 = f12_arg0 - f12_arg1
	f12_local1 = f12_arg2 * f12_local0 * f12_arg3
	if math.abs(f12_local0) > 0.001 then
		if math.abs(f12_local0) < math.abs(f12_local1) then
			return f12_arg0
		else
			return f12_arg1 + f12_local1
		end
	end
	return f12_arg0
end
function CoD.SamHud.UpdateVisibility(f13_arg0, f13_arg1)
	local f13_local0 = f13_arg1.controller
	if UIExpression.IsVisibilityBitSet(f13_local0, CoD.BIT_UI_ACTIVE) == 0 then
		if f13_arg0.visible ~= true then
			f13_arg0:setAlpha(CoD.SamHud.DefaultAlpha)
			f13_arg0.visible = true
		end
	elseif f13_arg0.visible == true then
		f13_arg0:setAlpha(0)
		f13_arg0.visible = nil
	end
	f13_arg0:dispatchEventToChildren(f13_arg1)
end
