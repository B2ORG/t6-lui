require("T6.SlotListGridButton")
CoD.CACGrenadesButton = {}
CoD.CACGrenadesButton.IconSizeRatio = 0.75
function CoD.CACGrenadesButton.new(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = "CACGrenadesButton." .. f1_arg0
	local f1_local1 = CoD.SlotListGridButton.new(f1_local0, f1_arg2, math.min(f1_arg1, CoD.SlotList.SlotHeight))
	f1_local1.weaponStatName = f1_arg0
	f1_local1.slotList.canEdit = CoD.CACGrenadesButton.CanEdit
	f1_local1.slotList.setupElementsFunction = CoD.CACGrenadesButton.GrenadeSetup
	f1_local1.slotList.addPreviewElementsFunction = CoD.CACGrenadesButton.AddBonusCardPreviewElements
	f1_local1:registerEventHandler("button_over", CoD.CACGrenadesButton.ButtonOver)
	f1_local1:registerEventHandler("slotlist_button_action", CoD.CACGrenadesButton.SlotListButtonAction)
	f1_local1:registerEventHandler("slotlist_unequip", CoD.CACGrenadesButton.SlotListUnequip)
	f1_local1:registerEventHandler("update_class", CoD.CACGrenadesButton.UpdateClassData)
	return f1_local1
end
function CoD.CACGrenadesButton.SlotListButtonAction(f2_arg0, f2_arg1)
	f2_arg0:dispatchEventToParent({
		name = "grenades_chosen",
		controller = f2_arg1.controller,
		weaponSlot = f2_arg0.weaponStatName,
		slotIndex = f2_arg1.slotIndex,
		button = f2_arg0.slotList.slots[f2_arg1.slotIndex]
	})
end
function CoD.CACGrenadesButton.ButtonPromptUnequip(f3_arg0, f3_arg1)
	f3_arg0:removeUnequipPrompt()
	f3_arg0:dispatchEventToParent({
		name = "grenades_chosen",
		controller = f3_arg1.controller,
		weaponSlot = f3_arg0.weaponStatName,
		slotIndex = f3_arg0.slotIndex,
		button = f3_arg0
	})
end
function CoD.CACGrenadesButton.UpdateClassData(f4_arg0, f4_arg1)
	if f4_arg0.weaponStatName == CoD.CACUtility.loadoutSlotNames.primaryGrenade then
		if CoD.CACUtility.IsBonusCardEquippedByName(f4_arg1.class, "bonuscard_two_tacticals") then
			f4_arg0:setTitle(Engine.Localize("MPUI_SECOND_SPECIAL_GRENADE_CAPS"))
		else
			f4_arg0:setTitle(Engine.Localize("MPUI_PRIMARY_GRENADE_CAPS"))
		end
	end
	local f4_local0 = f4_arg1.class[f4_arg0.weaponStatName]
	local f4_local1 = f4_arg1.class[f4_arg0.weaponStatName .. "count"]
	local f4_local2 = CoD.CACUtility.IsBonusCardEquippedByName(f4_arg1.class, "bonuscard_danger_close") and f4_arg0.weaponStatName == CoD.CACUtility.loadoutSlotNames.primaryGrenade
	local f4_local3 = CoD.CACUtility.IsBonusCardEquippedByName(f4_arg1.class, "bonuscard_two_tacticals")
	if not f4_local1 then
		f4_local1 = 0
	end
	local f4_local4 = {}
	local f4_local5
	local f4_local6 = 0
	if f4_arg0.weaponStatName == CoD.CACUtility.loadoutSlotNames.primaryGrenade and not f4_local3 then
		f4_local5 = 1
		if f4_local2 or f4_arg0.showBonuscardPreview == true then
			f4_local6 = 1
		end
	else
		f4_local5 = 2
	end
	if f4_local5 == 0 then
		f4_local5 = 1
	end
	if f4_local0 ~= nil then
		local f4_local7 = math.min(f4_local5 + f4_local6, Engine.GetMaxAmmoForItem(f4_local0))
		if f4_local7 < f4_local5 + f4_local6 then
			f4_local5 = f4_local7
			f4_local6 = 0
		end
	end
	local f4_local7 = 0
	local f4_local8
	if f4_local0 ~= nil then
		for f4_local12 = 1, f4_local5 + f4_local6 do
			local f4_local13 = Engine.GetClassItem(f4_arg1.controller, f4_arg1.classNum, f4_arg0.weaponStatName .. "status" .. f4_local12)
			if f4_local13 == 1 then
				f4_local4[f4_local12] = UIExpression.GetItemImage(nil, f4_local0) .. "_256"
				f4_local7 = f4_local7 + 1
			end
		end
		f4_local8 = Engine.IsItemIndexRestricted(f4_local0)
		f4_arg0.slotList.hasGrenades = true
	else
		f4_arg0.slotList.hasGrenades = false
	end
	if f4_local7 > 0 and f4_local0 ~= nil then
		local f4_local9 = Engine.Localize(UIExpression.GetItemName(nil, f4_local0))
		if f4_local7 > 1 then
			f4_local9 = f4_local9 .. " x" .. f4_local7
		end
		f4_arg0:setSubtitle(f4_local9)
	else
		f4_arg0:setSubtitle("")
	end
	f4_arg0.slotList:update(f4_local5, f4_local6, f4_local4, f4_arg1.preview, nil, f4_local2)
	local f4_local9 = f4_arg0.slotList.slotHeight * CoD.CACGrenadesButton.IconSizeRatio
	local f4_local10 = f4_arg0.slotList.slots[1]
	f4_local10.icon:setLeftRight(false, false, -f4_local9 / 2, f4_local9 / 2)
	f4_local10.icon:setTopBottom(false, false, -f4_local9 / 2, f4_local9 / 2)
	local f4_local11 = RegisterMaterial("kd_chart_plus")
	for f4_local15 = 2, f4_local5 + f4_local6 do
		local f4_local16 = f4_arg0.slotList.slots[f4_local15]
		CoD.CACGrenadesButton.SetupSmallGrenadeButton(f4_arg0.slotList, f4_local16, f4_local15)
		f4_local16.handleUnequipPrompt = CoD.CACGrenadesButton.ButtonPromptUnequip
		f4_local16.weaponStatName = f4_arg0.weaponStatName
		f4_local16.slotIndex = f4_local15
		if f4_local16.plusSign then
			f4_local16.plusSign:close()
			f4_local16.plusSign = nil
		end
		if f4_arg1.preview ~= true then
			if f4_local7 == 0 then
				f4_local16.icon:setAlpha(0)
			elseif f4_local7 == 1 then
				f4_local16.icon:setAlpha(0)
				local f4_local17 = 40
				f4_local16.plusSign = LUI.UIImage.new()
				f4_local16.plusSign:setLeftRight(false, false, -f4_local17 / 2, f4_local17 / 2)
				f4_local16.plusSign:setTopBottom(false, false, -f4_local17 / 2, f4_local17 / 2)
				f4_local16.plusSign:setImage(f4_local11)
				f4_local16:addElement(f4_local16.plusSign)
			elseif f4_local7 > 1 then
			end
		end
	end
	for f4_local15, f4_local16 in ipairs(f4_arg0.slotList.slots) do
		f4_local16:setRestrictedImage(f4_local8)
	end
	if not CoD.isSinglePlayer then
		f4_arg0:setNew(Engine.IsLoadoutSlotNew(f4_arg1.controller, f4_arg0.weaponStatName))
	end
end
function CoD.CACGrenadesButton.SetupSmallGrenadeButton(f5_arg0, f5_arg1, f5_arg2)
	local f5_local0 = f5_arg0.slotHeight * 0.7
	local f5_local1 = f5_local0 * 1.1
	local f5_local2 = 0
	local f5_local3 = f5_arg0.slotWidth + f5_arg0.spacing + f5_local1 * (f5_arg2 - 2)
	local f5_local4 = {
		leftAnchor = true,
		rightAnchor = false,
		left = f5_local3,
		right = f5_local3 + f5_local1,
		topAnchor = true,
		bottomAnchor = false,
		top = f5_local2,
		bottom = f5_local2 + f5_local0,
		zoom = 0
	}
	f5_arg1:registerAnimationState("default", f5_local4)
	f5_arg1:animateToState("default")
	if f5_arg1.icon then
		local f5_local5 = f5_local0 * CoD.CACGrenadesButton.IconSizeRatio
		local f5_local6 = {
			leftAnchor = false,
			rightAnchor = false,
			left = -f5_local5 / 2,
			right = f5_local5 / 2,
			topAnchor = false,
			bottomAnchor = false,
			top = -f5_local5 / 2,
			bottom = f5_local5 / 2
		}
		f5_arg1.icon:registerAnimationState("default", f5_local6)
		f5_arg1.icon:animateToState("default")
	end
	CoD.GrowingGridButton.SetupUnequipButton(f5_arg1, nil, nil, nil)
end
function CoD.CACGrenadesButton.CanEdit(f6_arg0)
	return CoD.SlotList.CanEdit(f6_arg0)
end
function CoD.CACGrenadesButton.SlotListUnequip(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.controller
	local f7_local1
	if CoD.isSinglePlayer == true then
		f7_local1 = CoD.perController[f7_local0].classNumInternal
	else
		f7_local1 = CoD.perController[f7_local0].classNum
	end
	local f7_local2 = f7_arg0.weaponStatName
	CoD.EquipNotification.AddToNotificationQueue("item", "unequipped", UIExpression.GetItemName(nil, Engine.GetClassItem(f7_local0, f7_local1, f7_local2)))
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2, 0)
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2 .. "status1", 0)
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2 .. "status2", 0)
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2 .. "status3", 0)
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2 .. "count", 0)
end
function CoD.CACGrenadesButton.GrenadeSetup(f8_arg0)
	CoD.CustomClass.SetupButtonImages(f8_arg0, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
	CoD.GrowingGridButton.SetupUnequipButton(f8_arg0, 5, -4, 20, 8)
end
function CoD.CACGrenadesButton.AddBonusCardPreviewElements(f9_arg0, f9_arg1, f9_arg2)
	CoD.CACGrenadesButton.SetupSmallGrenadeButton(f9_arg1, f9_arg0, f9_arg2)
	CoD.CustomClass.AddBonusCardPreviewElements(f9_arg0)
end
function CoD.CACGrenadesButton.ButtonOver(f10_arg0, f10_arg1)
	if CoD.CACUtility.highLightedGridButtonColumn ~= nil then
		CoD.CACUtility.lastHighLightedGridButtonColumn = CoD.CACUtility.highLightedGridButtonColumn
	end
	CoD.CACUtility.highLightedGridButtonColumn = "right"
	CoD.SlotListGridButton.ButtonOver(f10_arg0, f10_arg1)
end
