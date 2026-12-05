require("T6.CamoGridButton")
CoD.CACCamo = {}
CoD.CACCamo.camoPreviewLineMaterialName = "menu_mp_cac_attach_line"
CoD.CACCamo.GridTop = 60
CoD.CACCamo.GridItemSpacing = 8
CoD.CACCamo.CamoGridColumns = 6
CoD.CACCamo.CamoGridItemWidth = (CoD.Menu.Width - CoD.CACCamo.GridItemSpacing * (CoD.CACCamo.CamoGridColumns - 1)) / CoD.CACCamo.CamoGridColumns
CoD.CACCamo.CamoGridItemHeight = 50 + CoD.ContentGridButton.TitleHeight + 20
CoD.CACCamo.TagAndEmblemGridColumns = 3
CoD.CACCamo.TagAndEmblemGridItemWidth = (CoD.Menu.Width - CoD.CACCamo.GridItemSpacing * (CoD.CACCamo.TagAndEmblemGridColumns - 1)) / CoD.CACCamo.TagAndEmblemGridColumns
CoD.CACCamo.TagAndEmblemGridItemHeight = 96 + CoD.ContentGridButton.TitleHeight + 10
CoD.CACCamo.TabEvents = {
	camo_tab = "setup_camo_tab",
	tag_and_emblem_tab = "setup_tag_and_emblem_tab",
	dlc_tab = "setup_dlc_tab",
	dlc2_tab = "setup_dlc2_tab"
}
CoD.CACCamo.Tabs = {}
CoD.CACCamo.Tabs.CamoTab = 1
CoD.CACCamo.Tabs.TagAndEmblemTab = 2
CoD.CACCamo.Tabs.DlcTab = 3
CoD.CACCamo.Tabs.Dlc2Tab = 4
function CoD.CACCamo.TabChangeHandler(f1_arg0, f1_arg1)
	if f1_arg1.currentTabName and CoD.CACCamo.TabEvents[f1_arg1.currentTabName] then
		f1_arg0:processEvent({
			name = CoD.CACCamo.TabEvents[f1_arg1.currentTabName],
			controller = f1_arg1.controller
		})
	end
end
function CoD.CACCamo.CloseAllTabs(f2_arg0)
	CoD.CACCamo.WeaponOptionToGainFocus = nil
	f2_arg0:closeSelectButton()
	f2_arg0:removeBackButton()
	if f2_arg0.camoTabContainer then
		f2_arg0.camoTabContainer:close()
		f2_arg0.camoTabContainer = nil
	end
	if f2_arg0.tagAndEmblemTabContainer then
		f2_arg0.tagAndEmblemTabContainer:close()
		f2_arg0.tagAndEmblemTabContainer = nil
	end
	if f2_arg0.dlcCamoTabContainer then
		f2_arg0.dlcCamoTabContainer:close()
		f2_arg0.dlcCamoTabContainer = nil
	end
	if f2_arg0.dlc2CamoTabContainer then
		f2_arg0.dlc2CamoTabContainer:close()
		f2_arg0.dlc2CamoTabContainer = nil
	end
end
function CoD.CACCamo.RemoveSelectButton(f3_arg0, f3_arg1)
	f3_arg0:closeSelectButton()
end
function CoD.CACCamo.OpenEliteMenu(f4_arg0, f4_arg1)
	if CoD.isXBOX or CoD.isPS3 then
		f4_arg0:openPopup("EliteRegistrationEmailPopup", f4_arg1.controller)
	end
end
LUI.createMenu.CACCamo = function (f5_arg0)
	local f5_local0 = CoD.Menu.New("CACCamo")
	f5_local0:addLargePopupBackground()
	f5_local0:setOwner(f5_arg0)
	local f5_local1 = CoD.perController[f5_arg0].knifePersonalization
	local f5_local2 = CoD.perController[f5_arg0].weaponSlot
	local f5_local3 = Engine.GetCustomClass(f5_arg0, CoD.perController[f5_arg0].classNum)
	local f5_local4 = Engine.Localize(UIExpression.GetItemName(nil, f5_local3[f5_local2]))
	if f5_local1 then
		f5_local4 = UIExpression.TableLookup(f5_arg0, "mp/statsTable.csv", 4, "knife_held", 3)
	end
	local f5_local5 = Engine.Localize("MPUI_PERSONALIZE_N", f5_local4)
	local f5_local6
	local f5_local7 = Dvar.loc_language:get()
	if f5_local7 ~= CoD.LANGUAGE_ENGLISH then
		f5_local0:addTitle(UIExpression.ToUpper(nil, f5_local5), nil, 30, "Big")
	else
		f5_local0:addTitle(UIExpression.ToUpper(nil, f5_local5))
	end
	f5_local0:registerEventHandler("tab_changed", CoD.CACCamo.TabChangeHandler)
	f5_local0:registerEventHandler("setup_camo_tab", CoD.CACCamo.SetupCamoTab)
	f5_local0:registerEventHandler("setup_tag_and_emblem_tab", CoD.CACCamo.SetupTagAndEmblemTab)
	f5_local0:registerEventHandler("setup_dlc_tab", CoD.CACCamo.SetupDlcTab)
	f5_local0:registerEventHandler("setup_dlc2_tab", CoD.CACCamo.SetupDlc2Tab)
	f5_local0:registerEventHandler("remove_select_button", CoD.CACCamo.RemoveSelectButton)
	f5_local0:registerEventHandler("locked_elite_camo_selected", CoD.CACCamo.OpenEliteMenu)
	f5_local0:registerEventHandler("mtx_changed", CoD.CACCamo.HandleMTXChanged)
	f5_local0:registerEventHandler("open_mtx_purchase", CoD.CACCamo.OpenMTXPurchase)
	f5_local0:registerEventHandler("open_no_guest_mtx", CoD.CACCamo.OpenNoGuestMTX)
	local f5_local8 = CoD.Menu.TitleHeight
	local f5_local9 = CoD.ButtonPrompt.Height
	f5_local0.tabManager = CoD.TabManager.new(nil, nil, LUI.Alignment.Right)
	f5_local0.tabManager:setLeftRight(true, true, 0, 0)
	f5_local0.tabManager:setTopBottom(true, false, f5_local8 - f5_local9, f5_local8)
	f5_local0:addElement(f5_local0.tabManager)
	f5_local0.tabManager:addTab(Engine.Localize("MPUI_CAMO_CAPS"), "camo_tab")
	if not f5_local1 then
		f5_local0.tabManager:addTab(Engine.Localize("MPUI_EMBLEM_AND_TAG_CAPS"), "tag_and_emblem_tab")
	end
	f5_local0.tabManager:addTab(Engine.Localize("MPUI_MAP_CATEGORY_DLC_CAPS"), "dlc_tab")
	if CoD.CACCamo.ShouldDisplayDlc2Tab(f5_arg0) then
		f5_local0.tabManager:addTab(Engine.Localize("MPUI_DLC2_CAPS"), "dlc2_tab")
	end
	f5_local0.tabManager:setCurrentTab()
	return f5_local0
end
function CoD.CACCamo.SetupCamoTab(f6_arg0, f6_arg1)
	CoD.CACCamo.CloseAllTabs(f6_arg0)
	f6_arg0:addBackButton()
	f6_arg0.camoTabContainer = LUI.UIElement.new()
	f6_arg0.camoTabContainer:setLeftRight(true, true, 0, 0)
	f6_arg0.camoTabContainer:setTopBottom(true, true, 0, 0)
	f6_arg0:addElement(f6_arg0.camoTabContainer)
	f6_arg0.camoTabContainer.m_ownerController = f6_arg0.m_ownerController
	f6_arg0.camoTabContainer:registerEventHandler("content_button_highlighted", CoD.CACCamo.CamoButtonHighlighted)
	f6_arg0.camoTabContainer:registerEventHandler("content_button_selected", CoD.CACCamo.CamoButtonSelected)
	f6_arg0.camoTabContainer:registerEventHandler("equip", CoD.CACCamo.CamoEquip)
	CoD.CACCamo.SetupCamoTabContainer(f6_arg0.camoTabContainer, f6_arg0.m_ownerController)
end
function CoD.CACCamo.SetupDlcTab(f7_arg0, f7_arg1)
	CoD.CACCamo.CloseAllTabs(f7_arg0)
	f7_arg0:addBackButton()
	f7_arg0.dlcCamoTabContainer = LUI.UIElement.new()
	f7_arg0.dlcCamoTabContainer:setLeftRight(true, true, 0, 0)
	f7_arg0.dlcCamoTabContainer:setTopBottom(true, true, 0, 0)
	f7_arg0:addElement(f7_arg0.dlcCamoTabContainer)
	f7_arg0.dlcCamoTabContainer.m_ownerController = f7_arg0.m_ownerController
	f7_arg0.dlcCamoTabContainer:registerEventHandler("content_button_highlighted", CoD.CACCamo.CamoButtonHighlighted)
	f7_arg0.dlcCamoTabContainer:registerEventHandler("content_button_selected", CoD.CACCamo.CamoButtonSelected)
	f7_arg0.dlcCamoTabContainer:registerEventHandler("equip", CoD.CACCamo.CamoEquip)
	CoD.CACCamo.SetupCamoTabContainer(f7_arg0.dlcCamoTabContainer, f7_arg0.m_ownerController, "dlc")
	Engine.SetStartCheckoutTimestampUTC()
	Engine.SendDLCMenusViewedRecordEvent(f7_arg1.controller, CoD.DLC_CAMO_MENU_VIEWED, "camo")
end
function CoD.CACCamo.ShouldDisplayDlc2Tab(f8_arg0)
	local f8_local0 = Engine.GetNumWeaponOptions(CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
	local f8_local1 = false
	for f8_local5 = 0, f8_local0 - 1 do
		local f8_local6 = false
		local f8_local7 = UIExpression.GetWeaponOptionGroupIndex(nil, f8_local5, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
		local f8_local8 = CoD.CACUtility.IsWeaponOptionMTX(f8_local7)
		local f8_local9 = tonumber(UIExpression.TableLookup(nil, "mp/attachmenttable.csv", 0, f8_local7, 5)) or 0
		local f8_local10 = CoD.CACUtility.ShouldDisplayWeaponOptionMTX(f8_arg0, f8_local7)
		if not f8_local1 and f8_local9 > 0 and f8_local10 then
			f8_local1 = true
			break
		end
	end
	return f8_local1
end
function CoD.CACCamo.SetupDlc2Tab(f9_arg0, f9_arg1)
	CoD.CACCamo.CloseAllTabs(f9_arg0)
	f9_arg0:addBackButton()
	f9_arg0.dlc2CamoTabContainer = LUI.UIElement.new()
	f9_arg0.dlc2CamoTabContainer:setLeftRight(true, true, 0, 0)
	f9_arg0.dlc2CamoTabContainer:setTopBottom(true, true, 0, 0)
	f9_arg0:addElement(f9_arg0.dlc2CamoTabContainer)
	f9_arg0.dlc2CamoTabContainer.m_ownerController = f9_arg0.m_ownerController
	f9_arg0.dlc2CamoTabContainer:registerEventHandler("content_button_highlighted", CoD.CACCamo.CamoButtonHighlighted)
	f9_arg0.dlc2CamoTabContainer:registerEventHandler("content_button_selected", CoD.CACCamo.CamoButtonSelected)
	f9_arg0.dlc2CamoTabContainer:registerEventHandler("equip", CoD.CACCamo.CamoEquip)
	CoD.CACCamo.SetupCamoTabContainer(f9_arg0.dlc2CamoTabContainer, f9_arg0.m_ownerController, "dlc2")
	Engine.SetStartCheckoutTimestampUTC()
	Engine.SendDLCMenusViewedRecordEvent(f9_arg1.controller, CoD.DLC_CAMO_MENU_VIEWED, "camo")
end
function CoD.CACCamo.SetupCamoTabContainer(f10_arg0, f10_arg1, f10_arg2)
	local f10_local0 = CoD.perController[f10_arg1].knifePersonalization
	local f10_local1 = CoD.Menu.TitleHeight + 10
	local f10_local2 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = f10_local1,
		bottom = 0
	}
	f10_arg0.contentGrid = CoD.ContentGrid.new(CoD.CACCamo.CamoGridColumns, f10_local2, CoD.CACCamo.CamoGridItemWidth, CoD.CACCamo.CamoGridItemHeight, CoD.CACCamo.GridItemSpacing)
	f10_arg0:addElement(f10_arg0.contentGrid)
	local f10_local3 = 4
	local f10_local4 = 0
	if Dvar.loc_language:get() == CoD.LANGUAGE_JAPANESE or Dvar.loc_language:get() == CoD.LANGUAGE_FULLJAPANESE then
		f10_local4 = 30
	end
	f10_local1 = -30 + f10_local1 + CoD.CACCamo.CamoGridItemHeight * f10_local3 + CoD.CACCamo.GridItemSpacing * (f10_local3 - 1) + 3 + CoD.HintText.Height + 5 + f10_local4
	local f10_local5 = LUI.UIElement.new()
	f10_local5:setLeftRight(true, true, 0, 0)
	f10_local5:setTopBottom(true, true, f10_local1, 0)
	f10_arg0:addElement(f10_local5)
	local f10_local6 = 0
	f10_arg0.camoTitle = LUI.UIText.new()
	f10_arg0.camoTitle:setLeftRight(true, false, 0, 1)
	f10_arg0.camoTitle:setTopBottom(true, false, f10_local6, f10_local6 + CoD.textSize.Big)
	f10_arg0.camoTitle:setFont(CoD.fonts.Big)
	f10_arg0.camoTitle:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f10_local5:addElement(f10_arg0.camoTitle)
	f10_local6 = f10_local6 + CoD.textSize.Big
	f10_arg0.camoDescription = LUI.UIText.new()
	f10_arg0.camoDescription:setLeftRight(true, false, 0, CoD.Menu.Width / 2 - 100)
	f10_arg0.camoDescription:setTopBottom(true, false, f10_local6, f10_local6 + CoD.textSize.Default)
	f10_arg0.camoDescription:setAlignment(LUI.Alignment.Left)
	f10_arg0.camoDescription:setFont(CoD.fonts.Default)
	f10_arg0.camoDescription:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f10_arg0.camoDescription:setAlpha(0.4)
	f10_local5:addElement(f10_arg0.camoDescription)
	f10_local6 = f10_local6 + CoD.textSize.Default + 25
	local f10_local7 = CoD.Menu.Width * 0.33
	local f10_local8 = {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f10_local7,
		topAnchor = true,
		bottomAnchor = true,
		top = f10_local6,
		bottom = 0
	}
	f10_arg0.progressBar = CoD.ChallengeProgressBar.new(f10_local8, f10_local7)
	f10_local5:addElement(f10_arg0.progressBar)
	local f10_local9 = LUI.UIElement.new()
	f10_local9:setLeftRight(false, true, -(CoD.Menu.Width / 2) + 10, 0)
	f10_local9:setTopBottom(true, true, 0, 0)
	f10_local5:addElement(f10_local9)
	local f10_local10 = 280
	local f10_local11 = f10_local10 / 2
	local f10_local12 = -70
	f10_arg0.weaponImage = LUI.UIImage.new()
	f10_arg0.weaponImage:setLeftRight(false, true, -f10_local10 + 10, 10)
	f10_arg0.weaponImage:setTopBottom(true, false, f10_local12, f10_local12 + f10_local11)
	f10_local9:addElement(f10_arg0.weaponImage)
	local f10_local13 = 100
	local f10_local14 = -80
	local f10_local15 = -CoD.ButtonPrompt.Height - 22
	local f10_local16 = f10_local13 + 30
	local f10_local17 = f10_local13 * 2 + 20
	local f10_local18 = LUI.UIElement.new()
	f10_local18:setLeftRight(true, false, f10_local14, f10_local14 + f10_local17)
	f10_local18:setTopBottom(false, true, f10_local15 - f10_local16, f10_local15)
	f10_local9:addElement(f10_local18)
	local f10_local19 = "Default"
	local f10_local20 = CoD.fonts[f10_local19]
	local f10_local21 = CoD.textSize[f10_local19]
	f10_arg0.camoPreviewTitle = LUI.UIText.new()
	f10_arg0.camoPreviewTitle:setLeftRight(true, false, 0, 300)
	f10_arg0.camoPreviewTitle:setTopBottom(true, false, -f10_local21, 0)
	f10_arg0.camoPreviewTitle:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f10_arg0.camoPreviewTitle:setFont(camoTitleFont)
	f10_arg0.camoPreviewTitle:setAlignment(LUI.Alignment.Left)
	f10_arg0.camoPreviewTitle:setText("")
	f10_local18:addElement(f10_arg0.camoPreviewTitle)
	local f10_local22 = 20
	local f10_local23 = 70
	f10_arg0.camoImage = LUI.UIImage.new()
	f10_arg0.camoImage:setLeftRight(true, true, f10_local22, -f10_local22)
	f10_arg0.camoImage:setTopBottom(true, false, 12, 12 + f10_local23)
	f10_arg0.camoImage:setAlpha(0)
	f10_local18:addElement(f10_arg0.camoImage)
	local f10_local24 = "Default"
	local f10_local25 = CoD.textSize[f10_local24]
	local f10_local26 = CoD.fonts[f10_local24]
	f10_arg0.xpRewardText = LUI.UIText.new()
	f10_arg0.xpRewardText:setLeftRight(true, true, 0, 0)
	f10_arg0.xpRewardText:setTopBottom(false, true, -10 - f10_local25, -10)
	f10_arg0.xpRewardText:setAlignment(LUI.Alignment.Center)
	f10_arg0.xpRewardText:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
	f10_local18:addElement(f10_arg0.xpRewardText)
	local f10_local27 = 32
	f10_arg0.lockImage = LUI.UIImage.new()
	f10_arg0.lockImage:setLeftRight(true, false, 5, 5 + f10_local27)
	f10_arg0.lockImage:setTopBottom(false, true, -10 - f10_local27, -10)
	f10_arg0.lockImage:setImage(RegisterMaterial(CoD.CACUtility.LockImageMaterial))
	f10_arg0.lockImage:hide()
	f10_local18:addElement(f10_arg0.lockImage)
	f10_local18:addElement(CoD.BorderDip.new(1, 1, 1, 1, 0.05, nil, f10_local17, 1))
	CoD.CACCamo.AddCamos(f10_arg0, f10_arg1, CoD.perController[f10_arg1].classNum, CoD.perController[f10_arg1].weaponSlot, f10_arg2)
end
function CoD.CACCamo.IsCamoHidden(f11_arg0)
	local f11_local0 = UIExpression.TableLookup(nil, CoD.attachmentTable, 1, "camo", 0, f11_arg0, 4)
	if string.find(f11_local0, "elite") and not Engine.IsEliteAvailable() then
		return true
	end
	local f11_local1 = tonumber(UIExpression.TableLookup(nil, CoD.attachmentTable, 1, "camo", 0, f11_arg0, 9))
	if not f11_local1 then
		return false
	end
	if not Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH) then
		return f11_local1 > 0
	else
		return f11_local1 == 2
	end
end
function CoD.CACCamo.AddCamos(f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4)
	local f12_local0 = CoD.perController[f12_arg1].knifePersonalization
	local f12_local1 = Engine.GetCustomClass(f12_arg1, f12_arg2)
	local f12_local2
	local f12_local3
	local f12_local4
	if f12_local0 then
		f12_local2 = UIExpression.TableLookup(f12_arg1, "mp/statsTable.csv", 4, "knife_held", 0)
		f12_local3 = UIExpression.TableLookup(f12_arg1, "mp/statsTable.csv", 4, "knife_held", 6)
		f12_local4 = f12_local1.knifecamo
	else
		f12_local2 = f12_local1[f12_arg3]
		f12_local3 = UIExpression.GetItemImage(nil, f12_local2) .. "_big"
		f12_local4 = f12_local1[CoD.perController[f12_arg1].weaponSlot .. "camo"]
	end
	f12_arg0.weaponImage:registerAnimationState("weapon_image", {
		material = RegisterMaterial(f12_local3)
	})
	f12_arg0.weaponImage:animateToState("weapon_image")
	local f12_local5 = Engine.GetNumWeaponOptions(CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
	local f12_local6
	local f12_local7 = {}
	if f12_arg4 == "dlc2" then
		local f12_local8 = {}
		for f12_local12 = 0, f12_local5 - 1 do
			local f12_local13 = UIExpression.GetWeaponOptionGroupIndex(nil, f12_local12, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
			local f12_local14 = tonumber(UIExpression.TableLookup(nil, "mp/attachmenttable.csv", 0, f12_local13, 5))
			if f12_local14 then
				table.insert(f12_local8, {
					index = f12_local12,
					sortKey = f12_local14
				})
			end
		end
		table.sort(f12_local8, function (f13_arg0, f13_arg1)
			return f13_arg0.sortKey < f13_arg1.sortKey
		end)
		for f12_local12, f12_local13 in ipairs(f12_local8) do
			table.insert(f12_local7, f12_local13.index)
		end
		table.insert(f12_local7, 1, 0)
	else
		for f12_local11 = 0, f12_local5 - 1 do
			table.insert(f12_local7, f12_local11)
		end
	end
	for f12_local11, f12_local12 in ipairs(f12_local7) do
		local f12_local13 = false
		local f12_local14 = UIExpression.GetWeaponOptionGroupIndex(nil, f12_local12, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
		local f12_local15 = CoD.CACUtility.IsWeaponOptionMTX(f12_local14)
		local f12_local16, f12_local17 = Engine.GetChallengeForItemOption(f12_local2, f12_local14)
		if not f12_local15 and f12_local16 ~= nil then
			local f12_local18 = CoD.CACCamo.IsCamoHidden(f12_local14)
			local f12_local19 = "mp/statsmilestones" .. f12_local17 + 1 .. ".csv"
			local f12_local20 = UIExpression.GetItemName(nil, f12_local2)
			local f12_local21 = Engine.GetItemOptionChallengeValue(f12_arg1, f12_local2, f12_local14)
			local f12_local22 = UIExpression.TableLookupGetColumnValueForRow(f12_arg1, f12_local19, f12_local16, 2)
			local f12_local23 = UIExpression.TableLookupGetColumnValueForRow(f12_arg1, f12_local19, f12_local16, 4)
			f12_local13 = true
			if f12_local18 and Engine.GetItemOptionLocked(f12_arg1, f12_local2, f12_local14) then
				f12_local13 = false
			end
			if f12_local23 == "digital_unlock" and UIExpression.IsSignedInToLive(f12_arg1) == 0 then
				f12_local13 = false
			end
			if f12_arg4 == "dlc" and f12_local23 ~= "digital_unlock" then
				f12_local13 = false
			end
			if not f12_arg4 and f12_local23 == "digital_unlock" then
				f12_local13 = false
			end
			if f12_arg4 == "dlc2" then
				f12_local13 = false
			end
		elseif f12_local15 then
			f12_local13 = true
			if not f12_arg4 then
				f12_local13 = false
			else
				local f12_local18 = tonumber(UIExpression.TableLookup(nil, "mp/attachmenttable.csv", 0, f12_local14, 5)) or 0
				f12_local13 = CoD.CACUtility.ShouldDisplayWeaponOptionMTX(f12_arg1, f12_local14)
				if f12_arg4 == "dlc" and f12_local18 > 0 or f12_arg4 == "dlc2" and f12_local18 == 0 then
					f12_local13 = false
				end
			end
		end
		if f12_local13 or f12_local12 == 0 then
			local f12_local18 = CoD.CamoGridButton.new(f12_local2, f12_local12)
			local f12_local19 = UIExpression.GetWeaponOptionGroupIndex(nil, f12_local12, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
			f12_arg0.contentGrid:addButton(f12_local18)
			if f12_local19 == f12_local4 or not f12_local6 then
				f12_local6 = f12_local18
			end
			if f12_local15 then
				f12_local18:setActionPromptString(Engine.Localize("MENU_PURCHASE"))
			else
				f12_local18:setActionPromptString(Engine.Localize("MENU_SELECT"))
			end
		end
	end
	local f12_local8 = UIExpression.GetWeaponOptionImage(nil, f12_local4)
	CoD.perController[f12_arg1].currentlyEquippedCamoImageName = f12_local8
	f12_arg0:dispatchEventToChildren({
		name = "update_class",
		controller = f12_arg1,
		contentIndex = f12_local4
	})
	f12_local6:processEvent({
		name = "gain_focus",
		controller = f12_arg1
	})
end
function CoD.CACCamo.UpdateCamoPreview(f14_arg0, f14_arg1, f14_arg2)
	f14_arg0.lockImage:hide()
	f14_arg0.camoImage:hide()
	f14_arg0.camoPreviewTitle:setText("")
	f14_arg0.xpRewardText:setText("")
	local f14_local0 = 20
	f14_arg0.camoImage:setLeftRight(true, true, f14_local0, -f14_local0)
	if f14_arg1.lockImage then
		f14_arg0.camoPreviewTitle:setText(Engine.Localize("MPUI_REWARDS"))
		f14_arg0.camoImage:show()
		f14_arg0.camoImage:setImage(RegisterMaterial(f14_arg1.camoImageName))
		f14_arg0.lockImage:show()
		if f14_arg1.rewardXP then
			f14_arg0.xpRewardText:setText(Engine.Localize("RANK_XP", f14_arg1.rewardXP))
		end
	elseif f14_arg1.mtxImage then
		f14_arg0.camoPreviewTitle:setText(Engine.Localize("MPUI_PREVIEW"))
		f14_arg0.camoImage:show()
		f14_arg0.camoImage:setImage(RegisterMaterial(f14_arg1.camoImageName))
	else
		f14_arg0.camoPreviewTitle:setText(Engine.Localize("MPUI_EQUIPPED"))
		local f14_local1 = CoD.perController[f14_arg2].currentlyEquippedCamoImageName
		if f14_local1 then
			if f14_local1 == "menu_theater_nodata" then
				local f14_local2 = 70
				f14_arg0.camoImage:setLeftRight(false, false, -f14_local2 / 2, f14_local2 / 2)
			end
			f14_arg0.camoImage:show()
			f14_arg0.camoImage:setImage(RegisterMaterial(f14_local1))
		end
	end
end
function CoD.CACCamo.CamoButtonHighlighted(f15_arg0, f15_arg1)
	if f15_arg1.contentIndex then
		f15_arg0.camoTitle:setText(f15_arg1.button.nameText)
		if f15_arg1.hintText ~= nil then
			f15_arg0.camoDescription:setText(f15_arg1.hintText)
		else
			f15_arg0.camoDescription:setText("")
		end
		f15_arg0.progressBar:hide()
		if f15_arg1.button.showProgressBar and f15_arg1.button.challengeValue and f15_arg1.button.maxVal then
			f15_arg0.progressBar:show()
			f15_arg0.progressBar:update(f15_arg1.button.challengeValue, f15_arg1.button.maxVal)
		end
		CoD.CACCamo.UpdateCamoPreview(f15_arg0, f15_arg1.button, f15_arg1.controller)
		if f15_arg1.button.lockImage and not f15_arg1.button.overrideLock then
			f15_arg0:dispatchEventToParent({
				name = "remove_select_button"
			})
		end
	else
		f15_arg0.camoTitle:setText(Engine.Localize("MPUI_NONE_CAPS"))
		f15_arg0.camoDescription:setText("")
	end
end
function CoD.CACCamo.CamoButtonSelected(f16_arg0, f16_arg1)
	local f16_local0 = f16_arg1.button
	if f16_local0.lockImage and f16_local0.overrideLock and f16_local0.customEvent then
		f16_arg0:dispatchEventToParent({
			name = f16_local0.customEvent,
			controller = f16_arg1.controller
		})
	elseif f16_local0.mtxImage then
		local f16_local1 = CoD.CACUtility.GetWeaponOptionMTXName(f16_local0.weaponOption)
		if not Engine.HasMTX(f16_arg1.controller, f16_local1) then
			CoD.CACCamo.WeaponOptionToGainFocus = f16_local0.weaponOption
			if UIExpression.IsGuest(f16_arg1.controller) == 1 then
				f16_arg0:dispatchEventToParent({
					name = "open_no_guest_mtx",
					controller = f16_arg1.controller
				})
			elseif CoD.isPS3 then
				f16_arg0:dispatchEventToParent({
					name = "open_mtx_purchase",
					controller = f16_arg1.controller,
					userData = {
						mtxName = f16_local1,
						openingMenuName = "camo"
					}
				})
			else
				Engine.PurchaseMTX(f16_arg1.controller, f16_local1, "camo")
			end
		end
	else
		local f16_local1 = f16_arg0.m_ownerController
		local f16_local2 = UIExpression.GetWeaponOptionGroupIndex(nil, f16_arg1.contentIndex, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO)
		CoD.perController[f16_local1].chosenItem = f16_local2
		f16_arg0:processEvent({
			name = "equip",
			controller = f16_arg0.m_ownerController,
			button = f16_arg1.button
		})
	end
end
function CoD.CACCamo.CamoEquip(f17_arg0, f17_arg1)
	local f17_local0 = CoD.perController[f17_arg1.controller].knifePersonalization
	local f17_local1 = f17_arg1.controller
	local f17_local2 = CoD.perController[f17_local1].classNum
	local f17_local3 = CoD.perController[f17_local1].weaponSlot
	local f17_local4 = CoD.perController[f17_local1].chosenItem
	CoD.perController[f17_local1].chosenItem = nil
	if f17_local4 then
		if f17_local0 then
			Engine.SetClassItem(f17_local1, f17_local2, "knifecamo", f17_local4)
		else
			Engine.SetClassItem(f17_local1, f17_local2, f17_local3 .. "camo", f17_local4)
		end
		f17_arg0:dispatchEventToChildren({
			name = "update_class",
			controller = f17_local1,
			contentIndex = f17_local4
		})
		CoD.CACCamo.UpdateCamoPreview(f17_arg0, f17_arg1.button, f17_arg1.controller)
	end
	f17_arg0:dispatchEventToParent({
		name = "button_prompt_back",
		controller = f17_local1
	})
end
function CoD.CACCamo.SetupTagAndEmblemTab(f18_arg0, f18_arg1)
	CoD.CACCamo.CloseAllTabs(f18_arg0)
	f18_arg0:addBackButton()
	local f18_local0 = f18_arg0.m_ownerController
	local f18_local1 = CoD.perController[f18_local0].weaponSlot
	local f18_local2 = Engine.GetCustomClass(f18_local0, CoD.perController[f18_local0].classNum)
	f18_arg0.tagAndEmblemTabContainer = LUI.UIElement.new()
	f18_arg0.tagAndEmblemTabContainer:setLeftRight(true, true, 0, 0)
	f18_arg0.tagAndEmblemTabContainer:setTopBottom(true, true, 0, 0)
	f18_arg0:addElement(f18_arg0.tagAndEmblemTabContainer)
	f18_arg0.tagAndEmblemTabContainer.m_ownerController = f18_arg0.m_ownerController
	f18_arg0.tagAndEmblemTabContainer:registerEventHandler("content_button_highlighted", CoD.CACCamo.TagAndEmblemButtonHighlighted)
	f18_arg0.tagAndEmblemTabContainer:registerEventHandler("content_button_selected", CoD.CACCamo.TagAndEmblemButtonSelected)
	f18_arg0.tagAndEmblemTabContainer:registerEventHandler("equip", CoD.CACCamo.TagAndEmblemEquip)
	local f18_local3 = CoD.Menu.TitleHeight + 10
	local f18_local4 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = f18_local3,
		bottom = 0
	}
	f18_arg0.tagAndEmblemTabContainer.contentGrid = CoD.ContentGrid.new(CoD.CACCamo.TagAndEmblemGridColumns, f18_local4, CoD.CACCamo.TagAndEmblemGridItemWidth, CoD.CACCamo.TagAndEmblemGridItemHeight, CoD.CACCamo.GridItemSpacing)
	f18_arg0.tagAndEmblemTabContainer:addElement(f18_arg0.tagAndEmblemTabContainer.contentGrid)
	local f18_local5 = 4
	f18_local3 = -30 + f18_local3 + CoD.CACCamo.CamoGridItemHeight * f18_local5 + CoD.CACCamo.GridItemSpacing * (f18_local5 - 1) + 3 + CoD.HintText.Height + 5
	local f18_local6 = LUI.UIElement.new()
	f18_local6:setLeftRight(true, true, 0, 0)
	f18_local6:setTopBottom(true, true, f18_local3, 0)
	f18_arg0.tagAndEmblemTabContainer:addElement(f18_local6)
	local f18_local7 = 0
	f18_arg0.tagAndEmblemTabContainer.infoTitle = LUI.UIText.new()
	f18_arg0.tagAndEmblemTabContainer.infoTitle:setLeftRight(true, false, 0, 1)
	f18_arg0.tagAndEmblemTabContainer.infoTitle:setTopBottom(true, false, f18_local7, f18_local7 + CoD.textSize.Big)
	f18_arg0.tagAndEmblemTabContainer.infoTitle:setFont(CoD.fonts.Big)
	f18_arg0.tagAndEmblemTabContainer.infoTitle:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f18_local6:addElement(f18_arg0.tagAndEmblemTabContainer.infoTitle)
	f18_local7 = f18_local7 + CoD.textSize.Big
	f18_arg0.tagAndEmblemTabContainer.infoDescription = LUI.UIText.new()
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setLeftRight(true, false, 0, CoD.Menu.Width / 2)
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setTopBottom(true, false, f18_local7, f18_local7 + CoD.textSize.Default)
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setAlignment(LUI.Alignment.Left)
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setFont(CoD.fonts.Default)
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f18_arg0.tagAndEmblemTabContainer.infoDescription:setAlpha(0.4)
	f18_local6:addElement(f18_arg0.tagAndEmblemTabContainer.infoDescription)
	local f18_local8 = LUI.UIElement.new()
	f18_local8:setLeftRight(false, true, -(CoD.Menu.Width / 2) + 10, 0)
	f18_local8:setTopBottom(true, true, 0, 0)
	f18_local6:addElement(f18_local8)
	local f18_local9 = 280
	local f18_local10 = -70
	local f18_local11 = f18_local9 / 2
	f18_arg0.tagAndEmblemTabContainer.weaponImage = LUI.UIImage.new()
	f18_arg0.tagAndEmblemTabContainer.weaponImage:setLeftRight(false, true, -f18_local9 + 10, 10)
	f18_arg0.tagAndEmblemTabContainer.weaponImage:setTopBottom(true, false, f18_local10, f18_local10 + f18_local11)
	f18_local8:addElement(f18_arg0.tagAndEmblemTabContainer.weaponImage)
	CoD.CACCamo.AddTagAndEmblemButtons(f18_arg0.tagAndEmblemTabContainer, f18_arg0.m_ownerController, CoD.perController[f18_arg0.m_ownerController].classNum, CoD.perController[f18_arg0.m_ownerController].weaponSlot)
end
function CoD.CACCamo.AddTagAndEmblemButtons(f19_arg0, f19_arg1, f19_arg2, f19_arg3)
	local f19_local0 = Engine.GetCustomClass(f19_arg1, f19_arg2)
	local f19_local1 = f19_local0[f19_arg3]
	f19_arg0.weaponItemIndex = f19_local1
	f19_arg0.weaponImage:registerAnimationState("weapon_image", {
		material = RegisterMaterial(UIExpression.GetItemImage(nil, f19_local1) .. "_big")
	})
	f19_arg0.weaponImage:animateToState("weapon_image")
	local f19_local2 = tonumber(UIExpression.TableLookup(nil, CoD.attachmentTable, 1, "tag", 0))
	local f19_local3 = UIExpression.GetWeaponOptionGroupIndex(nil, 0, CoD.CACUtility.WEAPONOPTION_GROUP_TAG)
	local f19_local4 = CoD.ContentGridButton.new(f19_local2)
	f19_local4.weaponItemIndex = f19_local1
	f19_local4.weaponOption = f19_local3
	f19_local4.gainFocusSFX = "cac_grid_nav"
	f19_local4.actionSFX = "cac_grid_equip_item"
	f19_local4.hintText = Engine.Localize("FEATURE_GUN_TAG_DESC")
	f19_local4:registerEventHandler("update_class", CoD.CACCamo.TagAndEmblemUpdateClass)
	CoD.ContentGridButton.SetupButtonText(f19_local4, Engine.Localize(UIExpression.GetWeaponOptionName(nil, f19_local3)))
	CoD.ContentGridButton.SetupButtonImages(f19_local4, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
	if Engine.IsWeaponOptionNew(f19_arg1, f19_local1, f19_local3) then
		f19_local4:setNew(true, f19_arg1)
	else
		f19_local4:setNew(false, f19_arg1)
	end
	local f19_local5 = 10
	local f19_local6 = "Big"
	local f19_local7 = CoD.fonts[f19_local6]
	local f19_local8 = CoD.textSize[f19_local6]
	local f19_local9 = Engine.Localize("FEATURE_CLAN_TAG_CAPS")
	local f19_local10 = CoD.ClanTag.GetClanName(f19_arg1)
	if f19_local10 ~= "" then
		f19_local9 = f19_local10
		f19_local4:setInactive(false)
	else
		f19_local4:setInactive(true)
	end
	f19_local4.itemImage = LUI.UIText.new()
	f19_local4.itemImage:setLeftRight(true, true, 0, 0)
	f19_local4.itemImage:setTopBottom(false, false, -f19_local5 - f19_local8 / 2, -f19_local5 + f19_local8 / 2)
	f19_local4.itemImage:setPriority(-70)
	f19_local4.itemImage:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f19_local4.itemImage:setFont(f19_local7)
	f19_local4.itemImage:setAlignment(LUI.Alignment.Center)
	f19_local4.itemImage:setText("[" .. f19_local9 .. "]")
	f19_local4:addElement(f19_local4.itemImage)
	f19_arg0.contentGrid:addButton(f19_local4)
	local f19_local11 = tonumber(UIExpression.TableLookup(nil, CoD.attachmentTable, 1, "emblem", 0))
	local f19_local12 = UIExpression.GetWeaponOptionGroupIndex(nil, 0, CoD.CACUtility.WEAPONOPTION_GROUP_EMBLEM)
	local f19_local13 = CoD.ContentGridButton.new(f19_local11)
	f19_local13.weaponItemIndex = f19_local1
	f19_local13.weaponOption = f19_local12
	f19_local13.gainFocusSFX = "cac_grid_nav"
	f19_local13.actionSFX = "cac_grid_equip_item"
	f19_local13.hintText = Engine.Localize("FEATURE_GUN_EMBLEM_DESC")
	f19_local13:registerEventHandler("update_class", CoD.CACCamo.TagAndEmblemUpdateClass)
	CoD.ContentGridButton.SetupButtonText(f19_local13, Engine.Localize(UIExpression.GetWeaponOptionName(nil, f19_local12)))
	CoD.ContentGridButton.SetupButtonImages(f19_local13, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
	if Engine.IsWeaponOptionNew(f19_arg1, f19_local1, f19_local12) then
		f19_local13:setNew(true, f19_arg1)
	else
		f19_local13:setNew(false, f19_arg1)
	end
	local f19_local14 = 2
	local f19_local15 = CoD.ContentGridButton.TitleHeight + 4
	local f19_local16 = CoD.CACCamo.TagAndEmblemGridItemHeight - f19_local15 - f19_local14 - 1
	local f19_local17 = f19_local16
	local f19_local18 = UIExpression.GetXUID(f19_arg1)
	f19_local13:setImage("", f19_local17, f19_local16)
	f19_local13.itemImage:setTopBottom(true, false, f19_local14, f19_local14 + f19_local16)
	f19_local13.itemImage:setPriority(-70)
	f19_local13.itemImage:setupPlayerEmblemByXUID(f19_local18)
	f19_arg0.contentGrid:addButton(f19_local13)
	f19_arg0:dispatchEventToChildren({
		name = "update_class",
		controller = f19_arg1
	})
	f19_local4:processEvent({
		name = "gain_focus",
		controller = f19_arg1
	})
end
function CoD.CACCamo.GetTagAndEmblemWeaponOptionGroup(f20_arg0)
	local f20_local0
	local f20_local1
	if f20_arg0 ~= nil then
		f20_local1 = UIExpression.TableLookup(nil, CoD.attachmentTable, 0, f20_arg0, 1)
	end
	if f20_local1 == "tag" then
		f20_local0 = CoD.CACUtility.WEAPONOPTION_GROUP_TAG
	elseif f20_local1 == "emblem" then
		f20_local0 = CoD.CACUtility.WEAPONOPTION_GROUP_EMBLEM
	end
	return f20_local0
end
function CoD.CACCamo.TagAndEmblemButtonHighlighted(f21_arg0, f21_arg1)
	if f21_arg1.contentIndex then
		local f21_local0
		local f21_local1 = CoD.CACCamo.GetTagAndEmblemWeaponOptionGroup(f21_arg1.contentIndex)
		if f21_arg1.button.lockImage then
			f21_arg0:dispatchEventToParent({
				name = "remove_select_button"
			})
		end
		if f21_local1 ~= nil then
			local f21_local2 = UIExpression.GetWeaponOptionGroupIndex(nil, 0, f21_local1)
			f21_arg0.infoTitle:setText(Engine.Localize(UIExpression.GetWeaponOptionName(nil, f21_local2)))
			if f21_arg1.hintText ~= nil then
				f21_arg0.infoDescription:setText(f21_arg1.hintText)
			else
				f21_arg0.infoDescription:setText("")
			end
		end
	end
end
function CoD.CACCamo.TagAndEmblemButtonSelected(f22_arg0, f22_arg1)
	local f22_local0 = f22_arg0.m_ownerController
	local f22_local1 = CoD.CACCamo.GetTagAndEmblemWeaponOptionGroup(f22_arg1.contentIndex)
	local f22_local2 = UIExpression.GetWeaponOptionGroupIndex(nil, 0, f22_local1)
	CoD.perController[f22_local0].chosenItem = f22_local2
	if f22_arg1.button.inactive ~= true then
		f22_arg0:processEvent({
			name = "equip",
			controller = f22_arg0.m_ownerController
		})
	end
end
function CoD.CACCamo.TagAndEmblemEquip(f23_arg0, f23_arg1)
	local f23_local0 = f23_arg1.controller
	local f23_local1 = CoD.perController[f23_local0].classNum
	local f23_local2 = CoD.perController[f23_local0].weaponSlot
	local f23_local3 = CoD.perController[f23_local0].chosenItem
	CoD.perController[f23_local0].chosenItem = nil
	if f23_local3 ~= nil then
		local f23_local4 = UIExpression.TableLookup(nil, CoD.attachmentTable, 0, f23_local3, 1)
		if f23_local4 ~= nil then
			local f23_local5 = f23_local2 .. f23_local4
			local f23_local6 = Engine.GetCustomClass(f23_local0, f23_local1)
			local f23_local7 = f23_local6[f23_local5]
			if f23_local3 == f23_local7 then
				Engine.SetClassItem(f23_local0, f23_local1, f23_local5, 0)
			else
				Engine.SetClassItem(f23_local0, f23_local1, f23_local5, f23_local3)
			end
			f23_arg0:dispatchEventToChildren({
				name = "update_class",
				controller = f23_local0
			})
		end
	end
end
function CoD.CACCamo.TagAndEmblemUpdateClass(f24_arg0, f24_arg1)
	f24_arg0.selectedFill:setAlpha(0)
	f24_arg0.glowGradFront:setRGB(CoD.GrenadeGridButton.glowFrontColor.r, CoD.GrenadeGridButton.glowFrontColor.g, CoD.RewardGridButton.glowFrontColor.b)
	f24_arg0.glowGradFront:setAlpha(0.05)
	local f24_local0 = f24_arg1.controller
	local f24_local1 = CoD.perController[f24_local0].classNum
	local f24_local2 = Engine.GetCustomClass(f24_local0, f24_local1)
	local f24_local3 = UIExpression.TableLookup(nil, CoD.attachmentTable, 0, f24_arg0.contentIndex, 1)
	local f24_local4 = CoD.perController[f24_local0].weaponSlot
	local f24_local5 = f24_local4 .. f24_local3
	local f24_local6 = f24_local2[f24_local5]
	local f24_local7 = f24_arg0.contentIndex
	if f24_local7 == f24_local6 then
		f24_arg0.selectedFill:setAlpha(0.2)
		f24_arg0.glowGradFront:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		f24_arg0.glowGradFront:setAlpha(0.2)
	end
	local f24_local8 = Engine.GetItemOptionLocked(f24_arg1.controller, f24_arg0.weaponItemIndex, f24_local7)
	f24_arg0:setLocked(f24_local8)
	if f24_local8 then
		f24_arg0.hintText = Engine.Localize("MPUI_WEAPON_PLEVELN_REQ", UIExpression.GetWeaponOptionUnlockPLevel(nil, f24_local7))
	else
		f24_arg0:setActionPromptString(Engine.Localize("MENU_SELECT"))
	end
end
function CoD.CACCamo.HandleMTXChanged(f25_arg0, f25_arg1)
	if f25_arg1.controller ~= f25_arg0.m_ownerController then
		return
	end
	local f25_local0 = CoD.CACCamo.WeaponOptionToGainFocus
	if f25_local0 then
		local f25_local1 = tonumber(UIExpression.TableLookup(nil, "mp/attachmenttable.csv", 0, f25_local0, 5)) or 0
		local f25_local2
		if f25_local1 > 0 then
			CoD.CACCamo.SetupDlc2Tab(f25_arg0, f25_arg1)
			f25_local2 = f25_arg0.dlc2CamoTabContainer
		else
			CoD.CACCamo.SetupDlcTab(f25_arg0, f25_arg1)
			f25_local2 = f25_arg0.dlcCamoTabContainer
		end
		local f25_local3
		if f25_local2 and f25_local2.contentGrid then
			for f25_local7, f25_local8 in ipairs(f25_local2.contentGrid.buttons) do
				if f25_local3 == nil then
					f25_local3 = f25_local8
				end
				if f25_local8.weaponOption == f25_local0 then
					f25_local3 = f25_local8
				else
					f25_local8:processEvent({
						name = "lose_focus",
						controller = f25_arg1.controller
					})
				end
			end
		end
		if f25_local3 then
			f25_local3:processEvent({
				name = "gain_focus",
				controller = f25_arg1.controller
			})
		end
	end
end
function CoD.CACCamo.OpenMTXPurchase(f26_arg0, f26_arg1)
	f26_arg0:openPopup("MTXPurchase", f26_arg1.controller, f26_arg1.userData)
end
function CoD.CACCamo.OpenNoGuestMTX(f27_arg0, f27_arg1)
	local f27_local0 = f27_arg0:openPopup("Error", controller)
	f27_local0:setMessage(Engine.Localize("XBOXLIVE_NOGUESTACCOUNTS"))
end
