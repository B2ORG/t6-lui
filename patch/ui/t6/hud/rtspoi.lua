CoD.RTSPOI = {}
CoD.RTSPOI.FontName = "Default"
CoD.RTSPOI.SecureMaterialName = "hud_rts_secure"
CoD.RTSPOI.CircleSize = 40
CoD.RTSPOI.ArrowMaterialNameGreen = "waypoint_circle_arrow_green"
CoD.RTSPOI.ArrowMaterialNameYellow = "waypoint_circle_arrow_yellow"
function CoD.RTSPOI.new(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0
	if f1_arg2 then
		f1_local0 = LUI.UIElement.new({
			leftAnchor = false,
			rightAnchor = false,
			left = -CoD.RTSPOI.CircleSize / 2,
			right = CoD.RTSPOI.CircleSize / 2,
			topAnchor = false,
			bottomAnchor = false,
			top = -20 - CoD.textSize[CoD.RTSPOI.FontName],
			bottom = CoD.RTSPOI.CircleSize / 2
		})
		f1_local0:setupEntityContainer(f1_arg0, 0, 0, 30)
		f1_local0:setEntityContainerClamp(true)
		f1_local0:setEntityContainerFadeWhenTargeted(true)
		f1_local0.attachedToEntity = true
		f1_local0.alphaContainer = LUI.UIElement.new()
		f1_local0.alphaContainer:setLeftRight(true, true, 0, 0)
		f1_local0.alphaContainer:setTopBottom(true, true, 0, 0)
		f1_local0:addElement(f1_local0.alphaContainer)
		local f1_local1 = LUI.UIElement.new()
		f1_local1:setLeftRight(true, true, 0, 0)
		f1_local1:setTopBottom(true, true, 0, 0)
		f1_local0.alphaContainer:addElement(f1_local1)
		f1_local0.edgePointerContainer = f1_local1
		local f1_local2 = LUI.UIImage.new()
		f1_local2:setLeftRight(false, false, -CoD.RTSPOI.CircleSize / 3, CoD.RTSPOI.CircleSize / 3)
		f1_local2:setTopBottom(false, true, -CoD.RTSPOI.CircleSize / 2 + 3, -CoD.RTSPOI.CircleSize / 2 + CoD.RTSPOI.CircleSize * 2 / 3 + 3)
		f1_local2:setAlpha(0)
		f1_local1:addElement(f1_local2)
		f1_local0.arrowImage = f1_local2
		f1_local0:registerEventHandler("entity_container_clamped", CoD.RTSPOI.Clamped)
		f1_local0:registerEventHandler("entity_container_unclamped", CoD.RTSPOI.Unclamped)
	else
		local f1_local1, f1_local2 = Engine.GetUserSafeArea()
		local f1_local3 = 50
		local f1_local4 = -110
		local f1_local5 = f1_local3 + (CoD.RTSPOI.CircleSize + 25) * (f1_arg1 - 1)
		f1_local0 = LUI.UIElement.new({
			leftAnchor = false,
			rightAnchor = false,
			left = -f1_local1 / 2 + f1_local5,
			right = -f1_local1 / 2 + f1_local5 + CoD.RTSPOI.CircleSize,
			topAnchor = false,
			bottomAnchor = false,
			top = f1_local4,
			bottom = f1_local4 + CoD.RTSPOI.CircleSize
		})
	end
	f1_local0.entityNum = f1_arg0
	f1_local0.poiNumber = f1_arg1
	f1_local0.changePulse = CoD.RTSPOI.ChangePulse
	f1_local0:registerEventHandler("rts_captured_poi", CoD.RTSPOI.Captured)
	f1_local0:registerEventHandler("rts_protect_poi", CoD.RTSPOI.Defend)
	f1_local0:registerEventHandler("rts_rescue_poi", CoD.RTSPOI.Rescue)
	f1_local0:registerEventHandler("rts_destroy_poi", CoD.RTSPOI.Destroy)
	f1_local0:registerEventHandler("rts_secure_poi", CoD.RTSPOI.Secure)
	f1_local0:registerEventHandler("rts_defend_poi", CoD.RTSPOI.Defend)
	f1_local0:registerEventHandler("rts_guard_poi", CoD.RTSPOI.Guard)
	f1_local0:registerEventHandler("rts_search_poi", CoD.RTSPOI.Search)
	f1_local0:registerEventHandler("rts_del_poi", CoD.RTSPOI.Remove)
	f1_local0:registerEventHandler("rts_update_pos_poi", CoD.RTSPOI.UpdatePosition)
	f1_local0:registerEventHandler("rts_hide_poi", CoD.RTSPOI.Hide)
	f1_local0:registerEventHandler("rts_unhide_poi", CoD.RTSPOI.Unhide)
	f1_local0:registerEventHandler("rts_pulse_poi", CoD.RTSPOI.Pulse)
	return f1_local0
end
function CoD.RTSPOI.Clamped(f2_arg0, f2_arg1)
	if f2_arg0.edgePointerContainer then
		f2_arg0.edgePointerContainer:setupEdgePointer(90)
	end
end
function CoD.RTSPOI.Unclamped(f3_arg0, f3_arg1)
	if f3_arg0.edgePointerContainer then
		f3_arg0.edgePointerContainer:setupUIElement()
		f3_arg0.edgePointerContainer:setZRot(0)
	end
end
function CoD.RTSPOI.Captured(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg1.data[1]
	if f4_arg0.entityNum ~= f4_local0 then
		return
	end
	if f4_arg0.image then
		f4_arg0.image:close()
		f4_arg0.image = nil
	end
	if f4_arg0.text then
		f4_arg0.text:close()
		f4_arg0.text = nil
	end
	if f4_arg0.distanceText then
		f4_arg0.distanceText:close()
		f4_arg0.distanceText = nil
	end
	if f4_arg0.progressBar then
		f4_arg0.progressBar:close()
		f4_arg0.progressBar = nil
	end
	if f4_arg0.edgePointerContainer then
		f4_arg0.edgePointerContainer:close()
		f4_arg0.edgePointerContainer = nil
	end
end
function CoD.RTSPOI.Remove(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.data[1]
	if f5_arg0.entityNum ~= f5_local0 then
		return
	end
	if f5_arg0.image then
		f5_arg0.image:close()
		f5_arg0.image = nil
	end
	if f5_arg0.text then
		f5_arg0.text:close()
		f5_arg0.text = nil
	end
	if f5_arg0.distanceText then
		f5_arg0.distanceText:close()
		f5_arg0.distanceText = nil
	end
	if f5_arg0.progressBar then
		f5_arg0.progressBar:close()
		f5_arg0.progressBar = nil
	end
	if f5_arg0.edgePointerContainer then
		f5_arg0.edgePointerContainer:close()
		f5_arg0.edgePointerContainer = nil
	end
end
function CoD.RTSPOI.Destroy(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.data[1]
	if f6_arg0.entityNum ~= f6_local0 then
		return
	end
	if f6_arg0.poiNumber == 0 and f6_arg1.data[2] then
		f6_arg0.poiNumber = f6_arg1.data[2]
	end
	if f6_arg0.arrowImage then
		f6_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameYellow))
		f6_arg0.arrowImage:setAlpha(1)
	end
	CoD.RTSPOI.SetImage(f6_arg0, CoD.RTSPOI.GetMaterialName("waypoint_destroy_", f6_arg0.poiNumber))
	if not f6_arg0.progressBar then
		local f6_local1 = CoD.RTSPOI.CircleSize
		f6_arg0.progressBar = LUI.UIElement.new()
		f6_arg0.progressBar:setLeftRight(false, false, -f6_local1 / 2, f6_local1 / 2)
		f6_arg0.progressBar:setTopBottom(false, false, -f6_local1 / 2, f6_local1 / 2)
		f6_arg0.alphaContainer:addElement(f6_arg0.progressBar)
		local f6_local2 = LUI.UIImage.new()
		f6_local2:setLeftRight(true, true, 0, 0)
		f6_local2:setTopBottom(true, true, 0, 0)
		f6_local2:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f6_local2:setRGB(0, 0, 0)
		f6_local2:setAlpha(0.25)
		f6_local2:setShaderVector(0, 1, 0, 0, 0)
		f6_arg0.progressBar:addElement(f6_local2)
		f6_arg0.progressBackground = f6_local2
		local f6_local3 = LUI.UIElement.new()
		f6_local3:setLeftRight(true, true, 0, 0)
		f6_local3:setTopBottom(true, true, 0, 0)
		f6_local3:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f6_local3:setupRTSPOIBar(f6_local0)
		f6_arg0.progressBar:addElement(f6_local3)
		f6_arg0.progressMeter = f6_local3
	end
	local f6_local1 = f6_arg1.data[3]
	local f6_local2 = f6_arg1.data[4]
	local f6_local3 = f6_arg1.data[5]
	if f6_local1 and f6_local2 and f6_local3 then
		f6_arg0:setupEntityContainer(f6_local0, f6_local1, f6_local2, f6_local3)
	end
end
function CoD.RTSPOI.Secure(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.data[1]
	if f7_arg0.entityNum ~= f7_local0 then
		return
	end
	if f7_arg0.arrowImage then
		f7_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameYellow))
		f7_arg0.arrowImage:setAlpha(1)
	end
	CoD.RTSPOI.SetImage(f7_arg0, CoD.RTSPOI.GetMaterialName("waypoint_capture_", f7_arg0.poiNumber))
	if not f7_arg0.progressBar then
		local f7_local1 = CoD.RTSPOI.CircleSize
		f7_arg0.progressBar = LUI.UIElement.new()
		f7_arg0.progressBar:setLeftRight(false, false, -f7_local1 / 2, f7_local1 / 2)
		f7_arg0.progressBar:setTopBottom(false, false, -f7_local1 / 2, f7_local1 / 2)
		f7_arg0.alphaContainer:addElement(f7_arg0.progressBar)
		local f7_local2 = LUI.UIImage.new()
		f7_local2:setLeftRight(true, true, 0, 0)
		f7_local2:setTopBottom(true, true, 0, 0)
		f7_local2:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f7_local2:setRGB(0, 0, 0)
		f7_local2:setAlpha(0.25)
		f7_local2:setShaderVector(0, 1, 0, 0, 0)
		f7_arg0.progressBar:addElement(f7_local2)
		f7_arg0.progressBackground = f7_local2
		local f7_local3 = LUI.UIElement.new()
		f7_local3:setLeftRight(true, true, 0, 0)
		f7_local3:setTopBottom(true, true, 0, 0)
		f7_local3:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f7_local3:setupRTSPOIBar(f7_local0)
		f7_arg0.progressBar:addElement(f7_local3)
		f7_arg0.progressMeter = f7_local3
	end
end
function CoD.RTSPOI.Search(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg1.data[1]
	if f8_arg0.entityNum ~= f8_local0 then
		return
	end
	if f8_arg0.arrowImage then
		f8_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameYellow))
		f8_arg0.arrowImage:setAlpha(1)
	end
	CoD.RTSPOI.SetImage(f8_arg0, "waypoint_search")
end
function CoD.RTSPOI.Defend(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.data[1]
	if f9_arg0.entityNum ~= f9_local0 then
		return
	end
	if f9_arg0.arrowImage then
		f9_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameGreen))
		f9_arg0.arrowImage:setAlpha(1)
	end
	if f9_arg0.poiNumber == 0 and f9_arg1.data[2] then
		f9_arg0.poiNumber = f9_arg1.data[2]
	end
	CoD.RTSPOI.SetImage(f9_arg0, CoD.RTSPOI.GetMaterialName("waypoint_defend_", f9_arg0.poiNumber))
	if not f9_arg0.progressBar then
		local f9_local1 = CoD.RTSPOI.CircleSize
		f9_arg0.progressBar = LUI.UIElement.new()
		f9_arg0.progressBar:setLeftRight(false, false, -f9_local1 / 2, f9_local1 / 2)
		f9_arg0.progressBar:setTopBottom(false, false, -f9_local1 / 2, f9_local1 / 2)
		f9_arg0.alphaContainer:addElement(f9_arg0.progressBar)
		local f9_local2 = LUI.UIImage.new()
		f9_local2:setLeftRight(true, true, 0, 0)
		f9_local2:setTopBottom(true, true, 0, 0)
		f9_local2:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f9_local2:setRGB(0, 0, 0)
		f9_local2:setAlpha(0.25)
		f9_local2:setShaderVector(0, 1, 0, 0, 0)
		f9_arg0.progressBar:addElement(f9_local2)
		f9_arg0.progressBackground = f9_local2
		local f9_local3 = LUI.UIElement.new()
		f9_local3:setLeftRight(true, true, 0, 0)
		f9_local3:setTopBottom(true, true, 0, 0)
		f9_local3:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f9_local3:setupRTSPOIBar(f9_local0)
		f9_arg0.progressBar:addElement(f9_local3)
		f9_arg0.progressMeter = f9_local3
	end
end
function CoD.RTSPOI.Guard(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg1.data[1]
	if f10_arg0.entityNum ~= f10_local0 then
		return
	end
	if f10_arg0.arrowImage then
		f10_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameGreen))
		f10_arg0.arrowImage:setAlpha(1)
	end
	CoD.RTSPOI.SetImage(f10_arg0, "waypoint_defend")
	if not f10_arg0.progressBar then
		local f10_local1 = CoD.RTSPOI.CircleSize
		f10_arg0.progressBar = LUI.UIElement.new()
		f10_arg0.progressBar:setLeftRight(false, false, -f10_local1 / 2, f10_local1 / 2)
		f10_arg0.progressBar:setTopBottom(false, false, -f10_local1 / 2, f10_local1 / 2)
		f10_arg0.alphaContainer:addElement(f10_arg0.progressBar)
		local f10_local2 = LUI.UIImage.new()
		f10_local2:setLeftRight(true, true, 0, 0)
		f10_local2:setTopBottom(true, true, 0, 0)
		f10_local2:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f10_local2:setRGB(0, 0, 0)
		f10_local2:setAlpha(0.25)
		f10_local2:setShaderVector(0, 1, 0, 0, 0)
		f10_arg0.progressBar:addElement(f10_local2)
		f10_arg0.progressBackground = f10_local2
		local f10_local3 = LUI.UIElement.new()
		f10_local3:setLeftRight(true, true, 0, 0)
		f10_local3:setTopBottom(true, true, 0, 0)
		f10_local3:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f10_local3:setupRTSPOIBar(f10_local0)
		f10_arg0.progressBar:addElement(f10_local3)
		f10_arg0.progressMeter = f10_local3
	end
end
function CoD.RTSPOI.Rescue(f11_arg0, f11_arg1)
	local f11_local0 = f11_arg1.data[1]
	if f11_arg0.entityNum ~= f11_local0 then
		return
	end
	if f11_arg0.arrowImage then
		f11_arg0.arrowImage:setImage(RegisterMaterial(CoD.RTSPOI.ArrowMaterialNameGreen))
		f11_arg0.arrowImage:setAlpha(1)
	end
	CoD.RTSPOI.SetImage(f11_arg0, "waypoint_secure")
	if not f11_arg0.progressBar then
		local f11_local1 = CoD.RTSPOI.CircleSize
		f11_arg0.progressBar = LUI.UIElement.new()
		f11_arg0.progressBar:setLeftRight(false, false, -f11_local1 / 2, f11_local1 / 2)
		f11_arg0.progressBar:setTopBottom(false, false, -f11_local1 / 2, f11_local1 / 2)
		f11_arg0.alphaContainer:addElement(f11_arg0.progressBar)
		local f11_local2 = LUI.UIImage.new()
		f11_local2:setLeftRight(true, true, 0, 0)
		f11_local2:setTopBottom(true, true, 0, 0)
		f11_local2:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f11_local2:setRGB(0, 0, 0)
		f11_local2:setAlpha(0.25)
		f11_local2:setShaderVector(0, 1, 0, 0, 0)
		f11_arg0.progressBar:addElement(f11_local2)
		f11_arg0.progressBackground = f11_local2
		local f11_local3 = LUI.UIElement.new()
		f11_local3:setLeftRight(true, true, 0, 0)
		f11_local3:setTopBottom(true, true, 0, 0)
		f11_local3:setImage(RegisterMaterial("hud_objective_circle_meter"))
		f11_local3:setupRTSPOIBar(f11_local0)
		f11_arg0.progressBar:addElement(f11_local3)
		f11_arg0.progressMeter = f11_local3
	end
end
function CoD.RTSPOI.SetImage(f12_arg0, f12_arg1)
	if not f12_arg0.image then
		local f12_local0 = CoD.RTSPOI.CircleSize - 4
		f12_arg0.image = LUI.UIImage.new()
		f12_arg0.image:setLeftRight(false, false, -f12_local0 / 2, f12_local0 / 2)
		f12_arg0.image:setTopBottom(false, false, -f12_local0 / 2, f12_local0 / 2)
		f12_arg0.image.id = f12_arg0.image.id .. ".RTSPOI.Image"
		f12_arg0.alphaContainer:addElement(f12_arg0.image)
	end
	f12_arg0.image:setImage(RegisterMaterial(f12_arg1))
end
function CoD.RTSPOI.UpdatePosition(f13_arg0, f13_arg1)
	local f13_local0 = f13_arg1.data[1]
	local f13_local1 = f13_arg1.data[2]
	local f13_local2 = f13_arg1.data[3]
	local f13_local3 = f13_arg1.data[4]
	if f13_arg0.entityNum ~= f13_local0 then
		return
	end
	if f13_local1 and f13_local2 and f13_local3 then
		f13_arg0:setupEntityContainer(f13_local0, f13_local1, f13_local2, f13_local3)
	end
end
function CoD.RTSPOI.Hide(f14_arg0, f14_arg1)
	local f14_local0 = f14_arg1.data[1]
	if f14_arg0.alphaContainer == nil or f14_arg0.entityNum ~= f14_local0 then
		return
	end
	if f14_arg0.isPulsing then
		f14_arg0:changePulse(false)
	end
	f14_arg0.hidden = true
	f14_arg0.alphaContainer:setAlpha(0)
end
function CoD.RTSPOI.Unhide(f15_arg0, f15_arg1)
	local f15_local0 = f15_arg1.data[1]
	if f15_arg0.alphaContainer == nil or f15_arg0.entityNum ~= f15_local0 then
		return
	end
	if f15_arg0.isPulsing then
		f15_arg0:changePulse(true)
	end
	f15_arg0.hidden = false
	f15_arg0.alphaContainer:setAlpha(1)
end
function CoD.RTSPOI.Pulse(f16_arg0, f16_arg1)
	local f16_local0 = f16_arg1.data[1]
	if f16_arg0.entityNum ~= f16_local0 then
		return
	end
	local f16_local1 = f16_arg1.data[2] == 1
	if not f16_arg0.isPulsing and f16_local1 then
		if not f16_arg0.hidden then
			f16_arg0:changePulse(true)
		end
		f16_arg0.isPulsing = true
	elseif f16_arg0.isPulsing and not f16_local1 then
		if not f16_arg0.hidden then
			f16_arg0:changePulse(false)
		end
		f16_arg0.isPulsing = false
	end
end
local function f0_local0__X_a_5_u_d_m(f17_arg0, f17_arg1)
	f17_arg0:beginAnimation("turn_red", f17_arg1)
	f17_arg0:setRGB(1, 0, 0)
end
local function f0_local1__e_i_w_e_Z_n_Z(f18_arg0, f18_arg1)
	f18_arg0:beginAnimation("turn_black", f18_arg1)
	f18_arg0:setRGB(0, 0, 0)
end
local function f0_local2__0_b_y_b_x_g_w(f19_arg0, f19_arg1)
	f19_arg0:beginAnimation("turn_white", f19_arg1)
	f19_arg0:setRGB(1, 1, 1)
end
function CoD.RTSPOI.ChangePulse(f20_arg0, f20_arg1)
	if not f20_arg0.isPulsing and f20_arg1 then
		local f20_local0 = 400
		f20_arg0.progressBackground:alternateStates(0, f0_local0__X_a_5_u_d_m, f0_local1__e_i_w_e_Z_n_Z, f20_local0, f20_local0)
		f20_arg0.progressMeter:alternateStates(0, f0_local0__X_a_5_u_d_m, f0_local2__0_b_y_b_x_g_w, f20_local0, f20_local0)
	elseif f20_arg0.isPulsing and not f20_arg1 then
		f20_arg0.progressBackground:closeStateAlternator()
		f20_arg0.progressMeter:closeStateAlternator()
	end
end
function CoD.RTSPOI.GetMaterialName(f21_arg0, f21_arg1)
	if f21_arg0 == nil then
		return ""
	end
	local f21_local0 = ""
	if f21_arg1 == 1 then
		f21_local0 = "a"
	elseif f21_arg1 == 2 then
		f21_local0 = "b"
	elseif f21_arg1 == 3 then
		f21_local0 = "c"
	elseif f21_arg1 == 4 then
		f21_local0 = "d"
	else
		DebugPrint("LUA Warning: received unknown poiNumber in CoD.RTSPOI.GetMaterialName")
	end
	return f21_arg0 .. f21_local0
end
