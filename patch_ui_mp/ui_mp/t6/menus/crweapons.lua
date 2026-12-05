require("T6.Menus.CRMiniFriendsList")
CoD.CRWeapons = {}
CoD.CRWeapons.NumStats = 4
CoD.CRWeapons.ChallengeIndexArray = {
	weapon_smg = {
		931,
		29,
		922
	},
	peacekeeper = {
		931,
		223,
		922
	},
	weapon_assault = {
		932,
		44,
		923
	},
	weapon_cqb = {
		933,
		74,
		924
	},
	weapon_lmg = {
		934,
		59,
		925
	},
	weapon_sniper = {
		935,
		89,
		926
	},
	weapon_pistol = {
		936,
		14,
		927
	},
	weapon_shotgun = {
		937,
		74,
		928
	},
	weapon_special = {
		938,
		145,
		929
	},
	weapon_launcher = {
		939,
		122,
		930
	}
}
CoD.CRWeapons.SpecialCaseWeapons = {
	smaw = {
		headshots = true,
		kdRatio = true,
		accuracy = true
	},
	fhj18 = {
		headshots = true,
		kdRatio = true,
		accuracy = true
	},
	usrpg = {
		headshots = true,
		kdRatio = true,
		accuracy = true
	},
	riotshield = {
		headshots = true,
		accuracy = true
	},
	crossbow = {
		headshots = true
	}
}
function CoD.CRWeapons.ListBoxButtonData(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = Engine.GetCombatRecordSortedItemInfo(f1_arg1 - 1)
	if not f1_local0 then
		return
	end
	f1_arg2.sortedItemInfo = f1_local0
	f1_arg2.sortedItemIndex = f1_arg1 - 1
	f1_arg2.itemName:setText("")
	f1_arg2.itemValue:setText("")
	if f1_local0 and f1_local0.itemIndex then
		f1_arg2.itemNameText = Engine.Localize(UIExpression.GetItemName(nil, f1_local0.itemIndex))
		f1_arg2.itemName:setText(f1_arg2.itemNameText)
	end
	if f1_local0 and f1_local0.itemValue then
		f1_arg2.itemValue:setText(f1_local0.itemValue)
	end
end
function CoD.CRWeapons.SetupElements(f2_arg0, f2_arg1)
	if CoD.CRCommon.CurrentXuid and CoD.CRCommon.CurrentXuid ~= "" and CoD.CRCommon.CurrentXuid ~= "0" then
		f2_arg0:addElement(CoD.MiniIdentity.GetMiniIdentity(f2_arg1, CoD.CRCommon.CurrentXuid))
	end
	f2_arg0.comparisonContainer = CoD.CRCommon.GetComparisonContainer()
	f2_arg0:addElement(f2_arg0.comparisonContainer)
	local f2_local0 = 0
	local f2_local1 = CoD.Menu.TitleHeight + 20
	f2_arg0.currGameTypeLabel = CoD.CRCommon.GetTextElem("Default", "Left", "", CoD.gray, f2_local1)
	f2_arg0:addElement(f2_arg0.currGameTypeLabel)
	f2_local1 = f2_local1 + CoD.textSize.Default + 8
	local f2_local2 = 185
	local f2_local3 = LUI.UIElement.new()
	f2_local3:setLeftRight(true, true, 0, 0)
	f2_local3:setTopBottom(true, false, f2_local1, f2_local1 + f2_local2)
	local f2_local4 = CoD.CRWeapons.NumStats
	local f2_local5 = 256
	local f2_local6 = 128
	f2_arg0.statsInfoBox = CoD.CRCommon.GetGenericStatsInfoBox(f2_local4, f2_local5, f2_local6)
	f2_local3:addElement(f2_arg0.statsInfoBox)
	f2_arg0:addElement(f2_local3)
	local f2_local7 = {
		Engine.Localize("MENU_KILLS"),
		Engine.Localize("MENU_LB_HEADSHOTS"),
		Engine.Localize("MENU_LB_ACCURACY"),
		Engine.Localize("MENU_KD_SHORT")
	}
	f2_arg0.statsInfoBox:setLabels(f2_local7)
	f2_local1 = f2_local1 + f2_local2 + 30
	local f2_local8 = 50
	local f2_local9 = 350
	local f2_local10 = "Default"
	local f2_local11 = LUI.UIElement.new()
	f2_local11:setLeftRight(true, false, 8, f2_local9 - 8)
	f2_local11:setTopBottom(true, false, f2_local1, CoD.textSize[f2_local10])
	local f2_local12 = CoD.CRCommon.GetTextElem(f2_local10, "Left", Engine.Localize("MPUI_WEAPON"), CoD.gray)
	local f2_local13 = CoD.CRCommon.GetTextElem(f2_local10, "Right", Engine.Localize("MENU_KILLS"), CoD.gray)
	f2_local11:addElement(f2_local12)
	f2_local11:addElement(f2_local13)
	f2_local1 = f2_local1 + 30
	local f2_local14 = LUI.UIElement.new()
	f2_local14:setLeftRight(true, false, 0, f2_local9)
	f2_local14:setTopBottom(true, true, f2_local1, -f2_local8)
	f2_arg0:addElement(f2_local11)
	f2_arg0:addElement(f2_local14)
	f2_arg0.listBox = CoD.CRCommon.GetGenericListBox(f2_arg1, f2_local9, CoD.CRWeapons.ListBoxButtonData)
	f2_local14:addElement(f2_arg0.listBox)
	local f2_local15 = 256
	local f2_local16 = f2_local15 / 4
	f2_local0 = CoD.Menu.Width / 2 + 50
	local f2_local17 = CoD.CRCommon.GetGenericBackingsContainer()
	f2_arg0.backingsContainer = f2_local17
	local f2_local18 = LUI.UIElement.new()
	f2_local18:setLeftRight(true, true, f2_local0, 0)
	f2_local18:setTopBottom(true, true, f2_local1, 0)
	f2_local18:addElement(f2_local17)
	f2_arg0:addElement(f2_local18)
	local f2_local19 = Engine.GetCombatRecordSortedItemInfo(0)
	if f2_local19 and f2_local19.numItems and f2_local19.numItems > 0 then
		f2_arg0.listBox:setTotalItems(f2_local19.numItems)
	end
end
function CoD.CRWeapons.HideStatForWeapon(f3_arg0, f3_arg1)
	if CoD.CRWeapons.SpecialCaseWeapons[f3_arg0] and CoD.CRWeapons.SpecialCaseWeapons[f3_arg0][f3_arg1] then
		return true
	end
end
function CoD.CRWeapons.ListBoxButtonGainFocus(f4_arg0, f4_arg1)
	if f4_arg1.mutables and f4_arg1.mutables.sortedItemInfo then
		local f4_local0 = f4_arg1.mutables.sortedItemInfo
		local f4_local1 = f4_local0.itemIndex
		local f4_local2 = CoD.CRCommon.GetStats(f4_arg1.controller, CoD.CRCommon.OtherPlayerCRMode).ItemStats[f4_local1].stats
		local f4_local3 = {}
		local f4_local4 = ""
		local f4_local5
		local f4_local6
		local f4_local7
		local f4_local8 = ""
		local f4_local9 = ""
		local f4_local10 = ""
		local f4_local11 = ""
		local f4_local12
		local f4_local13
		local f4_local14
		local f4_local15 = ""
		local f4_local16 = ""
		local f4_local17 = ""
		local f4_local18
		local f4_local19 = UIExpression.GetItemRef(nil, f4_local1)
		f4_arg0.currGameTypeLabel:setText(Engine.Localize(UIExpression.GetItemName(nil, f4_local1)))
		if f4_local2 then
			f4_local4 = f4_local2.kills.StatValue:get()
			f4_local5 = math.max(1, f4_local2.deathsDuringUse.StatValue:get())
			f4_local6 = f4_local2.hits.StatValue:get()
			f4_local7 = math.max(1, f4_local2.shots.StatValue:get())
			f4_local9 = f4_local2.headshots.StatValue:get()
			if f4_local5 then
				f4_local8 = string.format("%.2f", f4_local4 / f4_local5)
			end
			if f4_local7 then
				f4_local10 = string.format("%.2f", f4_local6 / f4_local7 * 100) .. "%"
			end
			f4_local18 = UIExpression.GetItemImage(nil, f4_local1) .. "_big"
		end
		if CoD.CRCommon.ComparisonModeOn then
			local f4_local20
			if CoD.CRCommon.OtherPlayerCRMode then
				f4_local20 = CoD.CRCommon.GetStats(f4_arg1.controller).ItemStats[f4_local1].stats
			else
				f4_local20 = CoD.CRCommon.GetStats(f4_arg1.controller, true).ItemStats[f4_local1].stats
			end
			if f4_local20 then
				f4_local11 = f4_local20.kills.StatValue:get()
				f4_local12 = math.max(1, f4_local20.deathsDuringUse.StatValue:get())
				f4_local13 = f4_local20.hits.StatValue:get()
				f4_local14 = math.max(1, f4_local20.shots.StatValue:get())
				f4_local16 = f4_local20.headshots.StatValue:get()
				if f4_local5 then
					f4_local15 = string.format("%.2f", f4_local11 / f4_local12)
				end
				if f4_local7 then
					f4_local17 = string.format("%.2f", f4_local13 / f4_local14 * 100) .. "%"
				end
			end
		end
		if CoD.CRWeapons.HideStatForWeapon(f4_local19, "headshots") then
			f4_local9 = "--"
			if f4_local16 ~= "" then
				f4_local16 = "--"
			end
		end
		if CoD.CRWeapons.HideStatForWeapon(f4_local19, "accuracy") then
			f4_local10 = "--"
			if f4_local17 ~= "" then
				f4_local17 = "--"
			end
		end
		if CoD.CRWeapons.HideStatForWeapon(f4_local19, "kdRatio") then
			f4_local8 = "--"
			if f4_local15 ~= "" then
				f4_local15 = "--"
			end
		end
		table.insert(f4_local3, {
			baseValue = f4_local4,
			comparisonValue = f4_local11
		})
		table.insert(f4_local3, {
			baseValue = f4_local9,
			comparisonValue = f4_local16
		})
		table.insert(f4_local3, {
			baseValue = f4_local10,
			comparisonValue = f4_local17
		})
		table.insert(f4_local3, {
			baseValue = f4_local8,
			comparisonValue = f4_local15
		})
		f4_arg0.statsInfoBox:update(f4_local3, f4_local18)
		local f4_local20 = UIExpression.GetItemGroup(nil, f4_local1)
		if f4_local20 == "weapon_smg" then
			local f4_local21 = UIExpression.GetItemRef(nil, f4_local1)
			if f4_local21 == "peacekeeper" then
				f4_local20 = f4_local21
			end
		end
		if f4_local20 and CoD.CRWeapons.ChallengeIndexArray[f4_local20] then
			local f4_local21 = CoD.CRWeapons.ChallengeIndexArray[f4_local20]
			local f4_local22 = Engine.GetCombatRecordChallengeBackings(f4_arg1.controller, f4_arg1.mutables.sortedItemIndex, CoD.CRCommon.OtherPlayerCRMode == true, f4_local21[1], f4_local21[2], f4_local21[3])
			f4_arg0.backingsContainer:updateBackings(f4_arg1.controller, f4_local22)
		end
	end
end
function CoD.CRWeapons.CompareStats(f5_arg0, f5_arg1)
	if not CoD.CRCommon.OtherPlayerCRMode then
		f5_arg0:openPopup("CRMiniFriendsList", f5_arg1.controller)
	else
		f5_arg0:processEvent({
			name = "service_record_fetched"
		})
	end
end
function CoD.CRWeapons.FriendsStatsFetched(f6_arg0, f6_arg1)
	CoD.CRCommon.ComparisonModeOn = true
	f6_arg0.comparisonContainer:update(f6_arg0.m_ownerController)
	f6_arg0.listBox:refresh(true)
end
LUI.createMenu.CRWeapons = function (f7_arg0)
	local f7_local0 = CoD.Menu.New("CRWeapons")
	f7_local0:addLargePopupBackground()
	f7_local0:setOwner(f7_arg0)
	f7_local0:setPreviousMenu("Barracks")
	f7_local0:addBackButton()
	f7_local0.compareButtonPrompt = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_COMPARE"), f7_local0, "compare_stats", false, nil, false, nil, "C")
	f7_local0:addLeftButtonPrompt(f7_local0.compareButtonPrompt)
	f7_local0:addTitle(UIExpression.ToUpper(nil, Engine.Localize("MPUI_WEAPONS_CAPS")))
	Engine.SortItemsForCombatRecord(f7_arg0, CoD.CRCommon.SortTypes.WEAPONS, CoD.CRCommon.OtherPlayerCRMode == true)
	f7_local0:registerEventHandler("listbox_button_gain_focus", CoD.CRWeapons.ListBoxButtonGainFocus)
	f7_local0:registerEventHandler("service_record_fetched", CoD.CRWeapons.FriendsStatsFetched)
	f7_local0:registerEventHandler("compare_stats", CoD.CRWeapons.CompareStats)
	CoD.CRWeapons.SetupElements(f7_local0, f7_arg0)
	return f7_local0
end
