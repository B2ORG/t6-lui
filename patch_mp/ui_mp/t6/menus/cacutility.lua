require("T6.MFSlide")
require("T6.MFSlidePanel")
require("T6.CoD9Button")
CoD.CACUtility = {}
CoD.CACUtility.slotContainerAlpha = 0.035
CoD.CACUtility.maxCustomClass = 5
CoD.CACUtility.maxGrenades = 2
CoD.CACUtility.maxSpecialtySlots = 6
CoD.CACUtility.maxPerks = 12
CoD.CACUtility.maxRewards = 3
CoD.CACUtility.maxRewardSlots = 3
CoD.CACUtility.maxAttachments = 2
CoD.CACUtility.maxPerkCategories = 3
CoD.CACUtility.maxPerksInEachCategory = 2
CoD.CACUtility.maxBonusCards = 3
CoD.CACUtility.maxDefaultClass = 5
CoD.CACUtility.maxMTXWeaponPacks = 10
CoD.CACUtility.ButtonGridLockImageSize = 40
CoD.CACUtility.LockImageMaterial = "menu_mp_lobby_locked"
CoD.CACUtility.ButtonGridBigLockImageSize = 64
CoD.CACUtility.ButtonGridNewImageWidth = 64
CoD.CACUtility.ButtonGridNewImageHeight = 32
CoD.CACUtility.ButtonGridNewImageRightAlignWidth = 32
CoD.CACUtility.LockImageBigMaterial = "menu_mp_lobby_locked_big"
CoD.CACUtility.NewImageMaterial = "menu_mp_lobby_new_small"
CoD.CACUtility.removeSFX = "cac_cmn_item_remove"
CoD.CACUtility.denySFX = "cac_cmn_deny"
CoD.CACUtility.carouselLRSFX = "cac_slide_nav_lr"
CoD.CACUtility.carouselUpSFX = "cac_slide_nav_up"
CoD.CACUtility.carouselDownSFX = "cac_slide_nav_down"
CoD.CACUtility.carouselEquipSFX = "cac_slide_equip_item"
CoD.CACUtility.EquipImageMaterial = "mutually_excl"
CoD.CACUtility.GainFocusSFX = "cac_loadout_nav"
CoD.CACUtility.WildcardGainFocusSFX = "cac_loadout_wildcard_nav"
CoD.CACUtility.loadoutSlotNames = {
	primaryWeapon = "primary",
	secondaryWeapon = "secondary",
	primaryGrenade = "primarygrenade",
	specialGrenade = "specialgrenade",
	specialty1 = "specialty1",
	specialty2 = "specialty2",
	specialty3 = "specialty3",
	specialty4 = "specialty4",
	specialty5 = "specialty5",
	specialty6 = "specialty6",
	bonuscard1 = "bonuscard1",
	bonuscard2 = "bonuscard2",
	bonuscard3 = "bonuscard3",
	reward1 = "killstreak1",
	reward2 = "killstreak2",
	reward3 = "killstreak3"
}
CoD.CACUtility.WEAPONOPTION_GROUP_CAMO = 0
CoD.CACUtility.WEAPONOPTION_GROUP_TAG = 1
CoD.CACUtility.WEAPONOPTION_GROUP_EMBLEM = 2
CoD.CACUtility.WEAPONOPTION_GROUP_RETICLE = 3
CoD.CACUtility.WEAPONOPTION_GROUP_LENS = 4
CoD.CACUtility.WEAPONOPTION_GROUP_RETICLE_COLOR = 5
CoD.CACUtility.weaponOptionGroupNames = {
	WEAPONOPTION_GROUP_CAMO = "camo",
	WEAPONOPTION_GROUP_RETICLE = "reticle",
	WEAPONOPTION_GROUP_LENS = "lens",
	WEAPONOPTION_GROUP_TAG = "tag",
	WEAPONOPTION_GROUP_EMBLEM = "emblem",
	WEAPONOPTION_GROUP_RETICLE_COLOR = "reticle_color"
}
CoD.CACUtility.ATTACHMENT_NONE = 1
CoD.CACUtility.ATTACHMENT_ACOG = 2
CoD.CACUtility.ATTACHMENT_DUALCLIP = 3
CoD.CACUtility.ATTACHMENT_DUALOPTIC = 4
CoD.CACUtility.ATTACHMENT_DW = 5
CoD.CACUtility.ATTACHMENT_EXTBARREL = 6
CoD.CACUtility.ATTACHMENT_EXTCLIP = 7
CoD.CACUtility.ATTACHMENT_EXTRAMAGS = 8
CoD.CACUtility.ATTACHMENT_FASTADS = 9
CoD.CACUtility.ATTACHMENT_FASTRELOAD = 10
CoD.CACUtility.ATTACHMENT_FMJ = 11
CoD.CACUtility.ATTACHMENT_GL = 12
CoD.CACUtility.ATTACHMENT_GRIP = 13
CoD.CACUtility.ATTACHMENT_HOLO = 14
CoD.CACUtility.ATTACHMENT_IR = 15
CoD.CACUtility.ATTACHMENT_IRONSIGHTS = 16
CoD.CACUtility.ATTACHMENT_LONGBREATH = 17
CoD.CACUtility.ATTACHMENT_MK = 18
CoD.CACUtility.ATTACHMENT_MMS = 19
CoD.CACUtility.ATTACHMENT_RANGEFINDER = 20
CoD.CACUtility.ATTACHMENT_REFLEX = 21
CoD.CACUtility.ATTACHMENT_RF = 22
CoD.CACUtility.ATTACHMENT_SELECTFIRE = 23
CoD.CACUtility.ATTACHMENT_SILENCER = 24
CoD.CACUtility.ATTACHMENT_STACKFIRE = 25
CoD.CACUtility.ATTACHMENT_STALKER = 26
CoD.CACUtility.ATTACHMENT_STEADYAIM = 27
CoD.CACUtility.ATTACHMENT_SWAYREDUC = 28
CoD.CACUtility.ATTACHMENT_TACKNIFE = 29
CoD.CACUtility.ATTACHMENT_VZOOM = 30
CoD.CACUtility.ATTACHMENT_TYPE_COUNT = 31
CoD.CACUtility.ATTACHMENT_INVALID = 31
CoD.CACUtility.attachmentReferences = {
	"none",
	"acog",
	"dualclip",
	"dualoptic",
	"dw",
	"extbarrel",
	"extclip",
	"extramags",
	"fastads",
	"fastreload",
	"fmj",
	"gl",
	"grip",
	"holo",
	"ir",
	"is",
	"longbreath",
	"mk",
	"mms",
	"rangefinder",
	"reflex",
	"rf",
	"sf",
	"silencer",
	"stackfire",
	"stalker",
	"steadyaim",
	"swayreduc",
	"tacknife",
	"vzoom"
}
CoD.CACUtility.attachmentsWithCustReticle = {
	"reflex",
	"holo",
	"acog",
	"dualoptic"
}
CoD.CACUtility.defaultClassNames = {
	"class_custom_assault",
	"class_custom_smg",
	"class_custom_lmg",
	"class_custom_cqb",
	"class_custom_sniper"
}
function CoD.CACUtility.SetupElementForClassData(f1_arg0)
	f1_arg0.primaryWeaponLabels = {}
	f1_arg0.secondaryWeaponLabels = {}
	f1_arg0.attachmentLabels = {}
	f1_arg0.attachmentContainers = {}
	f1_arg0.attachmentImageBGs = {}
	f1_arg0.attachmentImages = {}
	f1_arg0.grenadeImages = {}
	f1_arg0.grenadeImageBGs = {}
	f1_arg0.grenadeCountLabels = {}
	f1_arg0.equipmentImages = {}
	f1_arg0.equipmentCountLabels = {}
	f1_arg0.perkLabels = {}
	f1_arg0.perkImages = {}
	f1_arg0.perkBrackets = {}
	f1_arg0.rewardImages = {}
	f1_arg0.itemLabelTabs = {}
	f1_arg0.verticalLines = {}
	f1_arg0.horizontalLines = {}
	f1_arg0.camoImageContainers = {}
	f1_arg0.camoImages = {}
	f1_arg0.modsPrompts = {}
	f1_arg0.customizePrompts = {}
end
function CoD.CACUtility.GetAllocationSpentFromClassData(f2_arg0)
	return CoD.SumClassItemCosts(f2_arg0.primaryWeapon) + CoD.SumClassItemCosts(f2_arg0.primaryAttachments) + CoD.SumClassItemCosts(f2_arg0.secondaryWeapon) + CoD.SumClassItemCosts(f2_arg0.secondaryAttachments) + CoD.SumClassItemCosts(f2_arg0.grenades) + CoD.SumClassItemCosts(f2_arg0.perks) + CoD.SumClassItemCosts(f2_arg0.rewards)
end
function CoD.CACUtility.HowManyInClassData(f3_arg0, f3_arg1)
	return CoD.HowManyInClassSlot(f3_arg0, f3_arg1.primaryWeapon) + CoD.HowManyInClassSlot(f3_arg0, f3_arg1.secondaryWeapon) + CoD.HowManyInClassSlot(f3_arg0, f3_arg1.grenades) + CoD.HowManyInClassSlot(f3_arg0, f3_arg1.perks) + CoD.HowManyInClassSlot(f3_arg0, f3_arg1.rewards)
end
function CoD.CACUtility.GetClassData(f4_arg0, f4_arg1)
	local f4_local0 = {}
	if f4_arg1 == nil then
		f4_arg1 = CoD.perController[f4_arg0].classNumInternal
	end
	local f4_local1 = CoD.CACUtility.loadoutSlotNames
	f4_local0.primaryWeapon = {}
	CoD.AddClassItemData(f4_local0.primaryWeapon, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.primaryWeapon))
	f4_local0.secondaryWeapon = {}
	CoD.AddClassItemData(f4_local0.secondaryWeapon, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.secondaryWeapon))
	f4_local0.primaryAttachments = {}
	f4_local0.secondaryAttachments = {}
	local f4_local2 = CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.primaryWeapon)
	local f4_local3 = CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.secondaryWeapon)
	for f4_local7 = 0, 2 do
		CoD.AddClassAttachmentData(f4_local0.primaryAttachments, f4_local2, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.primaryWeapon .. "attachment" .. f4_local7 + 1))
		CoD.AddClassAttachmentData(f4_local0.secondaryAttachments, f4_local3, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.secondaryWeapon .. "attachment" .. f4_local7 + 1))
	end
	f4_local0.grenades = {}
	CoD.AddClassItemData(f4_local0.grenades, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.primaryGrenade), CoD.GetClassItem(f4_arg0, f4_arg1, "primarygrenadecount"), f4_local1.primaryGrenade)
	CoD.AddClassItemData(f4_local0.grenades, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1.specialGrenade), CoD.GetClassItem(f4_arg0, f4_arg1, "specialgrenadecount"), f4_local1.specialGrenade)
	local f4_local4 = CoD.CACUtility.maxSpecialtySlots
	f4_local0.perks = {}
	for f4_local8 = 1, f4_local4 do
		CoD.AddClassItemData(f4_local0.perks, CoD.GetClassItem(f4_arg0, f4_arg1, f4_local1["specialty" .. f4_local8]))
	end
	local f4_local5 = CoD.CACUtility.maxRewards
	f4_local0.rewards = {}
	for f4_local9 = 1, f4_local5 do
		CoD.AddClassItemData(f4_local0.rewards, CoD.GetClassItem(f4_arg0, f4_arg1, "killstreak" .. f4_local9))
	end
	table.sort(f4_local0.rewards, function (f5_arg0, f5_arg1)
		return f5_arg0.momentumCost < f5_arg1.momentumCost
	end)
	return f4_local0
end
function CoD.CACUtility.GetDefaultClassData(f6_arg0, f6_arg1)
	local f6_local0 = {}
	local f6_local1 = CoD.CACUtility.loadoutSlotNames
	local f6_local2 = UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.primaryWeapon)
	local f6_local3 = UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.secondaryWeapon)
	f6_local0.primaryWeapon = {}
	CoD.AddClassItemData(f6_local0.primaryWeapon, f6_local2)
	f6_local0.secondaryWeapon = {}
	CoD.AddClassItemData(f6_local0.secondaryWeapon, f6_local3)
	f6_local0.primaryAttachments = {}
	f6_local0.secondaryAttachments = {}
	for f6_local7 = 0, 2 do
		CoD.AddClassAttachmentData(f6_local0.primaryAttachments, f6_local2, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.primaryWeapon .. "attachment" .. f6_local7 + 1))
		CoD.AddClassAttachmentData(f6_local0.secondaryAttachments, f6_local3, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.secondaryWeapon .. "attachment" .. f6_local7 + 1))
	end
	f6_local0.grenades = {}
	CoD.AddClassItemData(f6_local0.grenades, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.primaryGrenade), UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, "primarygrenadecount"), f6_local1.primaryGrenade)
	CoD.AddClassItemData(f6_local0.grenades, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1.specialGrenade), UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, "specialgrenadecount"), f6_local1.specialGrenade)
	local f6_local4 = CoD.CACUtility.maxSpecialtySlots
	f6_local0.perks = {}
	for f6_local8 = 1, f6_local4 do
		CoD.AddClassItemData(f6_local0.perks, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, f6_local1["specialty" .. f6_local8]))
	end
	local f6_local5 = CoD.CACUtility.maxRewards
	f6_local0.rewards = {}
	for f6_local9 = 1, f6_local5 do
		CoD.AddClassItemData(f6_local0.rewards, UIExpression.GetDefaultClassSlot(f6_arg0, f6_arg1, "killstreak" .. f6_local9))
	end
	table.sort(f6_local0.rewards, function (f7_arg0, f7_arg1)
		return f7_arg0.momentumCost < f7_arg1.momentumCost
	end)
	return f6_local0
end
function CoD.CACUtility.UpdateUIFromClassData(f8_arg0, f8_arg1, f8_arg2, f8_arg3)
	CoD.PopulateWeaponInfo(f8_arg0.primaryWeapon, f8_arg1.primaryWeaponLabel, f8_arg1.primaryWeaponImage)
	CoD.PopulateWeaponAttachmentInfo(f8_arg0.primaryAttachments, f8_arg1.attachmentLabels.primary)
	CoD.PopulateWeaponInfo(f8_arg0.secondaryWeapon, f8_arg1.secondaryWeaponLabel, f8_arg1.secondaryWeaponImage)
	CoD.PopulateWeaponAttachmentInfo(f8_arg0.secondaryAttachments, f8_arg1.attachmentLabels.secondary)
	if f8_arg0.primaryWeapon == nil and f8_arg1.primaryWeaponLabel ~= nil then
		f8_arg1.primaryWeaponLabel:setText(Engine.Localize("MPUI_PRIMARY_CAPS"))
	end
	if f8_arg0.secondaryWeapon == nil and f8_arg1.secondaryWeaponLabel ~= nil then
		f8_arg1.secondaryWeaponLabel:setText(Engine.Localize("MPUI_SECONDARY_CAPS"))
	end
	CoD.PopulateGrenadeLabel(f8_arg0.grenades, f8_arg1.grenadeLabel)
	CoD.PopulateClassLabels(f8_arg0.perks, f8_arg1.perkLabels)
	local f8_local0 = CoD.CACGetWeaponAvailableAttachments(f8_arg0.primaryWeapon, f8_arg2)
	local f8_local1 = CoD.CACGetWeaponAvailableAttachments(f8_arg0.secondaryWeapon, f8_arg2)
	CoD.PopulateClassBGImages(f8_arg1, f8_arg0.primaryWeapon, "primary", f8_arg0.primaryAttachments, f8_arg1.attachmentImageBGs.primary, f8_local0)
	CoD.PopulateClassImages(f8_arg0.primaryAttachments, f8_arg1.attachmentImages.primary)
	CoD.PopulateCamoImage(f8_arg1, f8_arg0.primaryWeapon, "primary", f8_local0)
	CoD.PopulateClassBGImages(f8_arg1, f8_arg0.secondaryWeapon, "secondary", f8_arg0.secondaryAttachments, f8_arg1.attachmentImageBGs.secondary, f8_local1)
	CoD.PopulateClassImages(f8_arg0.secondaryAttachments, f8_arg1.attachmentImages.secondary)
	CoD.PopulateCamoImage(f8_arg1, f8_arg0.secondaryWeapon, "secondary", f8_local1)
	CoD.PopulateClassBGImages(f8_arg1, f8_arg0.grenades, "grenades")
	CoD.PopulateGrenadeImages(f8_arg0.grenades, f8_arg1.grenadeImages, f8_arg1.grenadeImageBGs)
	CoD.PopulateClassBGImages(f8_arg1, f8_arg0.perks, "perks")
	CoD.PopulateClassImages(f8_arg0.perks, f8_arg1.perkImages)
	CoD.PopulateClassImages(f8_arg0.rewards, f8_arg1.rewardImages)
	CoD.PopulateGrenadeCountLabels(f8_arg0.grenades, f8_arg1.grenadeCountLabels)
	if f8_arg3 ~= nil then
		f8_arg3:setRemainingAllocation(CoD.AllocationSubtitle.MaxAllocation - CoD.CACUtility.GetAllocationSpentFromClassData(f8_arg0))
	end
end
function CoD.CACUtility.SetDefaultCACRoot(f9_arg0)
	if CoD.isOnlineGame() ~= true then
		CoD.perController[f9_arg0].cacRoot = Engine.GetPlayerExeGamerProfile(f9_arg0).cacLoadouts
	elseif Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
		CoD.perController[f9_arg0].cacRoot = Engine.GetPlayerStats(f9_arg0).leagueCacLoadouts
	elseif Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) then
		CoD.perController[f9_arg0].cacRoot = Engine.GetPlayerStats(f9_arg0).customMatchCacLoadouts
	else
		CoD.perController[f9_arg0].cacRoot = Engine.GetPlayerStats(f9_arg0).cacLoadouts
	end
end
function CoD.CACUtility.SetGametypeSettingsCACRoot(f10_arg0, f10_arg1)
	local f10_local0
	if f10_arg1 == CoD.TEAM_FREE then
		f10_local0 = 0
	else
		f10_local0 = f10_arg1 - CoD.TEAM_FIRST_PLAYING_TEAM + 1
	end
	CoD.perController[f10_arg0].cacRoot = Engine.GetGametypeSettings().cacLoadouts[f10_local0]
end
function CoD.CACUtility.GetCACRoot(f11_arg0)
	return CoD.perController[f11_arg0].cacRoot
end
function CoD.CACUtility.GetLoadoutNames(f12_arg0)
	local f12_local0 = CoD.CACUtility.GetCACRoot(f12_arg0)
	if f12_local0 then
		return f12_local0.customClassName
	end
	return nil
end
function CoD.CACUtility.GetLoadoutNameFromIndex(f13_arg0, f13_arg1)
	if CoD.isSinglePlayer == true then
		return CoD.CACUtility.GetLoadoutNames(f13_arg0)
	end
	local f13_local0 = CoD.CACUtility.GetLoadoutNames(f13_arg0)
	if f13_local0 then
		return f13_local0[f13_arg1]
	end
	return nil
end
function CoD.CACUtility.GetDefaultLoadoutNameFromIndex(f14_arg0)
	if f14_arg0 < 1 or CoD.CACUtility.maxDefaultClass < f14_arg0 then
		error("LUI Error: Default loadout out with index " .. f14_arg0 .. " doesn't exist.")
	end
	return CoD.CACUtility.defaultClassNames[f14_arg0]
end
function CoD.CACUtility.SetupCACLock(f15_arg0)
	CoD.SetupButtonLock(f15_arg0, nil, "FEATURE_CREATE_A_CLASS", "FEATURE_CREATE_A_CLASS_DESC")
end
function CoD.CACUtility.SetupCACNew(f16_arg0)
	f16_arg0:registerEventHandler("cac_closed", CoD.CACUtility.SetupCACNew)
	f16_arg0:showNewIcon(Engine.IsAnythingInCACNew(UIExpression.GetPrimaryController()))
end
function CoD.CACUtility.SetupScorestreaksNew(f17_arg0)
	f17_arg0:registerEventHandler("scorestreaks_closed", CoD.CACUtility.SetupScorestreaksNew)
	f17_arg0:showNewIcon(Engine.WeaponGroupHasNewItem(UIExpression.GetPrimaryController(), "killstreak"))
end
function CoD.CACUtility.IsBonusCardEquippedByName(f18_arg0, f18_arg1)
	local f18_local0 = UIExpression.GetItemIndex(nil, f18_arg1)
	for f18_local4 = 1, CoD.CACUtility.maxBonusCards do
		local f18_local5 = "bonuscard" .. f18_local4
		if f18_local0 ~= nil and f18_arg0[f18_local5] == f18_local0 then
			return true
		end
	end
	return false
end
function CoD.CACUtility.IsBonusCardEquippedByIndex(f19_arg0, f19_arg1)
	for f19_local3 = 1, CoD.CACUtility.maxBonusCards do
		local f19_local4 = "bonuscard" .. f19_local3
		if f19_arg1 ~= nil and f19_arg0[f19_local4] == f19_arg1 then
			return true
		end
	end
	return false
end
function CoD.CACUtility.GetBonusCardLoadoutSlot(f20_arg0, f20_arg1)
	for f20_local3 = 1, CoD.CACUtility.maxBonusCards do
		local f20_local4 = "bonuscard" .. f20_local3
		if f20_arg1 ~= nil and f20_arg0[f20_local4] == f20_arg1 then
			return f20_local4
		end
	end
end
function CoD.CACUtility.AttachmentHasCustomReticle(f21_arg0)
	for f21_local3, f21_local4 in ipairs(CoD.CACUtility.attachmentsWithCustReticle) do
		if f21_local4 == f21_arg0 then
			return f21_local4
		end
	end
	return nil
end
function CoD.CACUtility.GetWeaponOptionMTXName(f22_arg0)
	return UIExpression.TableLookup(nil, CoD.attachmentTable, 0, f22_arg0, 16)
end
function CoD.CACUtility.GetBackingMTXName(f23_arg0)
	return UIExpression.TableLookup(nil, "mp/emblemsOrBackings.csv", 0, "background", 1, f23_arg0, 10)
end
function CoD.CACUtility.IsWeaponOptionMTX(f24_arg0)
	local f24_local0 = CoD.CACUtility.GetWeaponOptionMTXName(f24_arg0)
	return f24_local0 and f24_local0 ~= ""
end
function CoD.CACUtility.IsBackingMTX(f25_arg0)
	local f25_local0 = CoD.CACUtility.GetBackingMTXName(f25_arg0)
	return f25_local0 and f25_local0 ~= ""
end
function CoD.CACUtility.IsAnyWeaponMTXAvailable()
	for f26_local3 = 0, CoD.CACUtility.maxMTXWeaponPacks do
		if Engine.IsMTXAvailable("mtx_weapon" .. f26_local3) then
			return true
		end
	end
	return false
end
function CoD.CACUtility.HasAnyWeaponMTX(f27_arg0)
	for f27_local3 = 0, CoD.CACUtility.maxMTXWeaponPacks do
		if Engine.HasMTX(f27_arg0, "mtx_weapon" .. f27_local3) then
			return true
		end
	end
	return false
end
function CoD.CACUtility.ShouldDisplayWeaponOptionMTX(f28_arg0, f28_arg1)
	local f28_local0 = CoD.CACUtility.GetWeaponOptionMTXName(f28_arg1)
	local f28_local1 = Engine.SkipMTXItem(f28_local0)
	if f28_local1 == true then
		return false
	else
		return true
	end
end
function CoD.CACUtility.GetMTXPurchaseMsg(f29_arg0)
	local f29_local0 = UIExpression.TableLookup(nil, "mp/mtxitems.csv", 1, f29_arg0, 3)
	return "MPUI_" .. f29_local0 .. "_MSG"
end
