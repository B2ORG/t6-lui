require("T6.CACWeaponsP")
require("T6.CACPerksP")
require("T6.CustomClass")
CoD.CACEditClass = {}
CoD.CACEditClass.WeaponSelectSFX = "cac_loadout_edit_sel"
CoD.CACEditClass.SubmenuSelectSFX = "cac_loadout_edit_submenu"
LUI.createMenu.CACEditClass = function (f1_arg0)
	local f1_local0 = CoD.Menu.New("CACEditClass")
	f1_local0:addLargePopupBackground()
	f1_local0:setOwner(f1_arg0)
	if CoD.perController[f1_arg0].isPreset then
		f1_local0:setPreviousMenu("EditDefaultClasses")
	else
		f1_local0:setPreviousMenu("CACChooseClass")
	end
	f1_local0:setBackOutSFX("cac_cmn_backout")
	f1_local0:addSelectButton()
	f1_local0:addBackButton()
	f1_local0.knifePersonalization = CoD.ButtonPrompt.new("select", Engine.Localize("MPUI_PERSONALIZE_KNIFE"), f1_local0, "button_prompt_knife", false, nil, false, nil, "TAB")
	f1_local0:addLeftButtonPrompt(f1_local0.knifePersonalization)
	f1_local0:registerEventHandler("attachment_slot_chosen", CoD.CACEditClass.AttachmentSlotChosen)
	f1_local0:registerEventHandler("perk_slot_chosen", CoD.CACEditClass.PerkSlotChosen)
	f1_local0:registerEventHandler("grenades_chosen", CoD.CACEditClass.GrenadesChosen)
	f1_local0:registerEventHandler("bonuscard_chosen", CoD.CACEditClass.BonusCardChosen)
	f1_local0:registerEventHandler("equip_grenade", CoD.CACEditClass.EquipGrenade)
	f1_local0:registerEventHandler("slotlist_editing_start", CoD.CACEditClass.SlotListEditingStart)
	f1_local0:registerEventHandler("slotlist_editing_stop", CoD.CACEditClass.SlotListEditingStop)
	f1_local0:registerEventHandler("weapon_chosen", CoD.CACEditClass.WeaponChosen)
	f1_local0:registerEventHandler("add_select_button", CoD.CACEditClass.AddSelectButton)
	f1_local0:registerEventHandler("remove_select_button", CoD.CACEditClass.RemoveSelectButton)
	f1_local0:registerEventHandler("button_prompt_back", CoD.CACEditClass.Back)
	f1_local0:registerEventHandler("add_unequip_button", CoD.CACEditClass.AddUnequipButton)
	f1_local0:registerEventHandler("remove_unequip_button", CoD.CACEditClass.RemoveUnequipButton)
	f1_local0:registerEventHandler("button_prompt_unequip", CoD.CACEditClass.ButtonPromptUnequip)
	f1_local0:registerEventHandler("add_camo_button", CoD.CACEditClass.AddCamoButton)
	f1_local0:registerEventHandler("remove_camo_button", CoD.CACEditClass.RemoveCamoButton)
	f1_local0:registerEventHandler("add_reticle_button", CoD.CACEditClass.AddReticleButton)
	f1_local0:registerEventHandler("remove_reticle_button", CoD.CACEditClass.RemoveReticleButton)
	f1_local0:registerEventHandler("button_prompt_reticle", CoD.CACEditClass.ButtonPromptReticle)
	f1_local0:registerEventHandler("button_prompt_camo", CoD.CACEditClass.ButtonPromptCamo)
	f1_local0:registerEventHandler("purchased", CoD.CACEditClass.Purchased)
	f1_local0:registerEventHandler("button_prompt_knife", CoD.CACEditClass.OpenKnifePersonalization)
	f1_local0:addTitle(Engine.Localize(CoD.CACUtility.GetLoadoutNameFromIndex(f1_arg0, CoD.perController[f1_arg0].classNum):get()))
	local f1_local1 = {
		leftAnchor = false,
		rightAnchor = false,
		left = -CoD.CustomClass.Width / 2,
		right = CoD.CustomClass.Width / 2,
		topAnchor = true,
		bottomAnchor = true,
		top = 60,
		bottom = 0
	}
	f1_local0.customClass = CoD.CustomClass.New(f1_local1, false, f1_arg0)
	f1_local0:addElement(f1_local0.customClass)
	if not Engine.AreAllItemsFree() then
		local f1_local2 = Engine.GetPlayerStats(f1_arg0)
		local f1_local3 = f1_local2.PlayerStatsList.PLEVEL.StatValue:get()
		if f1_local3 < tonumber(CoD.MAX_PRESTIGE) then
			local f1_local4 = CoD.CAC.CreateUnlockTokensFooter(f1_local0, f1_arg0)
			CoD.CAC.SetUnlockItemText(f1_local4, f1_arg0)
			f1_local0:addElement(f1_local4)
		end
	end
	f1_local0:dispatchEventToChildren({
		name = "update_class",
		controller = f1_arg0,
		classNum = CoD.perController[f1_arg0].classNum
	})
	f1_local0.customClass:restoreFocus(f1_arg0)
	CoD.SetPreviousAllocation(f1_arg0)
	return f1_local0
end
function CoD.CACEditClass.WeaponChosen(f2_arg0, f2_arg1)
	CoD.SetPreviousAllocation(f2_arg1.controller)
	CoD.perController[f2_arg1.controller].weaponSlot = f2_arg1.weaponSlot
	Engine.PlaySound(CoD.CACEditClass.WeaponSelectSFX)
	CoD.EquipNotification.ClearNotificationQueue()
	f2_arg0:openMenu("CACPrimaryWeapons", f2_arg1.controller)
	f2_arg0:close()
end
function CoD.CACEditClass.AttachmentSlotChosen(f3_arg0, f3_arg1)
	CoD.SetPreviousAllocation(f3_arg1.controller)
	CoD.perController[f3_arg1.controller].weaponSlot = f3_arg1.weaponSlot
	CoD.perController[f3_arg1.controller].slotIndex = f3_arg1.slotIndex
	Engine.PlaySound(CoD.CACEditClass.SubmenuSelectSFX)
	CoD.EquipNotification.ClearNotificationQueue()
	f3_arg0:openMenu("CACAttachments", f3_arg1.controller)
	f3_arg0:close()
end
function CoD.CACEditClass.PerkSlotChosen(f4_arg0, f4_arg1)
	CoD.SetPreviousAllocation(f4_arg1.controller)
	CoD.perController[f4_arg1.controller].perkCategory = f4_arg1.perkCategory
	CoD.perController[f4_arg1.controller].slotIndex = f4_arg1.slotIndex
	Engine.PlaySound(CoD.CACEditClass.SubmenuSelectSFX)
	CoD.EquipNotification.ClearNotificationQueue()
	f4_arg0:openMenu("CACPerksP", f4_arg1.controller)
	f4_arg0:close()
end
function CoD.CACEditClass.BonusCardChosen(f5_arg0, f5_arg1)
	CoD.SetPreviousAllocation(f5_arg1.controller)
	CoD.perController[f5_arg1.controller].bonusCardSlot = f5_arg1.bonusCardSlot
	Engine.PlaySound(CoD.CACEditClass.SubmenuSelectSFX)
	CoD.EquipNotification.ClearNotificationQueue()
	f5_arg0:openMenu("CACBonusCards", f5_arg1.controller)
	f5_arg0:close()
end
function CoD.CACEditClass.GrenadesChosen(f6_arg0, f6_arg1)
	CoD.SetPreviousAllocation(f6_arg1.controller)
	local f6_local0 = f6_arg1.controller
	local f6_local1 = f6_arg1.weaponSlot
	CoD.perController[f6_local0].grenadeSlot = f6_local1
	CoD.perController[f6_local0].slotIndex = f6_arg1.slotIndex
	CoD.EquipNotification.ClearNotificationQueue()
	if f6_arg1.slotIndex == 1 then
		Engine.PlaySound(CoD.CACEditClass.SubmenuSelectSFX)
		f6_arg0:openMenu("CACGrenades", f6_arg1.controller)
		f6_arg0:close()
	else
		local f6_local2 = CoD.perController[f6_local0].classNum
		local f6_local3 = Engine.GetCustomClass(f6_local0, f6_local2)
		local f6_local4 = f6_local1 .. "count"
		local f6_local5 = f6_local3[f6_local4]
		if f6_local5 and f6_local5 > 0 then
			local f6_local6 = Engine.GetClassItem(f6_local0, f6_local2, f6_local1 .. "status" .. f6_arg1.slotIndex)
			if f6_local6 == 0 then
				CoD.perController[f6_local0].chosenItem = f6_arg1.slotIndex
				if f6_local3.allocationSpent < Engine.GetMaxAllocation(f6_local0) then
					f6_arg0:processEvent({
						name = "equip_grenade",
						controller = f6_local0
					})
					f6_arg1.button:addUnequipPrompt()
					Engine.PlaySound("cac_grid_equip_item")
				else
					local f6_local7 = f6_arg0:openPopup("CACRemoveItem", f6_local0)
					f6_local7:setEquipEventName("equip_grenade")
				end
			else
				CoD.EquipNotification.AddToNotificationQueue("item", "unequipped", UIExpression.GetItemName(nil, Engine.GetClassItem(f6_local0, f6_local2, f6_local1)))
				Engine.SetClassItem(f6_local0, f6_local2, f6_local4, f6_local5 - 1)
				Engine.SetClassItem(f6_local0, f6_local2, f6_local1 .. "status" .. f6_arg1.slotIndex, 0)
				f6_arg0:dispatchEventToChildren({
					name = "update_class",
					controller = f6_local0,
					classNum = f6_local2
				})
				f6_arg1.button:removeUnequipPrompt()
				CoD.perController[f6_local0].grenadeSlot = nil
				Engine.PlaySound("cac_grid_equip_item")
			end
		end
	end
end
function CoD.CACEditClass.EquipGrenade(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.controller
	local f7_local1 = CoD.perController[f7_local0].classNum
	local f7_local2 = CoD.perController[f7_local0].grenadeSlot
	local f7_local3 = Engine.GetCustomClass(f7_local0, f7_local1)
	local f7_local4 = f7_local2 .. "count"
	local f7_local5 = f7_local3[f7_local4]
	local f7_local6 = CoD.perController[f7_local0].chosenItem
	CoD.perController[f7_local0].chosenItem = nil
	CoD.perController[f7_local0].grenadeSlot = nil
	CoD.SetPreviousAllocation(f7_arg1.controller)
	Engine.SetClassItem(f7_local0, f7_local1, f7_local4, f7_local5 + 1)
	CoD.EquipNotification.AddToNotificationQueue("item", "equipped", UIExpression.GetItemName(nil, Engine.GetClassItem(f7_local0, f7_local1, f7_local2)))
	Engine.SetClassItem(f7_local0, f7_local1, f7_local2 .. "status" .. f7_local6, 1)
	f7_arg0:dispatchEventToChildren({
		name = "update_class",
		controller = f7_local0,
		classNum = f7_local1
	})
end
function CoD.CACEditClass.SlotListEditingStart(f8_arg0, f8_arg1)
	f8_arg0:dispatchEventToParent(f8_arg1)
end
function CoD.CACEditClass.SlotListEditingStop(f9_arg0, f9_arg1)
	f9_arg0:registerEventHandler("button_prompt_back", CoD.Menu.ButtonPromptBack)
	f9_arg0:dispatchEventToParent(f9_arg1)
end
function CoD.CACEditClass.Purchased(f10_arg0, f10_arg1)
	f10_arg1.button:setUnpurchasedImage(false)
	f10_arg1.button.image:setAlpha(1)
end
function CoD.CACEditClass.AddSelectButton(f11_arg0, f11_arg1)
	f11_arg0:removeBackButton()
	f11_arg0:removeSelectButton()
	f11_arg0:addSelectButton()
	f11_arg0:addBackButton()
end
function CoD.CACEditClass.RemoveSelectButton(f12_arg0, f12_arg1)
	f12_arg0:removeSelectButton()
end
function CoD.CACEditClass.Back(f13_arg0, f13_arg1)
	CoD.EquipNotification.ClearNotificationQueue()
	CoD.previousAllocationAmount = nil
	CoD.Menu.ButtonPromptBack(f13_arg0, f13_arg1)
end
function CoD.CACEditClass.AddUnequipButton(f14_arg0, f14_arg1)
	if f14_arg0.unequipButton == nil then
		f14_arg0.unequipButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_REMOVE"), f14_arg0, "button_prompt_unequip", false, nil, false, nil, "R")
	end
	f14_arg0:addRightButtonPrompt(f14_arg0.unequipButton)
end
function CoD.CACEditClass.RemoveUnequipButton(f15_arg0, f15_arg1)
	if f15_arg0.unequipButton ~= nil then
		f15_arg0.unequipButton:close()
		f15_arg0.unequipButton = nil
	end
end
function CoD.CACEditClass.AddCamoButton(f16_arg0, f16_arg1)
	if f16_arg0.camoButton == nil then
		f16_arg0.camoButton = CoD.ButtonPrompt.new("alt2", Engine.Localize("MPUI_PERSONALIZE_WEAPON"), f16_arg0, "button_prompt_camo", false, nil, false, nil, "C")
		local f16_local0 = Engine.IsWeaponOptionGroupNew(f16_arg1.controller, f16_arg1.itemIndex, CoD.CACUtility.WEAPONOPTION_GROUP_CAMO) or Engine.IsWeaponOptionGroupNew(f16_arg1.controller, f16_arg1.itemIndex, CoD.CACUtility.WEAPONOPTION_GROUP_TAG) or Engine.IsWeaponOptionGroupNew(f16_arg1.controller, f16_arg1.itemIndex, CoD.CACUtility.WEAPONOPTION_GROUP_EMBLEM)
		f16_arg0.camoButton:setNew(f16_local0)
	end
	f16_arg0:addRightButtonPrompt(f16_arg0.camoButton)
end
function CoD.CACEditClass.RemoveCamoButton(f17_arg0, f17_arg1)
	if f17_arg0.camoButton ~= nil then
		f17_arg0.camoButton:close()
		f17_arg0.camoButton = nil
	end
end
function CoD.CACEditClass.ButtonPromptCamo(f18_arg0, f18_arg1)
	Engine.PlaySound(CoD.CACEditClass.WeaponSelectSFX)
	CoD.perController[f18_arg1.controller].knifePersonalization = false
	f18_arg0:openMenu("CACCamo", f18_arg1.controller)
	f18_arg0:close()
end
function CoD.CACEditClass.AddReticleButton(f19_arg0, f19_arg1)
	if f19_arg0.reticleButton == nil then
		f19_arg0.reticleButton = CoD.ButtonPrompt.new("alt2", Engine.Localize("MENU_SELECT_RETICLE"), f19_arg0, "button_prompt_reticle", false, nil, false, nil, "O")
		f19_arg0.reticleButton:setNew(Engine.IsWeaponOptionGroupNew(f19_arg1.controller, f19_arg1.eAttachment, CoD.CACUtility.WEAPONOPTION_GROUP_RETICLE))
	end
	f19_arg0.reticleButton.attachmentIndex = f19_arg1.attachmentIndex
	f19_arg0:addRightButtonPrompt(f19_arg0.reticleButton)
end
function CoD.CACEditClass.RemoveReticleButton(f20_arg0, f20_arg1)
	if f20_arg0.reticleButton ~= nil then
		f20_arg0.reticleButton:close()
		f20_arg0.reticleButton = nil
	end
end
function CoD.CACEditClass.ButtonPromptReticle(f21_arg0, f21_arg1)
	CoD.perController[f21_arg1.controller].attachmentIndex = f21_arg0.reticleButton.attachmentIndex
	Engine.PlaySound(CoD.CACEditClass.WeaponSelectSFX)
	f21_arg0:openMenu("CACReticles", f21_arg1.controller)
	f21_arg0:close()
end
function CoD.CACEditClass.ButtonPromptUnequip(f22_arg0, f22_arg1)
	f22_arg0:dispatchEventToChildren({
		name = "button_prompt_unequip",
		controller = f22_arg1.controller
	})
end
function CoD.CACEditClass.OpenKnifePersonalization(f23_arg0, f23_arg1)
	Engine.PlaySound(CoD.CACEditClass.WeaponSelectSFX)
	CoD.perController[f23_arg1.controller].knifePersonalization = true
	f23_arg0:openMenu("CACCamo", f23_arg1.controller)
	f23_arg0:close()
end
