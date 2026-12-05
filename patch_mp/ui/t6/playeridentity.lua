CoD.PlayerIdentity = {}
CoD.PlayerIdentity.Default = 1
CoD.PlayerIdentity.League = 2
CoD.PlayerIdentity.PrestigeLabelFontName = "Default"
CoD.PlayerIdentity.RankFontName = "Default"
CoD.PlayerIdentity.LeagueFontName = "ExtraSmall"
CoD.PlayerIdentity.JoinableFontName = "Default"
function CoD.PlayerIdentity.ShowMPRank(f1_arg0)
	return f1_arg0 ~= nil and f1_arg0.rank ~= nil and tonumber(f1_arg0.rank) > 0
end
function CoD.PlayerIdentity.ShowLeagueInfo(f2_arg0)
	return f2_arg0 ~= nil and f2_arg0.teamID ~= nil and f2_arg0.teamID ~= "0" and f2_arg0.teamID ~= 0 and Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true
end
function CoD.PlayerIdentity.New(f3_arg0, f3_arg1, f3_arg2, f3_arg3)
	local f3_local0 = LUI.UIElement.new(f3_arg0)
	f3_local0.width = f3_arg1
	f3_local0.displayMode = f3_arg2
	f3_local0.update = CoD.PlayerIdentity.Update
	f3_local0:registerEventHandler("league_team_all_info_fetched", CoD.PlayerIdentity.LeagueLbDataFetched)
	f3_local0:registerEventHandler("league_lb_data_fetched", CoD.PlayerIdentity.LeagueLbDataFetched)
	local f3_local1 = 0
	local f3_local2 = 4
	local f3_local3 = f3_arg1 * 0.66
	local f3_local4 = 0
	local f3_local5 = f3_local3 / 4 * 5 - 1
	local f3_local6 = LUI.UIElement.new()
	f3_local6:setLeftRight(true, false, f3_local4, f3_local4 + f3_local3)
	f3_local6:setTopBottom(true, false, f3_local1, f3_local1 + f3_local5)
	f3_local0:addElement(f3_local6)
	local f3_local7 = LUI.UIImage.new()
	f3_local7:setLeftRight(true, true, 1, -1)
	f3_local7:setTopBottom(true, true, 1, -1)
	f3_local7:setRGB(0, 0, 0)
	f3_local7:setAlpha(0.6)
	f3_local6:addElement(f3_local7)
	local f3_local8 = LUI.UIImage.new()
	f3_local8:setLeftRight(true, true, f3_local2, -f3_local2)
	f3_local8:setTopBottom(true, false, f3_local2, 80)
	f3_local8:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f3_local8:setAlpha(0.1)
	f3_local6:addElement(f3_local8)
	local f3_local9 = 2
	local f3_local10 = f3_local3 - f3_local9 * 2
	f3_local0.emblem = LUI.UIImage.new()
	f3_local0.emblem:setLeftRight(false, false, -(f3_local10 / 2), f3_local10 / 2)
	f3_local0.emblem:setTopBottom(true, false, f3_local9, f3_local9 + f3_local10)
	f3_local0.emblem:hide()
	f3_local6:addElement(f3_local0.emblem)
	local f3_local11 = f3_local9 + f3_local10
	local f3_local12 = f3_local10
	local f3_local13 = f3_local12 / 4
	local f3_local14 = {
		leftAnchor = false,
		rightAnchor = false,
		left = -f3_local12 / 2,
		right = f3_local12 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f3_local11,
		bottom = f3_local11 + f3_local13
	}
	f3_local0.backingContainer = LUI.UIElement.new(f3_local14)
	f3_local0.backingContainer:setFont(CoD.fonts.Default)
	f3_local0.backingContainer:hide()
	f3_local6:addElement(f3_local0.backingContainer)
	f3_local6.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f3_local6:addElement(f3_local6.border)
	local f3_local15 = f3_local4 + f3_local3
	local f3_local16 = f3_arg1 - f3_local3
	local f3_local17 = f3_local5 / 2
	local f3_local18 = CoD.fonts[CoD.PlayerIdentity.PrestigeLabelFontName]
	local f3_local19 = CoD.textSize[CoD.PlayerIdentity.PrestigeLabelFontName]
	local f3_local20 = CoD.fonts[CoD.PlayerIdentity.RankFontName]
	local f3_local21 = CoD.textSize[CoD.PlayerIdentity.RankFontName]
	local f3_local22 = CoD.fonts[CoD.PlayerIdentity.LeagueFontName]
	local f3_local23 = CoD.textSize[CoD.PlayerIdentity.LeagueFontName]
	local f3_local24 = LUI.UIElement.new()
	f3_local24:setLeftRight(true, false, f3_local15, f3_local15 + f3_local16)
	f3_local24:setTopBottom(true, false, f3_local1, f3_local1 + f3_local17)
	f3_local0:addElement(f3_local24)
	local f3_local25 = LUI.UIImage.new()
	f3_local25:setLeftRight(true, true, 1, -1)
	f3_local25:setTopBottom(true, true, 1, -1)
	f3_local25:setRGB(0, 0, 0)
	f3_local25:setAlpha(0.6)
	f3_local24:addElement(f3_local25)
	local f3_local26 = LUI.UIImage.new()
	f3_local26:setLeftRight(true, true, f3_local2 - 2, -f3_local2)
	f3_local26:setTopBottom(true, false, f3_local2, 80)
	f3_local26:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f3_local26:setAlpha(0.1)
	f3_local24:addElement(f3_local26)
	if f3_arg2 == CoD.PlayerIdentity.Default then
		local f3_local27 = 5
		local f3_local28 = f3_local17 - f3_local21 * 2 - 10
		f3_local0.rankIconContainer = LUI.UIElement.new()
		f3_local0.rankIconContainer:setLeftRight(false, false, -f3_local28 / 2, f3_local28 / 2)
		f3_local0.rankIconContainer:setTopBottom(true, false, f3_local27, f3_local27 + f3_local28)
		f3_local24:addElement(f3_local0.rankIconContainer)
		local f3_local29 = f3_local21 / 2
		f3_local0.rank = LUI.UIText.new()
		f3_local0.rank:setLeftRight(true, true, 0, 0)
		f3_local0.rank:setTopBottom(false, true, -5 - f3_local29 - f3_local21, -5 - f3_local29)
		f3_local0.rank:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.rank:setFont(f3_local20)
		f3_local0.rank:setAlignment(LUI.Alignment.Center)
		f3_local24:addElement(f3_local0.rank)
		f3_local0.prestigeLabel = LUI.UIText.new()
		f3_local0.prestigeLabel:setLeftRight(true, true, 0, 0)
		f3_local0.prestigeLabel:setTopBottom(false, true, -5 - f3_local21, -5)
		f3_local0.prestigeLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.prestigeLabel:setFont(f3_local20)
		f3_local0.prestigeLabel:setAlignment(LUI.Alignment.Center)
		f3_local24:addElement(f3_local0.prestigeLabel)
	elseif f3_arg2 == CoD.PlayerIdentity.League then
		local f3_local27 = 0
		f3_local0.currentRankLabel = LUI.UIText.new()
		f3_local0.currentRankLabel:setLeftRight(true, true, 0, 0)
		f3_local0.currentRankLabel:setTopBottom(true, false, f3_local27, f3_local27 + f3_local23)
		f3_local0.currentRankLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.currentRankLabel:setFont(f3_local20)
		f3_local0.currentRankLabel:setAlignment(LUI.Alignment.Center)
		f3_local24:addElement(f3_local0.currentRankLabel)
		f3_local27 = f3_local27 + f3_local23
		local f3_local28 = f3_local17 - f3_local23 * 3
		f3_local0.divisionIconContainer = LUI.UIElement.new()
		f3_local0.divisionIconContainer:setLeftRight(false, false, -f3_local28 / 2, f3_local28 / 2)
		f3_local0.divisionIconContainer:setTopBottom(true, false, f3_local27, f3_local27 + f3_local28)
		f3_local24:addElement(f3_local0.divisionIconContainer)
		f3_local27 = f3_local27 + f3_local28 - 2
		f3_local0.leagueDivisionLabel = LUI.UIText.new()
		f3_local0.leagueDivisionLabel:setLeftRight(true, true, 0, 0)
		f3_local0.leagueDivisionLabel:setTopBottom(true, false, f3_local27, f3_local27 + f3_local23)
		f3_local0.leagueDivisionLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.leagueDivisionLabel:setFont(f3_local20)
		f3_local0.leagueDivisionLabel:setAlignment(LUI.Alignment.Center)
		f3_local24:addElement(f3_local0.leagueDivisionLabel)
		f3_local27 = f3_local27 + f3_local23
		f3_local0.leagueRankLabel = LUI.UIText.new()
		f3_local0.leagueRankLabel:setLeftRight(true, true, 0, 0)
		f3_local0.leagueRankLabel:setTopBottom(true, false, f3_local27, f3_local27 + f3_local23)
		f3_local0.leagueRankLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.leagueRankLabel:setFont(f3_local20)
		f3_local0.leagueRankLabel:setAlignment(LUI.Alignment.Center)
		f3_local24:addElement(f3_local0.leagueRankLabel)
	end
	f3_local24.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f3_local24.border.leftBorder:close()
	f3_local24:addElement(f3_local24.border)
	f3_local1 = f3_local1 + f3_local17 - 2
	local f3_local27 = LUI.UIElement.new()
	f3_local27:setLeftRight(true, false, f3_local15, f3_local15 + f3_local16)
	f3_local27:setTopBottom(true, false, f3_local1, f3_local1 + f3_local17 + 2)
	f3_local0:addElement(f3_local27)
	local f3_local28 = LUI.UIImage.new()
	f3_local28:setLeftRight(true, true, 1, -1)
	f3_local28:setTopBottom(true, true, 1, -1)
	f3_local28:setRGB(0, 0, 0)
	f3_local28:setAlpha(0.6)
	f3_local27:addElement(f3_local28)
	local f3_local29 = LUI.UIImage.new()
	f3_local29:setLeftRight(true, true, f3_local2 - 2, -f3_local2)
	f3_local29:setTopBottom(true, false, f3_local2, 80)
	f3_local29:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f3_local29:setAlpha(0.1)
	f3_local27:addElement(f3_local29)
	if f3_arg2 == CoD.PlayerIdentity.Default then
		local f3_local30 = 5
		local f3_local31 = f3_local17 - f3_local21 * 2 - 10
		f3_local0.bestDivisionIconContainer = LUI.UIElement.new()
		f3_local0.bestDivisionIconContainer:setLeftRight(false, false, -f3_local31 / 2, f3_local31 / 2)
		f3_local0.bestDivisionIconContainer:setTopBottom(true, false, f3_local30, f3_local30 + f3_local31)
		f3_local27:addElement(f3_local0.bestDivisionIconContainer)
		f3_local30 = f3_local30 + f3_local31 - 2
		f3_local0.bestLeagueRankLabel = LUI.UIText.new()
		f3_local0.bestLeagueRankLabel:setLeftRight(true, true, 0, 0)
		f3_local0.bestLeagueRankLabel:setTopBottom(true, false, f3_local30, f3_local30 + f3_local21)
		f3_local0.bestLeagueRankLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.bestLeagueRankLabel:setFont(f3_local20)
		f3_local0.bestLeagueRankLabel:setAlignment(LUI.Alignment.Center)
		f3_local27:addElement(f3_local0.bestLeagueRankLabel)
		f3_local30 = f3_local30 + f3_local21
		f3_local0.leagueBestLabel = LUI.UIText.new()
		f3_local0.leagueBestLabel:setLeftRight(true, true, 0, 0)
		f3_local0.leagueBestLabel:setTopBottom(true, false, f3_local30, f3_local30 + f3_local21)
		f3_local0.leagueBestLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.leagueBestLabel:setFont(f3_local20)
		f3_local0.leagueBestLabel:setAlignment(LUI.Alignment.Center)
		f3_local27:addElement(f3_local0.leagueBestLabel)
	elseif f3_arg2 == CoD.PlayerIdentity.League then
		local f3_local30 = f3_local23 / 2
		local f3_local31 = f3_local17 - f3_local23 * 2.5
		f3_local0.currentLeagueIconContainer = LUI.UIElement.new()
		f3_local0.currentLeagueIconContainer:setLeftRight(false, false, -f3_local31 / 2, f3_local31 / 2)
		f3_local0.currentLeagueIconContainer:setTopBottom(true, false, f3_local30, f3_local30 + f3_local31)
		f3_local27:addElement(f3_local0.currentLeagueIconContainer)
		f3_local30 = f3_local30 + f3_local31 - 2
		f3_local0.currentLeagueNameLabel = LUI.UIText.new()
		f3_local0.currentLeagueNameLabel:setLeftRight(true, true, 0, 0)
		f3_local0.currentLeagueNameLabel:setTopBottom(true, false, f3_local30, f3_local30 + f3_local23)
		f3_local0.currentLeagueNameLabel:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local0.currentLeagueNameLabel:setFont(f3_local20)
		f3_local0.currentLeagueNameLabel:setAlignment(LUI.Alignment.Center)
		f3_local27:addElement(f3_local0.currentLeagueNameLabel)
	end
	f3_local27.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f3_local27.border.leftBorder:close()
	f3_local27.border.topBorder:close()
	f3_local27:addElement(f3_local27.border)
	f3_local1 = f3_local1 + f3_local17
	if f3_arg3 == true then
		f3_local1 = f3_local1 + 20
		local f3_local30 = CoD.fonts[CoD.PlayerIdentity.JoinableFontName]
		local f3_local31 = CoD.textSize[CoD.PlayerIdentity.JoinableFontName]
		local f3_local32 = 2
		local f3_local33 = f3_arg1
		local f3_local34 = f3_local31 * 2 + f3_local32
		f3_local0.joinableContainer = LUI.UIElement.new()
		f3_local0.joinableContainer:setLeftRight(false, false, -f3_local33 / 2, f3_local33 / 2)
		f3_local0.joinableContainer:setTopBottom(true, false, f3_local1, f3_local1 + f3_local34)
		f3_local0:addElement(f3_local0.joinableContainer)
		local f3_local35 = LUI.UIImage.new()
		f3_local35:setLeftRight(true, true, 1, -1)
		f3_local35:setTopBottom(true, true, 1, -1)
		f3_local35:setRGB(0, 0, 0)
		f3_local35:setAlpha(0.6)
		f3_local0.joinableContainer:addElement(f3_local35)
		local f3_local36 = LUI.UIImage.new()
		f3_local36:setLeftRight(true, true, f3_local2, -f3_local2)
		f3_local36:setTopBottom(true, false, f3_local2, f3_local34 * 0.6)
		f3_local36:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
		f3_local36:setAlpha(0.1)
		f3_local0.joinableContainer:addElement(f3_local36)
		f3_local0.joinableContainer.border = CoD.Border.new(1, 1, 1, 1, 0.1)
		f3_local0.joinableContainer:addElement(f3_local0.joinableContainer.border)
		local f3_local37 = 0
		f3_local0.statusLabel = LUI.UIText.new()
		f3_local0.statusLabel:setLeftRight(false, false, -f3_arg1 / 2, f3_arg1 / 2)
		f3_local0.statusLabel:setTopBottom(false, false, -(f3_local31 / 2) - 3, f3_local31 / 2 - 3)
		f3_local0.statusLabel:setFont(f3_local30)
		f3_local0.statusLabel:setAlignment(LUI.Alignment.Center)
		f3_local0.joinableContainer:addElement(f3_local0.statusLabel)
		f3_local37 = f3_local37 + f3_local31
		f3_local0.joinableTextLabel = LUI.UIText.new()
		f3_local0.joinableTextLabel:setLeftRight(false, false, -f3_arg1 / 2, f3_arg1 / 2)
		f3_local0.joinableTextLabel:setTopBottom(true, false, f3_local37, f3_local37 + f3_local31)
		f3_local0.joinableTextLabel:setFont(f3_local30)
		f3_local0.joinableTextLabel:setAlignment(LUI.Alignment.Center)
		f3_local0.joinableContainer:addElement(f3_local0.joinableTextLabel)
		local f3_local38 = Engine.Localize("MENU_JOINABLE")
		local f3_local39, f3_local40, f3_local41, f3_local42 = GetTextDimensions(f3_local38, f3_local30, f3_local31)
		local f3_local43 = f3_local31
		f3_local0.joinableIcon = LUI.UIImage.new()
		f3_local0.joinableIcon:setLeftRight(false, false, -(f3_local41 / 2) - f3_local32 - f3_local43, -(f3_local41 / 2) - f3_local32)
		f3_local0.joinableIcon:setTopBottom(true, false, f3_local37, f3_local37 + f3_local43)
		f3_local0.joinableIcon:setAlpha(0)
		f3_local0.joinableIcon:setImage(RegisterMaterial("menu_mp_party_ease_icon"))
		f3_local0.joinableIcon:setAlignment(LUI.Alignment.Left)
		f3_local0.joinableContainer:addElement(f3_local0.joinableIcon)
		f3_local1 = f3_local1 + f3_local34
	end
	return f3_local0, f3_local1
end
function CoD.PlayerIdentity.FindLeagueLbData(f4_arg0, f4_arg1)
	for f4_local3, f4_local4 in ipairs(f4_arg0) do
		if f4_local4.teamID == f4_arg1 then
			return f4_local4
		end
	end
end
function CoD.PlayerIdentity.LeagueLbDataFetched(f5_arg0, f5_arg1)
	if f5_arg0.spinner then
		f5_arg0.spinner:close()
	end
	if f5_arg1.success and f5_arg1.teamID == f5_arg0.teamID and f5_arg1.fetchAllInfoForTeamInLeague then
		f5_arg0:update(f5_arg1.controller, f5_arg0.selectedPlayerShowTruePlayerInfo, f5_arg0.selectedPlayerXuid, f5_arg0.playerInfo, f5_arg0.leagueInfo)
	end
end
function CoD.PlayerIdentity.FindTeamSubdivisionInfo(f6_arg0, f6_arg1)
	for f6_local3, f6_local4 in ipairs(f6_arg0) do
		if f6_arg1 and f6_arg1 == f6_local4.leagueID then
			return f6_local4
		end
	end
end
function CoD.PlayerIdentity.UpdateDefault(f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5)
	f7_arg0.emblem:show()
	f7_arg0.emblem:setupPlayerEmblemByXUID(f7_arg3)
	if f7_arg0.rankIcon ~= nil then
		f7_arg0.rankIcon:close()
		f7_arg0.rankIcon = nil
	end
	if CoD.PlayerIdentity.ShowMPRank(f7_arg4) == true then
		local f7_local0 = f7_arg4.rankImage
		if f7_local0 == nil then
			f7_local0 = UIExpression.TableLookup(nil, CoD.rankIconTable, 0, f7_arg4.rank - 1, f7_arg4.prestige + 1) .. "_128"
		end
		local f7_local1 = {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
			material = RegisterMaterial(f7_local0),
			alpha = 1
		}
		f7_arg0.rankIcon = LUI.UIStreamedImage.new(f7_local1)
		f7_arg0.rankIconContainer:addElement(f7_arg0.rankIcon)
		local f7_local2 = f7_arg4.prestige == tonumber(CoD.MAX_PRESTIGE)
		local f7_local3 = CoD.textSize[CoD.PlayerIdentity.RankFontName]
		local f7_local4 = f7_local3 / 2
		if f7_arg4.prestige > 0 then
			f7_local4 = f7_local3
		end
		f7_arg0.rank:setTopBottom(false, true, -5 - f7_local4 - f7_local3, -5 - f7_local4)
		if f7_local2 then
			f7_arg0.rank:setLeftRight(true, true, 10, -10)
			f7_arg0.rank:setText(Engine.Localize("MENU_MASTER"))
		else
			f7_arg0.rank:setLeftRight(true, true, 0, 0)
			f7_arg0.rank:setText(Engine.Localize("MPUI_LEVEL_N", f7_arg4.rank))
		end
		if f7_arg4.prestige > 0 and not f7_local2 then
			f7_arg0.prestigeLabel:setText(Engine.Localize("MPUI_PRESTIGE_N", f7_arg4.prestige))
		else
			f7_arg0.prestigeLabel:setText("")
		end
		if f7_arg4.bestDivisionRank ~= nil and f7_arg4.bestDivisionIcon ~= nil and not Engine.IsInGame() then
			if f7_arg0.bestLeagueDivisionIcon ~= nil then
				f7_arg0.bestLeagueDivisionIcon:close()
				f7_arg0.bestLeagueDivisionIcon = nil
			end
			local f7_local5 = {
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				topAnchor = true,
				bottomAnchor = true,
				top = 0,
				bottom = 0,
				material = f7_arg4.bestDivisionIcon,
				alpha = 1
			}
			f7_arg0.bestLeagueDivisionIcon = LUI.UIStreamedImage.new(f7_local5)
			f7_arg0.bestDivisionIconContainer:addElement(f7_arg0.bestLeagueDivisionIcon)
			f7_arg0.bestLeagueRankLabel:setText(Engine.Localize("MENU_RANK_N", f7_arg4.bestDivisionRank))
			f7_arg0.leagueBestLabel:setText(Engine.Localize("MENU_LEAGUE_BEST"))
		else
			f7_arg0.bestLeagueRankLabel:setText("")
			f7_arg0.leagueBestLabel:setText("")
			if f7_arg0.bestLeagueDivisionIcon ~= nil then
				f7_arg0.bestLeagueDivisionIcon:close()
				f7_arg0.bestLeagueDivisionIcon = nil
			end
		end
	else
		f7_arg0.rank:setText("")
		f7_arg0.prestigeLabel:setText("")
	end
end
function CoD.PlayerIdentity.UpdateLeague(f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5)
	if CoD.PlayerIdentity.ShowLeagueInfo(f8_arg5) ~= true then
		return
	end
	f8_arg0.controller = f8_arg1
	f8_arg0.selectedPlayerShowTruePlayerInfo = f8_arg2
	f8_arg0.selectedPlayerXuid = f8_arg3
	f8_arg0.playerInfo = f8_arg4
	f8_arg0.leagueInfo = f8_arg5
	local f8_local0 = Engine.GetLeague()
	local f8_local1 = f8_arg5.teamID
	f8_arg0.currTeamID = f8_local1
	local f8_local2 = false
	local f8_local3 = false
	local f8_local4
	local f8_local5
	local f8_local6
	local f8_local7
	local f8_local8
	if not f8_local0 then
		return
	end
	if f8_arg0.currentLeagueIcon ~= nil then
		f8_arg0.currentLeagueIcon:close()
		f8_arg0.currentLeagueIcon = nil
	end
	f8_arg0.emblem:show()
	if f8_arg5 and f8_arg5.leagueTeamMemberCount and f8_arg5.leagueTeamMemberCount == 1 and f8_arg3 ~= "0" then
		f8_arg0.emblem:setupPlayerEmblemByXUID(f8_arg3)
	else
		f8_arg0.emblem:setupLeagueEmblem(f8_local1)
	end
	local f8_local9 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = -5,
		bottom = -5,
		material = RegisterMaterial(f8_local0.iconName .. "_64"),
		alpha = 1
	}
	f8_arg0.currentLeagueIcon = LUI.UIStreamedImage.new(f8_local9)
	f8_arg0.currentLeagueIconContainer:addElement(f8_arg0.currentLeagueIcon)
	if not f8_arg0.divisionIconSpinner then
		f8_arg0.divisionIconSpinner = CoD.GetCenteredImage(64, 64, "lui_loader")
		f8_arg0.divisionIconContainer:addElement(f8_arg0.divisionIconSpinner)
	end
	f8_arg0.currentLeagueNameLabel:setText(f8_local0.description)
	local f8_local10 = f8_local0.id
	f8_arg0.currLeagueID = f8_local10
	if Engine.LeagueIsPreSeason(f8_local10) then
		return
	end
	f8_arg0.teamID = f8_local1
	local f8_local11 = 5
	local f8_local12 = Engine.FetchAllInfoForTeamInLeague(f8_arg1, f8_local1, f8_local10, f8_local11)
	if not f8_local12 then
		return
	end
	local f8_local13, f8_local14 = Engine.GetLeagueTeamSubdivisionInfos(f8_arg1, f8_local1)
	if f8_local13 ~= "fetched" then
		return
	end
	if f8_local14 then
		f8_local4 = CoD.PlayerIdentity.FindTeamSubdivisionInfo(f8_local14, f8_local10)
		if not f8_local4 then
			f8_local2 = true
		end
	end
	f8_local6 = Engine.GetLeagueLbData(f8_arg1)
	if not f8_local6 and not f8_local2 then
		return
	end
	if not f8_local2 then
		f8_local5 = CoD.PlayerIdentity.FindLeagueLbData(f8_local6, f8_local1)
	end
	if not f8_local2 and (not f8_local5 or not f8_local4) then
		return
	end
	if f8_arg0.divisionIconSpinner then
		f8_arg0.divisionIconSpinner:close()
	end
	local f8_local15 = RegisterMaterial("menu_div_no_place")
	if not f8_local2 and f8_local4 then
		local f8_local16 = Engine.GetLeagueDivisionIcon(f8_local4.divisionID, false, f8_local5.rank)
		if f8_local16 then
			f8_local15 = f8_local16.divisionIcon
		end
	end
	if f8_arg0.leagueDivisionIcon ~= nil then
		f8_arg0.leagueDivisionIcon:close()
		f8_arg0.leagueDivisionIcon = nil
	end
	local f8_local16 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		material = f8_local15,
		alpha = 1
	}
	f8_arg0.leagueDivisionIcon = LUI.UIImage.new(f8_local16)
	f8_arg0.divisionIconContainer:addElement(f8_arg0.leagueDivisionIcon)
	if f8_local2 then
		return
	end
	if f8_local4.divisionName then
		f8_arg0.leagueDivisionLabel:setText(f8_local4.divisionName)
	end
	if f8_local5 and f8_local5.rank then
		f8_arg0.leagueRankLabel:setText(Engine.Localize("MENU_RANK_N", f8_local5.rank))
		f8_arg0.currentRankLabel:setText(Engine.Localize("MENU_CURRENT_RANK"))
	end
end
function CoD.PlayerIdentity.Update(f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5)
	if f9_arg2 == false then
		return
	end
	f9_arg0.backingContainer:show()
	f9_arg0.backingContainer:setupMiniIdentity(f9_arg3, 0)
	f9_arg0.backingContainer:setFont(CoD.fonts.ExtraSmall)
	if f9_arg0.displayMode == CoD.PlayerIdentity.Default then
		CoD.PlayerIdentity.UpdateDefault(f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5)
	elseif f9_arg0.displayMode == CoD.PlayerIdentity.League then
		CoD.PlayerIdentity.UpdateLeague(f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5)
	end
	if f9_arg0.joinableContainer ~= nil then
		if f9_arg4.status == nil or f9_arg4.status == "" then
			f9_arg0.joinableContainer:setAlpha(0)
		else
			f9_arg0.joinableContainer:setAlpha(1)
		end
		local f9_local0 = Engine.IsPlayerJoinable(f9_arg1, f9_arg4.xuid)
		local f9_local1 = CoD.fonts[CoD.PlayerIdentity.JoinableFontName]
		local f9_local2 = CoD.textSize[CoD.PlayerIdentity.JoinableFontName]
		local f9_local3 = ""
		if f9_arg4.status ~= nil then
			f9_local3 = f9_arg4.status
		end
		local f9_local4, f9_local5, f9_local6, f9_local7 = GetTextDimensions(f9_local3, f9_local1, f9_local2)
		local f9_local8 = f9_arg0.width < f9_local6
		if f9_local8 == true or f9_local0.isJoinable then
			f9_arg0.statusLabel:setTopBottom(true, false, 0, f9_local2)
		else
			f9_arg0.statusLabel:setTopBottom(false, false, -(f9_local2 / 2) - 3, f9_local2 / 2 - 3)
		end
		f9_arg0.statusLabel:setText(f9_local3)
		if f9_local8 == false and f9_local0.isJoinable then
			f9_arg0.joinableTextLabel:setText(Engine.Localize("MENU_JOINABLE"))
			f9_arg0.joinableIcon:setAlpha(1)
		else
			f9_arg0.joinableTextLabel:setText("")
			f9_arg0.joinableIcon:setAlpha(0)
		end
	end
end
