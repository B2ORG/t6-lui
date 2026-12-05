CoD.VisorHud = {}
CoD.VisorHud.VisorDefaultAlpha = 0.7
CoD.VisorHud.VisorTextDefaultAlpha = 0.25
CoD.VisorHud.FontName = "Big"
CoD.VisorHud.Margin = 20
function CoD.VisorHud.new()
	local f1_local0 = RegisterMaterial("menu_visor_grid_top")
	local f1_local1 = RegisterMaterial("menu_visor_grid_bottom")
	local f1_local2 = RegisterMaterial("menu_visor_grid_left")
	local f1_local3 = RegisterMaterial("menu_visor_grid_right")
	local f1_local4 = LUI.UIElement.new()
	f1_local4:setLeftRight(true, true, 0, 0)
	f1_local4:setTopBottom(true, true, 0, 0)
	f1_local4.id = f1_local4.id .. ".VisorHud"
	local f1_local5 = 1280 + 2 * CoD.VisorHud.Margin
	local f1_local6 = 159 + CoD.VisorHud.Margin
	local f1_local7 = LUI.UIImage.new()
	f1_local7:setLeftRight(false, false, -f1_local5 / 2, f1_local5 / 2)
	f1_local7:setTopBottom(true, false, -CoD.VisorHud.Margin, -CoD.VisorHud.Margin + f1_local6)
	f1_local7:setImage(f1_local0)
	f1_local7:setAlpha(CoD.VisorHud.VisorDefaultAlpha)
	f1_local7.id = f1_local7.id .. ".VisorImageTop"
	f1_local4:addElement(f1_local7)
	local f1_local8 = LUI.UIImage.new()
	f1_local8:setLeftRight(false, false, -f1_local5 / 2, f1_local5 / 2)
	f1_local8:setTopBottom(false, true, CoD.VisorHud.Margin - f1_local6, CoD.VisorHud.Margin)
	f1_local8:setImage(f1_local1)
	f1_local8:setAlpha(CoD.VisorHud.VisorDefaultAlpha)
	f1_local8.id = f1_local8.id .. ".VisorImageBottom"
	f1_local4:addElement(f1_local8)
	local f1_local9 = 107 + CoD.VisorHud.Margin
	local f1_local10 = 402
	local f1_local11 = LUI.UIImage.new()
	f1_local11:setLeftRight(true, false, -CoD.VisorHud.Margin, -CoD.VisorHud.Margin + f1_local9)
	f1_local11:setTopBottom(false, false, -f1_local10 / 2, f1_local10 / 2)
	f1_local11:setImage(f1_local2)
	f1_local11:setAlpha(CoD.VisorHud.VisorDefaultAlpha)
	f1_local11.id = f1_local11.id .. ".VisorImageLeft"
	f1_local4:addElement(f1_local11)
	local f1_local12 = LUI.UIImage.new()
	f1_local12:setLeftRight(false, true, CoD.VisorHud.Margin - f1_local9, CoD.VisorHud.Margin)
	f1_local12:setTopBottom(false, false, -f1_local10 / 2, f1_local10 / 2)
	f1_local12:setImage(f1_local3)
	f1_local12:setAlpha(CoD.VisorHud.VisorDefaultAlpha)
	f1_local12.id = f1_local12.id .. ".VisorImageRight"
	f1_local4:addElement(f1_local12)
	local f1_local13 = LUI.UIText.new()
	f1_local13:setLeftRight(true, true, 0, 0)
	f1_local13:setTopBottom(true, false, 0, CoD.textSize[CoD.VisorHud.FontName])
	f1_local13:setAlpha(CoD.VisorHud.VisorTextDefaultAlpha)
	f1_local13:setFont(CoD.fonts[CoD.VisorHud.FontName])
	f1_local13.id = f1_local13.id .. ".VisorText"
	f1_local4:addElement(f1_local13)
	f1_local4.setVisorText = CoD.VisorHud.SetVisorText
	f1_local4:registerEventHandler("bootup_init", CoD.VisorHud.BootupInit)
	f1_local4:registerEventHandler("bootup_saving", CoD.VisorHud.BootupSaving)
	f1_local4:registerEventHandler("bootup_end", CoD.VisorHud.BootupEnd)
	f1_local4:registerEventHandler("bootup_switch_to_hud", CoD.VisorHud.BootupSwitchToHud)
	f1_local4.visorImageTop = f1_local7
	f1_local4.visorImageBottom = f1_local8
	f1_local4.visorImageLeft = f1_local11
	f1_local4.visorImageRight = f1_local12
	f1_local4.visorText = f1_local13
	return f1_local4
end
function CoD.VisorHud.SetVisorText(f2_arg0, f2_arg1)
	f2_arg0.visorText.textValue = f2_arg1
	if f2_arg1 == "" then
		f2_arg0.visorText:setText("")
		return
	end
	f2_arg0.visorText:setText("/// " .. f2_arg1 .. " ///")
end
function CoD.VisorHud.BootupInit(f3_arg0, f3_arg1)
	f3_arg0:setVisorText(Engine.Localize("MENU_INITIALIZING_CAPS"))
end
function CoD.VisorHud.BootupSaving(f4_arg0, f4_arg1)
	f4_arg0:setVisorText(Engine.Localize("MENU_SAVING_CAPS"))
end
function CoD.VisorHud.BootupEnd(f5_arg0, f5_arg1)
	f5_arg0:setVisorText("")
end
function CoD.VisorHud.BootupSwitchToHud(f6_arg0, f6_arg1)
	f6_arg0:setAlpha(CoD.VisorHud.VisorDefaultAlpha)
end
