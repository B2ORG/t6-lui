require("T6.CoDBase")
CoD.CheckClasses = {}
function CoD.CheckClasses.checkGameModeMastery(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = false
	local f1_local1 = Engine.GetChallengeInfoForImages(f1_arg1, f1_arg2)
	local f1_local2 = #f1_local1
	local f1_local3
	local f1_local4
	local f1_local5 = 0
	local f1_local6 = 0
	for f1_local10, f1_local11 in ipairs(f1_local1) do
		local f1_local12 = f1_local11.challengeRow
		local f1_local13 = f1_local11.tableNum
		local f1_local14 = f1_local11.isLocked
		local f1_local15
		local f1_local16
		if f1_local12 ~= nil then
			f1_local15 = "mp/statsmilestones" .. f1_local13 + 1 .. ".csv"
			f1_local16 = UIExpression.TableLookupGetColumnValueForRow(f1_arg1, f1_local15, f1_local12, 5)
			if f1_local16 == "CHALLENGE_MASTERY_GAMEMODE" then
				f1_local3 = f1_local11.currentChallengeRow
				f1_local5 = f1_local11.currChallengeStatValue
				f1_local4 = f1_local11.challengeStatName
			elseif f1_local14 == false then
				f1_local6 = f1_local6 + 1
			end
		end
	end
	if f1_local4 ~= nil and f1_local5 ~= f1_local6 then
		local f1_local7 = f1_arg0.PlayerStatsByGameType[f1_arg2][f1_local4].challengeValue
		f1_local7:set(f1_local6)
		f1_local0 = true
	end
	return f1_local0
end
function CoD.CheckClasses.CheckChallenges(f2_arg0, f2_arg1)
	local f2_local0 = false
	local f2_local1 = {
		{
			"weapon_assault",
			"primary_mastery",
			135,
			0
		},
		{
			"weapon_pistol",
			"secondary_mastery",
			75,
			0
		},
		{
			"weapon_smg",
			"primary_mastery",
			90,
			0
		},
		{
			"weapon_lmg",
			"primary_mastery",
			60,
			0
		},
		{
			"weapon_sniper",
			"primary_mastery",
			60,
			0
		},
		{
			"weapon_cqb",
			"primary_mastery",
			60,
			0
		},
		{
			"weapon_launcher",
			"secondary_mastery",
			45,
			0
		},
		{
			"weapon_special",
			"secondary_mastery",
			60,
			0
		}
	}
	local f2_local2 = {
		{
			"primary_mastery",
			0
		},
		{
			"secondary_mastery",
			0
		}
	}
	local f2_local3 = CoD.MAX_RANKXP
	local f2_local4 = tonumber(CoD.MAX_PRESTIGE)
	local f2_local5 = f2_arg0.playerStatsList.RANKXP.statValue
	local f2_local6 = f2_arg0.playerStatsList.PLEVEL.statValue
	local f2_local7 = f2_local5:get()
	local f2_local8 = f2_local6:get()
	f2_local5:set(f2_local3)
	f2_local6:set(f2_local4)
	for f2_local12 = 0, 84 do
		local f2_local13 = f2_arg0.itemStats[f2_local12].stats.challenges.challengeValue
		local f2_local14 = f2_local13:get()
		if f2_local13:get() > 0 then
			local f2_local15 = 0
			for f2_local19 = 1, 14 do
				if not Engine.GetItemOptionLocked(f2_arg1, f2_local12, f2_local19) then
					f2_local15 = f2_local15 + 1
				end
			end
			if f2_local15 == 14 then
				f2_local15 = 15
			end
			if f2_local15 ~= f2_local13:get() then
				f2_local13:set(f2_local15)
				f2_local0 = true
			end
			local f2_local16 = Engine.GetDLCNameForItem(f2_local12)
			if f2_local15 > 0 and not f2_local16 then
				local f2_local17 = UIExpression.GetItemGroup(nil, f2_local12)
				if f2_local17 and f2_local17 ~= "" then
					for f2_local21, f2_local22 in ipairs(f2_local1) do
						if string.lower(f2_local17) == f2_local22[1] then
							f2_local22[4] = f2_local22[4] + f2_local15
							if f2_local22[4] >= f2_local22[3] then
								for f2_local26, f2_local27 in ipairs(f2_local2) do
									if string.lower(f2_local27[1]) == f2_local22[2] then
										f2_local27[2] = f2_local27[2] + 1
									end
								end
							end
						end
					end
				end
			end
		end
	end
	for f2_local12, f2_local13 in ipairs(f2_local1) do
		local f2_local14 = f2_arg0.groupStats[f2_local13[1]].stats.challenges.challengeValue
		local f2_local15 = f2_local14:get()
		if f2_local14:get() ~= f2_local13[4] then
			f2_local14:set(f2_local13[4])
			f2_local0 = true
		end
	end
	for f2_local12, f2_local13 in ipairs(f2_local2) do
		local f2_local14 = f2_arg0.playerStatsList[f2_local13[1]].challengeValue
		local f2_local15 = f2_local14:get()
		if f2_local14:get() ~= f2_local13[2] then
			f2_local14:set(f2_local13[2])
			f2_local0 = true
		end
	end
	f2_local5:set(f2_local7)
	f2_local6:set(f2_local8)
	f2_local0 = CoD.CheckClasses.checkGameModeMastery(f2_arg0, f2_arg1, "dem") or f2_local0
	f2_local0 = CoD.CheckClasses.checkGameModeMastery(f2_arg0, f2_arg1, "sd") or f2_local0
	return f2_local0
end
function CoD.CheckClasses.IsItemValid(f3_arg0, f3_arg1, f3_arg2, f3_arg3)
	if f3_arg1 > 0 and Engine.ItemIndexValid(f3_arg1) == false then
		return false
	end
	if f3_arg2 and (UIExpression.IsItemPurchased(f3_arg0, f3_arg1) == 0 or f3_arg3 == 0) then
		return false
	end
	return true
end
function CoD.CheckClasses.ClearWeapon(f4_arg0, f4_arg1)
	f4_arg0[f4_arg1 .. "attachment1"]:set(0)
	f4_arg0[f4_arg1 .. "attachment2"]:set(0)
	f4_arg0[f4_arg1 .. "attachment3"]:set(0)
	f4_arg0[f4_arg1 .. "emblem"]:set(0)
	f4_arg0[f4_arg1 .. "camo"]:set(0)
	f4_arg0[f4_arg1 .. "tag"]:set(0)
	f4_arg0[f4_arg1 .. "reticle"]:set(0)
end
function CoD.CheckClasses.ClearSlot(f5_arg0, f5_arg1)
	f5_arg0[f5_arg1]:set(0)
end
function CoD.CheckClasses.GetEquippedBonusCards(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = f6_arg1.customclass
	local f6_local1 = f6_local0[f6_arg2]
	if f6_local1 == nil then
		return false
	end
	local f6_local2 = {}
	for f6_local6 = 1, 3 do
		local f6_local7 = f6_local1["bonuscard" .. f6_local6]
		local f6_local8 = f6_local7:get()
		local f6_local9 = UIExpression.GetItemRef(nil, f6_local8)
		if f6_local8 > 0 then
			f6_local2[f6_local9] = true
		end
	end
	return f6_local2
end
function CoD.CheckClasses.CheckItems(f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4)
	local f7_local0 = {
		"class_custom_assault",
		"class_custom_smg",
		"class_custom_lmg",
		"class_custom_cqb",
		"class_custom_sniper"
	}
	local f7_local1 = false
	local f7_local2 = CoD.CACUtility.loadoutSlotNames
	local f7_local3 = f7_arg2.customclass
	local f7_local4 = f7_arg0.playerStatsList.RANKXP.statValue:get()
	local f7_local5 = 59
	local f7_local6 = 63
	local f7_local7 = 78
	for f7_local11 = 0, f7_arg3 do
		local f7_local12 = f7_local3[f7_local11]
		if f7_local12 == nil then
			break
		end
		local f7_local13 = CoD.CheckClasses.GetEquippedBonusCards(f7_arg0, f7_arg2, f7_local11)
		for f7_local17, f7_local18 in pairs(f7_local2) do
			local f7_local19
			if string.find(f7_local18, "killstreak") then
				f7_local19 = f7_arg2[f7_local18]
			else
				f7_local19 = f7_local12[f7_local18]
			end
			if f7_local19 then
				local f7_local20 = f7_local19:get()
				if not CoD.CheckClasses.IsItemValid(f7_arg1, f7_local20, f7_arg4, f7_local4) then
					local f7_local21 = f7_local0[f7_local11 % 5 + 1]
					local f7_local22 = tonumber(UIExpression.GetDefaultClassSlot(f7_arg1, f7_local21, f7_local18))
					if f7_local22 ~= f7_local20 then
						f7_local1 = true
						f7_local19:set(f7_local22)
						if f7_local18 == "primary" or f7_local18 == "secondary" then
							CoD.CheckClasses.ClearWeapon(f7_local12, f7_local18)
						end
					end
				elseif f7_local18 == "primary" or f7_local18 == "secondary" then
					if f7_local20 == 0 then
						CoD.CheckClasses.ClearWeapon(f7_local12, f7_local18)
					elseif f7_local5 < f7_local20 then
						local f7_local21 = f7_local0[f7_local11 % 5 + 1]
						local f7_local22 = tonumber(UIExpression.GetDefaultClassSlot(f7_arg1, f7_local21, f7_local18))
						if f7_local22 ~= f7_local20 then
							f7_local1 = true
							f7_local19:set(f7_local22)
							CoD.CheckClasses.ClearWeapon(f7_local12, f7_local18)
						end
					else
						local f7_local21 = Engine.GetNumAttachments(f7_local20)
						for f7_local25 = 0, 2 do
							local f7_local26 = f7_local12[f7_local18 .. "attachment" .. f7_local25 + 1]
							local f7_local27 = f7_local26:get()
							if f7_local21 < f7_local27 or f7_arg4 and Engine.GetItemAttachmentLocked(f7_arg1, f7_local20, f7_local27) ~= 0 then
								f7_local26:set(0)
							end
						end
						local f7_local22 = f7_local12[f7_local18 .. "camo"]
						local f7_local23 = f7_local22:get()
						if f7_local23 > 0 and Engine.GetItemOptionLocked(f7_arg1, f7_local20, f7_local23) then
							f7_local22:set(0)
						end
					end
				elseif f7_local18 == "primarygrenade" or f7_local18 == "specialgrenade" then
					local f7_local21 = f7_local12[f7_local18 .. "count"]
					local f7_local22 = f7_local21:get()
					if f7_local22 == 0 then
						f7_local12[f7_local18]:set(0)
					elseif f7_local22 > 2 then
						f7_local21:set(2)
					end
					if f7_local20 ~= 0 and (f7_local7 < f7_local20 or f7_local20 < f7_local6) then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
						f7_local1 = true
					end
				end
				if f7_local18 == "primarygrenade" then
					if Engine.GetLoadoutSlotForItem(f7_local20) == "specialgrenade" then
						if f7_local13.bonuscard_two_tacticals ~= true then
							CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
							f7_local1 = true
						end
					else
						local f7_local21 = f7_local12[f7_local18 .. "count"]
						local f7_local22 = f7_local21:get()
						if f7_local22 == 2 and f7_local13.bonuscard_danger_close ~= true then
							CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
							f7_local1 = true
						end
					end
				elseif f7_local18 == "specialty4" then
					if f7_local20 > 0 and f7_local13.bonuscard_perk_1_greed ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
						f7_local1 = true
					end
				elseif f7_local18 == "specialty5" then
					if f7_local20 > 0 and f7_local13.bonuscard_perk_2_greed ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
						f7_local1 = true
					end
				elseif f7_local18 == "specialty6" then
					if f7_local20 > 0 and f7_local13.bonuscard_perk_3_greed ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
						f7_local1 = true
					end
				elseif f7_local18 == "primary" then
					local f7_local21 = f7_local12[f7_local18 .. "attachment3"]
					local f7_local22 = f7_local21:get()
					if f7_local22 > 0 and f7_local13.bonuscard_primary_gunfighter ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18 .. "attachment3")
						f7_local1 = true
					end
				elseif f7_local18 == "secondary" then
					if Engine.GetLoadoutSlotForItem(f7_local20) == "primary" and f7_local13.bonuscard_overkill ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18)
						f7_local1 = true
					end
					local f7_local21 = f7_local12[f7_local18 .. "attachment2"]
					local f7_local22 = f7_local21:get()
					if f7_local22 > 0 and f7_local13.bonuscard_secondary_gunfighter ~= true then
						CoD.CheckClasses.ClearSlot(f7_local12, f7_local18 .. "attachment2")
						f7_local1 = true
					end
				end
			end
		end
	end
	return f7_local1
end
function CoD.CheckClasses.UpdateTrackerLeaderboard(f8_arg0)
	Engine.ExecNow(f8_arg0, "trackerupdate super_offensive 1")
end
function CoD.CheckClasses.CheckMTXPurchased(f9_arg0, f9_arg1, f9_arg2)
	local f9_local0 = {}
	local f9_local1 = "mp/mtxitems.csv"
	local f9_local2 = Engine.GetTableRowCount(f9_local1)
	local f9_local3 = 0
	local f9_local4 = 1
	local f9_local5 = "mp/attachmentTable.csv"
	local f9_local6 = 16
	local f9_local7 = 0
	local f9_local8 = false
	for f9_local12 = 0, f9_local2 do
		local f9_local13 = UIExpression.TableLookupGetColumnValueForRow(nil, f9_local1, f9_local12, f9_local4)
		if string.len(f9_local13) > 0 then
			local f9_local14 = Engine.TableFindRows(f9_local5, f9_local6, f9_local13)
			if f9_local14 ~= nil then
				for f9_local18, f9_local19 in pairs(f9_local14) do
					f9_local0[UIExpression.TableLookupGetColumnValueForRow(nil, f9_local5, f9_local19, f9_local7)] = Engine.HasMTX(f9_arg0, f9_local13)
				end
			end
		end
	end
	local f9_local9 = 9
	local f9_local10 = f9_arg2.customclass
	for f9_local14 = 0, f9_local9 do
		local f9_local15 = f9_local10[f9_local14]
		if f9_local15 == nil then
			break
		end
		if CoD.CheckClasses.CheckMTXItem(f9_local15, "primarycamo", f9_local0) then
			f9_local8 = true
		end
		if CoD.CheckClasses.CheckMTXItem(f9_local15, "primaryreticle", f9_local0) then
			f9_local8 = true
		end
		if CoD.CheckClasses.CheckMTXItem(f9_local15, "secondarycamo", f9_local0) then
			f9_local8 = true
		end
		if CoD.CheckClasses.CheckMTXItem(f9_local15, "secondaryreticle", f9_local0) then
			f9_local8 = true
		end
		if CoD.CheckClasses.CheckMTXItem(f9_local15, "knifecamo", f9_local0) then
			f9_local8 = true
		end
	end
	if f9_local8 then
		CoD.CheckClasses.UpdateTrackerLeaderboard(f9_arg0)
	end
	return f9_local8
end
function CoD.CheckClasses.CheckMTXItem(f10_arg0, f10_arg1, f10_arg2)
	local f10_local0 = f10_arg0[f10_arg1]
	local f10_local1 = f10_local0:get()
	local f10_local2 = f10_arg2[tostring(f10_local1)]
	local f10_local3 = false
	if f10_local2 ~= nil and f10_local2 == false then
		f10_local0:set(0)
		f10_local3 = true
	end
	return f10_local3
end
function CoD.CheckClasses.CheckProbation(f11_arg0, f11_arg1, f11_arg2)
	local f11_local0 = false
	local f11_local1 = Dvar.probation_public_probationTime:get() * 60
	local f11_local2 = Dvar.probation_league_probationTime:get() * 60
	local f11_local3 = Engine.GetProbationTime(f11_arg0, CoD.GAMEMODE_PUBLIC_MATCH)
	local f11_local4 = Engine.GetProbationTime(f11_arg0, CoD.GAMEMODE_LEAGUE_MATCH)
	if f11_local3 < 0 or f11_local1 < f11_local3 then
		f11_local0 = true
		f11_arg1.probation.PUBLICMATCH.timeWhenProbationIsDone:set(0)
		f11_arg1.probation.PUBLICMATCH.count:set(0)
	end
	if f11_local4 < 0 or f11_local2 < f11_local4 then
		f11_local0 = true
		f11_arg1.probation.LEAGUEMATCH.timeWhenProbationIsDone:set(0)
		f11_arg1.probation.LEAGUEMATCH.count:set(0)
	end
	return f11_local0
end
function CoD.CheckClasses.CheckClasses(f12_arg0, f12_arg1)
	local f12_local0 = 3
	if CoD.isPC then
		f12_local0 = 0
	end
	for f12_local4 = 0, f12_local0 do
		if UIExpression.AreStatsFetched(f12_local4) == 1 then
			local f12_local5 = Engine.GetPlayerStats(f12_local4)
			local f12_local6 = false
			if f12_local5 then
				local f12_local7 = f12_local5.skill_rating:get()
				if not (f12_local7 < 20) or not (f12_local7 > -20) then
					f12_local5.skill_rating:set(0)
					f12_local5.skill_variance:set(1)
				end
				local f12_local8 = f12_local5.cacLoadouts
				f12_local8.iamacheater:set(0)
				if CoD.CheckClasses.CheckChallenges(f12_local5, f12_local4) then
					f12_local6 = true
				end
				if CoD.CheckClasses.CheckItems(f12_local5, f12_local4, f12_local8, 9, true) then
					f12_local6 = true
				end
				if CoD.CheckClasses.CheckMTXPurchased(f12_local4, f12_local5, f12_local8) then
					f12_local6 = true
				end
				f12_local8 = f12_local5.customMatchCacLoadouts
				if CoD.CheckClasses.CheckItems(f12_local5, f12_local4, f12_local8, 5, false) then
					f12_local6 = true
				end
				if CoD.CheckClasses.CheckMTXPurchased(f12_local4, f12_local5, f12_local8) then
					f12_local6 = true
				end
				f12_local8 = f12_local5.leagueCacLoadouts
				if CoD.CheckClasses.CheckItems(f12_local5, f12_local4, f12_local8, 5, false) then
					f12_local6 = true
				end
				if CoD.CheckClasses.CheckMTXPurchased(f12_local4, f12_local5, f12_local8) then
					f12_local6 = true
				end
				if CoD.CheckClasses.CheckProbation(f12_local4, f12_local5, f12_local8) then
					f12_local6 = true
				end
				if f12_local6 then
					Engine.Exec(f12_local4, "uploadstats")
				end
			end
		end
	end
end
if not CoD.statsChecker then
	CoD.statsChecker = LUI.UIElement.new()
	LUI.roots.UIRootFull:addElement(CoD.statsChecker)
end
CoD.statsChecker:registerEventHandler("stats_downloaded", CoD.CheckClasses.CheckClasses)
CoD.statsChecker:registerEventHandler("class_sets_downloaded", CoD.CheckClasses.CheckClasses)
CoD.statsChecker:registerEventHandler("elite_cac_import_popup_closed", CoD.CheckClasses.CheckClasses)
CoD.CheckClasses.CheckClasses()
