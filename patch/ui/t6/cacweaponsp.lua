require("T6.AllocationBar")
require("T6.CardCarouselList")
require("T6.WeaponLevel")
CoD.CACPrimaryWeapons = {}
CoD.CACPrimaryWeapons.ItemWidth = 192
CoD.CACPrimaryWeapons.ItemHeight = 146
CoD.CACPrimaryWeapons.HighlightedItemWidth = 345.59998
CoD.CACPrimaryWeapons.HighlightedItemHeight = 217.79999
function LUI.createMenu.CACPrimaryWeapons(f1_arg0)
	local f1_local0 = CoD.Menu.New("CACPrimaryWeapons")
	f1_local0:addLargePopupBackground()
	f1_local0:setOwner(f1_arg0)
	f1_local0:addSelectButton()
	f1_local0:addBackButton()
	f1_local0:registerEventHandler("equip", CoD.CACPrimaryWeapons.Equip)
	f1_local0:registerEventHandler("purchased", CoD.CACPrimaryWeapons.Purchased)
	f1_local0:registerEventHandler("weapon_chosen", CoD.CACPrimaryWeapons.WeaponChosen)
	f1_local0:registerEventHandler("card_gain_focus", CoD.CACPrimaryWeapons.CardGainFocus)
	f1_local0:registerEventHandler("card_lose_focus", CoD.CACPrimaryWeapons.CardLoseFocus)
	f1_local0:registerEventHandler("prestige_unlock", CoD.CACPrimaryWeapons.PrestigeUnlock)
	f1_local0:registerEventHandler("weapon_prestige", CoD.CACPrimaryWeapons.WeaponPrestige)
	f1_local0:registerEventHandler("remove_select_button", CoD.CACPrimaryWeapons.RemoveSelectButton)
	f1_local0:registerEventHandler("add_select_button", CoD.CACPrimaryWeapons.AddSelectButton)
	f1_local0:registerEventHandler("remove_prestige_unlock_button", CoD.CACPrimaryWeapons.RemovePrestigeUnlockButton)
	f1_local0:registerEventHandler("add_prestige_unlock_button", CoD.CACPrimaryWeapons.AddPrestigeUnlockButton)
	local f1_local1 = CoD.perController[f1_arg0].classNum
	local f1_local2 = CoD.perController[f1_arg0].weaponSlot
	local f1_local3 = Engine.GetCustomClass(f1_arg0, f1_local1)
	local f1_local4 = 0
	local f1_local5 = Engine.Localize("MPUI_" .. f1_local2 .. "_CAPS")
	if f1_local2 == "secondary" and CoD.CACUtility.IsBonusCardEquippedByName(f1_local3, "bonuscard_overkill") then
		f1_local5 = Engine.Localize("MPUI_SECOND_PRIMARY_WEAPON_CAPS")
	end
	f1_local0.header = LUI.UIText.new()
	f1_local0.header:setLeftRight(true, false, 0, 1)
	f1_local0.header:setTopBottom(true, false, f1_local4, f1_local4 + CoD.textSize.Big)
	f1_local0.header:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f1_local0.header:setFont(CoD.fonts.Big)
	f1_local0.header:setText(f1_local5)
	f1_local0:addElement(f1_local0.header)
	f1_local4 = f1_local4 + CoD.textSize.Big
	local f1_local6 = CoD.Menu.Width
	local f1_local7 = f1_local6 - CoD.AllocationStatus.Width
	local f1_local8 = f1_local4 + 15
	local f1_local9 = f1_local8 - CoD.AllocationStatus.Height
	local f1_local10 = CoD.AllocationStatus.new(f1_arg0, {
		leftAnchor = true,
		rightAnchor = false,
		left = f1_local7,
		right = f1_local6,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local9,
		bottom = f1_local8
	})
	f1_local0:addElement(f1_local10)
	local f1_local11 = 10
	local f1_local12 = f1_local8
	f1_local0.allocationBar = CoD.AllocationBar.New(f1_arg0, CoD.Menu.Width)
	f1_local0.allocationBar:setLeftRight(true, false, 0, CoD.Menu.Width)
	f1_local0.allocationBar:setTopBottom(true, false, f1_local12, f1_local12 + f1_local11)
	f1_local0:addElement(f1_local0.allocationBar)
	f1_local4 = f1_local4 + f1_local11 + 25
	local f1_local13 = {}
	f1_local13.hintTextLeft = 0
	f1_local13.hintTextWidth = 350
	f1_local13.hintTextTop = -7
	local f1_local14 = CoD.CardCarouselList.new(nil, f1_arg0, CoD.CACPrimaryWeapons.ItemWidth, CoD.CACPrimaryWeapons.ItemHeight, CoD.CACPrimaryWeapons.HighlightedItemWidth, CoD.CACPrimaryWeapons.HighlightedItemHeight, f1_local13)
	f1_local14:setLeftRight(true, true, 0, 0)
	f1_local14:setTopBottom(true, true, f1_local4, 0)
	f1_local0:addElement(f1_local14)
	f1_local14.titleListContainer.spacing = 0
	local f1_local15 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = -CoD.CoD9Button.Height,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local14.cardCarouselSize + 70,
		bottom = 0
	}
	f1_local14.titleListContainer:registerAnimationState("default", f1_local15)
	f1_local14.titleListContainer:animateToState("default")
	CoD.CACPrimaryWeapons.AddCarousels(f1_local14, f1_arg0, f1_local3)
	f1_local0:dispatchEventToChildren({
		name = "update_class",
		controller = f1_arg0,
		classNum = f1_local1,
		class = f1_local3
	})
	f1_local4 = f1_local4 + f1_local14.cardCarouselSize - 41
	local f1_local16 = CoD.CACPrimaryWeapons.HighlightedItemWidth + 80
	local f1_local17 = CoD.Menu.Width / 2
	local f1_local18 = 100
	local f1_local19 = {
		leftAnchor = true,
		rightAnchor = false,
		left = f1_local16,
		right = f1_local16 + f1_local17,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local4,
		bottom = f1_local4 + f1_local18
	}
	f1_local0.weaponAttributesList = CoD.WeaponAttributeList.new(f1_local17 - 60, f1_local19)
	f1_local0:addElement(f1_local0.weaponAttributesList)
	if CoD.ShouldShowWeaponLevel() then
		local f1_local20 = f1_local4 + f1_local18
		local f1_local21 = f1_local17 - 80
		local f1_local22 = {
			leftAnchor = true,
			rightAnchor = false,
			left = f1_local16,
			right = f1_local16 + f1_local21,
			topAnchor = true,
			bottomAnchor = false,
			top = f1_local20,
			bottom = f1_local20 + 50
		}
		f1_local0.weaponLevel = CoD.WeaponLevel.new(f1_local22, f1_local21)
		f1_local0:addElement(f1_local0.weaponLevel)
		f1_local0.weaponLevel:update(f1_arg0, f1_local3[f1_local2])
	end
	local f1_local20 = f1_local4 + 130
	local f1_local21 = LUI.UIImage.new()
	f1_local21:setLeftRight(true, false, 0, CoD.Menu.Width / 2 - 85)
	f1_local21:setTopBottom(true, false, f1_local20, f1_local20 + 1)
	f1_local21:setAlpha(0.05)
	f1_local0:addElement(f1_local21)
	if not Engine.AreAllItemsFree() then
		local f1_local22 = Engine.GetPlayerStats(f1_arg0)
		local f1_local23 = f1_local22.PlayerStatsList.PLEVEL.StatValue:get()
		if f1_local23 < tonumber(CoD.MAX_PRESTIGE) then
			local f1_local24 = CoD.CAC.CreateUnlockTokensFooter(f1_local0, f1_arg0)
			CoD.CAC.SetUnlockItemText(f1_local24, f1_arg0)
			f1_local0:addElement(f1_local24)
		end
	end
	f1_local14.cardCarousels[f1_local14.m_currentCardCarouselIndex].horizontalList:processEvent({
		name = "gain_focus",
		controller = f1_arg0
	})
	return f1_local0
end
function CoD.CACPrimaryWeapons.RemoveSelectButton(f2_arg0, f2_arg1)
	if f2_arg0.selectButton then
		f2_arg0.selectButton:close()
		f2_arg0.selectButton = nil
	end
end
function CoD.CACPrimaryWeapons.AddSelectButton(f3_arg0, f3_arg1)
	local f3_local0 = false
	local f3_local1 = false
	if f3_arg0.backButton then
		f3_local0 = true
		f3_arg0.backButton:close()
		f3_arg0.backButton = nil
	end
	if f3_arg0.prestigeUnlockButton then
		f3_local1 = true
		f3_arg0.prestigeUnlockButton:close()
		f3_arg0.prestigeUnlockButton = nil
	end
	if f3_arg0.selectButton then
		f3_arg0.selectButton:close()
		f3_arg0.selectButton = nil
	end
	f3_arg0:addSelectButton()
	if f3_local0 == true then
		f3_arg0:addBackButton()
	end
	if f3_local1 == true then
		f3_arg0:addPrestigeUnlockButton()
	end
end
function CoD.CACPrimaryWeapons.RemovePrestigeUnlockButton(f4_arg0, f4_arg1)
	if f4_arg0.prestigeUnlockButton then
		f4_arg0.prestigeUnlockButton:close()
		f4_arg0.prestigeUnlockButton = nil
	end
end
function CoD.CACPrimaryWeapons.AddPrestigeUnlockButton(f5_arg0, f5_arg1)
	if f5_arg0.prestigeUnlockButton == nil then
		f5_arg0:addPrestigeUnlockButton()
	end
end
function CoD.CACPrimaryWeapons.CardGainFocus(f6_arg0, f6_arg1)
	f6_arg0.weaponAttributesList:updateWeaponAttributes(f6_arg1.card.weaponItemIndex, f6_arg1.contentIndex)
	local f6_local0
	if f6_arg1.card.isLocked then
		f6_arg0.weaponAttributesList:setAlpha(0)
		f6_local0 = CoD.GetUnlockStringForItemIndex(f6_arg1.controller, f6_arg1.card.weaponItemIndex)
		if f6_arg0.weaponLevel then
			f6_arg0.weaponLevel:beginAnimation("hide")
			f6_arg0.weaponLevel:setAlpha(0)
		end
		f6_arg0:processEvent({
			name = "remove_select_button"
		})
	else
		f6_arg0.weaponAttributesList:setAlpha(1)
		f6_local0 = Engine.Localize(UIExpression.GetItemDesc(f6_arg1.controller, f6_arg1.card.weaponItemIndex))
		if f6_arg0.weaponLevel then
			f6_arg0.weaponLevel:beginAnimation("show")
			f6_arg0.weaponLevel:setAlpha(1)
			f6_arg0.weaponLevel:update(f6_arg1.controller, f6_arg1.card.weaponItemIndex)
		end
		f6_arg0:processEvent({
			name = "add_select_button"
		})
	end
	f6_arg0:dispatchEventToChildren({
		name = "highlighted",
		controller = f6_arg1.controller,
		weaponItemIndex = f6_arg1.card.weaponItemIndex
	})
	f6_arg0.weaponItemIndexHighlighted = f6_arg1.card.weaponItemIndex
	f6_arg0.highlightedButton = f6_arg1.card
	f6_arg0:dispatchEventToChildren({
		name = "hint_text_fade_in",
		hintText = f6_local0
	})
end
function CoD.CACPrimaryWeapons.CardLoseFocus(f7_arg0, f7_arg1)
	CoD.CAC.SetNewIcon(f7_arg1.card, false)
	Engine.SetItemAsOld(f7_arg1.controller, f7_arg1.card.weaponItemIndex)
	f7_arg0:dispatchEventToChildren({
		name = "hint_text_fade_out"
	})
end
function CoD.CACPrimaryWeapons.AddCarousels(f8_arg0, f8_arg1, f8_arg2)
	local f8_local0 = CoD.perController[f8_arg1].weaponSlot
	local f8_local1 = f8_arg2[f8_local0]
	local f8_local2 = CoD.CACUtility.IsBonusCardEquippedByName(f8_arg2, "bonuscard_overkill")
	local f8_local3
	if f8_local2 then
		if f8_local0 == CoD.CACUtility.loadoutSlotNames.primaryWeapon then
			f8_local3 = f8_arg2[CoD.CACUtility.loadoutSlotNames.secondaryWeapon]
		elseif f8_local0 == CoD.CACUtility.loadoutSlotNames.secondaryWeapon then
			f8_local3 = f8_arg2[CoD.CACUtility.loadoutSlotNames.primaryWeapon]
		end
	end
	if f8_local0 == "primary" or f8_local2 then
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_smg", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_assault", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_cqb", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_lmg", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_sniper", f8_local3, f8_local1, f8_local2)
		if CoD.CACPrimaryWeapons.GroupCount(f8_arg1, "weapon_special", f8_local3, f8_local2) > 0 then
			CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_special", f8_local3, f8_local1, f8_local2)
		end
	else
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_pistol", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_launcher", f8_local3, f8_local1, f8_local2)
		CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f8_arg0, f8_arg1, "weapon_special", f8_local3, f8_local1, f8_local2)
	end
	if f8_arg0.initialCarousel ~= nil and f8_arg0.initialCard ~= nil then
		f8_arg0:setInitialCarousel(f8_arg0.initialCarousel, f8_arg0.initialCard)
	end
end
function CoD.CACPrimaryWeapons.Border_CardSmall(f9_arg0, f9_arg1)
	f9_arg0:animateToState("default")
end
function CoD.CACPrimaryWeapons.Border_CardBig(f10_arg0, f10_arg1)
	f10_arg0:animateToState("big")
end
function CoD.CACPrimaryWeapons.GroupCount(f11_arg0, f11_arg1, f11_arg2, f11_arg3)
	local f11_local0 = 0
	local f11_local1 = CoD.GetUnlockablesByGroupName(f11_arg1)
	local f11_local2 = CoD.perController[f11_arg0].weaponSlot
	if f11_arg3 == true then
		f11_local2 = "primary"
	end
	for f11_local6, f11_local7 in ipairs(f11_local1) do
		local f11_local8 = Engine.GetLoadoutSlotForItem(f11_local7)
		if f11_local7 ~= f11_arg2 and f11_local8 == f11_local2 then
			f11_local0 = f11_local0 + 1
		end
	end
	return f11_local0
end
function CoD.CACPrimaryWeapons.AddWeaponGroupCarousel(f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4, f12_arg5)
	local f12_local0 = CoD.perController[f12_arg1].weaponSlot
	if f12_arg5 == true then
		f12_local0 = "primary"
	end
	local f12_local1 = function (f13_arg0)
		return Engine.WeaponGroupHasNewItem(f12_arg1, f12_arg2, f12_local0)
	end
	local f12_local2 = f12_arg0:addCardCarousel(Engine.Localize("MPUI_" .. f12_arg2 .. "_CAPS"), nil, f12_local1)
	local f12_local3 = CoD.GetUnlockablesByGroupName(f12_arg2)
	local f12_local4 = RegisterMaterial("cac_restricted")
	local f12_local5 = RegisterMaterial("menu_mp_lobby_locked_big")
	local f12_local6 = RegisterMaterial("menu_mp_lobby_token_64")
	for f12_local10, f12_local11 in ipairs(f12_local3) do
		local f12_local12 = Engine.GetLoadoutSlotForItem(f12_local11)
		if f12_local11 ~= f12_arg3 and f12_local12 == f12_local0 then
			local f12_local13 = UIExpression.TableLookup(nil, "mp/statsTable.csv", 0, f12_local11, 15)
			local f12_local14 = true
			local f12_local15 = true
			if CoD.isMultiplayer and f12_local13 ~= nil and f12_local13 ~= 0 and f12_local13 ~= "" then
				f12_local14 = Engine.HasDLCContent(f12_local13)
				f12_local15 = false
			end
			if f12_local15 == true or Dvar.tu_allowDLCWeapons:get() == true and (f12_local14 == true or Engine.HasSeasonPass(f12_arg1)) then
				local f12_local16 = f12_local2:addNewCard()
				f12_local16.weaponItemIndex = f12_local11
				f12_local16.iconMaterial = RegisterMaterial(UIExpression.GetItemImage(nil, f12_local11) .. "_big")
				f12_local16.icon = LUI.UIImage.new({
					leftAnchor = true,
					rightAnchor = true,
					left = 10,
					right = -10,
					topAnchor = true,
					bottomAnchor = true,
					top = 20,
					bottom = -30,
					red = 1,
					green = 1,
					blue = 1,
					material = f12_local16.iconMaterial
				})
				f12_local16:addElement(f12_local16.icon)
				f12_local16.title = LUI.UIText.new({
					leftAnchor = true,
					rightAnchor = true,
					left = 5,
					right = 0,
					topAnchor = false,
					bottomAnchor = true,
					top = -CoD.textSize.Default,
					bottom = 0,
					font = CoD.fonts.Default,
					red = CoD.offWhite.r,
					green = CoD.offWhite.g,
					blue = CoD.offWhite.b,
					alignment = LUI.Alignment.Left
				})
				f12_local16.titleText = Engine.Localize(UIExpression.GetItemName(nil, f12_local11))
				f12_local16.title:setText(f12_local16.titleText)
				f12_local16.title:setAlignment(LUI.Alignment.Left)
				f12_local16.title:registerAnimationState("button_over", {
					red = CoD.BOIIOrange.r,
					green = CoD.BOIIOrange.g,
					blue = CoD.BOIIOrange.b
				})
				LUI.UIButton.SetupElement(f12_local16.title)
				f12_local16:addElement(f12_local16.title)
				if UIExpression.IsItemLocked(f12_arg1, f12_local11) == 1 then
					f12_local16.lockedIcon = CoD.CAC.SetLockIcon(f12_local16, 64, f12_local5)
					f12_local16.isLocked = true
					f12_local16.icon:setAlpha(0)
					f12_local16:setAlpha(0.5)
					f12_local16.title:registerAnimationState("button_over", {
						red = 1,
						green = 1,
						blue = 1
					})
				elseif UIExpression.IsItemPurchased(f12_arg1, f12_local11) == 0 then
					f12_local16.tokenIcon = CoD.CAC.SetTokenIcon(f12_local16, f12_local6)
					f12_local16.icon:setAlpha(0.25)
				elseif Engine.IsItemIndexRestricted(f12_local11) then
					f12_local16.restrictedIcon = CoD.CAC.SetLockIcon(f12_local16, 32, f12_local4)
				end
				if Engine.IsItemNew(f12_arg1, f12_local11) then
					CoD.CAC.SetNewIcon(f12_local16, true)
				end
				if f12_local16.border then
					f12_local16.border:close()
				end
				if f12_local16.highlightedborder then
					f12_local16.highlightedborder:close()
				end
				CoD.ContentGridButton.SetupButtonImages(f12_local16, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
				f12_local16:setActionEventName("weapon_chosen")
				if f12_local11 == f12_arg4 then
					f12_arg0.initialCarousel = #f12_arg0.cardCarousels
					f12_arg0.initialCard = f12_local2:getNumCards()
				end
			end
		end
	end
	local f12_local7 = f12_arg0.cardCarouselSize + 40
	local f12_local8 = {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f12_local7,
		bottom = f12_local7 + CoD.CardCarousel.TitleSize,
		font = CoD.fonts.Big
	}
	f12_local2.title:registerAnimationState("default", f12_local8)
	f12_local2.title:animateToState("default")
end
function CoD.CACPrimaryWeapons.PrestigeUnlock(f14_arg0, f14_arg1)
	local f14_local0 = f14_arg0.weaponItemIndexHighlighted
	local f14_local1 = CoD.ConfirmPrestigeUnlock.OpenIfNecessary(f14_arg0, f14_arg1.controller, f14_local0, f14_arg0.highlightedButton)
	if f14_local1 ~= nil then
		CoD.perController[f14_arg1.controller].prestigeUnlockEquipEvent = {
			name = "weapon_chosen",
			controller = f14_arg1.controller,
			button = f14_arg0.highlightedButton
		}
		return
	end
end
function CoD.CACPrimaryWeapons.WeaponPrestige(f15_arg0, f15_arg1)
	local f15_local0 = f15_arg0.weaponItemIndexHighlighted
	CoD.ConfirmWeaponPrestige.OpenIfNecessary(f15_arg0, f15_arg1.controller, f15_local0)
end
function CoD.CACPrimaryWeapons.WeaponChosen(f16_arg0, f16_arg1)
	CoD.CAC.SetNewIcon(f16_arg1.button, false)
	local f16_local0 = Engine.GetCustomClass(f16_arg1.controller, CoD.perController[f16_arg1.controller].classNum)
	local f16_local1 = f16_arg1.button.weaponItemIndex
	CoD.perController[f16_arg1.controller].chosenItem = f16_local1
	local f16_local2 = false
	if f16_local0.allocationSpent < Engine.GetMaxAllocation(f16_arg1.controller) or f16_local0[CoD.perController[f16_arg1.controller].weaponSlot] then
		f16_local2 = true
	end
	local f16_local3 = CoD.ConfirmPurchase.OpenIfNecessary(f16_arg0, f16_arg1.controller, f16_local1, f16_arg1.button)
	if f16_local3 ~= nil then
		CoD.perController[f16_arg1.controller].purchaseEquipEvent = {
			name = "weapon_chosen",
			controller = f16_arg1.controller,
			button = f16_arg1.button
		}
		return
	end
	if f16_arg1.button.isLocked == true then
		Engine.PlaySound(CoD.CACUtility.denySFX)
	elseif UIExpression.IsItemPurchased(f16_arg1.controller, f16_local1) == 0 then
		Engine.PlaySound(CoD.CACUtility.denySFX)
	elseif f16_local2 then
		f16_arg0:processEvent({
			name = "equip",
			controller = f16_arg1.controller
		})
	else
		f16_arg0:openPopup("CACRemoveItem", f16_arg1.controller)
	end
end
function CoD.CACPrimaryWeapons.Purchased(f17_arg0, f17_arg1)
	if f17_arg1.button.tokenIcon ~= nil then
		f17_arg1.button.tokenIcon:close()
		f17_arg1.button.tokenIcon = nil
	elseif f17_arg1.button.lockedIcon ~= nil then
		f17_arg1.button.lockedIcon:close()
		f17_arg1.button.lockedIcon = nil
		f17_arg1.button.isLocked = nil
	end
	f17_arg1.button:setAlpha(1)
	if f17_arg1.button.icon then
		f17_arg1.button.icon:setAlpha(1)
	end
	if f17_arg1.button.title then
		f17_arg1.button.title:registerAnimationState("button_over", {
			red = CoD.BOIIOrange.r,
			green = CoD.BOIIOrange.g,
			blue = CoD.BOIIOrange.b
		})
		f17_arg1.button.title:animateToState("button_over")
	end
	if f17_arg1.button.highlight then
		f17_arg1.button.highlight:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	end
	if f17_arg0.weaponAttributesList then
		f17_arg0.weaponAttributesList:setAlpha(1)
	end
	if f17_arg0.weaponLevel then
		f17_arg0.weaponLevel:setAlpha(1)
		f17_arg0.weaponLevel:update(f17_arg1.controller, f17_arg1.button.weaponItemIndex)
	end
	CoD.CACPrimaryWeapons.AddSelectButton(f17_arg0)
	f17_arg0:processEvent({
		name = "remove_prestige_unlock_button"
	})
	f17_arg0:dispatchEventToChildren(f17_arg1)
end
function CoD.CACPrimaryWeapons.Equip(f18_arg0, f18_arg1)
	local f18_local0 = f18_arg1.controller
	local f18_local1 = CoD.perController[f18_local0].classNum
	local f18_local2 = CoD.perController[f18_local0].weaponSlot
	local f18_local3 = CoD.perController[f18_local0].chosenItem
	CoD.perController[f18_local0].chosenItem = nil
	for f18_local7 = 0, 2 do
		Engine.SetClassItem(f18_local0, f18_local1, f18_local2 .. "attachment" .. f18_local7 + 1, 0)
	end
	for f18_local7 = 1, CoD.CACUtility.maxBonusCards do
		local f18_local8 = UIExpression.GetItemRef(nil, CoD.GetClassItem(f18_local0, f18_local1, "bonuscard" .. f18_local7))
		if f18_local8 == "bonuscard_" .. f18_local2 .. "_gunfighter" then
			Engine.SetClassItem(f18_local0, f18_local1, "bonuscard" .. f18_local7, 0)
		end
	end
	Engine.SetClassItem(f18_local0, f18_local1, f18_local2, f18_local3)
	CoD.EquipNotification.AddToNotificationQueue("item", "equipped", UIExpression.GetItemName(nil, f18_local3))
	f18_arg0:processEvent({
		name = "button_prompt_back",
		controller = f18_arg1.controller
	})
end
