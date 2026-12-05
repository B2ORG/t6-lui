require("T6.MFSlide")
require("T6.MFSlidePanel")
require("T6.CoD9Button")
CACPerksSelection_CreatePerksGrid = function (f1_arg0)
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
	f1_local5.maxSelections = CoD.CACUtility.maxPerks
	f1_local5.typeName = "perks"
	local f1_local6 = {}
	for f1_local10 = 1, CoD.CACUtility.maxSpecialtySlots do
		LUI.ConcatenateToTable(f1_local6, CoD.GetUnlockablesBySlotName(CoD.CACUtility.loadoutSlotNames["specialty" .. f1_local10]))
	end
	table.sort(f1_local6, CoD.CACItemComparisonFunction)
	for f1_local10, f1_local11 in pairs(f1_local6) do
		local f1_local12 = f1_local5:addButton()
		f1_local12.itemIndex = f1_local11
		f1_local12.itemName = UIExpression.ToUpper(nil, Engine.Localize(UIExpression.GetItemName(nil, f1_local11)))
		f1_local12.itemDescription = Engine.Localize(UIExpression.GetItemDesc(nil, f1_local11))
		f1_local12.itemCost = UIExpression.GetItemAllocationCost(nil, f1_local11)
		f1_local12.CAC = f1_local0
		f1_local12:registerEventHandler("button_over", CACWeaponSlot_ItemButtonOver)
		f1_local12:registerEventHandler("button_action", CACPerkSelection_PerkButtonAction)
		local f1_local13 = UIExpression.GetItemImage(nil, f1_local11) .. "_256"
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
		f1_local12.itemImage = f1_local15
		f1_local12.itemMaterial = f1_local14
		local f1_local16 = 5
		local f1_local17 = CoD.CAC.ButtonGridLockImageSize
		local f1_local18 = CoD.CAC.ButtonGridLockImageSize
		local f1_local19 = LUI.UIImage.new({
			left = -f1_local17 - f1_local16,
			top = -f1_local18 - f1_local16,
			right = -f1_local16,
			bottom = -f1_local16,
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
		f1_local19:registerAnimationState("show", {
			alpha = 1
		})
		f1_local19:registerAnimationState("can_afford", {
			red = CoD.green.r,
			green = CoD.green.g,
			blue = CoD.green.b
		})
		f1_local19:registerAnimationState("cannot_afford", {
			red = 1,
			green = 1,
			blue = 1
		})
		f1_local12:addElement(f1_local19)
		f1_local12.lockImage = f1_local19
	end
	CoD.CAC.AddUnlockTokenText(f1_local5, "specialty", true, false)
	return f1_local5
end
CACPerkSelection_PerkButtonAction = function (f2_arg0, f2_arg1)
	if f2_arg0.disabled == true then
		return
	end
	local f2_local0 = f2_arg0.CAC
	local f2_local1 = f2_local0.m_ownerController
	local f2_local2 = CoD.perController[f2_local1].classNumInternal
	local f2_local3 = f2_arg0.itemIndex
	local f2_local4 = f2_local0:getPanel("ItemsGrid")
	local f2_local5 = f2_local0:getAllocationSubtitle()
	CoD.CAC.PurchaseItemIfPossible(f2_arg0.CAC, f2_local1, f2_arg0)
	for f2_local9 = 1, CoD.CACUtility.maxSpecialtySlots do
		local f2_local10 = CoD.CACUtility.loadoutSlotNames["specialty" .. f2_local9]
		local f2_local11 = CoD.GetClassItem(f2_local1, f2_local2, f2_local10)
		if f2_arg0.selected == true then
			if f2_local11 == f2_local3 then
				CoD.SetClassItem(f2_local1, f2_local2, f2_local10, 0)
				break
			end
		elseif (f2_local11 == nil or f2_local11 == 0 or f2_local11 == UIExpression.GetItemIndex(f2_local1, CoD.nullSpecialtyName)) and UIExpression.IsItemPurchased(f2_local1, f2_local3) ~= 0 then
			CoD.SetClassItem(f2_local1, f2_local2, f2_local10, f2_local3)
			break
		end
	end
	f2_local0:update()
	f2_local4:updateButtonGrid(f2_local5)
	if f2_arg0.selected == true then
		f2_local5:setAllocationChange(f2_arg0.itemCost)
	else
		f2_local5:setAllocationChange(-f2_arg0.itemCost)
	end
	Engine.PlaySound(CoD.CAC.ButtonActionSound)
end
