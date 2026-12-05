require("T6.HUD.SurveillanceOverlayPOI")
CoD.SurveillanceOverlay = {}
CoD.SurveillanceOverlay.MaxHeadshots = 9
CoD.SurveillanceOverlay.Headshots = {}
CoD.SurveillanceOverlay.SmallWindowWidth = 236
CoD.SurveillanceOverlay.SmallWindowHeight = 120
CoD.SurveillanceOverlay.BigWindowWidth = 410
CoD.SurveillanceOverlay.BigWindowHeight = 210
CoD.SurveillanceOverlay.ZoomTextType = "ExtraSmall"
function CoD.SurveillanceOverlay.new()
	CoD.SurveillanceOverlay.ExclamtionMaterial = RegisterMaterial("hud_pak_exclamation")
	CoD.SurveillanceOverlay.MenendezHeadMaterial = RegisterMaterial("hud_pak_menendez")
	CoD.SurveillanceOverlay.DefalcoHeadMaterial = RegisterMaterial("hud_pak_defalco")
	CoD.SurveillanceOverlay.BracketMaterial = RegisterMaterial("hud_pak_photo")
	CoD.SurveillanceOverlay.ScanCircleOutlineMaterial = RegisterMaterial("hud_pak_scan_circle")
	CoD.SurveillanceOverlay.ScanCircleMeterMaterial = RegisterMaterial("hud_pak_scan_circle_meter")
	CoD.SurveillanceOverlay.ScanComplete = RegisterMaterial("hud_pak_scan_complete")
	CoD.SurveillanceOverlay.TargetCircleMaterial = RegisterMaterial("hud_pak_target_circle")
	CoD.SurveillanceOverlay.DotMaterial = RegisterMaterial("hud_haiti_fly_hzn")
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, true, 0, 0)
	f1_local0.id = f1_local0.id .. ".SurveillanceOverlay"
	for f1_local4 = 1, CoD.SurveillanceOverlay.MaxHeadshots do
		local f1_local5 = "hud_pak_head0" .. f1_local4
		CoD.SurveillanceOverlay.Headshots[f1_local4] = RegisterMaterial(f1_local5)
	end
	f1_local0.poiList = {}
	local f1_local1 = CoD.fonts[CoD.SurveillanceOverlay.ZoomTextType]
	local f1_local2 = CoD.textSize[CoD.SurveillanceOverlay.ZoomTextType]
	local f1_local3 = CoD.SurveillanceOverlay.SmallWindowWidth
	local f1_local4 = CoD.SurveillanceOverlay.SmallWindowHeight
	f1_local0.zoomValueText = LUI.UIText.new()
	f1_local0.zoomValueText:setLeftRight(false, false, -f1_local3 / 2, f1_local3 / 2)
	f1_local0.zoomValueText:setTopBottom(false, false, f1_local4 / 2, f1_local2 + f1_local4 / 2)
	f1_local0.zoomValueText:setAlignment(LUI.Alignment.Left)
	f1_local0.zoomValueText:setRGB(CoD.SurveillanceOverlayPOI.ScanColor.r, CoD.SurveillanceOverlayPOI.ScanColor.g, CoD.SurveillanceOverlayPOI.ScanColor.b)
	f1_local0.zoomValueText:setAlpha(0)
	f1_local0.zoomValueText:setText(Engine.Localize("MENU_ZOOM_CAPS") .. " 10X")
	f1_local0:addElement(f1_local0.zoomValueText)
	f1_local0:registerEventHandler("hud_pak_add_poi", CoD.SurveillanceOverlay.AddPOI)
	f1_local0:registerEventHandler("close_enemy_pois", CoD.SurveillanceOverlay.CloseEnemyPOIs)
	f1_local0:registerEventHandler("close_all_pois", CoD.SurveillanceOverlay.CloseAllPOIs)
	f1_local0:registerEventHandler("hud_pak_end_surveillance", CoD.SurveillanceOverlay.EndSurveillance)
	f1_local0:registerEventHandler("hud_pak_rec_visibility", CoD.SurveillanceOverlay.RecordingVisibility)
	f1_local0:registerEventHandler("hud_pak_toggle_zoom", CoD.SurveillanceOverlay.UpdateZoomValue)
	return f1_local0
end
function CoD.SurveillanceOverlay.AddPOI(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.data[1]
	if not f2_local0 then
		return
	end
	local f2_local1
	local f2_local2
	if f2_arg1.data[2] == 1 then
		f2_local1 = true
	elseif f2_arg1.data[2] == 2 then
		f2_local2 = true
	end
	local f2_local3 = CoD.SurveillanceOverlayPOI.new(f2_local0, f2_local1, f2_local2)
	f2_local3:setPriority(50)
	f2_arg0:addElement(f2_local3)
	table.insert(f2_arg0.poiList, f2_local3)
	if f2_arg1.data[3] and f2_arg1.data[3] == 1 then
		f2_arg0:processEvent({
			name = "setup_rec",
			delay = 0
		})
	end
end
function CoD.SurveillanceOverlay.CloseEnemyPOIs(f3_arg0, f3_arg1)
	if f3_arg0.poiList then
		for f3_local3 = 1, #f3_arg0.poiList do
			if not f3_arg0.poiList[f3_local3].isMenendez and not f3_arg0.poiList[f3_local3].isDefalco then
				f3_arg0.poiList[f3_local3]:close()
				f3_arg0.poiList[f3_local3] = nil
			end
		end
	end
end
function CoD.SurveillanceOverlay.CloseAllPOIs(f4_arg0, f4_arg1)
	if f4_arg0.poiList then
		for f4_local3 = 1, #f4_arg0.poiList do
			f4_arg0.poiList[f4_local3]:close()
			f4_arg0.poiList[f4_local3] = nil
		end
	end
end
function CoD.SurveillanceOverlay.EndSurveillance(f5_arg0, f5_arg1)
	f5_arg0:close()
end
function CoD.SurveillanceOverlay.RecordingVisibility(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.data[1]
	local f6_local1 = f6_arg1.data[2] or 100
	if f6_local0 == 0 then
		f6_arg0:beginAnimation("hide", f6_local1)
		f6_arg0:setAlpha(0)
		f6_arg0.zoomValueText:setAlpha(0)
	elseif f6_local0 == 1 then
		f6_arg0:beginAnimation("show", f6_local1)
		f6_arg0:setAlpha(1)
		f6_arg0.zoomValueText:setAlpha(1)
	end
end
function CoD.SurveillanceOverlay.UpdateZoomValue(f7_arg0, f7_arg1)
	local f7_local0 = CoD.SurveillanceOverlay.SmallWindowWidth
	local f7_local1 = CoD.SurveillanceOverlay.SmallWindowHeight
	local f7_local2 = CoD.textSize[CoD.SurveillanceOverlay.ZoomTextType]
	local f7_local3 = f7_arg1.data[1] ~= 0 and true or false
	if f7_local3 == true then
		f7_local0 = CoD.SurveillanceOverlay.BigWindowWidth
		f7_local1 = CoD.SurveillanceOverlay.BigWindowHeight
	end
	if f7_arg0.zoomValueText then
		f7_arg0.zoomValueText:setLeftRight(false, false, -f7_local0 / 2, f7_local0 / 2)
		f7_arg0.zoomValueText:setTopBottom(false, false, f7_local1 / 2, f7_local2 + f7_local1 / 2)
		if f7_local3 == true then
			f7_arg0.zoomValueText:setText(Engine.Localize("MENU_ZOOM_CAPS") .. " 20X")
		else
			f7_arg0.zoomValueText:setText(Engine.Localize("MENU_ZOOM_CAPS") .. " 10X")
		end
	end
end
