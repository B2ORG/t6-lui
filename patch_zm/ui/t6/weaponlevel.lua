CoD.WeaponLevel = {}
CoD.WeaponLevel.FontName = "Default"
CoD.WeaponLevel.Font = CoD.fonts[CoD.WeaponLevel.FontName]
CoD.WeaponLevel.FontHeight = CoD.textSize[CoD.WeaponLevel.FontName]
CoD.WeaponLevel.FontAlpha = 0.4
CoD.WeaponLevel.FillInset = 2
CoD.WeaponLevel.FillTime = 150
function CoD.WeaponLevel.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0.width = f1_arg1
	f1_local0.update = CoD.WeaponLevel.Update
	local f1_local1 = LUI.UIText.new()
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, false, 0, CoD.WeaponLevel.FontHeight)
	f1_local1:setAlpha(CoD.WeaponLevel.FontAlpha)
	f1_local1:setAlignment(LUI.Alignment.Left)
	f1_local1:setFont(CoD.WeaponLevel.Font)
	f1_local1:setText(Engine.Localize("MPUI_WEAPON_LEVEL_PROGRESS"))
	f1_local0:addElement(f1_local1)
	local f1_local2 = CoD.WeaponLevel.FontHeight + 2
	local f1_local3 = CoD.WeaponLevel.FontHeight
	f1_local0.barContainer = LUI.UIElement.new()
	f1_local0.barContainer:setLeftRight(true, true, 0, 0)
	f1_local0.barContainer:setTopBottom(true, false, f1_local2, f1_local2 + f1_local3)
	f1_local0:addElement(f1_local0.barContainer)
	local f1_local4 = LUI.UIImage.new()
	f1_local4:setLeftRight(true, true, 1, -1)
	f1_local4:setTopBottom(true, true, 1, -1)
	f1_local4:setRGB(0, 0, 0)
	f1_local4:setAlpha(0.4)
	f1_local0.barContainer:addElement(f1_local4)
	local f1_local5 = LUI.UIImage.new()
	f1_local5:setLeftRight(true, true, CoD.WeaponLevel.FillInset, -CoD.WeaponLevel.FillInset)
	f1_local5:setTopBottom(true, false, CoD.WeaponLevel.FillInset, 12)
	f1_local5:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f1_local5:setAlpha(0.1)
	f1_local0.barContainer:addElement(f1_local5)
	local f1_local6 = CoD.Border.new(1, 1, 1, 1, 0.05)
	f1_local0.barContainer:addElement(f1_local6)
	f1_local0.fill = LUI.UIElement.new()
	f1_local0.fill:setLeftRight(true, false, CoD.WeaponLevel.FillInset, -CoD.WeaponLevel.FillInset)
	f1_local0.fill:setTopBottom(true, true, CoD.WeaponLevel.FillInset, -CoD.WeaponLevel.FillInset)
	f1_local0.barContainer:addElement(f1_local0.fill)
	local f1_local7 = LUI.UIImage.new()
	f1_local7:setLeftRight(true, true, 0, 0)
	f1_local7:setTopBottom(true, true, 0, 0)
	f1_local7:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f1_local0.fill:addElement(f1_local7)
	local f1_local8 = LUI.UIImage.new()
	f1_local8:setLeftRight(true, true, 0, 0)
	f1_local8:setTopBottom(true, false, 0, 12)
	f1_local8:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f1_local8:setAlpha(0.4)
	f1_local0.fill:addElement(f1_local8)
	local f1_local9 = -3
	f1_local0.currentLabel = LUI.UIText.new()
	f1_local0.currentLabel:setLeftRight(true, false, f1_local9 - 1, f1_local9)
	f1_local0.currentLabel:setTopBottom(true, false, 0, CoD.WeaponLevel.FontHeight)
	f1_local0.currentLabel:setAlpha(CoD.WeaponLevel.FontAlpha)
	f1_local0.currentLabel:setAlignment(LUI.Alignment.Right)
	f1_local0.currentLabel:setFont(CoD.WeaponLevel.Font)
	f1_local0.barContainer:addElement(f1_local0.currentLabel)
	local f1_local10 = -f1_local9 + 1
	f1_local0.nextLabel = LUI.UIText.new()
	f1_local0.nextLabel:setLeftRight(false, true, f1_local10, f1_local10 + 1)
	f1_local0.nextLabel:setTopBottom(true, false, 0, CoD.WeaponLevel.FontHeight)
	f1_local0.nextLabel:setAlpha(CoD.WeaponLevel.FontAlpha)
	f1_local0.nextLabel:setAlignment(LUI.Alignment.Left)
	f1_local0.nextLabel:setFont(CoD.WeaponLevel.Font)
	f1_local0.barContainer:addElement(f1_local0.nextLabel)
	local f1_local11 = (f1_local3 + 2) * 2
	local f1_local12 = f1_local11
	local f1_local13 = f1_local3
	local f1_local14 = f1_local12
	local f1_local15 = -6
	f1_local0.maxLevelContainer = LUI.UIElement.new()
	f1_local0.maxLevelContainer:setLeftRight(true, false, f1_local15, f1_local15 + f1_local14)
	f1_local0.maxLevelContainer:setTopBottom(true, false, f1_local2, f1_local2 + f1_local13)
	f1_local0.maxLevelContainer:setAlpha(0)
	f1_local0:addElement(f1_local0.maxLevelContainer)
	local f1_local16 = LUI.UIImage.new()
	f1_local16:setLeftRight(true, false, 0, f1_local12)
	f1_local16:setTopBottom(false, true, -f1_local11, 0)
	f1_local16:setImage(RegisterMaterial("menu_mp_weapon_lvl_loc"))
	f1_local0.maxLevelContainer:addElement(f1_local16)
	local f1_local17 = LUI.UIText.new()
	f1_local17:setLeftRight(true, true, 0, 0)
	f1_local17:setTopBottom(false, true, -CoD.WeaponLevel.FontHeight, 0)
	f1_local17:setRGB(0, 0, 0)
	f1_local17:setAlignment(LUI.Alignment.Center)
	f1_local17:setText(Engine.Localize("MPUI_MAX_CAPS"))
	f1_local0.maxLevelContainer:addElement(f1_local17)
	local f1_local18 = 0
	local f1_local19 = -6
	local f1_local20 = f1_local11 / 4
	f1_local0.prestige1Star = LUI.UIImage.new()
	f1_local0.prestige1Star:setLeftRight(false, true, f1_local19, f1_local19 + f1_local20)
	f1_local0.prestige1Star:setTopBottom(true, false, f1_local18, f1_local18 + f1_local20)
	f1_local0.prestige1Star:setImage(RegisterMaterial("menu_mp_weapon_lvl_star"))
	f1_local0.prestige1Star:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f1_local0.prestige1Star:setAlpha(0)
	f1_local0.maxLevelContainer:addElement(f1_local0.prestige1Star)
	f1_local18 = f1_local18 + f1_local20
	f1_local0.prestige2Star = LUI.UIImage.new()
	f1_local0.prestige2Star:setLeftRight(false, true, f1_local19, f1_local19 + f1_local20)
	f1_local0.prestige2Star:setTopBottom(true, false, f1_local18, f1_local18 + f1_local20)
	f1_local0.prestige2Star:setImage(RegisterMaterial("menu_mp_weapon_lvl_star"))
	f1_local0.prestige2Star:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f1_local0.prestige2Star:setAlpha(0)
	f1_local0.maxLevelContainer:addElement(f1_local0.prestige2Star)
	local f1_local21 = f1_local12 + f1_local19 + f1_local20 - 5
	local f1_local22 = f1_local2 + 1
	f1_local0.promptContainer = LUI.UIElement.new()
	f1_local0.promptContainer:setLeftRight(true, false, f1_local21, f1_local21 + 300)
	f1_local0.promptContainer:setTopBottom(true, false, f1_local22, f1_local22 + f1_local13)
	f1_local0:addElement(f1_local0.promptContainer)
	local f1_local23 = f1_local2 + f1_local3
	f1_local0.prestigeLabel = LUI.UIText.new()
	f1_local0.prestigeLabel:setLeftRight(true, true, 0, 0)
	f1_local0.prestigeLabel:setTopBottom(true, false, f1_local23, f1_local23 + CoD.WeaponLevel.FontHeight)
	f1_local0.prestigeLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f1_local0.prestigeLabel:setAlignment(LUI.Alignment.Left)
	f1_local0.prestigeLabel:setFont(CoD.WeaponLevel.Font)
	f1_local0:addElement(f1_local0.prestigeLabel)
	f1_local0:registerEventHandler("weapon_prestige", CoD.WeaponLevel.WeaponPrestige)
	return f1_local0
end
function CoD.WeaponLevel.WeaponPrestige(f2_arg0, f2_arg1)
	f2_arg0:dispatchEventToParent(f2_arg1)
end
function CoD.WeaponLevel.GetWeaponLevel(f3_arg0, f3_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) ~= true and UIExpression.SessionMode_IsSystemlinkGame() ~= 1 then
		local f3_local0 = Engine.GetGunCurrentRank(f3_arg0, f3_arg1)
		local f3_local1 = Engine.GetGunNextRank(f3_arg0, f3_arg1)
		local f3_local2 = UIExpression.GetDStat(f3_arg0, "itemstats", f3_arg1, "xp")
		local f3_local3 = Engine.GetGunCurrentRankXP(f3_arg0, f3_arg1)
		if f3_local0 > 0 and f3_local0 == f3_local1 and f3_local3 <= f3_local2 then
			return f3_local0
		end
	end
end
function CoD.WeaponLevel.GetWeaponPLevel(f4_arg0, f4_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) ~= true and UIExpression.SessionMode_IsSystemlinkGame() ~= 1 then
		local f4_local0 = Engine.GetPlayerStats(f4_arg0)
		local f4_local1 = f4_local0.itemStats[f4_arg1]
		return f4_local1.pLevel:get()
	end
end
function CoD.WeaponLevel.Update(f5_arg0, f5_arg1, f5_arg2)
	if f5_arg2 == nil then
		f5_arg0:beginAnimation("hide")
		f5_arg0:setAlpha(0)
		return
	end
	local f5_local0 = Engine.GetGunCurrentRank(f5_arg1, f5_arg2)
	local f5_local1 = Engine.GetGunNextRank(f5_arg1, f5_arg2)
	local f5_local2 = 0
	local f5_local3 = UIExpression.GetDStat(f5_arg1, "itemstats", f5_arg2, "xp")
	local f5_local4 = Engine.GetGunCurrentRankXP(f5_arg1, f5_arg2)
	local f5_local5 = CoD.WeaponLevel.GetWeaponPLevel(f5_arg1, f5_arg2)
	if f5_local0 == f5_local1 and f5_local4 <= f5_local3 then
		if f5_local1 == 0 then
			f5_arg0:beginAnimation("hide")
			f5_arg0:setAlpha(0)
		else
			f5_arg0:beginAnimation("show")
			f5_arg0:setAlpha(1)
		end
		f5_arg0.currentLabel:setText("")
		f5_arg0.nextLabel:setText("")
		f5_arg0.barContainer:beginAnimation("hide")
		f5_arg0.barContainer:setAlpha(0)
		if f5_local0 then
			f5_arg0.maxLevelContainer:beginAnimation("show")
			f5_arg0.maxLevelContainer:setAlpha(1)
			if f5_local5 and f5_local5 < CoD.MAX_WEAPON_PRESTIGE and UIExpression.IsItemPurchased(f5_arg1, f5_arg2) ~= 0 then
				if f5_arg0.prestigeButton == nil then
					local f5_local6 = CoD.ButtonPrompt.new("alt2", Engine.Localize("MPUI_PRESTIGE_WEAPON_CAPS"), f5_arg0, "weapon_prestige", false, nil, false, nil, "P")
					f5_local6:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
					f5_arg0.promptContainer:addElement(f5_local6)
					f5_arg0.prestigeButton = f5_local6
				end
			elseif f5_arg0.prestigeButton then
				f5_arg0.prestigeButton:close()
				f5_arg0.prestigeButton = nil
			end
		end
	else
		f5_arg0:beginAnimation("show")
		f5_arg0:setAlpha(1)
		local f5_local6 = ""
		f5_arg0.currentLabel:setText(f5_local0 + 1)
		f5_arg0.nextLabel:setText(f5_local0 + 2)
		f5_arg0.barContainer:beginAnimation("show")
		f5_arg0.barContainer:setAlpha(1)
		local f5_local7 = Engine.GetGunPrevRankXP(f5_arg1, f5_arg2)
		local f5_local8 = Engine.GetGunCurrentRankXP(f5_arg1, f5_arg2)
		local f5_local9 = f5_local8 - f5_local7
		local f5_local10 = f5_local3 - f5_local7
		if f5_local9 ~= 0 then
			f5_local2 = f5_local10 / f5_local9
		end
		f5_arg0.maxLevelContainer:beginAnimation("hide")
		f5_arg0.maxLevelContainer:setAlpha(0)
		if f5_arg0.prestigeButton then
			f5_arg0.prestigeButton:close()
			f5_arg0.prestigeButton = nil
		end
	end
	if f5_local5 and f5_local5 > 0 then
		f5_arg0.prestigeLabel:setText(Engine.Localize("MPUI_WEAPON_PRESTIGE", f5_local5))
		if f5_local5 >= 1 then
			f5_arg0.prestige1Star:beginAnimation("show")
			f5_arg0.prestige1Star:setAlpha(1)
		end
		if f5_local5 >= 2 then
			f5_arg0.prestige2Star:beginAnimation("show")
			f5_arg0.prestige2Star:setAlpha(1)
		else
			f5_arg0.prestige2Star:beginAnimation("hide")
			f5_arg0.prestige2Star:setAlpha(0)
		end
	else
		f5_arg0.prestigeLabel:setText("")
		f5_arg0.prestige1Star:beginAnimation("hide")
		f5_arg0.prestige1Star:setAlpha(0)
		f5_arg0.prestige2Star:beginAnimation("hide")
		f5_arg0.prestige2Star:setAlpha(0)
	end
	local f5_local6 = (f5_arg0.width - CoD.WeaponLevel.FillInset * 2) * f5_local2
	f5_arg0.fill:beginAnimation("fill", CoD.WeaponLevel.FillTime)
	f5_arg0.fill:setLeftRight(true, false, CoD.WeaponLevel.FillInset, f5_local6)
end
function CoD.WeaponLevel.WeaponLevelIconUpdate(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = Engine.GetGunCurrentRank(f6_arg1, f6_arg2)
	local f6_local1 = Engine.GetGunNextRank(f6_arg1, f6_arg2)
	local f6_local2 = UIExpression.GetDStat(f6_arg1, "itemstats", f6_arg2, "xp")
	local f6_local3 = Engine.GetGunCurrentRankXP(f6_arg1, f6_arg2)
	local f6_local4 = ""
	local f6_local5 = CoD.WeaponLevel.GetWeaponPLevel(f6_arg1, f6_arg2)
	if f6_local0 == f6_local1 and f6_local3 <= f6_local2 then
		if f6_local1 == 0 then
			f6_arg0:hide()
			return
		end
		f6_local4 = Engine.Localize("MPUI_MAX_CAPS")
	else
		f6_local4 = f6_local0 + 1
	end
	if f6_local5 and f6_local5 > 0 then
		if f6_local5 >= 1 then
			f6_arg0.prestige1Star:beginAnimation("show")
			f6_arg0.prestige1Star:setAlpha(1)
		end
		if f6_local5 >= 2 then
			f6_arg0.prestige2Star:beginAnimation("show")
			f6_arg0.prestige2Star:setAlpha(1)
		else
			f6_arg0.prestige2Star:beginAnimation("hide")
			f6_arg0.prestige2Star:setAlpha(0)
		end
	else
		f6_arg0.prestige1Star:beginAnimation("hide")
		f6_arg0.prestige1Star:setAlpha(0)
		f6_arg0.prestige2Star:beginAnimation("hide")
		f6_arg0.prestige2Star:setAlpha(0)
	end
	f6_arg0.gunLevel:setText(f6_local4)
	f6_arg0:show()
end
function CoD.WeaponLevel.GetWeaponLevelIcon(f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5)
	local f7_local0 = 64
	local f7_local1 = 64
	local f7_local2 = 0
	local f7_local3 = 0
	if f7_arg0 then
		f7_local0 = f7_arg0
	end
	if f7_arg1 then
		f7_local1 = f7_arg1
	end
	if f7_arg4 then
		f7_local3 = f7_arg4
	end
	if f7_arg5 then
		f7_local2 = f7_arg5
	end
	local f7_local4 = 5
	local f7_local5 = LUI.UIElement.new()
	f7_local5:setLeftRight(false, true, -f7_local4 - f7_local0, -f7_local4)
	f7_local5:setTopBottom(false, true, -f7_local4 - f7_local1, -f7_local4)
	f7_local5.update = CoD.WeaponLevel.WeaponLevelIconUpdate
	local f7_local6 = LUI.UIImage.new()
	f7_local6:setLeftRight(true, true, 0, 0)
	f7_local6:setTopBottom(true, true, 0, 0)
	local f7_local7 = Engine.GetLanguage()
	if f7_local7 == "english" then
		f7_local6:setImage(RegisterMaterial("menu_mp_weapon_lvl"))
	else
		f7_local6:setImage(RegisterMaterial("menu_mp_weapon_lvl_loc"))
	end
	f7_local5:addElement(f7_local6)
	f7_local5.gunLevelBg = f7_local6
	local f7_local8 = 2
	if f7_arg3 then
		f7_local8 = f7_arg3
	end
	local f7_local9 = "Default"
	if f7_arg2 then
		f7_local9 = f7_arg2
	end
	local f7_local10 = CoD.textSize[f7_local9]
	local f7_local11 = LUI.UIText.new()
	f7_local11:setLeftRight(true, true, 0, 0)
	f7_local11:setTopBottom(false, true, -f7_local8 - f7_local10, -f7_local8)
	f7_local11:setRGB(0, 0, 0)
	f7_local5:addElement(f7_local11)
	f7_local5.gunLevel = f7_local11
	local f7_local12 = -6 + f7_local3
	local f7_local13 = f7_local1 / 4
	local f7_local14 = -f7_local13 + f7_local2
	f7_local5.prestige1Star = LUI.UIImage.new()
	f7_local5.prestige1Star:setLeftRight(false, true, f7_local12, f7_local12 + f7_local13)
	f7_local5.prestige1Star:setTopBottom(false, true, f7_local14 - f7_local13, f7_local14)
	f7_local5.prestige1Star:setImage(RegisterMaterial("menu_mp_weapon_lvl_star"))
	f7_local5.prestige1Star:setRGB(CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b)
	f7_local5.prestige1Star:setAlpha(0)
	f7_local5:addElement(f7_local5.prestige1Star)
	f7_local14 = f7_local14 + f7_local13
	f7_local5.prestige2Star = LUI.UIImage.new()
	f7_local5.prestige2Star:setLeftRight(false, true, f7_local12, f7_local12 + f7_local13)
	f7_local5.prestige2Star:setTopBottom(false, true, f7_local14 - f7_local13, f7_local14)
	f7_local5.prestige2Star:setImage(RegisterMaterial("menu_mp_weapon_lvl_star"))
	f7_local5.prestige2Star:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f7_local5.prestige2Star:setAlpha(0)
	f7_local5:addElement(f7_local5.prestige2Star)
	return f7_local5
end
