require("T6.MFSlide")
require("T6.MFSlidePanel")
require("T6.CoD9Button")
CACGrenadeSelection_CreateGrenadesGrid = function (f1_arg0)
	local f1_local0 = f1_arg0.CAC
	local f1_local1 = 1
	local f1_local2 = 75
	local f1_local3 = f1_local2 * f1_local1
	local f1_local4 = 4
	local f1_local5 = CoD.ButtonGrid.new(f1_local4, {
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	}, f1_local2, f1_local3)
	f1_local5.maxSelections = CoD.CACUtility.maxGrenades
	f1_local5.typeName = "grenades"
	local f1_local6 = {}
	LUI.ConcatenateToTable(f1_local6, CoD.GetUnlockablesBySlotName(CoD.CACUtility.loadoutSlotNames.primaryGrenade))
	LUI.ConcatenateToTable(f1_local6, CoD.GetUnlockablesBySlotName(CoD.CACUtility.loadoutSlotNames.specialGrenade))
	table.sort(f1_local6, CoD.CACItemComparisonFunction)
	for f1_local10, f1_local11 in pairs(f1_local6) do
		local f1_local12 = f1_local5:addButton()
		f1_local12.itemIndex = f1_local11
		f1_local12.itemName = UIExpression.ToUpper(nil, Engine.Localize(UIExpression.GetItemName(nil, f1_local11)))
		f1_local12.itemDescription = Engine.Localize(UIExpression.GetItemDesc(nil, f1_local11))
		f1_local12.itemCost = UIExpression.GetItemAllocationCost(nil, f1_local11)
		f1_local12.CAC = f1_local0
		f1_local12.currentQuantity = 0
		f1_local12:registerEventHandler("button_over", CACWeaponSlot_ItemButtonOver)
		f1_local12:registerEventHandler("button_action", CACGrenadeSelection_GrenadeButtonAction)
		f1_local12:registerEventHandler("increment_quantity", CACGrenadeSelection_IncrementQuantity)
		f1_local12:registerEventHandler("decrement_quantity", CACGrenadeSelection_DecrementQuantity)
		local f1_local13 = UIExpression.GetItemImage(nil, f1_local11)
		local f1_local14 = RegisterMaterial(f1_local13)
		local f1_local15 = LUI.UIImage.new({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true,
			material = f1_local14,
			alpha = 1
		})
		f1_local15:registerAnimationState("disabled", {
			alpha = CoD.CAC.ButtonGridDisabledAlpha
		})
		f1_local12:addElement(f1_local15)
		local f1_local16 = LUI.UIText.new({
			left = -100,
			top = -CoD.textSize.Condensed / 2,
			right = 100,
			bottom = CoD.textSize.Condensed / 2,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			red = 0,
			green = 0,
			blue = 0,
			alpha = CoD.textAlpha,
			font = CoD.fonts.Condensed
		})
		f1_local12:addElement(f1_local16)
		f1_local12.itemImage = f1_local15
		f1_local12.itemMaterial = f1_local14
		f1_local12.quantityLabel = f1_local16
		local f1_local17 = 5
		local f1_local18 = CoD.CAC.ButtonGridLockImageSize
		local f1_local19 = CoD.CAC.ButtonGridLockImageSize
		local f1_local20 = LUI.UIImage.new({
			left = -f1_local18 - f1_local17,
			top = -f1_local19 - f1_local17,
			right = -f1_local17,
			bottom = -f1_local17,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = true,
			red = 1,
			green = 1,
			blue = 1,
			material = CoD.CAC.LockImageMaterial,
			alpha = 0
		})
		f1_local20:registerAnimationState("show", {
			alpha = 1
		})
		f1_local20:registerAnimationState("can_afford", {
			red = CoD.green.r,
			green = CoD.green.g,
			blue = CoD.green.b
		})
		f1_local20:registerAnimationState("cannot_afford", {
			red = 1,
			green = 1,
			blue = 1
		})
		f1_local12:addElement(f1_local20)
		f1_local12.lockImage = f1_local20
	end
	CoD.CAC.AddUnlockTokenText(f1_local5, "weapon_grenade", true, false)
	return f1_local5
end
CACGrenadeSelection_GrenadeButtonAction = function (f2_arg0, f2_arg1)
	if f2_arg0.disabled == true then
		return
	end
	local f2_local0 = f2_arg0.CAC
	local f2_local1 = f2_local0.m_ownerController
	local f2_local2 = f2_local0:getPanel("ItemsGrid")
	local f2_local3 = f2_local0:getAllocationSubtitle()
	local f2_local4 = CoD.perController[f2_local1].classNumInternal
	local f2_local5 = f2_arg0.itemIndex
	local f2_local6 = f2_arg0.itemCost
	Engine.PlaySound(CoD.CAC.ButtonActionSound)
	if f2_arg0.locked == true then
		CoD.CAC.PurchaseItemIfPossible(f2_arg0.CAC, f2_local1, f2_arg0)
		return
	end
	if f2_arg0.m_disableNavigation == true then
		local f2_local7 = f2_arg0.currentQuantity
		local f2_local8 = CoD.GetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.primaryGrenade)
		if UIExpression.IsItemPurchased(f2_local1, f2_local5) ~= 0 then
			if f2_local8 == nil or f2_local8 == 0 or f2_local8 == f2_local5 then
				CoD.SetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.primaryGrenade, f2_local5, f2_local7)
			else
				CoD.SetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.specialGrenade, f2_local5, f2_local7)
			end
		end
		CACGrenadeSelection_StopEditingQuantity(f2_local0)
		f2_local0:update()
		f2_local2:updateButtonGrid(f2_local3)
		if f2_arg0.selected == true then
			f2_local3:setAllocationChange(f2_arg0.itemCost)
		else
			f2_local3:setAllocationChange(-f2_arg0.itemCost)
		end
		return
	end
	f2_arg0.currentQuantity = 1
	if f2_arg0.selected == true then
		f2_arg0.currentQuantity = 0
		CoD.RemoveItemFromClass(f2_local1, f2_local4, f2_local5)
		f2_local0:update()
		f2_local2:updateButtonGrid(f2_local3)
		if f2_arg0.selected == true then
			f2_local3:setAllocationChange(f2_arg0.itemCost)
		else
			f2_local3:setAllocationChange(-f2_arg0.itemCost)
		end
		return
	end
	local f2_local7
	if CoD.GetMaxQuantity(f2_local5) == 1 then
		f2_local7 = true
	elseif f2_local3:canAfford(f2_local6 * 2) ~= true then
		f2_local7 = true
	end
	if f2_local7 == true then
		local f2_local8 = f2_arg0.currentQuantity
		CoD.CAC.PurchaseItemIfPossible(f2_arg0.CAC, f2_local1, f2_arg0)
		if UIExpression.IsItemPurchased(f2_local1, f2_local5) ~= 0 then
			local f2_local9 = CoD.GetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.primaryGrenade)
			if f2_local9 == nil or f2_local9 == 0 or f2_local9 == f2_local5 then
				CoD.SetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.primaryGrenade, f2_local5, f2_local8)
			else
				CoD.SetClassItem(f2_local1, f2_local4, CoD.CACUtility.loadoutSlotNames.specialGrenade, f2_local5, f2_local8)
			end
		end
		f2_local0:update()
		f2_local2:updateButtonGrid(f2_local3)
		if f2_arg0.selected == true then
			f2_local3:setAllocationChange(f2_arg0.itemCost)
		else
			f2_local3:setAllocationChange(-f2_arg0.itemCost)
		end
		return
	end
	f2_arg0.m_disableNavigation = true
	f2_arg0.itemImage:animateToState("disabled")
	local f2_local8 = RegisterMaterial("ui_arrow_left")
	local f2_local9 = 25
	f2_arg0.upArrow = LUI.UIImage.new({
		left = -f2_local9 / 2,
		top = -f2_local9,
		right = f2_local9 / 2,
		bottom = 0,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		zRot = -90,
		red = 0,
		green = 0,
		blue = 0,
		material = f2_local8
	})
	f2_arg0.downArrow = LUI.UIImage.new({
		left = -f2_local9 / 2,
		top = 0,
		right = f2_local9 / 2,
		bottom = f2_local9,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = true,
		zRot = 90,
		red = 0,
		green = 0,
		blue = 0,
		material = f2_local8
	})
	f2_arg0.bigItemQuantityLabel = LUI.UIText.new({
		left = -100,
		top = -CoD.textSize.Condensed / 2,
		right = 100,
		bottom = CoD.textSize.Condensed / 2,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		alpha = CoD.textAlpha,
		font = CoD.fonts.Condensed
	})
	f2_arg0:addElement(f2_arg0.bigItemQuantityLabel)
	f2_arg0.buttonRepeaterUp = LUI.UIButtonRepeater.new("up", "increment_quantity")
	f2_arg0:addElement(f2_arg0.buttonRepeaterUp)
	f2_arg0.buttonRepeaterDown = LUI.UIButtonRepeater.new("down", "decrement_quantity")
	f2_arg0:addElement(f2_arg0.buttonRepeaterDown)
	CACGrenadeSelection_UpdateQuantityChangeUI(f2_arg0)
	f2_local0.quantityButton = f2_arg0
	f2_local0:registerEventHandler("button_prompt_back", CACGrenadeSelection_StopEditingQuantity)
end
CACGrenadeSelection_UpdateQuantityChangeUI = function (f3_arg0)
	local f3_local0 = f3_arg0.CAC
	local f3_local1 = f3_local0:getAllocationSubtitle()
	local f3_local2 = f3_arg0.itemIndex
	local f3_local3 = f3_arg0.itemCost
	local f3_local4 = f3_arg0.currentQuantity
	local f3_local5 = f3_local4 * f3_local3
	local f3_local6 = CoD.GetMaxQuantity(f3_local2)
	local f3_local7 = f3_local0:getPanel("ItemsGrid")
	if CoD.useMouse then
		f3_local7:restrictMouseInputTo(f3_arg0)
	end
	local f3_local8 = f3_local4 < f3_local6 and f3_local1:canAfford(f3_local5 + f3_local3)
	if f3_local8 == true then
		f3_arg0:addElement(f3_arg0.upArrow)
	else
		f3_arg0.upArrow:close()
	end
	if f3_local4 == 1 then
		f3_arg0.downArrow:close()
	else
		f3_arg0:addElement(f3_arg0.downArrow)
	end
	f3_arg0.bigItemQuantityLabel:setText(Engine.Localize("MENU_MULTIPLIER_X", f3_local4))
	if f3_local1 ~= nil then
		f3_local1:setAllocationChange(-f3_local5)
	end
end
CACGrenadeSelection_IncrementQuantity = function (f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.CAC
	local f4_local1 = f4_local0:getAllocationSubtitle()
	local f4_local2 = f4_arg0.itemIndex
	local f4_local3 = f4_arg0.itemCost
	local f4_local4 = CoD.GetMaxQuantity(f4_local2)
	if f4_arg0.currentQuantity < f4_local4 then
		local f4_local5 = (f4_arg0.currentQuantity + 1) * f4_local3
		if f4_local1:canAfford(f4_local5) then
			f4_arg0.currentQuantity = f4_arg0.currentQuantity + 1
		end
	end
	CACGrenadeSelection_UpdateQuantityChangeUI(f4_arg0)
end
CACGrenadeSelection_DecrementQuantity = function (f5_arg0, f5_arg1)
	if f5_arg0.currentQuantity > 1 then
		f5_arg0.currentQuantity = f5_arg0.currentQuantity - 1
	end
	CACGrenadeSelection_UpdateQuantityChangeUI(f5_arg0)
end
CACGrenadeSelection_StopEditingQuantity = function (f6_arg0)
	local f6_local0 = f6_arg0.quantityButton
	f6_arg0.quantityButton = nil
	local f6_local1 = f6_arg0:getPanel("ItemsGrid")
	if CoD.useMouse then
		f6_local1:restrictMouseInputTo(nil)
	end
	f6_local0.itemImage:animateToState("default")
	f6_local0.currentQuantity = nil
	f6_local0.buttonRepeaterDown:close()
	f6_local0.buttonRepeaterDown = nil
	f6_local0.buttonRepeaterUp:close()
	f6_local0.buttonRepeaterUp = nil
	f6_local0.bigItemQuantityLabel:close()
	f6_local0.bigItemQuantityLabel = nil
	f6_local0.downArrow:close()
	f6_local0.downArrow = nil
	f6_local0.upArrow:close()
	f6_local0.upArrow = nil
	f6_local0.m_disableNavigation = nil
	f6_arg0:registerEventHandler("button_prompt_back", CACLoadOut_GrenadesBack)
end
