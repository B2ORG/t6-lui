require("T6.Menus.CRMiniFriendsList")
CoD.CRScorestreaks = {}
CoD.CRScorestreaks.NumStats = 2
CoD.CRScorestreaks.ChallengeIndexArray = {
	killstreak_rcbomb = {
		126,
		-1,
		-1
	},
	killstreak_spyplane = {
		819,
		-1,
		-1
	},
	killstreak_missile_drone = {
		130,
		-1,
		-1
	},
	killstreak_counteruav = {
		827,
		-1,
		-1
	},
	killstreak_supply_drop = {
		-1,
		-1,
		-1
	},
	killstreak_microwave_turret = {
		823,
		-1,
		-1
	},
	killstreak_remote_missile = {
		130,
		-1,
		-1
	},
	killstreak_planemortar = {
		130,
		-1,
		-1
	},
	killstreak_auto_turret = {
		126,
		-1,
		-1
	},
	killstreak_minigun = {
		126,
		-1,
		-1
	},
	killstreak_m32 = {
		126,
		-1,
		-1
	},
	killstreak_qrdrone = {
		130,
		-1,
		-1
	},
	killstreak_ai_tank_drop = {
		126,
		-1,
		-1
	},
	killstreak_helicopter_comlink = {
		130,
		-1,
		-1
	},
	killstreak_spyplane_direction = {
		835,
		-1,
		-1
	},
	killstreak_helicopter_guard = {
		130,
		-1,
		-1
	},
	killstreak_straferun = {
		130,
		-1,
		-1
	},
	killstreak_emp = {
		831,
		-1,
		-1
	},
	killstreak_remote_mortar = {
		130,
		-1,
		-1
	},
	killstreak_helicopter_player_gunner = {
		130,
		-1,
		-1
	},
	killstreak_dogs = {
		126,
		-1,
		-1
	},
	killstreak_missile_swarm = {
		130,
		-1,
		-1
	}
}
function CoD.CRScorestreaks.ListBoxButtonData(f1_arg0, f1_arg1, f1_arg2)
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
function CoD.CRScorestreaks.SetupElements(f2_arg0, f2_arg1)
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
	local f2_local4 = CoD.CRScorestreaks.NumStats
	local f2_local5 = 150
	local f2_local6 = 150
	f2_arg0.statsInfoBox = CoD.CRCommon.GetGenericStatsInfoBox(f2_local4, f2_local5, f2_local6, 200)
	f2_local3:addElement(f2_arg0.statsInfoBox)
	f2_arg0:addElement(f2_local3)
	f2_local1 = f2_local1 + f2_local2 + 30
	local f2_local7 = 50
	local f2_local8 = 350
	local f2_local9 = "Default"
	local f2_local10 = LUI.UIElement.new()
	f2_local10:setLeftRight(true, false, 8, f2_local8 - 8)
	f2_local10:setTopBottom(true, false, f2_local1, CoD.textSize[f2_local9])
	local f2_local11 = CoD.CRCommon.GetTextElem(f2_local9, "Left", Engine.Localize("MPUI_KILLSTREAK"), CoD.gray)
	local f2_local12 = CoD.CRCommon.GetTextElem(f2_local9, "Right", Engine.Localize("MENU_USED"), CoD.gray)
	f2_local10:addElement(f2_local11)
	f2_local10:addElement(f2_local12)
	f2_local1 = f2_local1 + 30
	local f2_local13 = LUI.UIElement.new()
	f2_local13:setLeftRight(true, false, 0, f2_local8)
	f2_local13:setTopBottom(true, true, f2_local1, -f2_local7)
	f2_arg0:addElement(f2_local10)
	f2_arg0:addElement(f2_local13)
	f2_arg0.listBox = CoD.CRCommon.GetGenericListBox(f2_arg1, f2_local8, CoD.CRScorestreaks.ListBoxButtonData)
	f2_local13:addElement(f2_arg0.listBox)
	local f2_local14 = 256
	local f2_local15 = f2_local14 / 4
	f2_local0 = CoD.Menu.Width / 2 + 50
	local f2_local16 = CoD.CRCommon.GetGenericBackingsContainer()
	f2_arg0.backingsContainer = f2_local16
	local f2_local17 = LUI.UIElement.new()
	f2_local17:setLeftRight(true, true, f2_local0, 0)
	f2_local17:setTopBottom(true, true, f2_local1, 0)
	f2_local17:addElement(f2_local16)
	f2_arg0:addElement(f2_local17)
	local f2_local18 = Engine.GetCombatRecordSortedItemInfo(0)
	if f2_local18 and f2_local18.numItems and f2_local18.numItems > 0 then
		f2_arg0.listBox:setTotalItems(f2_local18.numItems)
	end
end
function CoD.CRScorestreaks.ListBoxButtonGainFocus(f3_arg0, f3_arg1)
	if f3_arg1.mutables and f3_arg1.mutables.sortedItemInfo then
		local f3_local0 = f3_arg1.mutables.sortedItemInfo
		local f3_local1 = f3_local0.itemIndex
		local f3_local2 = CoD.CRCommon.GetStats(f3_arg1.controller, CoD.CRCommon.OtherPlayerCRMode).ItemStats[f3_local1].stats
		local f3_local3 = {}
		local f3_local4 = ""
		local f3_local5 = ""
		local f3_local6 = ""
		local f3_local7 = ""
		local f3_local8 = ""
		local f3_local9 = ""
		local f3_local10
		f3_arg0.currGameTypeLabel:setText(Engine.Localize(UIExpression.GetItemName(nil, f3_local1)))
		if f3_local2 then
			f3_local4 = f3_local2.used.StatValue:get()
			f3_local5 = f3_local2.kills.StatValue:get()
			f3_local6 = f3_local2.assists.StatValue:get()
			f3_local10 = UIExpression.GetItemImage(nil, f3_local1) .. "_menu"
		end
		if CoD.CRCommon.ComparisonModeOn then
			local f3_local11
			if CoD.CRCommon.OtherPlayerCRMode then
				f3_local11 = CoD.CRCommon.GetStats(f3_arg1.controller).ItemStats[f3_local1].stats
			else
				f3_local11 = CoD.CRCommon.GetStats(f3_arg1.controller, true).ItemStats[f3_local1].stats
			end
			if f3_local11 then
				f3_local7 = f3_local11.used.StatValue:get()
				f3_local8 = f3_local11.kills.StatValue:get()
				f3_local9 = f3_local11.assists.StatValue:get()
			end
		end
		table.insert(f3_local3, {
			baseValue = f3_local4,
			comparisonValue = f3_local7
		})
		local f3_local11
		local f3_local12 = UIExpression.TableLookup(controller, "mp/statsTable.csv", 0, tostring(f3_local1), 1)
		if f3_local12 ~= "passive" then
			f3_local11 = {
				Engine.Localize("MENU_USED"),
				Engine.Localize("MENU_KILLS")
			}
			table.insert(f3_local3, {
				baseValue = f3_local5,
				comparisonValue = f3_local8
			})
		else
			f3_local11 = {
				Engine.Localize("MENU_USED"),
				Engine.Localize("MENU_ASSISTS")
			}
			table.insert(f3_local3, {
				baseValue = f3_local6,
				comparisonValue = f3_local9
			})
		end
		f3_arg0.statsInfoBox:setLabels(f3_local11)
		f3_arg0.statsInfoBox:update(f3_local3, f3_local10)
		local f3_local13 = UIExpression.GetItemRef(nil, f3_local1)
		if f3_local13 and CoD.CREquipment.ChallengeIndexArray[f3_local13] then
			local f3_local14 = CoD.CRScorestreaks.ChallengeIndexArray[itemGroup]
			local f3_local15 = Engine.GetCombatRecordChallengeBackings(f3_arg1.controller, f3_arg1.mutables.sortedItemIndex, CoD.CRCommon.OtherPlayerCRMode == true, f3_local14[1], f3_local14[2], f3_local14[3])
			f3_arg0.backingsContainer:updateBackings(f3_arg1.controller, f3_local15)
		end
	end
end
function CoD.CRScorestreaks.CompareStats(f4_arg0, f4_arg1)
	if not CoD.CRCommon.OtherPlayerCRMode then
		f4_arg0:openPopup("CRMiniFriendsList", f4_arg1.controller)
	else
		f4_arg0:processEvent({
			name = "service_record_fetched"
		})
	end
end
function CoD.CRScorestreaks.FriendsStatsFetched(f5_arg0, f5_arg1)
	CoD.CRCommon.ComparisonModeOn = true
	f5_arg0.comparisonContainer:update(f5_arg0.m_ownerController)
	f5_arg0.listBox:refresh(true)
end
LUI.createMenu.CRScorestreaks = function (f6_arg0)
	local f6_local0 = CoD.Menu.New("CRScorestreaks")
	f6_local0:addLargePopupBackground()
	f6_local0:setOwner(f6_arg0)
	f6_local0:setPreviousMenu("Barracks")
	f6_local0:addBackButton()
	f6_local0.compareButtonPrompt = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_COMPARE"), f6_local0, "compare_stats", false, nil, false, nil, "C")
	f6_local0:addLeftButtonPrompt(f6_local0.compareButtonPrompt)
	f6_local0:addTitle(UIExpression.ToUpper(nil, Engine.Localize("MENU_SCORE_STREAKS_CAPS")))
	Engine.SortItemsForCombatRecord(f6_arg0, CoD.CRCommon.SortTypes.SCORESTREAKS, CoD.CRCommon.OtherPlayerCRMode == true)
	f6_local0:registerEventHandler("listbox_button_gain_focus", CoD.CRScorestreaks.ListBoxButtonGainFocus)
	f6_local0:registerEventHandler("service_record_fetched", CoD.CRScorestreaks.FriendsStatsFetched)
	f6_local0:registerEventHandler("compare_stats", CoD.CRScorestreaks.CompareStats)
	CoD.CRScorestreaks.SetupElements(f6_local0, f6_arg0)
	return f6_local0
end
