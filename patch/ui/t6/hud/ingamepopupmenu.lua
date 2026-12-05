require("T6.HUD.InGameMenus")
CoD.InGamePopupMenu = {}
CoD.InGamePopupMenu = InheritFrom(CoD.InGameMenu)
CoD.InGamePopupMenu.PopupWidth = 480
CoD.InGamePopupMenu.PopupHeight = 312
CoD.InGamePopupMenu.BackgroundTexture = CoD.MPZM("menu_mp_popup", "menu_zm_popup")
CoD.InGamePopupMenu.SavingPopupWidth = 200
CoD.InGamePopupMenu.SavingPopupHeight = CoD.textSize.Default + 10
CoD.InGamePopupMenu.SavingSpinnerSize = CoD.InGamePopupMenu.SavingPopupHeight - 5
CoD.InGamePopupMenu.SideAlign = 24
CoD.InGamePopupMenu.ButtonListBottom = 24
CoD.InGamePopupMenu.TitleTop = 24
CoD.InGamePopupMenu.TextTop = CoD.InGamePopupMenu.TitleTop + CoD.textSize.Default + 7
CoD.InGamePopupMenu.SavingBackground = "loadbar_background"
CoD.InGamePopupMenu.SavingSpinner = "lui_loader_32"
function CoD.InGamePopupMenu.New(f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4, f1_arg5, f1_arg6)
	local f1_local0 = CoD.InGamePopupMenu.super.New(f1_arg0, f1_arg1, nil, f1_arg6)
	f1_local0.setupPopup = CoD.InGamePopupMenu.SetupPopup
	f1_local0.setupSavingPopup = CoD.InGamePopupMenu.SetupSavingPopup
	if f1_arg2 == "saving" then
		f1_local0:setupSavingPopup(f1_arg3)
	else
		CoD.InGameMenu.addButtonPrompts(f1_local0)
		f1_local0:setupPopup(f1_arg3, f1_arg4, f1_arg5)
	end
	return f1_local0
end
function CoD.InGamePopupMenu.SetupPopup(f2_arg0, f2_arg1, f2_arg2, f2_arg3)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(false, false, -CoD.InGamePopupMenu.PopupWidth / 2, CoD.InGamePopupMenu.PopupWidth / 2)
	f2_local0:setTopBottom(false, false, -CoD.InGamePopupMenu.PopupHeight / 2, CoD.InGamePopupMenu.PopupHeight / 2)
	local f2_local1 = LUI.UIImage.new()
	f2_local1:setLeftRight(true, true, 0, 0)
	f2_local1:setTopBottom(true, true, 0, 0)
	f2_local1:setImage(RegisterMaterial(CoD.InGamePopupMenu.BackgroundTexture))
	f2_local0:addElement(f2_local1)
	local f2_local2 = LUI.UIText.new()
	f2_local2:setLeftRight(true, true, CoD.InGamePopupMenu.SideAlign, -CoD.InGamePopupMenu.SideAlign)
	f2_local2:setTopBottom(true, false, CoD.InGamePopupMenu.TitleTop, CoD.InGamePopupMenu.TitleTop + CoD.textSize.Default)
	f2_local2:setFont(CoD.fonts.Default)
	f2_local2:setAlignment(LUI.Alignment.Left)
	f2_local2:setText(f2_arg1)
	f2_local0:addElement(f2_local2)
	f2_arg0.titleText = f2_local2
	local f2_local3 = LUI.UIText.new()
	f2_local3:setLeftRight(true, true, CoD.InGamePopupMenu.SideAlign, -CoD.InGamePopupMenu.SideAlign)
	f2_local3:setTopBottom(true, false, CoD.InGamePopupMenu.TextTop, CoD.InGamePopupMenu.TextTop + CoD.textSize.Default)
	f2_local3:setFont(CoD.fonts.Default)
	f2_local3:setAlignment(LUI.Alignment.Left)
	f2_local3:setText(f2_arg2)
	f2_local0:addElement(f2_local3)
	f2_arg0.descText = f2_local3
	local f2_local4 = CoD.ButtonList.new()
	local f2_local5 = -1 * (CoD.CoD9Button.Height * (#f2_arg3 + 1) + CoD.ButtonList.ButtonSpacing * (#f2_arg3 + 1))
	f2_local4:setLeftRight(true, true, CoD.InGamePopupMenu.SideAlign, -CoD.InGamePopupMenu.SideAlign)
	f2_local4:setTopBottom(false, true, f2_local5, 0)
	for f2_local9, f2_local10 in ipairs(f2_arg3) do
		local f2_local11 = f2_local4:addButton(f2_local10.text)
		f2_local11:setActionEventName(f2_local10.event)
	end
	f2_local4:processEvent({
		name = "gain_focus"
	})
	f2_local0:addElement(f2_local4)
	f2_arg0.buttonList = f2_local4
	f2_arg0.background = f2_local0
	f2_arg0:addElement(f2_local0)
end
function CoD.InGamePopupMenu.SetupSavingPopup(f3_arg0, f3_arg1)
	local f3_local0 = CoD.fonts.Default
	local f3_local1 = CoD.textSize.Default
	local f3_local2, f3_local3, f3_local4, f3_local5 = GetTextDimensions(f3_arg1, f3_local0, f3_local1)
	local f3_local6 = f3_local4 - f3_local2
	local f3_local7 = 20
	local f3_local8 = LUI.UIElement.new()
	local f3_local9 = f3_local6 + CoD.InGamePopupMenu.SavingSpinnerSize * 2 + f3_local7
	f3_local8:setLeftRight(false, false, -f3_local9 / 2, f3_local9 / 2)
	f3_local8:setTopBottom(false, true, -CoD.InGamePopupMenu.SavingPopupHeight, 0)
	local f3_local10 = LUI.UIImage.new()
	f3_local10:setLeftRight(true, true, 0, 0)
	f3_local10:setTopBottom(true, true, 0, 0)
	f3_local10:setImage(RegisterMaterial(CoD.InGamePopupMenu.SavingBackground))
	f3_local8:addElement(f3_local10)
	local f3_local11 = LUI.UIText.new()
	f3_local11:setLeftRight(true, true, f3_local7, CoD.InGamePopupMenu.SavingSpinnerSize - f3_local7)
	f3_local11:setTopBottom(false, false, -f3_local1 / 2, f3_local1 / 2)
	f3_local11:setFont(f3_local0)
	f3_local11:setAlignment(LUI.Alignment.Left)
	f3_local11:setText(f3_arg1)
	f3_local8:addElement(f3_local11)
	local f3_local12 = LUI.UIImage.new()
	f3_local12:setLeftRight(false, true, -CoD.InGamePopupMenu.SavingSpinnerSize - f3_local7, -f3_local7)
	f3_local12:setTopBottom(false, false, -CoD.InGamePopupMenu.SavingSpinnerSize / 2, CoD.InGamePopupMenu.SavingSpinnerSize / 2)
	f3_local12:setImage(RegisterMaterial(CoD.InGamePopupMenu.SavingSpinner))
	f3_local12:setShaderVector(0, 0, 0, 0, 0)
	f3_local8:addElement(f3_local12)
	f3_arg0.background = f3_local8
	f3_arg0:addElement(f3_local8)
end
function CoD.InGamePopupMenu.newCustom(f4_arg0, f4_arg1)
	return CoD.InGamePopupMenu.super.New(f4_arg0, f4_arg1)
end
