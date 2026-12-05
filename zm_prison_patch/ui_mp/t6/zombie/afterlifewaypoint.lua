CoD.AfterlifeWaypoint = {}
CoD.AfterlifeWaypoint.IconAlpha = 0.5
CoD.AfterlifeWaypoint.IconRatio = 2
CoD.AfterlifeWaypoint.IconWidth = 40
CoD.AfterlifeWaypoint.IconHeight = CoD.AfterlifeWaypoint.IconWidth / CoD.AfterlifeWaypoint.IconRatio
CoD.AfterlifeWaypoint.PULSE_DURATION = 3000
CoD.AfterlifeWaypoint.ICON_STATE_CLEAR = 0
CoD.AfterlifeWaypoint.ReviveMaterialName = "waypoint_revive_afterlife"
CoD.AfterlifeWaypoint.ArrowMaterialName = "waypoint_afterlife_blue_arrow"
function CoD.AfterlifeWaypoint.RegisterMaterials()
	if not CoD.AfterlifeWaypoint.ReviveIconMaterial then
		CoD.AfterlifeWaypoint.ReviveIconMaterial = RegisterMaterial(CoD.AfterlifeWaypoint.ReviveMaterialName)
	end
	if not CoD.AfterlifeWaypoint.ArrowMaterial then
		CoD.AfterlifeWaypoint.ArrowMaterial = RegisterMaterial(CoD.AfterlifeWaypoint.ArrowMaterialName)
	end
end
function CoD.AfterlifeWaypoint.new(f2_arg0)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(false, false, -CoD.AfterlifeWaypoint.IconWidth / 2, CoD.AfterlifeWaypoint.IconWidth / 2)
	f2_local0:setTopBottom(false, false, -CoD.AfterlifeWaypoint.IconHeight / 2, CoD.AfterlifeWaypoint.IconHeight / 2)
	f2_local0:setupEntityContainer(f2_arg0, 0, 0, 50)
	f2_local0:setEntityContainerScale(false)
	f2_local0:setEntityContainerClamp(true)
	local f2_local1 = LUI.UIElement.new()
	f2_local1:setLeftRight(true, true, 0, 0)
	f2_local1:setTopBottom(true, true, 0, 0)
	f2_local0:addElement(f2_local1)
	f2_local0.alphaController = f2_local1
	local f2_local2 = LUI.UIImage.new()
	f2_local2:setLeftRight(true, true, 0, 0)
	f2_local2:setTopBottom(true, true, 0, 0)
	f2_local2:setImage(CoD.AfterlifeWaypoint.ReviveIconMaterial)
	f2_local1:addElement(f2_local2)
	f2_local0.mainImage = f2_local2
	local f2_local3 = LUI.UIElement.new()
	f2_local3:setLeftRight(true, true, 0, 0)
	f2_local3:setTopBottom(true, true, 0, 0)
	f2_local1:addElement(f2_local3)
	f2_local0.edgePointerContainer = f2_local3
	local f2_local4 = LUI.UIImage.new()
	f2_local4:setLeftRight(false, false, -10, 10)
	f2_local4:setTopBottom(false, true, 10, 20)
	f2_local4:setImage(CoD.AfterlifeWaypoint.ArrowMaterial)
	f2_local3:addElement(f2_local4)
	f2_local0.arrowImage = f2_local4
	f2_local0:registerEventHandler("entity_container_clamped", CoD.AfterlifeWaypoint.Clamped)
	f2_local0:registerEventHandler("entity_container_unclamped", CoD.AfterlifeWaypoint.Unclamped)
	return f2_local0
end
function CoD.AfterlifeWaypoint.Clamped(f3_arg0, f3_arg1)
	if f3_arg0.edgePointerContainer then
		f3_arg0.edgePointerContainer:setupEdgePointer(90)
	end
end
function CoD.AfterlifeWaypoint.Unclamped(f4_arg0, f4_arg1)
	if f4_arg0.edgePointerContainer then
		f4_arg0.edgePointerContainer:setupUIElement()
		f4_arg0.edgePointerContainer:setZRot(0)
	end
end
