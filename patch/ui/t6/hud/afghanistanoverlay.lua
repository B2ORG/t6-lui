CoD.AfghanistanOverlay = {}
CoD.AfghanistanOverlay.TargetTextFont = "Default"
CoD.AfghanistanOverlay.TextColor = CoD.visorBlue3
CoD.AfghanistanOverlay.DistanceTextAlpha = 1
function CoD.AfghanistanOverlay.new()
	CoD.AfghanistanOverlay.HindMaterial = RegisterMaterial("hud_afghan_hind")
	CoD.AfghanistanOverlay.TankMaterial = RegisterMaterial("hud_afghan_tank_t62")
	CoD.AfghanistanOverlay.AmmoMaterial = RegisterMaterial("hud_afghan_drop_ammo")
	CoD.AfghanistanOverlay.RPGMaterial = RegisterMaterial("hud_afghan_rpg")
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, true, 0, 0)
	f1_local0.vehicleIconList = {}
	f1_local0:registerEventHandler("hud_afghan_update_ammo", CoD.AfghanistanOverlay.UpdateAmmoDrop)
	f1_local0:registerEventHandler("hud_afghan_update_rpg", CoD.AfghanistanOverlay.UpdateRPG)
	f1_local0:registerEventHandler("hud_afghan_add_vehicle_icon", CoD.AfghanistanOverlay.AddVehicleIcon)
	f1_local0:registerEventHandler("hud_afghan_remove_vehicle_icon", CoD.AfghanistanOverlay.RemoveVehicleIcon)
	return f1_local0
end
function CoD.AfghanistanOverlay.AddIconContainer(f2_arg0, f2_arg1, f2_arg2, f2_arg3)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(false, false, -f2_arg0 / 2, f2_arg0 / 2)
	f2_local0:setTopBottom(false, false, -f2_arg1, 0)
	local f2_local1 = LUI.UIImage.new()
	f2_local1:setLeftRight(true, true, 0, 0)
	f2_local1:setTopBottom(true, true, 0, 0)
	f2_local1:setImage(f2_arg3)
	f2_local0:addElement(f2_local1)
	local f2_local2 = CoD.fonts[CoD.AfghanistanOverlay.TargetTextFont]
	local f2_local3 = CoD.textSize[CoD.AfghanistanOverlay.TargetTextFont]
	f2_local0.distanceText = LUI.UIText.new()
	f2_local0.distanceText:setLeftRight(true, true, 0, 0)
	f2_local0.distanceText:setTopBottom(true, false, f2_arg2, f2_local3 + f2_arg2)
	f2_local0.distanceText:setRGB(CoD.AfghanistanOverlay.TextColor.r, CoD.AfghanistanOverlay.TextColor.g, CoD.AfghanistanOverlay.TextColor.b)
	f2_local0.distanceText:setAlpha(CoD.AfghanistanOverlay.DistanceTextAlpha)
	f2_local0:addElement(f2_local0.distanceText)
	f2_local0.edgePointerContainer = LUI.UIElement.new()
	f2_local0.edgePointerContainer:setLeftRight(true, true, 0, 0)
	f2_local0.edgePointerContainer:setTopBottom(true, true, 0, 0)
	f2_local0:addElement(f2_local0.edgePointerContainer)
	local f2_local4 = 20
	local f2_local5 = f2_local4 * 2
	local f2_local6 = 30
	local f2_local7 = LUI.UIImage.new()
	f2_local7:setLeftRight(false, false, -f2_local4 / 2, f2_local4 / 2)
	f2_local7:setTopBottom(false, true, f2_local6, f2_local5 + f2_local6)
	f2_local7:setImage(RegisterMaterial("hud_monsoon_arrow"))
	f2_local7:setAlpha(0.3)
	f2_local0.edgePointerContainer:addElement(f2_local7)
	return f2_local0
end
function CoD.AfghanistanOverlay.UpdateAmmoDrop(f3_arg0, f3_arg1)
	if not f3_arg1.data then
		if f3_arg0.ammoDropIconContainer then
			f3_arg0.ammoDropIconContainer:close()
			f3_arg0.ammoDropIconContainer = nil
		end
		return
	end
	local f3_local0 = f3_arg1.data[1]
	local f3_local1 = f3_arg1.data[2]
	local f3_local2 = f3_arg1.data[3]
	local f3_local3 = f3_arg1.data[4] or 0
	if not f3_arg0.ammoDropIconContainer then
		local f3_local4 = 50
		local f3_local5 = f3_local4 * 2
		local f3_local6 = -15
		f3_arg0.ammoDropIconContainer = CoD.AfghanistanOverlay.AddIconContainer(f3_local4, f3_local5, f3_local6, CoD.AfghanistanOverlay.AmmoMaterial)
		f3_arg0:addElement(f3_arg0.ammoDropIconContainer)
		f3_arg0.ammoDropIconContainer:registerEventHandler("entity_container_clamped", CoD.AfghanistanOverlay.Clamped)
		f3_arg0.ammoDropIconContainer:registerEventHandler("entity_container_unclamped", CoD.AfghanistanOverlay.Unclamped)
	end
	f3_arg0.ammoDropIconContainer:setupEntityContainer(-1, f3_local0, f3_local1, f3_local2 + f3_local3)
	f3_arg0.ammoDropIconContainer:setEntityContainerClamp(true)
	f3_arg0.ammoDropIconContainer:setEntityContainerScaleClamp(true)
	f3_arg0.ammoDropIconContainer.distanceText:setupDistanceIndicator()
end
function CoD.AfghanistanOverlay.UpdateRPG(f4_arg0, f4_arg1)
	if not f4_arg1.data then
		if f4_arg0.rpgIconContainer then
			f4_arg0.rpgIconContainer:close()
			f4_arg0.rpgIconContainer = nil
		end
		return
	end
	local f4_local0 = f4_arg1.data[1]
	local f4_local1 = f4_arg1.data[2]
	local f4_local2 = f4_arg1.data[3]
	local f4_local3 = f4_arg1.data[4] or 0
	if not f4_arg0.rpgIconContainer then
		local f4_local4 = 100
		local f4_local5 = f4_local4 / 4
		local f4_local6 = 25
		f4_arg0.rpgIconContainer = CoD.AfghanistanOverlay.AddIconContainer(f4_local4, f4_local5, f4_local6, CoD.AfghanistanOverlay.RPGMaterial)
		f4_arg0:addElement(f4_arg0.rpgIconContainer)
		f4_arg0.rpgIconContainer:registerEventHandler("entity_container_clamped", CoD.AfghanistanOverlay.Clamped)
		f4_arg0.rpgIconContainer:registerEventHandler("entity_container_unclamped", CoD.AfghanistanOverlay.Unclamped)
	end
	f4_arg0.rpgIconContainer:setupEntityContainer(-1, f4_local0, f4_local1, f4_local2 + f4_local3)
	f4_arg0.rpgIconContainer:setEntityContainerClamp(true)
	f4_arg0.rpgIconContainer:setEntityContainerScaleClamp(true)
	f4_arg0.rpgIconContainer.distanceText:setupDistanceIndicator()
end
function CoD.AfghanistanOverlay.Clamped(f5_arg0, f5_arg1)
	if f5_arg0.edgePointerContainer then
		f5_arg0.edgePointerContainer:setupEdgePointer(90)
		f5_arg0.distanceText:setAlpha(0)
	end
end
function CoD.AfghanistanOverlay.Unclamped(f6_arg0, f6_arg1)
	if f6_arg0.edgePointerContainer then
		f6_arg0.edgePointerContainer:setupUIElement()
		f6_arg0.edgePointerContainer:setZRot(0)
		f6_arg0.distanceText:setAlpha(CoD.AfghanistanOverlay.DistanceTextAlpha)
	end
end
function CoD.AfghanistanOverlay.AddNewVehiclePOI(f7_arg0, f7_arg1, f7_arg2)
	local f7_local0 = 85
	local f7_local1 = f7_local0 / 2
	local f7_local2 = LUI.UIElement.new()
	f7_local2:setLeftRight(false, false, -f7_local0 / 2, f7_local0 / 2)
	f7_local2:setTopBottom(false, false, -f7_local1, 0)
	local f7_local3 = LUI.UIImage.new()
	f7_local3:setLeftRight(true, true, 0, 0)
	f7_local3:setTopBottom(true, true, 0, 0)
	f7_local3:setImage(f7_arg1)
	f7_local2:addElement(f7_local3)
	local f7_local4 = CoD.fonts[CoD.AfghanistanOverlay.TargetTextFont]
	local f7_local5 = CoD.textSize[CoD.AfghanistanOverlay.TargetTextFont]
	f7_local2.distanceText = LUI.UIText.new()
	f7_local2.distanceText:setLeftRight(true, true, 0, 0)
	f7_local2.distanceText:setTopBottom(true, false, f7_arg2, f7_local5 + f7_arg2)
	f7_local2.distanceText:setRGB(CoD.AfghanistanOverlay.TextColor.r, CoD.AfghanistanOverlay.TextColor.g, CoD.AfghanistanOverlay.TextColor.b)
	f7_local2.distanceText:setAlpha(CoD.AfghanistanOverlay.DistanceTextAlpha)
	f7_local2:addElement(f7_local2.distanceText)
	f7_local2.edgePointerContainer = LUI.UIElement.new()
	f7_local2.edgePointerContainer:setLeftRight(true, true, 0, 0)
	f7_local2.edgePointerContainer:setTopBottom(true, true, 0, 0)
	f7_local2:addElement(f7_local2.edgePointerContainer)
	local f7_local6 = 20
	local f7_local7 = f7_local6 * 2
	local f7_local8 = 0
	local f7_local9 = LUI.UIImage.new()
	f7_local9:setLeftRight(false, false, -f7_local6 / 2, f7_local6 / 2)
	f7_local9:setTopBottom(false, true, f7_local8, f7_local7 + f7_local8)
	f7_local9:setImage(RegisterMaterial("hud_monsoon_arrow"))
	f7_local9:setAlpha(0.3)
	f7_local2.edgePointerContainer:addElement(f7_local9)
	f7_local2:setupEntityContainer(f7_arg0, 0, 0, 100)
	f7_local2:setEntityContainerClamp(true)
	f7_local2:setEntityContainerScaleClamp(true)
	f7_local2.distanceText:setupDistanceIndicator()
	return f7_local2
end
local f0_local0 = 1
local f0_local1 = 2
function CoD.AfghanistanOverlay.AddVehicleIcon(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg1.data[1]
	local f8_local1 = f8_arg1.data[2]
	local f8_local2
	local f8_local3
	if f8_local1 == f0_local0 then
		f8_local2 = CoD.AfghanistanOverlay.HindMaterial
		f8_local3 = -10
	elseif f8_local1 == f0_local1 then
		f8_local2 = CoD.AfghanistanOverlay.TankMaterial
		f8_local3 = -20
	end
	local f8_local4 = CoD.AfghanistanOverlay.AddNewVehiclePOI(f8_local0, f8_local2, f8_local3)
	f8_arg0:addElement(f8_local4)
	f8_local4:registerEventHandler("entity_container_clamped", CoD.AfghanistanOverlay.Clamped)
	f8_local4:registerEventHandler("entity_container_unclamped", CoD.AfghanistanOverlay.Unclamped)
	f8_local4.entityNum = f8_local0
	table.insert(f8_arg0.vehicleIconList, f8_local4)
end
function CoD.AfghanistanOverlay.RemoveVehicleIcon(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.data[1]
	for f9_local4 = 1, #f9_arg0.vehicleIconList do
		if f9_arg0.vehicleIconList[f9_local4].entityNum == f9_local0 then
			f9_arg0.vehicleIconList[f9_local4]:close()
			table.remove(f9_arg0.vehicleIconList, f9_local4)
			return
		end
	end
end
