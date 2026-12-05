require("T6.Menus.CACClassOptions")
require("T6.Menus.CACClassSetOptions")
CoD.CACChooseClass = {}
CoD.CACChooseClass.ItemWidth = CoD.SDSafeWidth
CoD.CACChooseClass.ItemHeight = 360
CoD.CACChooseClass.HighlightedItemWidth = CoD.SDSafeWidth
CoD.CACChooseClass.HighlightedItemHeight = 360
LUI.createMenu.CACChooseClass = function (f1_arg0)
	local f1_local0 = CoD.Menu.New("CACChooseClass")
	CoD.CACUtility.SetDefaultCACRoot(f1_arg0)
	f1_local0:addLargePopupBackground()
	f1_local0:setOwner(f1_arg0)
	f1_local0:addTitle(Engine.Localize("MPUI_CHOOSE_CLASS_CAPS"))
	f1_local0:setBackOutSFX("cac_main_exit_cac")
	f1_local0.goBack = CoD.CACChooseClass.GoBack
	f1_local0:addSelectButton()
	f1_local0:addBackButton()
	f1_local0.classOptionsButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_CLASS_OPTIONS"), f1_local0, "open_class_options", false, nil, false, nil, "O")
	f1_local0:addRightButtonPrompt(f1_local0.classOptionsButton)
	f1_local0:registerEventHandler("class_button_gain_focus", CoD.CACChooseClass.GainFocus)
	f1_local0:registerEventHandler("class_chosen", CoD.CACChooseClass.ClassChosen)
	f1_local0:registerEventHandler("class_set_copied", CoD.CACChooseClass.ClassSetCopied)
	f1_local0:registerEventHandler("open_class_options", CoD.CACChooseClass.OpenClassOptions)
	f1_local0:registerEventHandler("open_class_set_options", CoD.CACChooseClass.OpenClassSetOptions)
	f1_local0:registerEventHandler("prev_class_set", CoD.CACChooseClass.PrevClassSet)
	f1_local0:registerEventHandler("next_class_set", CoD.CACChooseClass.NextClassSet)
	f1_local0:registerEventHandler("mtx_changed", CoD.CACChooseClass.MTXChanged)
	f1_local0:registerEventHandler("purchase_class_sets", CoD.CACChooseClass.PurchaseClassSets)
	f1_local0:registerEventHandler("update_class_buttons", CoD.CACChooseClass.UpdateClassButtons)
	f1_local0:registerEventHandler("update_class_preview", CoD.CACChooseClass.UpdateClassPreview)
	f1_local0:registerEventHandler("update_class_set_header", CoD.CACChooseClass.UpdateClassSetHeader)
	if CoD.useMouse then
		f1_local0:registerEventHandler("select_class_set", CoD.CACChooseClass.SelectClassSet)
		f1_local0:registerEventHandler("update_pip_highlight", CoD.CACChooseClass.UpdatePipHighlight)
	end
	local f1_local1 = CoD.Menu.TitleHeight + 10
	f1_local0.classPreviewTop = f1_local1
	local f1_local2 = f1_local0.width / 3 - 50
	f1_local0.buttonListWidth = f1_local2
	local f1_local3 = f1_local0.width - f1_local2
	f1_local0.classPreviewWidth = f1_local3
	f1_local0.classPreview = CoD.ClassPreview.New(f1_arg0, f1_local3)
	f1_local0.classPreview:setLeftRight(true, true, f1_local2, 0)
	f1_local0.classPreview:setTopBottom(true, true, f1_local1, 0)
	f1_local0:addElement(f1_local0.classPreview)
	f1_local2 = f1_local2 - 20
	local f1_local4 = f1_local2
	local f1_local5 = 35
	if UIExpression.IsInGame() == 0 and (Engine.SessionModeIsMode(CoD.SESSIONMODE_ONLINE) or Engine.SessionModeIsMode(CoD.SESSIONMODE_PRIVATE)) then
		local f1_local6 = Engine.GetNumberOfClassSetsOwned(f1_arg0)
		if f1_local6 and f1_local6 > 0 then
			f1_local0.classSetOptionsButton = CoD.ButtonPrompt.new("alt2", Engine.Localize("MENU_CLASS_SET_OPTIONS"), f1_local0, "open_class_set_options", false, nil, false, nil, "S")
			if f1_local6 > 1 then
				f1_local0:addRightButtonPrompt(f1_local0.classSetOptionsButton)
			end
			local f1_local7 = LUI.UIElement.new()
			f1_local7:setLeftRight(true, false, 0, f1_local4)
			f1_local7:setTopBottom(true, false, f1_local1, f1_local1 + f1_local5)
			f1_local0:addElement(f1_local7)
			f1_local7.classSetName = LUI.UIText.new()
			f1_local7.classSetName:setLeftRight(true, true, 0, 0)
			f1_local7.classSetName:setTopBottom(true, false, 0, CoD.textSize.ExtraSmall)
			f1_local7.classSetName:setFont(CoD.fonts.ExtraSmall)
			f1_local7:addElement(f1_local7.classSetName)
			local f1_local8 = LUI.UIHorizontalList.new()
			f1_local8:setLeftRight(true, true, 0, 0)
			f1_local8:setTopBottom(true, false, CoD.textSize.ExtraSmall / 2 - CoD.ButtonPrompt.Height / 2, CoD.textSize.ExtraSmall / 2 + CoD.ButtonPrompt.Height / 2)
			f1_local8:setSpacing(f1_local4 - CoD.ButtonPrompt.Height * 2)
			f1_local7:addElement(f1_local8)
			local f1_local9 = CoD.ButtonPrompt.new("shoulderl", "", f1_local0, "prev_class_set")
			f1_local8:addElement(f1_local9)
			local f1_local10 = CoD.ButtonPrompt.new("shoulderr", "", f1_local0, "next_class_set")
			f1_local8:addElement(f1_local10)
			if CoD.useMouse then
				f1_local9.prompt2 = "^BBUTTON_CYCLE_LEFT_ACTIVE^"
				f1_local9:registerEventHandler("mouseenter", CoD.CACChooseClass.ButtonPrompt_MouseEnter)
				f1_local9:registerEventHandler("mouseleave", CoD.CACChooseClass.ButtonPrompt_MouseLeave)
				f1_local10.prompt2 = "^BBUTTON_CYCLE_RIGHT_ACTIVE^"
				f1_local10:registerEventHandler("mouseenter", CoD.CACChooseClass.ButtonPrompt_MouseEnter)
				f1_local10:registerEventHandler("mouseleave", CoD.CACChooseClass.ButtonPrompt_MouseLeave)
			end
			local f1_local11 = Dvar.tu8_purchasedClassSetCount:get()
			local f1_local12 = 10
			local f1_local13 = 0
			local f1_local14 = f1_local12 * f1_local11 + f1_local13 * (f1_local11 - 1)
			f1_local7.pips = {}
			for f1_local18 = 0, f1_local11 - 1 do
				local f1_local19 = LUI.UIImage.new()
				local f1_local20 = (f1_local12 + f1_local13) * f1_local18
				f1_local19:setLeftRight(false, false, -f1_local14 / 2 + f1_local20, -f1_local14 / 2 + f1_local20 + f1_local12)
				f1_local19:setTopBottom(false, true, -f1_local12, 0)
				f1_local7:addElement(f1_local19)
				table.insert(f1_local7.pips, f1_local19)
				if CoD.useMouse then
					f1_local19.index = f1_local18
					f1_local19:setHandleMouse(true)
					f1_local19:registerEventHandler("leftmousedown", CoD.NullFunction)
					f1_local19:registerEventHandler("leftmouseup", CoD.CACChooseClass.ClassSetPip_LeftMouseUp)
					f1_local19:registerEventHandler("mouseenter", CoD.CACChooseClass.ClassSetPip_MouseEnter)
					f1_local19:registerEventHandler("mouseleave", CoD.CACChooseClass.ClassSetPip_MouseLeave)
				end
			end
			f1_local0.classSetHeader = f1_local7
			CoD.CACChooseClass.UpdateClassSetHeader(f1_local0)
			f1_local1 = f1_local1 + f1_local5 + 10
		end
	end
	f1_local0.classButtonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f1_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = f1_local1,
		bottom = 0
	})
	f1_local0.classButtonList.gainFocusSFX = "cac_main_nav"
	f1_local0:addElement(f1_local0.classButtonList)
	if not Engine.AreAllItemsFree() then
		local f1_local6 = Engine.GetPlayerStats(f1_arg0)
		local f1_local7 = f1_local6.PlayerStatsList.PLEVEL.StatValue:get()
		if f1_local7 < tonumber(CoD.MAX_PRESTIGE) then
			local f1_local8 = CoD.CAC.CreateUnlockTokensFooter(f1_local0, f1_arg0)
			CoD.CAC.SetUnlockItemText(f1_local8, f1_arg0)
			f1_local0:addElement(f1_local8)
		end
	end
	local f1_local6 = CoD.perController[f1_arg0].lastCustomClassButtonHighlightedRef
	local f1_local7 = CoD.perController[f1_arg0].classNum or 0
	local f1_local8 = CoD.CACChooseClass.UpdateButtonList(f1_local0, f1_local7)
	if f1_local8 ~= nil then
		f1_local8:processEvent({
			name = "gain_focus"
		})
	end
	CoD.perController[f1_arg0].lastCustomClassButtonHighlightedRef = f1_local6
	return f1_local0
end
function CoD.CACChooseClass.SetActiveClassSet(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg0:getOwner()
	local f2_local1 = Engine.GetCurrentClassSetIndex(f2_local0)
	local f2_local2 = Engine.GetNumberOfClassSetsOwned(f2_local0)
	if f2_local2 < f2_arg1 or f2_local1 < 0 then
		return
	end
	f2_arg0.classSetHeader.currentClassSetIndex = f2_arg1
	if f2_arg1 < f2_local2 then
		Engine.CopyToClassSet(f2_local0, f2_local1)
		Engine.SetCurrentClassSetIndex(f2_local0, f2_arg1)
		Engine.CopyFromClassSet(f2_local0, f2_arg1)
		CoD.CheckClasses.CheckClasses()
		CoD.CACChooseClass.UpdateClassSetHeader(f2_arg0)
		f2_arg0.classButtonList:completeAnimation()
		f2_arg0.classButtonList:setLeftRight(true, false, -320 - f2_arg0.buttonListWidth - 20, -320)
		f2_arg0.classButtonList:beginAnimation("onscreen", 250, false, true)
		f2_arg0.classButtonList:setLeftRight(true, false, 0, f2_arg0.buttonListWidth - 20)
		f2_arg0:processEvent({
			name = "update_class_buttons",
			controller = f2_local0,
			classNum = CoD.perController[f2_local0].classNum
		})
		f2_arg0.classPreview:completeAnimation()
		f2_arg0.classPreview:setAlpha(0)
		f2_arg0.classPreview:beginAnimation("fade_in", 250, true, false)
		f2_arg0.classPreview:setAlpha(1)
		f2_arg0:addElement(f2_arg0.classPreview)
		if f2_arg0.blankClassPreview then
			f2_arg0.blankClassPreview:close()
		end
		f2_arg0:addRightButtonPrompt(f2_arg0.classOptionsButton)
		if f2_local2 > 1 then
			f2_arg0:addRightButtonPrompt(f2_arg0.classSetOptionsButton)
		end
	else
		f2_arg0.classPreview:close()
		CoD.CACChooseClass.UpdateClassSetHeader(f2_arg0)
		if not f2_arg0.classSetPurchaseButton then
			f2_arg0.classSetPurchaseButton = CoD.GrowingGridButton.new({})
			f2_arg0.classSetPurchaseButton:setLeftRight(true, true, 0, 0)
			f2_arg0.classSetPurchaseButton:setTopBottom(true, false, 0, CoD.CoD9Button.Height * 1.5)
			CoD.CustomClass.SetupButtonImages(f2_arg0.classSetPurchaseButton, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
			f2_arg0.classSetPurchaseButton:registerAnimationState("button_over", {
				zoom = 0
			})
			f2_arg0.classSetPurchaseButton.hintText = Engine.Localize("MENU_CLASS_SETS_UPGRADE_HINT")
			CoD.ButtonList.AssociateHintTextListenerToButton(f2_arg0.classSetPurchaseButton)
			f2_arg0.classSetPurchaseButton:setActionEventName("purchase_class_sets")
			if not CoD.isPC then
				f2_arg0.classSetPurchaseButton:setActionPromptString(Engine.Localize("MENU_PURCHASE"))
			end
			local f2_local3 = LUI.UIImage.new()
			f2_local3:setLeftRight(true, false, 5, 37)
			f2_local3:setTopBottom(false, false, -16, 16)
			f2_local3:setImage(RegisterMaterial("menu_purchase_unlock_token_64"))
			f2_arg0.classSetPurchaseButton:addElement(f2_local3)
			local f2_local4 = LUI.UIText.new()
			f2_local4:setLeftRight(true, false, 42, 42)
			f2_local4:setTopBottom(false, false, -CoD.textSize.Condensed / 2, CoD.textSize.Condensed / 2)
			f2_local4:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
			f2_local4:setFont(CoD.fonts.Condensed)
			f2_local4:setText(Engine.Localize("MENU_BUY_CLASS_SETS"))
			f2_arg0.classSetPurchaseButton:addElement(f2_local4)
			f2_arg0.blankClassPreview = CoD.ClassPreview.New(f2_local0, f2_arg0.classPreviewWidth)
			f2_arg0.blankClassPreview:setLeftRight(true, true, f2_arg0.buttonListWidth, 0)
			f2_arg0.blankClassPreview:setTopBottom(true, true, f2_arg0.classPreviewTop, 0)
			f2_arg0.blankClassPreview.allocationBar:processEvent({
				name = "update_class"
			})
			f2_arg0.classSetPurchaseButton.highlight.m_animationStates.button_over = nil
			f2_arg0.classSetPurchaseButton.highlight:beginAnimation("fade_out", CoD.CoD9Button.PulseDuration, true, false)
			f2_arg0.classSetPurchaseButton.highlight:setAlpha(0.2)
			f2_arg0.classSetPurchaseButton.highlight:registerEventHandler("transition_complete_fade_out", function (f3_arg0, f3_arg1)
				if not f3_arg1.interrupted then
					f3_arg0:beginAnimation("fade_in", CoD.CoD9Button.PulseDuration, false, true)
					f3_arg0:setAlpha(1)
				end
			end)
			f2_arg0.classSetPurchaseButton.highlight:registerEventHandler("transition_complete_fade_in", function (f4_arg0, f4_arg1)
				if not f4_arg1.interrupted then
					f4_arg0:beginAnimation("fade_out", CoD.CoD9Button.PulseDuration, true, false)
					f4_arg0:setAlpha(0.2)
				end
			end)
		end
		CoD.ButtonList.RemoveAllButtons(f2_arg0.classButtonList)
		f2_arg0.classButtonList:addElement(f2_arg0.classSetPurchaseButton)
		f2_arg0.classButtonList:processEvent({
			name = "gain_focus",
			controller = f2_local0
		})
		f2_arg0:addElement(f2_arg0.blankClassPreview)
		f2_arg0.classSetOptionsButton:close()
		f2_arg0.classOptionsButton:close()
	end
end
function CoD.CACChooseClass.PrevClassSet(f5_arg0, f5_arg1)
	if not f5_arg0.classSetHeader then
		return
	end
	local f5_local0 = #f5_arg0.classSetHeader.pips
	local f5_local1 = f5_arg0.classSetHeader.currentClassSetIndex
	local f5_local2 = f5_local1 - 1
	if f5_local2 < 0 then
		f5_local2 = f5_local0 - 1
	end
	Engine.PlaySound("cac_safearea")
	CoD.CACChooseClass.SetActiveClassSet(f5_arg0, f5_local2)
end
function CoD.CACChooseClass.NextClassSet(f6_arg0, f6_arg1)
	if not f6_arg0.classSetHeader then
		return
	end
	local f6_local0 = #f6_arg0.classSetHeader.pips
	local f6_local1 = f6_arg0.classSetHeader.currentClassSetIndex
	local f6_local2 = (f6_local1 + 1) % f6_local0
	Engine.PlaySound("cac_safearea")
	CoD.CACChooseClass.SetActiveClassSet(f6_arg0, f6_local2)
end
function CoD.CACChooseClass.MTXChanged(f7_arg0, f7_arg1)
	if f7_arg1.controller ~= f7_arg0.m_ownerController then
		return
	end
	CoD.CACChooseClass.SetActiveClassSet(f7_arg0, f7_arg0.classSetHeader.currentClassSetIndex)
end
function CoD.CACChooseClass.PurchaseClassSets(f8_arg0, f8_arg1)
	if UIExpression.IsGuest(f8_arg1.controller) == 1 then
		f8_arg0:openPopup("popup_guest_contentrestricted", f8_arg1.controller)
	elseif CoD.isPS3 then
		f8_arg0:openPopup("MTXPurchase", f8_arg1.controller, {
			mtxName = "mtx_storage",
			openingMenuName = "cac"
		})
	else
		Engine.SetStartCheckoutTimestampUTC()
		Engine.PurchaseMTX(f8_arg1.controller, "mtx_storage", "cac")
	end
end
function CoD.CACChooseClass.UpdateClassSetHeader(f9_arg0)
	if not f9_arg0.classSetHeader then
		return
	end
	if not f9_arg0.classSetHeader.currentClassSetIndex then
		local f9_local0 = Engine.GetCurrentClassSetIndex(f9_arg0:getOwner())
		local f9_local1 = Engine.GetNumberOfClassSetsOwned(controller)
		if f9_local1 <= f9_local0 or f9_local0 < 0 then
			f9_local0 = 0
		end
		f9_arg0.classSetHeader.currentClassSetIndex = f9_local0
	end
	local f9_local0 = f9_arg0.classSetHeader.currentClassSetIndex
	f9_arg0.classSetHeader.classSetName:setText(Engine.GetClassSetName(f9_arg0:getOwner(), f9_local0))
	local f9_local1 = Engine.GetNumberOfClassSetsOwned(f9_arg0:getOwner())
	local f9_local2 = RegisterMaterial("menu_vis_carousel_pip")
	local f9_local3 = RegisterMaterial("menu_vis_carousel_pip_fill")
	for f9_local7, f9_local8 in ipairs(f9_arg0.classSetHeader.pips) do
		if f9_local0 == f9_local7 - 1 then
			f9_local8:setImage(f9_local3)
			f9_local8:setAlpha(1)
		elseif f9_local7 - 1 <= f9_local1 then
			f9_local8:setImage(f9_local2)
			f9_local8:setAlpha(1)
		else
			f9_local8:setImage(f9_local2)
			f9_local8:setAlpha(0.1)
		end
	end
end
function CoD.CACChooseClass.UpdateButtonList(f10_arg0, f10_arg1)
	CoD.ButtonList.RemoveAllButtons(f10_arg0.classButtonList)
	local f10_local0
	local f10_local1 = Engine.GetCustomClassCount(f10_arg0.m_ownerController)
	if f10_local1 == nil then
		f10_local1 = 5
	end
	if f10_local1 <= f10_arg1 then
		f10_arg1 = 0
	end
	local f10_local2
	if f10_arg0.classSetHeader then
		f10_local2 = Engine.Localize("MENU_CLASS_SETS_HINT")
	end
	for f10_local6 = 0, f10_local1 - 1 do
		local f10_local7 = CoD.CACUtility.GetClassData(f10_arg0.m_ownerController, f10_local6)
		local f10_local8 = f10_arg0.classButtonList:addButton(CoD.CACUtility.GetLoadoutNameFromIndex(f10_arg0.m_ownerController, f10_local6):get())
		f10_local8.classNum = f10_local6
		f10_local8.hintText = f10_local2
		if f10_arg1 ~= nil and f10_arg1 == f10_local6 then
			f10_local0 = f10_local8
		end
		f10_local8:registerEventHandler("button_action", CoD.CACChooseClass.Button_Action)
		f10_local8:registerEventHandler("gain_focus", CoD.CACChooseClass.Button_GainFocus)
		f10_local8:registerEventHandler("lose_focus", CoD.CACChooseClass.Button_LoseFocus)
	end
	return f10_local0
end
function CoD.CACChooseClass.GainFocus(f11_arg0, f11_arg1)
	CoD.perController[f11_arg0.m_ownerController].lastCustomClassButtonHighlightedRef = nil
	CoD.perController[f11_arg0.m_ownerController].classNum = f11_arg1.classNum
	f11_arg0.classPreview:update(f11_arg0.m_ownerController, f11_arg1.classNum)
end
function CoD.CACChooseClass.ClassChosen(f12_arg0, f12_arg1)
	local f12_local0 = CoD.perController[f12_arg1.controller]
	f12_local0.classNum = f12_arg1.classNum
	f12_local0.isPreset = false
	f12_local0.weaponSlot = nil
	f12_local0.grenadeSlot = nil
	f12_local0.perkCategory = nil
	f12_local0.slotIndex = nil
	f12_arg0:openMenu("CACEditClass", f12_arg1.controller)
	f12_arg0:close()
end
function CoD.CACChooseClass.ClassSetCopied(f13_arg0, f13_arg1)
	CoD.CACChooseClass.SetActiveClassSet(f13_arg0, f13_arg1.classSetIndex)
end
function CoD.CACChooseClass.OpenClassOptions(f14_arg0, f14_arg1)
	f14_arg0:openPopup("ClassOptions", f14_arg1.controller)
end
function CoD.CACChooseClass.OpenClassSetOptions(f15_arg0, f15_arg1)
	f15_arg0:openPopup("ClassSetOptions", f15_arg1.controller)
end
function CoD.CACChooseClass.UpdateClassButtons(f16_arg0, f16_arg1)
	local f16_local0 = CoD.CACChooseClass.UpdateButtonList(f16_arg0, f16_arg1.classNum)
	if f16_local0 ~= nil then
		f16_local0:processEvent({
			name = "gain_focus"
		})
	end
end
function CoD.CACChooseClass.UpdateClassPreview(f17_arg0, f17_arg1)
	f17_arg0.classPreview:update(f17_arg0.m_ownerController, f17_arg1.classNum)
end
function CoD.CACChooseClass.Button_Action(f18_arg0, f18_arg1)
	Engine.PlaySound("cac_main_edit_loadout")
	f18_arg0:dispatchEventToParent({
		name = "class_chosen",
		controller = f18_arg1.controller,
		classNum = f18_arg0.classNum
	})
end
function CoD.CACChooseClass.Button_GainFocus(f19_arg0, f19_arg1)
	CoD.CoD9Button.GainFocus(f19_arg0, f19_arg1)
	f19_arg0:dispatchEventToParent({
		name = "class_button_gain_focus",
		classNum = f19_arg0.classNum
	})
	if CoD.useMouse then
		CoD.CACChooseClass.Button_AddClassOptionsButton(f19_arg0)
	end
end
function CoD.CACChooseClass.Button_LoseFocus(f20_arg0, f20_arg1)
	CoD.CoD9Button.LoseFocus(f20_arg0, f20_arg1)
	if CoD.useMouse then
		CoD.CACChooseClass.Button_RemoveClassOptionsButton(f20_arg0)
	end
end
function CoD.CACChooseClass.Button_AddClassOptionsButton(f21_arg0)
	local f21_local0 = 20
	if f21_arg0.classOptionsButton == nil then
		local f21_local1 = 200
		f21_arg0.classOptionsButton = CoD.MouseButton.new({
			leftAnchor = true,
			rightAnchor = false,
			left = f21_local1,
			right = f21_local1 + f21_local0,
			topAnchor = false,
			bottomAnchor = false,
			top = -f21_local0 / 2,
			bottom = f21_local0 / 2
		}, "^BBUTTON_MOUSE_EDIT^", "^BBUTTON_MOUSE_EDIT_ACTIVE^")
		f21_arg0.classOptionsButton:setExpansionScale()
		f21_arg0.classOptionsButton:setActionEventName("open_class_options")
	end
	f21_arg0:addElement(f21_arg0.classOptionsButton)
end
function CoD.CACChooseClass.Button_RemoveClassOptionsButton(f22_arg0)
	if f22_arg0.classOptionsButton ~= nil then
		f22_arg0.classOptionsButton:close()
		f22_arg0:setHandleMouseButton(true)
	end
end
function CoD.CACChooseClass.GoBack(f23_arg0, f23_arg1)
	Engine.PartyHostClearUIState()
	if UIExpression.IsInGame() == 0 then
		Engine.Exec(f23_arg1, "uploadstats")
		Engine.CommitProfileChanges(f23_arg1)
		if f23_arg0.occludedMenu then
			f23_arg0.occludedMenu:processEvent({
				name = "cac_closed",
				controller = f23_arg1
			})
		end
	end
	CoD.Menu.goBack(f23_arg0, f23_arg1)
end
function CoD.CACChooseClass.ButtonPrompt_MouseEnter(f24_arg0, f24_arg1)
	if f24_arg0.prompt2 then
		f24_arg0.buttonImage:setText(f24_arg0.prompt2)
	end
end
function CoD.CACChooseClass.ButtonPrompt_MouseLeave(f25_arg0, f25_arg1)
	if f25_arg0.prompt then
		f25_arg0.buttonImage:setText(f25_arg0.prompt)
	end
end
function CoD.CACChooseClass.ClassSetPip_LeftMouseUp(f26_arg0, f26_arg1)
	if f26_arg1.inside then
		f26_arg0:dispatchEventToParent({
			name = "select_class_set",
			controller = f26_arg1.controller,
			index = f26_arg0.index
		})
	end
end
function CoD.CACChooseClass.ClassSetPip_MouseEnter(f27_arg0, f27_arg1)
	f27_arg0:dispatchEventToParent({
		name = "update_pip_highlight",
		controller = f27_arg1.controller,
		index = f27_arg0.index,
		state = "highlight_on"
	})
end
function CoD.CACChooseClass.ClassSetPip_MouseLeave(f28_arg0, f28_arg1)
	f28_arg0:dispatchEventToParent({
		name = "update_pip_highlight",
		controller = f28_arg1.controller,
		index = f28_arg0.index,
		state = "highlight_off"
	})
end
function CoD.CACChooseClass.UpdatePipHighlight(f29_arg0, f29_arg1)
	local f29_local0 = f29_arg0.classSetHeader.currentClassSetIndex
	if f29_arg1.index == f29_local0 then
		return
	end
	local f29_local1
	if f29_arg1.state == "highlight_on" then
		f29_local1 = RegisterMaterial("menu_vis_carousel_pip_fill")
	else
		f29_local1 = RegisterMaterial("menu_vis_carousel_pip")
	end
	f29_arg0.classSetHeader.pips[f29_arg1.index + 1]:setImage(f29_local1)
end
function CoD.CACChooseClass.SelectClassSet(f30_arg0, f30_arg1)
	if not f30_arg0.classSetHeader then
		return
	end
	if f30_arg0.classSetHeader.currentClassSetIndex ~= f30_arg1.index then
		CoD.CACChooseClass.SetActiveClassSet(f30_arg0, f30_arg1.index)
	end
end
