require("T6.Lobby")
require("T6.MFTabManager")
require("T6.TabManagerLite")
require("T6.Line")
require("T6.Menus.AARUnlockPopup")
require("T6.Menus.RateMatchPopup")
require("T6.LeaderboardPreviewList")
require("T6.ScrollableContentGrid")
require("T6.HUD.ScoreBoard")
CoD.AfterActionReport = {}
CoD.AfterActionReport.Stats = {}
CoD.AfterActionReport.NumScoreboardDataColumns = 5
CoD.AfterActionReport.General = {}
CoD.AfterActionReport.Leagues = {}
CoD.AfterActionReport.General.TabEvents = {}
CoD.AfterActionReport.Leagues.TabEvents = {}
CoD.AfterActionReport.Leagues.LadderResultsTab = 1
CoD.AfterActionReport.Leagues.ScoreboardTab = 2
CoD.AfterActionReport.General.MedalsTab = 1
CoD.AfterActionReport.General.StatsTab = 2
CoD.AfterActionReport.General.ScoreboardTab = 3
CoD.AfterActionReport.Leagues.TabEvents = {
	"setup_leagues_tab",
	"setup_scoreboard_tab"
}
CoD.AfterActionReport.General.TabEvents = {
	"setup_medals_tab",
	"setup_stats_tab",
	"setup_scoreboard_tab"
}
CoD.AfterActionReport.RankIdCol = 0
CoD.AfterActionReport.RankTableColMinXP = 2
CoD.AfterActionReport.RankTableColXPToNext = 3
CoD.AfterActionReport.RankDisplayStringCol = 5
CoD.AfterActionReport.RankTableColMaxXP = 7
CoD.AfterActionReport.RankDisplayLevelCol = 14
CoD.AfterActionReport.medalStringCol = 2
CoD.AfterActionReport.medalImageMaterialNameCol = 3
CoD.AfterActionReport.medalSortkeyCol = 10
CoD.AfterActionReport.TokenImageMaterialName64 = "menu_mp_lobby_token_64"
CoD.AfterActionReport.TokenImageMaterialName128 = "menu_mp_lobby_token_128"
CoD.AfterActionReport.XPBarWidgetContainerWidth = CoD.Menu.Width - 30
CoD.AfterActionReport.XPBarWidgetContainerBottomOffset = 40
CoD.AfterActionReport.XPBarWidgetContainerBottomOffsetLeagues = 50
CoD.AfterActionReport.XPBarAnimateDuration = 800
CoD.AfterActionReport.ScoreBoardWidgetContainerWidth = CoD.Menu.Width - 30
CoD.AfterActionReport.ScoreBoardWidgetContainerBottomOffset = 80
CoD.AfterActionReport.ScoreBoardWidgetContainerTopOffset = 50
CoD.AfterActionReport.NewContentItemWidth = 192
CoD.AfterActionReport.NewContentItemHeight = 146
CoD.AfterActionReport.NewContentHighlightedItemWidth = 345.59998
CoD.AfterActionReport.NewContentHighligtedItemHeight = 217.79999
CoD.AfterActionReport.RateMatchQoSLastMatchLogged = nil
CoD.AfterActionReport.RateMatchChanceEvaluated = false
CoD.AfterActionReport.RateMatchSelectedForSurvey = false
CoD.AfterActionReport.RateMatchSurveyComplete = false
local function f0_local0__l_k_Z_b_h_u_n(f1_arg0)
	local f1_local0 = CoD.AfterActionReport.Stats
	if f1_local0.currentStats ~= nil then
		local f1_local1 = f1_local0.currentStats.AfterActionReportStats.demoFileID:get()
		if f1_local1 ~= nil and f1_local1 ~= "0" then
			f1_arg0.demoFileID = f1_local1
			f1_arg0.bookmarkButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_BOOKMARK_GAME"), f1_arg0, "button_prompt_bookmark", false, nil, false, nil, "B")
			f1_arg0:registerEventHandler("button_prompt_bookmark", CoD.AfterActionReport.Bookmark)
			f1_arg0:addRightButtonPrompt(f1_arg0.bookmarkButton)
			local f1_local2 = 0
			f1_arg0.bookmarkText = LUI.UIText.new()
			f1_arg0.bookmarkText:setLeftRight(true, true, 365, 0)
			f1_arg0.bookmarkText:setTopBottom(false, true, -CoD.textSize.ExtraSmall - f1_local2, -f1_local2)
			f1_arg0.bookmarkText:setFont(CoD.fonts.ExtraSmall)
			f1_arg0.bookmarkText:setAlignment(LUI.Alignment.Left)
			f1_arg0.bookmarkText:setText(Engine.Localize("MENU_GAME_BOOKMARKED"))
			f1_arg0.bookmarkText:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
			f1_arg0.bookmarkText:setAlpha(0)
			f1_arg0:addElement(f1_arg0.bookmarkText)
		end
	end
end
local function f0_local1__w_g_Z_b_c_p(f2_arg0)
	f2_arg0.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f2_arg0:addElement(f2_arg0.border)
	f2_arg0.border.bottomBorder:close()
	f2_arg0.border.bottomBorder = LUI.UIImage.new()
	f2_arg0.border.bottomBorder:setLeftRight(true, true, 0, 0)
	f2_arg0.border.bottomBorder:setTopBottom(false, true, -9, -1)
	f2_arg0.border.bottomBorder:setImage(RegisterMaterial("menu_sp_cac_single_dip"))
	f2_arg0.border:addElement(f2_arg0.border.bottomBorder)
end
local function f0_local2__6_y_m_f_o_a_2(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4)
	local f3_local0 = LUI.UIContainer.new()
	local f3_local1 = 320
	local f3_local2 = CoD.Menu.Width
	local f3_local3 = -50
	f3_local0:setLeftRight(false, false, -f3_local2 / 2, f3_local2 / 2)
	f3_local0:setTopBottom(false, false, -f3_local1 / 2 + f3_local3, f3_local1 / 2 + f3_local3)
	f3_arg0:addElement(f3_local0)
	local f3_local4 = 200
	local f3_local5 = LUI.UIContainer.new()
	f3_local5:setLeftRight(true, false, 0, f3_local4)
	f3_local5:addElement(CoD.GetInformationContainer())
	f3_local5:addElement(CoD.GetInformationContainer())
	f3_local0:addElement(f3_local5)
	local f3_local6 = "Big"
	local f3_local7 = CoD.GetTextElem(f3_local6, "Center", f3_arg3)
	f3_local7:setTopBottom(false, false, -CoD.textSize[f3_local6] / 2, CoD.textSize[f3_local6] / 2)
	f3_local5:addElement(f3_local7)
	local f3_local8 = LUI.UIContainer.new()
	f3_local8:setLeftRight(false, true, -f3_local4, 0)
	f3_local8:addElement(CoD.GetInformationContainer())
	f3_local8:addElement(CoD.GetInformationContainer())
	f3_local0:addElement(f3_local8)
	local f3_local9 = LUI.UIContainer.new()
	f3_local9:setLeftRight(true, true, f3_local4, -f3_local4)
	f3_local9:addElement(CoD.GetInformationContainer())
	f3_local9:addElement(CoD.GetInformationContainer())
	f3_local0:addElement(f3_local9)
	local f3_local10 = "Big"
	local f3_local11 = ""
	local f3_local12 = ""
	if f3_arg1.isPreSeason then
		f3_local11 = Engine.Localize("LEAGUE_PRESEASON")
		f3_local12 = Engine.Localize("LEAGUE_PRESEASON_MATCHES_DESC")
	elseif f3_arg4 > 0 then
		f3_local11 = Engine.Localize("LEAGUE_MATCHES_REMAINING", f3_arg4)
		if f3_arg1.random == false then
			f3_local12 = Engine.Localize("LEAGUE_SOLO_EARN_RANK")
		else
			f3_local12 = Engine.Localize("LEAGUE_TEAM_EARN_RANK")
		end
	else
		f3_local11 = Engine.Localize("LEAGUE_AWAITING_PLACEMENT")
	end
	local f3_local13 = CoD.GetTextElem(f3_local10, "Center", f3_local11)
	f3_local13:setTopBottom(false, false, -CoD.textSize[f3_local10] / 2, CoD.textSize[f3_local10] / 2)
	f3_local9:addElement(f3_local13)
	local f3_local14 = "Default"
	local f3_local15 = 40
	local f3_local16 = CoD.GetTextElem(f3_local14, "Center", f3_local12)
	f3_local16:setLeftRight(true, true, 10, -10)
	f3_local16:setTopBottom(false, false, -CoD.textSize[f3_local14] / 2 + f3_local15, CoD.textSize[f3_local14] / 2 + f3_local15)
	f3_local9:addElement(f3_local16)
end
local function f0_local3__6_y_m_f_o_c_i(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
	local f4_local0 = LUI.UIContainer.new()
	local f4_local1 = 320
	local f4_local2 = CoD.Menu.Width
	local f4_local3 = -50
	f4_local0:setLeftRight(false, false, -f4_local2 / 2, f4_local2 / 2)
	f4_local0:setTopBottom(false, false, -f4_local1 / 2 + f4_local3, f4_local1 / 2 + f4_local3)
	f4_arg0:addElement(f4_local0)
	local f4_local4 = 200
	local f4_local5 = LUI.UIContainer.new()
	f4_local5:setLeftRight(true, false, 0, f4_local4)
	f4_local5:addElement(CoD.GetInformationContainer())
	f4_local5:addElement(CoD.GetInformationContainer())
	f4_local0:addElement(f4_local5)
	local f4_local6 = LUI.UIVerticalList.new()
	f4_local6:setLeftRight(true, true, 0, 0)
	f4_local6:setTopBottom(true, true, 10, 0)
	f4_local5:addElement(f4_local6)
	local f4_local7 = f4_arg2.matchDelta
	local f4_local8 = f4_arg2.matchOutcome
	local f4_local9 = CoD.brightRed
	local f4_local10 = Engine.Localize("MENU_FILESHARE_DEFEAT")
	local f4_local11 = Engine.Localize("LEAGUE_LADDER_POINTS")
	if f4_local8 == CoD.LeaguesData.LEAGUE_OUTCOME_WINNER then
		f4_local10 = Engine.Localize("MENU_FILESHARE_VICTORY")
		f4_local9 = CoD.brightGreen
		local f4_local12 = f4_arg2.matchDelta
		if f4_arg2.bonusDelta > 0 then
			f4_local12 = f4_arg2.matchDelta - f4_arg2.bonusDelta
		end
		f4_local7 = "+" .. f4_local12
	end
	if f4_local8 == CoD.LeaguesData.LEAGUE_OUTCOME_DRAW then
		f4_local10 = Engine.Localize("MENU_FILESHARE_DRAW")
		f4_local7 = f4_arg2.matchDelta
	end
	if f4_arg2.matchDelta == 0 then
		f4_local7 = ""
		f4_local11 = ""
	end
	local f4_local12 = "Big"
	local f4_local13 = CoD.GetTextElem(f4_local12, "Center", f4_local10, victoryTextColor)
	f4_local6:addElement(f4_local13)
	f4_local6:addSpacer(15)
	local f4_local14 = "Big"
	local f4_local15 = CoD.GetTextElem(f4_local14, "Center", f4_local7, f4_local9)
	f4_local6:addElement(f4_local15)
	local f4_local16 = "Default"
	local f4_local17 = CoD.GetTextElem(f4_local16, "Center", f4_local11, f4_local9)
	f4_local6:addElement(f4_local17)
	f4_local6:addSpacer(20)
	local f4_local18
	local f4_local19
	if f4_arg2.bonusDelta > 0 then
		f4_local18 = "+" .. f4_arg2.bonusDelta
		local f4_local20 = f4_arg3.bonusDays
		f4_local19 = Engine.Localize("MENU_LEAGUE_DAILY_BONUS")
		if not f4_local20 then
			f4_local20 = 1
		end
		if f4_local20 == 7 then
			f4_local19 = Engine.Localize("LEAGUE_WEEKLY_BONUS")
		end
	end
	if f4_local18 and f4_local19 then
		local f4_local20 = CoD.brightGreen
		local f4_local21 = "Big"
		local f4_local22 = CoD.GetTextElem(f4_local21, "Center", f4_local18, f4_local20)
		f4_local6:addElement(f4_local22)
		local f4_local23 = "Default"
		local f4_local24 = CoD.GetTextElem(f4_local23, "Center", f4_local19, f4_local20)
		f4_local6:addElement(f4_local24)
		local f4_local25 = "Default"
		local f4_local26 = CoD.GetTextElem(f4_local25, "Center", Engine.Localize("LEAGUE_LADDER_POINTS"), f4_local20)
		f4_local6:addElement(f4_local26)
	end
	local f4_local20 = LUI.UIContainer.new()
	f4_local20:setLeftRight(true, true, f4_local4, -f4_local4)
	f4_local0:addElement(f4_local20)
	f4_local20:addElement(CoD.GetInformationContainer())
	local f4_local21 = 64
	f4_local20.spinner = CoD.GetCenteredImage(f4_local21, f4_local21)
	f4_local20.spinner:setImage(RegisterMaterial("lui_loader"))
	f4_local20:addElement(f4_local20.spinner)
	local f4_local22 = function (f5_arg0, f5_arg1)
		f5_arg0.spinner:close()
		f5_arg0:dispatchEventToChildren(f5_arg1)
	end
	f4_local20:registerEventHandler("leaderboardlist_update", f4_local22)
	f4_local20:registerEventHandler("league_lb_data_fetched", f4_local22)
	local f4_local23 = 5
	local f4_local24 = f4_local1 / f4_local23
	local f4_local25 = {
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	}
	local f4_local26 = CoD.LeaderboardPreviewList.new(f4_arg1, f4_local25, f4_local23, f4_local24)
	f4_local20:addElement(f4_local26)
	local f4_local27 = "Default"
	local f4_local28 = -CoD.textSize[f4_local27] - 3
	local f4_local29 = CoD.GetTextElem(f4_local27, "Left", Engine.Localize("MENU_RANK"), CoD.gray, f4_local28)
	f4_local29:setLeftRight(true, true, 10, 0)
	f4_local20:addElement(f4_local29)
	local f4_local30 = Engine.Localize("MENU_TEAM")
	if f4_arg2.random then
		f4_local30 = Engine.Localize("LEAGUE_SOLO_COMPETITOR")
	end
	local f4_local31 = CoD.GetTextElem(f4_local27, "Left", f4_local30, CoD.gray, f4_local28)
	f4_local31:setLeftRight(true, true, 75, 0)
	f4_local20:addElement(f4_local31)
	local f4_local32 = CoD.GetTextElem(f4_local27, "Right", Engine.Localize("LEAGUE_LADDER_POINTS"), CoD.gray, f4_local28)
	f4_local32:setLeftRight(true, true, 0, -10)
	f4_local20:addElement(f4_local32)
	local f4_local33 = LUI.UIContainer.new()
	f4_local33:setLeftRight(false, true, -f4_local4, 0)
	f4_local33:addElement(CoD.GetInformationContainer())
	f4_local33:addElement(CoD.GetInformationContainer())
	f4_local0:addElement(f4_local33)
	local f4_local34 = LUI.UIVerticalList.new()
	f4_local34:setLeftRight(true, true, 0, 0)
	f4_local34:setTopBottom(true, true, 10, 0)
	f4_local33:addElement(f4_local34)
	local f4_local35 = "Big"
	if f4_arg2 and f4_arg2.subdivisionName then
		local f4_local36 = CoD.GetTextElem(f4_local35, "Center", UIExpression.ToUpper(nil, f4_arg2.divisionName))
		f4_local34:addElement(f4_local36)
		f4_local34:addSpacer(60)
	end
	local f4_local36 = 110
	local f4_local37 = CoD.GetCenteredImage(f4_local36, f4_local36)
	f4_local37:setTopBottom(true, false, 0, f4_local36)
	if f4_arg2 and f4_arg2.divisionID and f4_arg2.rank then
		local f4_local38 = Engine.GetLeagueDivisionIcon(f4_arg2.divisionID, false, f4_arg2.rank)
		if f4_local38 and f4_local38.divisionIcon then
			f4_local37:setImage(f4_local38.divisionIcon)
			f4_local34:addElement(f4_local37)
			f4_local34:addSpacer(10)
		end
	end
	local f4_local38 = "Default"
	local f4_local39 = CoD.GetTextElem(f4_local38, "Center", Engine.Localize("MENU_SUBDIVISION"), CoD.gray)
	f4_local34:addElement(f4_local39)
	local f4_local40 = "Default"
	if f4_arg2 and f4_arg2.subdivisionName then
		local f4_local41 = CoD.GetTextElem(f4_local40, "Center", f4_arg2.subdivisionName)
		f4_local34:addElement(f4_local41)
	end
	if f4_arg2.streak > 0 and not CoD.isPC then
		local f4_local41 = f4_local4
		local f4_local42 = 30
		local f4_local43 = 10
		local f4_local44 = LUI.UIElement.new()
		f4_local44:setLeftRight(true, false, 0, f4_local41)
		f4_local44:setTopBottom(false, true, f4_local43, f4_local43 + f4_local42)
		f4_local44:addElement(CoD.GetInformationContainer())
		f4_local0:addElement(f4_local44)
		local f4_local45 = "Default"
		local f4_local46 = CoD.textSize[f4_local45]
		local f4_local47 = CoD.GetTextElem(f4_local45, "Center", UIExpression.ToUpper(nil, Engine.Localize("MENU_N_WINSTREAK", f4_arg2.streak)))
		f4_local47:setTopBottom(false, false, -f4_local46 / 2, f4_local46 / 2)
		f4_local44:addElement(f4_local47)
	end
end
function CoD.AfterActionReport.SetupSummaryPageForLeagues(f6_arg0, f6_arg1)
	local f6_local0 = Engine.GetLeagueStats(f6_arg0)
	local f6_local1 = Engine.GetLeague()
	if f6_local0.inPlacement then
		local f6_local2 = f6_local1.placementGames
		local f6_local3 = f6_local0.played
		local f6_local4 = Engine.Localize("MENU_FILESHARE_DEFEAT")
		if f6_local0.matchOutcome == CoD.LeaguesData.LEAGUE_OUTCOME_WINNER then
			f6_local4 = Engine.Localize("MENU_FILESHARE_VICTORY")
		end
		if f6_local0.matchOutcome == CoD.LeaguesData.LEAGUE_OUTCOME_DRAW then
			f6_local4 = Engine.Localize("MENU_FILESHARE_DRAW")
		end
		f0_local2__6_y_m_f_o_a_2(f6_arg1, f6_local0, f6_local1, f6_local4, f6_local2 - f6_local3)
	else
		CoD.AfterActionReport.CheckForAchievements(f6_arg0, f6_local0)
		f0_local3__6_y_m_f_o_c_i(f6_arg1, f6_arg0, f6_local0, f6_local1)
	end
end
function CoD.AfterActionReport.Bookmark(f7_arg0, f7_arg1)
	if f7_arg0.demoFileID ~= nil and f7_arg0.demoFileID ~= "0" then
		Engine.BookmarkRecentGame(f7_arg1.controller, f7_arg0.demoFileID)
		f7_arg0:openPopup("popup_bookmarked", f7_arg1.controller)
	end
end
function CoD.AfterActionReport.FindNextMatch(f8_arg0, f8_arg1)
	if Engine.PartyHostFullyAwake() then
		f8_arg0:goBack()
		f8_arg0.occludedMenu:processEvent({
			name = "go_to_finding_games",
			controller = f8_arg1.controller
		})
	end
end
local function f0_local4__U_z_n_Z_n_c(f9_arg0)
	local f9_local0 = Engine.GetLeague()
	local f9_local1 = Engine.GetLeagueStats(f9_arg0)
	local f9_local2 = CoD.LeagueStats.InvalidTeamForLeague(f9_arg0, f9_local0, f9_local1)
	local f9_local3 = Engine.PartyHostFullyAwake()
	if CoD.isPartyHost() and f9_local3 and not f9_local2 then
		return true
	end
	return false
end
function CoD.AfterActionReport.ValidForLeagueTeam(f10_arg0)
	local f10_local0 = Engine.GetPlayerStats(f10_arg0).AfterActionReportStats.leagueTeamID:get()
	local f10_local1 = Engine.GetLeagueStats(f10_arg0)
	if not f10_local1.valid then
		return false
	end
	if f10_local1.teamID ~= f10_local0 then
		return false
	end
	return true
end
function CoD.AfterActionReport.LeagueChanged(f11_arg0, f11_arg1)
	if f0_local4__U_z_n_Z_n_c(f11_arg1.controller) and f11_arg0.isPartyLobby then
		f11_arg0.continueButton:close()
		f11_arg0.invisibleBackButton:close()
		if f11_arg0.findNextMatchButton:getParent() == nil then
			f11_arg0:addLeftButtonPrompt(f11_arg0.findNextMatchButton)
			f11_arg0:addLeftButtonPrompt(f11_arg0.closeButton)
		end
	else
		f11_arg0.findNextMatchButton:close()
		f11_arg0.closeButton:close()
		if f11_arg0.continueButton:getParent() == nil then
			f11_arg0:addLeftButtonPrompt(f11_arg0.continueButton)
			f11_arg0:addLeftButtonPrompt(f11_arg0.invisibleBackButton)
		end
	end
end
function CoD.AfterActionReport.GetXPEarnedDuringMatch(f12_arg0)
	local f12_local0 = f12_arg0.currRankXP - f12_arg0.rankXPBeforematch
	if f12_local0 < 0 then
		f12_local0 = 0
	end
	return f12_local0
end
function CoD.AfterActionReport.GetStats(f13_arg0)
	local f13_local0 = CoD.AfterActionReport.Stats
	f13_local0.currentController = f13_arg0
	f13_local0.statsBeforeMatch = Engine.GetPlayerStats(f13_arg0, CoD.STATS_LOCATION_STABLE)
	f13_local0.currentStats = Engine.GetPlayerStats(f13_arg0)
	f13_local0.rankBeforematch = f13_local0.statsBeforeMatch.PlayerStatsList.RANK.StatValue:get()
	f13_local0.rankXPBeforematch = f13_local0.statsBeforeMatch.PlayerStatsList.RANKXP.StatValue:get()
	f13_local0.currentRank = f13_local0.currentStats.PlayerStatsList.RANK.StatValue:get()
	f13_local0.displayLevelForRankBeforeMatch = UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.rankBeforematch, CoD.AfterActionReport.RankDisplayLevelCol)
	f13_local0.displayLevelForCurrRank = UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, CoD.AfterActionReport.RankDisplayLevelCol)
	f13_local0.currPrestige = f13_local0.currentStats.PlayerStatsList.PLEVEL.StatValue:get()
	f13_local0.currRankIconMaterialName = UIExpression.TableLookup(f13_arg0, CoD.rankIconTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, f13_local0.currPrestige + 1)
	f13_local0.currRankName = UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, CoD.AfterActionReport.RankDisplayStringCol)
	f13_local0.currRankXP = f13_local0.currentStats.PlayerStatsList.RANKXP.StatValue:get()
	f13_local0.minXPForCurrRank = tonumber(UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, CoD.AfterActionReport.RankTableColMinXP))
	f13_local0.maxXPForCurrRank = tonumber(UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, CoD.AfterActionReport.RankTableColMaxXP))
	f13_local0.xpToNextRank = tonumber(UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank, CoD.AfterActionReport.RankTableColXPToNext))
	f13_local0.xpNeededToLevelUp = f13_local0.maxXPForCurrRank - f13_local0.currRankXP
	f13_local0.prestigeNext = CoD.PrestigeNext(f13_arg0)
	f13_local0.xpEarnedDuringMatch = CoD.AfterActionReport.GetXPEarnedDuringMatch(f13_local0)
	f13_local0.scoreboardData = Engine.GetAARScoreboard(f13_arg0)
	f13_local0.gameHistoryByMode = f13_local0.currentStats.gameHistory.publicmatch
	if f13_local0.prestigeNext then
		f13_local0.displayLevelForNextRank = CoD.PrestigeNextLevelText(f13_arg0)
		f13_local0.nextRankIconMaterialName = UIExpression.TableLookup(f13_arg0, CoD.rankIconTable, 0, 0, f13_local0.currPrestige + 2)
	else
		f13_local0.displayLevelForNextRank = UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.currentRank + 1, CoD.AfterActionReport.RankDisplayLevelCol)
		f13_local0.nextRankIconMaterialName = UIExpression.TableLookup(f13_arg0, CoD.rankIconTable, 0, f13_local0.currentRank + 1, f13_local0.currPrestige + 1)
	end
	f13_local0.numFeaturesUnlocked = UIExpression.GetNumFeatureUnlocks(f13_arg0)
	f13_local0.recentlyUnlockedItems = Engine.GetRecentlyUnlockedItems(f13_arg0)
	f13_local0.numItemUnlocks = #f13_local0.recentlyUnlockedItems - f13_local0.numFeaturesUnlocked
	f13_local0.aarStats = Engine.GetPlayerStats(f13_arg0).AfterActionReportStats
	f13_local0.nemesisRank = f13_local0.aarStats.nemesisRank:get()
	f13_local0.nemesisPrestige = f13_local0.aarStats.nemesisRankIcon:get()
	f13_local0.nemesisName = f13_local0.aarStats.nemesisName:get()
	f13_local0.nemesisXuid = f13_local0.aarStats.nemesisXuid:get()
	f13_local0.nemesisDisplayLevel = UIExpression.TableLookup(f13_arg0, CoD.rankTable, CoD.AfterActionReport.RankIdCol, f13_local0.nemesisRank, CoD.AfterActionReport.RankDisplayLevelCol)
	f13_local0.nemesisRankIcon = UIExpression.TableLookup(f13_arg0, CoD.rankIconTable, CoD.AfterActionReport.RankIdCol, f13_local0.nemesisRank, f13_local0.nemesisPrestige + 1)
	f13_local0.unlockedAttachmentInfo = {}
	local f13_local1 = UIExpression.GetNumBulletWeapons()
	if f13_local1 ~= nil then
		for f13_local5 = 0, f13_local1 - 1 do
			if UIExpression.HasRecentItemAttachmentsUnlocked(f13_arg0, f13_local5) ~= 0 then
				local f13_local6 = {}
				local f13_local7 = UIExpression.GetNumItemAttachmentsWithAttachPoint(f13_arg0, f13_local5, 0)
				for f13_local11 = 1, f13_local7 - 1 do
					if UIExpression.IsItemAttachmentRecentlyUnlocked(f13_arg0, f13_local5, f13_local11) ~= 0 then
						local f13_local12 = UIExpression.GetItemAttachment(f13_arg0, f13_local5, f13_local11)
						local f13_local13 = {
							attachmentNum = f13_local11,
							attachmentIndex = f13_local12
						}
						table.insert(f13_local6, f13_local13)
					end
				end
				table.insert(f13_local0.unlockedAttachmentInfo, {
					itemIndex = f13_local5,
					unlockedAttachments = f13_local6
				})
			end
		end
	end
	f13_local0.anyAttachmentsUnlocked = #f13_local0.unlockedAttachmentInfo > 0
	f13_local0.recentChallenges = Engine.GetRecentChallenges(f13_arg0, true)
end
function CoD.AfterActionReport.OpenAfterActionReport(f14_arg0, f14_arg1, f14_arg2)
	CoD.AfterActionReport.GetStats(f14_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
		local f14_local0 = f14_arg0:openPopup("AfterActionReport", f14_arg1, {
			animateXPbar = animateXPbar,
			isPartyLobby = f14_arg2
		})
		if CoD.AARPopup.OpenLeaguePromotionPopup(f14_arg1) then
			f14_local0:openPopup("AARLeaguePromotion", f14_arg1)
		end
	else
		local f14_local0 = CoD.AARPopup.GetNextPopupToOpen("AfterActionReport")
		local f14_local1 = f14_local0 == nil
		local f14_local2 = f14_arg0:openPopup("AfterActionReport", f14_arg1, {
			animateXPbar = f14_local1,
			isPartyLobby = f14_arg2
		})
		if f14_local0 then
			f14_local2:openPopup(f14_local0, f14_arg1)
		end
	end
	Engine.PlaySound("cac_loadout_edit_sel")
end
function CoD.AfterActionReport.AddButtonPrompts(f15_arg0, f15_arg1, f15_arg2)
	f15_arg0.continueButton = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_CONTINUE"), f15_arg0, f15_arg1)
	f15_arg0.invisibleBackButton = CoD.ButtonPrompt.new("secondary", "", f15_arg0, "show_rate_match", true)
	f15_arg0.findNextMatchButton = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_FIND_NEXT_MATCH_PROMPT"), f15_arg0, "button_prompt_find_next_match")
	f15_arg0.closeButton = CoD.ButtonPrompt.new("secondary", Engine.Localize("MENU_CLOSE"), f15_arg0, "show_rate_match")
	f15_arg0:registerEventHandler("button_prompt_find_next_match", CoD.AfterActionReport.FindNextMatch)
	f15_arg0:addLeftButtonPrompt(f15_arg0.continueButton)
	f15_arg0:addLeftButtonPrompt(f15_arg0.invisibleBackButton)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		f15_arg0:registerEventHandler("league_changed", CoD.AfterActionReport.LeagueChanged)
		f15_arg0:registerEventHandler("partylobby_update", CoD.AfterActionReport.LeagueChanged)
		f15_arg0:processEvent({
			name = "league_changed",
			controller = f15_arg2
		})
	end
end
function CoD.AfterActionReport.GetXPBarWidget(f16_arg0)
	local f16_local0 = LUI.UIElement.new()
	f16_local0:setLeftRight(false, false, -CoD.AfterActionReport.XPBarWidgetContainerWidth / 2, CoD.AfterActionReport.XPBarWidgetContainerWidth / 2)
	local f16_local1 = CoD.AfterActionReport.XPBarWidgetContainerBottomOffset
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
		f16_local1 = CoD.AfterActionReport.XPBarWidgetContainerBottomOffsetLeagues
	end
	f16_local0:setTopBottom(false, true, 0, -f16_local1)
	CoD.AfterActionReport.SetupXPbar(f16_arg0, f16_local0, CoD.AfterActionReport.XPBarWidgetContainerWidth)
	return f16_local0
end
function CoD.AfterActionReport.AnimateXPBarWidget(f17_arg0, f17_arg1)
	local f17_local0 = f17_arg0.xpBarWidget
	if not f17_local0 or not f17_local0.xpEarnedDuringMatch then
		return
	end
	local f17_local1 = f17_arg1.duration
	local f17_local2 = CoD.AfterActionReport.XPBarAnimateDuration
	if f17_local1 then
		f17_local2 = f17_local1
	end
	local f17_local3 = f17_local0.xpEarnedDuringMatch
	local f17_local4 = f17_local3.xpBeforeMatchWidth
	local f17_local5 = f17_local3.xpEarnedDuringMatchWidth
	local f17_local6 = 2
	f17_local3:beginAnimation("grow", f17_local2)
	f17_local3:setLeftRight(true, false, f17_local4, f17_local4 + f17_local5 - f17_local6)
end
function CoD.AfterActionReport.SetupXPbar(f18_arg0, f18_arg1, f18_arg2)
	if CoD.CanRankUp(f18_arg0) == true then
		local f18_local0 = CoD.AfterActionReport.Stats
		if not f18_local0 or not f18_local0.currentRank then
			f18_local0 = CoD.AfterActionReport.GetStats(f18_arg0)
		end
		local f18_local1 = f18_local0.currentRank
		local f18_local2 = f18_local0.displayLevelForCurrRank
		local f18_local3 = 0
		local f18_local4 = 5
		local f18_local5 = "Default"
		local f18_local6, f18_local7, f18_local8, f18_local9 = GetTextDimensions(f18_local2, CoD.fonts[f18_local5], CoD.textSize[f18_local5])
		local f18_local10 = f18_local8 - f18_local6
		local f18_local11 = LUI.UIText.new()
		f18_local11:setLeftRight(true, true, f18_local3, 0)
		f18_local11:setTopBottom(false, true, -f18_local4 - CoD.textSize[f18_local5], -f18_local4)
		f18_local11:setAlignment(LUI.Alignment.Left)
		f18_local11:setText(f18_local2)
		f18_local11:setFont(CoD.fonts[f18_local5])
		f18_arg1:addElement(f18_local11)
		f18_local3 = f18_local3 + f18_local10 + 5
		local f18_local12 = LUI.UIImage.new()
		local f18_local13 = 40
		local f18_local14 = 40
		f18_local4 = 0
		f18_local12:setLeftRight(true, false, f18_local3, f18_local3 + f18_local13)
		f18_local12:setTopBottom(false, true, -f18_local4 - f18_local14, -f18_local4)
		f18_local12:setImage(RegisterMaterial(f18_local0.currRankIconMaterialName))
		f18_arg1:addElement(f18_local12)
		f18_local3 = f18_local3 + f18_local13 + 5
		local f18_local15 = 0
		f18_local4 = 0
		local f18_local16 = LUI.UIImage.new()
		local f18_local17 = 40
		local f18_local18 = 40
		f18_local16:setLeftRight(false, true, -f18_local15 - f18_local17, -f18_local15)
		f18_local16:setTopBottom(false, true, -f18_local4 - f18_local18, -f18_local4)
		f18_local16:setImage(RegisterMaterial(f18_local0.nextRankIconMaterialName))
		f18_arg1:addElement(f18_local16)
		f18_local15 = f18_local15 + f18_local17
		f18_local4 = 5
		local f18_local19 = LUI.UIText.new()
		f18_local19:setLeftRight(true, true, 0, -f18_local15)
		f18_local19:setTopBottom(false, true, -f18_local4 - CoD.textSize[f18_local5], -f18_local4)
		f18_local19:setAlignment(LUI.Alignment.Right)
		f18_local19:setFont(CoD.fonts[f18_local5])
		f18_local19:setText(f18_local0.displayLevelForNextRank)
		f18_arg1:addElement(f18_local19)
		f18_local6, f18_local7, f18_local8, f18_local9 = GetTextDimensions(f18_local0.displayLevelForNextRank, CoD.fonts[f18_local5], CoD.textSize[f18_local5])
		local f18_local20 = f18_local8 - f18_local6
		f18_local15 = f18_local15 + f18_local20 + 10
		local f18_local21 = f18_local10 + f18_local13 + 10
		local f18_local22 = f18_arg2 - f18_local21 - f18_local15
		local f18_local23 = LUI.UIElement.new()
		local f18_local24 = 25
		f18_local4 = 0
		f18_local23:setLeftRight(true, false, f18_local21, f18_local21 + f18_local22)
		f18_local23:setTopBottom(false, true, -f18_local4 - f18_local24, -f18_local4)
		f18_local23:addElement(CoD.Border.new(1, 1, 1, 1, 0.05))
		f18_arg1:addElement(f18_local23)
		local f18_local25 = Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) and f18_local0.rankXPBeforematch >= 0 and f18_local0.xpEarnedDuringMatch > 0
		if f18_local25 then
			local f18_local26 = LUI.UIText.new()
			local f18_local27 = "ExtraSmall"
			f18_local26:setLeftRight(true, true, 0, 0)
			local f18_local28 = 20
			f18_local26:setTopBottom(false, true, f18_local28 - CoD.textSize[f18_local27], f18_local28)
			f18_local26:setFont(CoD.fonts[f18_local27])
			f18_local26:setText(Engine.Localize("MENU_BONUS_XP_TEXT_DESC"))
			f18_local26:setAlignment(LUI.Alignment.Left)
			f18_local23:addElement(f18_local26)
		end
		local f18_local26 = 2
		local f18_local27 = LUI.UIImage.new()
		f18_local27:setLeftRight(true, true, 1, -1)
		f18_local27:setTopBottom(true, true, 1, -1)
		f18_local27:setRGB(0, 0, 0)
		f18_local27:setAlpha(0.4)
		f18_local23:addElement(f18_local27)
		local f18_local28 = LUI.UIImage.new()
		f18_local28:setLeftRight(true, true, 2, -2)
		f18_local28:setTopBottom(true, true, 2, -2)
		f18_local28:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
		f18_local28:setAlpha(0.1)
		f18_local23:addElement(f18_local28)
		if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
			if f18_local25 then
				local f18_local29 = LUI.UIText.new()
				local f18_local30 = "ExtraSmall"
				f18_local4 = f18_local24
				f18_local29:setLeftRight(true, true, 0, 0)
				f18_local29:setTopBottom(false, true, -f18_local4 - CoD.textSize[f18_local30], -f18_local4)
				f18_local29:setFont(CoD.fonts[f18_local30])
				f18_local29:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
				f18_local29:setText(Engine.Localize("MENU_LEAGUE_N_XP_MATCH_BONUS", f18_local0.xpEarnedDuringMatch))
				f18_local29:setAlignment(LUI.Alignment.Left)
				f18_local23:addElement(f18_local29)
			end
		else
			local f18_local29 = LUI.UIText.new()
			local f18_local30 = "Default"
			f18_local4 = 5 + f18_local24
			f18_local29:setLeftRight(true, true, 0, 0)
			f18_local29:setTopBottom(false, true, -f18_local4 - CoD.textSize[f18_local30], -f18_local4)
			f18_local29:setFont(CoD.fonts[f18_local30])
			f18_local29:setAlignment(LUI.Alignment.Left)
			f18_local29:setText(Engine.Localize("MENU_EARNED_XP", f18_local0.xpEarnedDuringMatch))
			f18_local29:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
			f18_local23:addElement(f18_local29)
			local f18_local31 = LUI.UIText.new()
			local f18_local32 = "Default"
			f18_local4 = 5 + f18_local24
			f18_local31:setLeftRight(true, true, 0, 0)
			f18_local31:setTopBottom(false, true, -f18_local4 - CoD.textSize[f18_local32], -f18_local4)
			f18_local31:setFont(CoD.fonts[f18_local32])
			f18_local31:setText(Engine.Localize("MENU_NEXT_LEVEL_XP_ARG", f18_local0.maxXPForCurrRank - f18_local0.currRankXP))
			f18_local31:setAlignment(LUI.Alignment.Right)
			f18_local23:addElement(f18_local31)
		end
		local f18_local29 = LUI.UIElement.new()
		local f18_local30 = 0
		if f18_local0.minXPForCurrRank <= f18_local0.rankXPBeforematch and f18_local0.rankXPBeforematch <= f18_local0.maxXPForCurrRank then
			f18_local30 = f18_local22 * ((f18_local0.rankXPBeforematch - f18_local0.minXPForCurrRank) / f18_local0.xpToNextRank)
		end
		f18_local29:setLeftRight(true, false, f18_local26, f18_local30)
		f18_local29:setTopBottom(true, true, f18_local26, -f18_local26)
		f18_local23:addElement(f18_local29)
		local f18_local31 = LUI.UIImage.new()
		f18_local31:setLeftRight(true, true, 0, 0)
		f18_local31:setTopBottom(true, true, 0, 0)
		f18_local31:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		f18_local31:setAlpha(0.7)
		f18_local29:addElement(f18_local31)
		local f18_local32 = LUI.UIImage.new()
		f18_local32:setLeftRight(true, true, 0, 0)
		f18_local32:setTopBottom(true, true, 0, 0)
		f18_local32:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
		f18_local32:setAlpha(0.4)
		f18_local29:addElement(f18_local32)
		local f18_local33 = LUI.UIElement.new()
		local f18_local34 = f18_local22 * ((f18_local0.currRankXP - f18_local0.minXPForCurrRank) / f18_local0.xpToNextRank) - f18_local30
		f18_local33.xpBeforeMatchWidth = f18_local30
		f18_local33.xpEarnedDuringMatchWidth = f18_local34
		f18_local33:setLeftRight(true, false, f18_local30, f18_local30)
		f18_local33:setTopBottom(true, true, f18_local26, -f18_local26)
		f18_local33:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		f18_local23:addElement(f18_local33)
		f18_arg1.xpEarnedDuringMatch = f18_local33
		local f18_local35 = LUI.UIImage.new()
		f18_local35:setLeftRight(true, true, 0, 0)
		f18_local35:setTopBottom(true, true, 0, 0)
		f18_local35:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		f18_local33:addElement(f18_local35)
		local f18_local36 = LUI.UIImage.new()
		f18_local36:setLeftRight(true, true, 0, 0)
		f18_local36:setTopBottom(true, true, 0, 0)
		f18_local36:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
		f18_local36:setAlpha(0.4)
		f18_local33:addElement(f18_local36)
	end
end
local function f0_local5__s_f_q_a_2_a_F(f19_arg0)
	if f19_arg0.medalsTabContainer then
		f19_arg0.medalsTabContainer:hide()
	end
	if f19_arg0.statsTabContainer then
		f19_arg0.statsTabContainer:hide()
	end
	if f19_arg0.scoreboardTabContainer then
		f19_arg0.scoreboardTabContainer:hide()
	end
	if f19_arg0.leaguesTabContainer then
		f19_arg0.leaguesTabContainer:hide()
	end
end
local function f0_local6__A_t_v_h_g_a_D(f20_arg0, f20_arg1)
	local f20_local0 = f20_arg1.controller
	local f20_local1 = CoD.AfterActionReport.Stats
	local f20_local2 = f20_local1.scoreboardData.gametype
	local f20_local3 = Engine.TableLookupColumnNumForValue(CoD.scoreInfoTable, 0, f20_local2 .. " XP")
	local f20_local4 = f20_arg1.medalsData
	if not f20_local4 then
		return
	end
	local f20_local5 = f20_local4[f20_arg1.index].row
	local f20_local6 = f20_local4[f20_arg1.index].value
	local f20_local7 = UIExpression.TableLookupGetColumnValueForRow(f20_local0, CoD.scoreInfoTable, f20_local5, CoD.AfterActionReport.medalStringCol)
	local f20_local8 = UIExpression.TableLookupGetColumnValueForRow(f20_local0, CoD.scoreInfoTable, f20_local5, CoD.AfterActionReport.medalImageMaterialNameCol)
	f20_arg0.medalPreviewImage:setImage(RegisterMaterial(f20_local8))
	f20_arg0.medalPreviewImage:show()
	f20_arg0.medalNameText:setText(Engine.Localize(f20_local7))
	f20_arg0.medalDescText:setText(Engine.Localize(f20_local7 .. "_DESC"))
	local f20_local9 = tonumber(UIExpression.TableLookupGetColumnValueForRow(f20_local0, CoD.scoreInfoTable, f20_local5, f20_local3))
	if not f20_local9 or not f20_local1.scoreboardData.xpScale then
		return
	end
	local f20_local10 = tonumber(f20_local1.scoreboardData.xpScale)
	f20_local9 = f20_local9 * f20_local10
	if f20_local6 > 1 then
		f20_arg0.medalHitCountText:setText("x" .. f20_local6)
		f20_arg0.xpText:setText("+" .. Engine.Localize("MPUI_N_XP", f20_local9 * tonumber(f20_local6)))
	else
		f20_arg0.medalHitCountText:setText("")
		f20_arg0.xpText:setText("+" .. Engine.Localize("MPUI_N_XP", f20_local9))
	end
end
local function f0_local7__S_q_g_a_a_H_u(f21_arg0)
	local f21_local0 = LUI.UIVerticalList.new()
	f21_local0:setLeftRight(true, true, 0, 0)
	f21_local0:setTopBottom(true, true, 0, 0)
	f21_arg0:addElement(f21_local0)
	local f21_local1 = 128
	local f21_local2 = 128
	local f21_local3 = LUI.UIImage.new()
	f21_local3:setLeftRight(false, false, -f21_local1 / 2, f21_local1 / 2)
	f21_local3:setTopBottom(true, false, 0, f21_local2)
	f21_arg0.medalPreviewImage = f21_local3
	f21_local3:hide()
	f21_local0:addSpacer(20)
	f21_local0:addElement(f21_local3)
	f21_local0:addSpacer(20)
	local f21_local4 = CoD.AARPopup.GetBoxText("Condensed", "", 0)
	f21_arg0.medalHitCountText = f21_local4
	f21_local0:addElement(f21_local4)
	f21_local0:addSpacer(20)
	local f21_local5 = CoD.AARPopup.GetBoxText("Condensed", "", 0)
	f21_arg0.medalNameText = f21_local5
	f21_local0:addElement(f21_local5)
	f21_local0:addSpacer(20)
	local f21_local6 = CoD.AARPopup.GetBoxText("ExtraSmall", "", 0)
	f21_arg0.medalDescText = f21_local6
	f21_local0:addElement(f21_local6)
	f21_local0:addSpacer(40)
	local f21_local7 = CoD.AARPopup.GetBoxText("Condensed", "", 0)
	f21_local7:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f21_arg0.xpText = f21_local7
	f21_local0:addElement(f21_local7)
	f21_arg0:registerEventHandler("grid_focus_changed", f0_local6__A_t_v_h_g_a_D)
end
local function f0_local8__I_b_b_a_o_u_d(f22_arg0, f22_arg1)
	f22_arg0.medalHitCount:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	CoD.ContentGridButton.ButtonOver(f22_arg0, f22_arg1)
end
local function f0_local9__v_y_v_f_u_v_h(f23_arg0, f23_arg1)
	f23_arg0.medalHitCount:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	CoD.ContentGridButton.LoseFocus(f23_arg0, f23_arg1)
end
local function f0_local10_8_j_s_a_e_g_d(f24_arg0)
	local f24_local0 = 90
	local f24_local1 = f24_local0
	local f24_local2 = 5
	f24_arg0.button.itemImage = LUI.UIStreamedImage.new()
	f24_arg0.button.itemImage:setTopBottom(true, false, f24_local2, f24_local2 + f24_local0)
	f24_arg0.button.itemImage:setLeftRight(false, false, -f24_local1 / 2, f24_local1 / 2)
	f24_arg0.button.itemImage:setPriority(-70)
	f24_arg0.button:addElement(f24_arg0.button.itemImage)
end
local function f0_local11_X_l_o_p_c_m_(f25_arg0)
	local f25_local0 = "Condensed"
	local f25_local1 = 23
	local f25_local2 = 5
	local f25_local3 = LUI.UIText.new()
	f25_local3:setLeftRight(true, true, 0, -f25_local2)
	f25_local3:setTopBottom(false, true, -f25_local1 - CoD.textSize[f25_local0], -f25_local1)
	f25_local3:setAlignment(LUI.Alignment.Right)
	f25_local3:setFont(CoD.fonts[f25_local0])
	f25_local3:setText("")
	f25_arg0.button.medalHitCount = f25_local3
	f25_arg0.button:addElement(f25_local3)
end
local function f0_local12_n_r_r_d_r_i_y(f26_arg0, f26_arg1)
	f0_local11_X_l_o_p_c_m_(f26_arg1)
	f0_local10_8_j_s_a_e_g_d(f26_arg1)
	CoD.ContentGridButton.SetupButtonText(f26_arg1.button, "")
	CoD.ContentGridButton.SetupButtonImages(f26_arg1.button, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
	f26_arg1.button:registerEventHandler("button_over", f0_local8__I_b_b_a_o_u_d)
	f26_arg1.button:registerEventHandler("button_up", f0_local9__v_y_v_f_u_v_h)
end
local function f0_local13_U_a_w_f_i_n_q(f27_arg0, f27_arg1, f27_arg2)
	local f27_local0 = f27_arg2.medalsData
	local f27_local1 = f27_local0[f27_arg1.m_index].row
	local f27_local2 = f27_local0[f27_arg1.m_index].value
	local f27_local3 = UIExpression.TableLookupGetColumnValueForRow(f27_arg0, CoD.scoreInfoTable, f27_local1, CoD.AfterActionReport.medalStringCol)
	local f27_local4 = UIExpression.TableLookupGetColumnValueForRow(f27_arg0, CoD.scoreInfoTable, f27_local1, CoD.AfterActionReport.medalImageMaterialNameCol)
	if f27_local2 > 1 then
		f27_arg1.button.medalHitCount:setText("x" .. f27_local2)
	else
		f27_arg1.button.medalHitCount:setText("")
	end
	f27_arg1.button.itemImage:addElement(CoD.GetSpinnerWaitingOnEvent("streamed_image_ready", 64))
	f27_arg1.button.itemImage:setImage(RegisterMaterial(f27_local4))
	f27_arg1.button.itemImage:setupUIStreamedImage(0)
	f27_arg1.button.itemNameText:setText(Engine.Localize(f27_local3))
end
local function f0_local14_a_V_e_c_h_b_Z(f28_arg0, f28_arg1)
	f28_arg0:dispatchEventToChildren({
		name = f28_arg1.name,
		index = f28_arg1.index,
		controller = f28_arg0.m_ownerController,
		medalsData = f28_arg0.medalsData
	})
end
function CoD.AfterActionReport.SortMedals(f29_arg0, f29_arg1)
	if f29_arg0.row and f29_arg1.row then
		local f29_local0 = UIExpression.TableLookupGetColumnValueForRow(nil, CoD.scoreInfoTable, f29_arg0.row, CoD.AfterActionReport.medalSortkeyCol)
		local f29_local1 = UIExpression.TableLookupGetColumnValueForRow(nil, CoD.scoreInfoTable, f29_arg1.row, CoD.AfterActionReport.medalSortkeyCol)
		if f29_local0 and f29_local1 then
			local f29_local2 = tonumber(f29_local0)
			local f29_local3 = tonumber(f29_local1)
			if f29_local2 == f29_local3 then
				return f29_arg0.value < f29_arg1.value
			else
				return f29_local2 < f29_local3
			end
		end
	end
	return true
end
local function f0_local15_Z_x_b_b_j_c_j(f30_arg0, f30_arg1)
	f0_local5__s_f_q_a_2_a_F(f30_arg0)
	local f30_local0 = f30_arg0.m_ownerController
	if f30_arg0.medalsTabContainer then
		f30_arg0.medalsTabContainer:show()
		return
	end
	local f30_local1 = LUI.UIElement.new()
	f30_local1:setLeftRight(true, true, 0, 0)
	f30_local1:setTopBottom(true, true, 0, 0)
	f30_arg0.medalsTabContainer = f30_local1
	f30_arg0:addElement(f30_local1)
	f30_arg0:registerEventHandler("grid_focus_changed", f0_local14_a_V_e_c_h_b_Z)
	local f30_local2 = 0
	local f30_local3 = 80
	local f30_local4 = 100
	local f30_local5 = 240
	local f30_local6 = LUI.UIElement.new()
	f30_local6:setLeftRight(true, false, 0, f30_local5)
	f30_local6:setTopBottom(true, true, f30_local3, -f30_local4)
	f30_local1:addElement(f30_local6)
	f0_local7__S_q_g_a_a_H_u(f30_local6)
	f30_local2 = f30_local2 + f30_local5 + 20
	local f30_local7 = LUI.UIElement.new()
	f30_local7:setLeftRight(true, true, f30_local2, 0)
	f30_local7:setTopBottom(true, true, f30_local3, -f30_local4)
	f30_arg0.medalGridBox = f30_local7
	f30_local1:addElement(f30_local7)
	local f30_local8 = 3
	local f30_local9 = 3
	local f30_local10 = 175
	local f30_local11 = 120
	local f30_local12 = 18
	local f30_local13 = f30_local11 * f30_local8 + f30_local12 * (f30_local8 - 1) + 10
	local f30_local14 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		bottom = f30_local13
	}
	local f30_local15 = CoD.ScrollableContentGrid.new(f30_arg0.m_ownerController, f30_local14, f30_local8, f30_local9, f0_local12_n_r_r_d_r_i_y, f0_local13_U_a_w_f_i_n_q, f30_local10, f30_local11, f30_local12)
	local f30_local16 = CoD.AfterActionReport.Stats
	local f30_local17 = f30_local16.scoreboardData.gametype
	local f30_local18 = Engine.TableLookupColumnNumForValue(CoD.scoreInfoTable, 0, f30_local17 .. " XP")
	f30_local15.medalsData = Engine.GetRecentMedals(f30_local0, f30_local18)
	f30_local7:addElement(f30_local15)
	local f30_local19 = 0
	if f30_local15.medalsData then
		f30_local19 = #f30_local15.medalsData
		table.sort(f30_local15.medalsData, CoD.AfterActionReport.SortMedals)
	end
	f30_arg0.medalsData = f30_local15.medalsData
	f30_local15:setTotalItems(f30_local19)
	f30_arg0.medalsTabContainer.xpBarWidget = CoD.AfterActionReport.GetXPBarWidget(f30_local0)
	f30_arg0.medalsTabContainer:addElement(f30_arg0.medalsTabContainer.xpBarWidget)
	f30_arg0.medalsTabContainer:registerEventHandler("animate_xp_bar", CoD.AfterActionReport.AnimateXPBarWidget)
end
local function f0_local16_3_h_e_p_t_v_(f31_arg0, f31_arg1, f31_arg2, f31_arg3)
	local f31_local0 = "Default"
	local f31_local1 = "Condensed"
	local f31_local2 = LUI.UIElement.new()
	f31_local2:setLeftRight(true, false, 0, f31_arg0)
	f31_local2:setTopBottom(true, false, 0, f31_arg1)
	local f31_local3 = LUI.UIText.new()
	f31_local3:setLeftRight(true, true, 0, 0)
	f31_local3:setTopBottom(true, false, 0, CoD.textSize[f31_local0])
	f31_local3:setFont(CoD.fonts[f31_local0])
	f31_local3:setText(f31_arg2)
	f31_local3:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f31_local2:addElement(f31_local3)
	local f31_local4 = LUI.UIElement.new()
	f31_local4:setLeftRight(true, true, 0, 0)
	f31_local4:setTopBottom(true, true, CoD.textSize[f31_local0] + 3, 0)
	f0_local1__w_g_Z_b_c_p(f31_local4)
	f31_local2:addElement(f31_local4)
	local f31_local5 = LUI.UIText.new()
	f31_local5:setLeftRight(true, true, 0, 0)
	f31_local5:setTopBottom(false, false, -CoD.textSize[f31_local1] / 2, CoD.textSize[f31_local1] / 2)
	f31_local5:setFont(CoD.fonts[f31_local1])
	f31_local5:setText(f31_arg3)
	f31_local4:addElement(f31_local5)
	return f31_local2
end
local function f0_local17_Q_o_l_a_g_a_y(f32_arg0, f32_arg1)
	local f32_local0 = 110
	local f32_local1 = 95
	local f32_local2 = LUI.UIVerticalList.new()
	f32_local2:setLeftRight(true, true, 0, 0)
	f32_local2:setTopBottom(true, true, 0, 0)
	f32_arg0:addElement(f32_local2)
	local f32_local3 = Engine.GetAARScoreboard(f32_arg1)
	local f32_local4
	for f32_local8, f32_local9 in ipairs(f32_local3.members) do
		if f32_local9.isSelf then
			f32_local4 = f32_local8
			break
		end
	end
	if not f32_local4 then
		return
	end
	local f32_local5 = f32_local3.members[f32_local4]
	local f32_local6 = 3
	local f32_local7 = LUI.UIHorizontalList.new()
	f32_local7:setLeftRight(true, true, 0, 0)
	f32_local7:setTopBottom(true, false, 0, f32_local1)
	f32_local2:addElement(f32_local7)
	local f32_local8 = 25
	for f32_local12 = 1, f32_local6 do
		f32_local7:addElement(f0_local16_3_h_e_p_t_v_(f32_local0, f32_local1, Engine.Localize(UIExpression.GetScoreboardColumnHeader(f32_arg1, f32_local12 - 1) .. "_CAPS"), f32_local5["scoreBoardColumn" .. f32_local12]))
		f32_local7:addSpacer(f32_local8)
	end
	f32_local2:addSpacer(20)
	local f32_local9 = LUI.UIHorizontalList.new()
	f32_local9:setLeftRight(true, true, 0, 0)
	f32_local9:setTopBottom(true, false, 0, f32_local1)
	f32_local2:addElement(f32_local9)
	for f32_local13 = f32_local6 + 1, CoD.AfterActionReport.NumScoreboardDataColumns do
		f32_local9:addElement(f0_local16_3_h_e_p_t_v_(f32_local0, f32_local1, Engine.Localize(UIExpression.GetScoreboardColumnHeader(f32_arg1, f32_local13 - 1) .. "_CAPS"), f32_local5["scoreBoardColumn" .. f32_local13]))
		f32_local9:addSpacer(f32_local8)
	end
	local f32_local10 = CoD.AfterActionReport.Stats
	f32_local9:addElement(f0_local16_3_h_e_p_t_v_(f32_local0, f32_local1, Engine.Localize("MPUI_HEADSHOTS_CAPS"), f32_local10.aarStats.headShots:get()))
end
local function f0_local18_p_p_f_f_Z_a_o(f33_arg0, f33_arg1)
	local f33_local0 = CoD.AfterActionReport.Stats
	local f33_local1 = f33_local0.nemesisRank
	local f33_local2 = f33_local0.nemesisPrestige
	local f33_local3 = f33_local0.nemesisName
	local f33_local4 = f33_local0.nemesisDisplayLevel
	local f33_local5 = f33_local0.nemesisRankIcon
	local f33_local6 = f33_local0.nemesisXuid
	local f33_local7 = 15
	local f33_local8 = LUI.UIElement.new()
	f33_local8:setLeftRight(true, true, f33_local7, 0)
	f33_local8:setTopBottom(true, true, 0, 0)
	f33_arg1:addElement(f33_local8)
	local f33_local9 = LUI.UIText.new()
	f33_local9:setLeftRight(true, false, 0, 1)
	f33_local9:setTopBottom(false, true, -CoD.textSize.Default, 0)
	f33_local9:setFont(CoD.fonts.Default)
	f33_local9:setText(f33_local4)
	f33_local8:addElement(f33_local9)
	local f33_local10, f33_local11, f33_local12, f33_local13 = GetTextDimensions(f33_local4, CoD.fonts.Default, CoD.textSize.Default)
	local f33_local14 = f33_local12 + f33_local10
	f33_local7 = f33_local14 + 10
	local f33_local15 = 40
	local f33_local16 = 40
	local f33_local17 = LUI.UIStreamedImage.new()
	f33_local17:setLeftRight(true, false, f33_local7, f33_local7 + f33_local15)
	f33_local17:setTopBottom(false, true, -f33_local16, 0)
	if f33_local5 and f33_local5 ~= "" then
		f33_local17:setImage(RegisterMaterial(f33_local5 .. "_128"))
		f33_local8:addElement(f33_local17)
	end
	f33_local7 = f33_local7 + f33_local15 + 10
	local f33_local18 = 280
	local f33_local19 = 76
	local f33_local20 = LUI.UIElement.new()
	f33_local20:setLeftRight(true, false, f33_local7, f33_local7 + f33_local18)
	f33_local20:setTopBottom(false, true, -f33_local19 + 20, 20)
	local f33_local21 = LUI.UIStreamedImage.new()
	f33_local21:setLeftRight(true, true, 0, 0)
	f33_local21:setTopBottom(true, true, 0, 0)
	local f33_local22 = UIExpression.EmblemPlayerBackgroundMaterial(f33_arg0, f33_local6, 0)
	f33_local21:setImage(RegisterMaterial(f33_local22))
	f33_local20:addElement(f33_local21)
	f33_local8:addElement(f33_local20)
	local f33_local23 = LUI.UIImage.new()
	local f33_local24 = 40
	f33_local23:setLeftRight(true, false, 10, 10 + f33_local24)
	f33_local23:setTopBottom(false, false, -f33_local24 / 2, f33_local24 / 2)
	f33_local23:setupPlayerEmblemByXUID(f33_local6)
	f33_local20:addElement(f33_local23)
	local f33_local25 = LUI.UIText.new()
	f33_local25:setLeftRight(true, true, f33_local24 + 15, 0)
	f33_local25:setTopBottom(false, false, -CoD.textSize.ExtraSmall / 2, CoD.textSize.ExtraSmall / 2)
	f33_local25:setFont(CoD.fonts.ExtraSmall)
	f33_local25:setAlignment(LUI.Alignment.Left)
	f33_local25:setText(f33_local3)
	f33_local20:addElement(f33_local25)
end
local function f0_local19_L_Z_z_a_a_1_f(f34_arg0, f34_arg1, f34_arg2, f34_arg3)
	local f34_local0 = Engine.GetPlayerStats(f34_arg0).AfterActionReportStats
	local f34_local1 = f34_local0.nemesisKills:get()
	local f34_local2 = f34_local0.nemesisKilledBy:get()
	local f34_local3 = LUI.UIHorizontalList.new()
	f34_local3:setLeftRight(true, true, 0, 0)
	f34_local3:setTopBottom(true, true, 0, 0)
	f34_arg1:addElement(f34_local3)
	f34_local3:setAlignment(LUI.Alignment.Center)
	f34_local3:addElement(f0_local16_3_h_e_p_t_v_(f34_arg2, f34_arg3, UIExpression.ToUpper(nil, Engine.Localize("MENU_KILLED")), f34_local1))
	f34_local3:addSpacer(20)
	f34_local3:addElement(f0_local16_3_h_e_p_t_v_(f34_arg2, f34_arg3, Engine.Localize("MPUI_KILLED_BY_PRE_CAPS"), f34_local2))
end
local function f0_local20_j_b_q_a_5_t_h(f35_arg0, f35_arg1)
	local f35_local0 = "Condensed"
	local f35_local1 = LUI.UIText.new()
	f35_local1:setLeftRight(true, true, 0, 0)
	f35_local1:setTopBottom(true, false, 0, CoD.textSize[f35_local0])
	f35_local1:setFont(CoD.fonts[f35_local0])
	f35_local1:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f35_local1:setAlignment(LUI.Alignment.Left)
	f35_local1:setText(Engine.Localize("MPUI_NEMESIS_TITLE_CAPS"))
	f35_arg1:addElement(f35_local1)
	local f35_local2 = LUI.UIElement.new()
	f35_local2:setLeftRight(true, true, 0, 0)
	f35_local2:setTopBottom(true, true, CoD.textSize[f35_local0], 0)
	f35_local2:addElement(CoD.Border.new(1, 1, 1, 1, 0.1))
	f35_arg1:addElement(f35_local2)
	local f35_local3 = 60
	local f35_local4 = LUI.UIElement.new()
	f35_local4:setLeftRight(true, true, 0, 0)
	f35_local4:setTopBottom(true, false, 8, 8 + f35_local3)
	f35_local2:addElement(f35_local4)
	f0_local18_p_p_f_f_Z_a_o(f35_arg0, f35_local4)
	local f35_local5 = 90
	local f35_local6 = 76
	local f35_local7 = 10
	local f35_local8 = LUI.UIElement.new()
	f35_local8:setLeftRight(true, true, 0, 0)
	f35_local8:setTopBottom(false, true, -f35_local7 - f35_local6, -f35_local7)
	f35_local2:addElement(f35_local8)
	f0_local19_L_Z_z_a_a_1_f(f35_arg0, f35_local8, f35_local5, f35_local6)
end
local function f0_local21_L_m_q_h_k_m_u(f36_arg0, f36_arg1)
	local f36_local0 = CoD.AfterActionReport.Stats
	local f36_local1 = f36_local0.aarStats
	local f36_local2 = f36_local1.bestWeaponIndex:get()
	local f36_local3
	local f36_local4
	local f36_local5
	if f36_local2 > 0 then
		f36_local3 = UIExpression.ToUpper(f36_arg0, Engine.Localize(UIExpression.GetItemName(f36_arg0, f36_local2)))
		f36_local4 = UIExpression.GetItemImage(f36_arg0, f36_local2)
		f36_local5 = f36_local0.currentStats.ItemStats[f36_local2].stats.kills.statValue:get() - f36_local0.statsBeforeMatch.ItemStats[f36_local2].stats.kills.statValue:get()
	else
		return
	end
	local f36_local6 = "Condensed"
	local f36_local7 = LUI.UIText.new()
	f36_local7:setLeftRight(true, true, 0, 0)
	f36_local7:setTopBottom(true, false, 0, CoD.textSize[f36_local6])
	f36_local7:setFont(CoD.fonts[f36_local6])
	f36_local7:setAlignment(LUI.Alignment.Left)
	f36_local7:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f36_local7:setText(UIExpression.ToUpper(nil, Engine.Localize("MENU_DEADLIEST_WEAPON")))
	f36_arg1:addElement(f36_local7)
	local f36_local8 = 10
	local f36_local9 = CoD.textSize[f36_local6]
	local f36_local10 = LUI.UIElement.new()
	f36_local10:setLeftRight(true, true, 0, 0)
	f36_local10:setTopBottom(true, true, f36_local9, 0)
	f36_arg1:addElement(f36_local10)
	f36_local10:addElement(CoD.Border.new(1, 1, 1, 1, 0.1))
	local f36_local11 = 256
	local f36_local12 = 128
	local f36_local13 = LUI.UIImage.new()
	f36_local13:setLeftRight(false, true, -f36_local8 - f36_local11, -f36_local8)
	f36_local13:setTopBottom(true, false, 10, 10 + f36_local12)
	if f36_local4 then
		f36_local13:setImage(RegisterMaterial(f36_local4))
		f36_local10:addElement(f36_local13)
	end
	local f36_local14 = 5
	local f36_local15 = LUI.UIText.new()
	f36_local15:setLeftRight(true, true, 0, -f36_local8)
	f36_local15:setTopBottom(false, true, -f36_local14 - CoD.textSize[f36_local6], -f36_local14)
	f36_local15:setFont(CoD.fonts[f36_local6])
	f36_local15:setAlignment(LUI.Alignment.Right)
	if f36_local3 then
		f36_local15:setText(f36_local3)
		f36_local10:addElement(f36_local15)
	end
	local f36_local16 = 10
	local f36_local17 = 100
	local f36_local18 = 80
	local f36_local19 = LUI.UIElement.new()
	f36_local19:setLeftRight(true, false, f36_local16, f36_local16 + f36_local17)
	f36_local19:setTopBottom(false, true, -f36_local14 - f36_local18, -f36_local14)
	if f36_local5 then
		f36_local19:addElement(f0_local16_3_h_e_p_t_v_(f36_local17, f36_local18, Engine.Localize("MPUI_KILLS_CAPS"), f36_local5))
		f36_local10:addElement(f36_local19)
	end
end
local function f0_local22_S_Z_v_x_r_q_(f37_arg0, f37_arg1, f37_arg2)
	local f37_local0
	if f37_arg0 >= 1 then
		f37_local0 = f37_arg2 - f37_arg2 * ((f37_arg0 - 1) / math.max(f37_arg1 - 1, 1))
	else
		f37_local0 = f37_arg2 + f37_arg2 * (1 - f37_arg0)
	end
	return f37_local0
end
function CoD.AfterActionReport.GetKDGraphWidget(f38_arg0, f38_arg1, f38_arg2, f38_arg3, f38_arg4)
	local f38_local0 = 5
	local f38_local1 = {}
	local f38_local2 = f38_arg4
	if not f38_local2 then
		f38_local2 = CoD.AfterActionReport.Stats.gameHistoryByMode
	end
	local f38_local3 = f38_local2.matchHistory
	local f38_local4 = f38_local2.currentMatchHistoryIndex:get()
	local f38_local5 = #f38_local2.matchHistory
	for f38_local9 = 1, f38_local0 do
		if f38_local3[f38_local4].startingTime:get() == 0 then
			break
		end
		local f38_local10 = f38_local3[f38_local4].KILLS:get()
		local f38_local11 = f38_local3[f38_local4].DEATHS:get()
		local f38_local12 = f38_local10 / math.max(f38_local11, 1)
		table.insert(f38_local1, f38_local12)
		f38_local4 = f38_local4 - 1
		if f38_local4 < 0 then
			f38_local4 = f38_local5 - 1
		end
	end
	local f38_local6 = 40
	local f38_local7 = 40
	local f38_local8 = 30
	local f38_local9 = 20
	local f38_local10 = 40
	local f38_local11 = f38_arg2 - f38_local6 - f38_local7
	local f38_local12 = f38_arg3 - f38_local9 - f38_local10
	local f38_local13 = LUI.UIElement.new()
	f38_local13:setLeftRight(true, true, f38_local6, -f38_local7)
	f38_local13:setTopBottom(true, false, f38_local9, f38_local9 + f38_local12)
	f38_arg1:addElement(f38_local13)
	local f38_local14 = LUI.UIImage.new()
	local f38_local15 = 20
	local f38_local16 = 1
	f38_local14:setLeftRight(true, true, -f38_local15, f38_local15)
	f38_local14:setTopBottom(false, false, -f38_local16 / 2, f38_local16 / 2)
	f38_local14:setAlpha(0.1)
	f38_local13:addElement(f38_local14)
	local f38_local17 = 20
	local f38_local18 = LUI.UIImage.new()
	f38_local18:setLeftRight(true, false, -f38_local15 - f38_local17 + 2, -f38_local15 + 2)
	f38_local18:setTopBottom(false, false, -f38_local17 / 2 - 1, f38_local17 / 2 - 1)
	f38_local18:setImage(RegisterMaterial("ui_arrow_right"))
	f38_local18:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f38_local13:addElement(f38_local18)
	local f38_local19 = LUI.UIImage.new()
	f38_local19:setLeftRight(false, true, f38_local15, f38_local15 + f38_local17)
	f38_local19:setTopBottom(false, false, -f38_local17 / 2 - 1, f38_local17 / 2 - 1)
	f38_local19:setZRot(180)
	f38_local19:setImage(RegisterMaterial("ui_arrow_right"))
	f38_local19:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f38_local13:addElement(f38_local19)
	local f38_local20 = LUI.UIHorizontalList.new()
	f38_local20:setLeftRight(true, true, 0, 0)
	f38_local20:setTopBottom(true, true, 0, 0)
	f38_local13:addElement(f38_local20)
	local f38_local21 = 0
	local f38_local22 = 0
	local f38_local23 = 0
	local f38_local24 = 8
	local f38_local25 = 8
	local f38_local26 = 1
	local f38_local27 = (f38_local11 - f38_local0 * f38_local26) / (f38_local0 - 1)
	local f38_local28 = f38_local12 / 2
	local f38_local29 = {}
	for f38_local33, f38_local34 in ipairs(f38_local1) do
		f38_local29[f38_local33] = f38_local34
	end
	table.sort(f38_local29)
	local f38_local30 = f38_local29[#f38_local29]
	for f38_local34 = 1, f38_local0 do
		local f38_local35 = LUI.UIImage.new()
		f38_local35:setLeftRight(true, false, 0, f38_local26)
		f38_local35:setTopBottom(true, true, 0, 0)
		f38_local35:setAlpha(0.1)
		f38_local20:addElement(f38_local35)
		if f38_local1[f38_local34] then
			local f38_local36 = "Default"
			local f38_local37 = string.format("%.2f", f38_local1[f38_local34])
			local f38_local38 = LUI.UIText.new()
			local f38_local39, f38_local40, f38_local41, f38_local42 = GetTextDimensions(f38_local37, CoD.fonts[f38_local36], CoD.textSize[f38_local36])
			local f38_local43 = f38_local41 - f38_local39
			f38_local21 = (f38_local34 - 1) * (f38_local11 / (f38_local0 - 1)) - f38_local43 / 2
			f38_local38:setLeftRight(true, false, f38_local21, f38_local21 + f38_local43 / 2)
			f38_local38:setTopBottom(false, true, 10, 10 + CoD.textSize[f38_local36])
			f38_local38:setText(f38_local37)
			f38_local38:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
			f38_local13:addElement(f38_local38)
			f38_local22 = (f38_local34 - 1) * (f38_local11 / (f38_local0 - 1)) - f38_local24 / 2
			local f38_local44 = LUI.UIImage.new()
			f38_local23 = f0_local22_S_Z_v_x_r_q_(f38_local1[f38_local34], f38_local30, f38_local28) - f38_local25 / 2
			if f38_local1[f38_local34 + 1] then
				local f38_local45
				f38_local45 = f0_local22_S_Z_v_x_r_q_(f38_local1[f38_local34 + 1], f38_local30, f38_local28) - f38_local25 / 2
				local f38_local46 = f38_local34 * (f38_local11 / (f38_local0 - 1))
				local f38_local47 = CoD.Line.new({
					f38_local22 + f38_local24 / 2,
					f38_local23 + f38_local24 / 2
				}, {
					f38_local46,
					f38_local45 + f38_local24 / 2
				}, 1, {
					1,
					1,
					1,
					0.1
				})
				f38_local13:addElement(f38_local47)
			end
			f38_local44:setLeftRight(true, false, f38_local22, f38_local22 + f38_local24)
			f38_local44:setTopBottom(true, false, f38_local23, f38_local23 + f38_local25)
			f38_local44:setRGB(CoD.brightGreen.r, CoD.brightGreen.g, CoD.brightGreen.b)
			if f38_local1[f38_local34] < 1 then
				f38_local44:setRGB(CoD.brightRed.r, CoD.brightRed.g, CoD.brightRed.b)
			end
			f38_local13:addElement(f38_local44)
		end
		f38_local20:addSpacer(f38_local27)
	end
end
local function f0_local23_I_z_g_a_9_u_h(f39_arg0, f39_arg1, f39_arg2, f39_arg3)
	local f39_local0 = "Condensed"
	local f39_local1 = LUI.UIText.new()
	f39_local1:setLeftRight(true, true, 0, 0)
	f39_local1:setTopBottom(true, false, 0, CoD.textSize[f39_local0])
	f39_local1:setFont(CoD.fonts[f39_local0])
	f39_local1:setAlignment(LUI.Alignment.Left)
	f39_local1:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f39_local1:setText(Engine.Localize("MENU_KD_LAST_5_CAPS"))
	f39_arg1:addElement(f39_local1)
	local f39_local2 = CoD.textSize[f39_local0]
	local f39_local3 = LUI.UIElement.new()
	f39_local3:setLeftRight(true, true, 0, 0)
	f39_local3:setTopBottom(true, true, f39_local2, 0)
	f39_local3:addElement(CoD.Border.new(1, 1, 1, 1, 0.1))
	f39_arg1:addElement(f39_local3)
	CoD.AfterActionReport.GetKDGraphWidget(f39_arg0, f39_local3, f39_arg2, f39_arg3 - f39_local2)
end
local function f0_local24_Z_v_g_a_V_s_b(f40_arg0, f40_arg1)
	f0_local5__s_f_q_a_2_a_F(f40_arg0)
	if f40_arg0.statsTabContainer then
		f40_arg0.statsTabContainer:show()
		return
	end
	local f40_local0 = LUI.UIElement.new()
	f40_local0:setLeftRight(true, true, 0, 0)
	f40_local0:setTopBottom(true, true, 0, 0)
	f40_arg0.statsTabContainer = f40_local0
	f40_arg0:addElement(f40_local0)
	local f40_local1 = 65
	local f40_local2 = 20
	local f40_local3 = 200
	local f40_local4 = 500
	local f40_local5 = LUI.UIElement.new()
	f40_local5:setLeftRight(true, false, f40_local2, f40_local2 + f40_local4)
	f40_local5:setTopBottom(true, false, f40_local1, f40_local1 + f40_local3)
	f40_local0:addElement(f40_local5)
	f0_local17_Q_o_l_a_g_a_y(f40_local5, controller)
	local f40_local6 = 210
	local f40_local7 = 390
	local f40_local8 = 20
	local f40_local9 = LUI.UIElement.new()
	f40_local9:setLeftRight(false, true, -f40_local8 - f40_local7, -f40_local8)
	f40_local9:setTopBottom(true, false, f40_local1, f40_local1 + f40_local6)
	f40_local0:addElement(f40_local9)
	f0_local20_j_b_q_a_5_t_h(f40_arg0.m_ownerController, f40_local9)
	local f40_local10 = 110
	local f40_local11 = 250
	local f40_local12 = 380
	local f40_local13 = LUI.UIElement.new()
	f40_local13:setLeftRight(true, false, f40_local2, f40_local2 + f40_local12)
	f40_local13:setTopBottom(false, true, -f40_local10 - f40_local11, -f40_local10)
	f40_local0:addElement(f40_local13)
	f0_local23_I_z_g_a_9_u_h(f40_arg0.m_ownerController, f40_local13, f40_local12, f40_local11)
	local f40_local14 = 110
	local f40_local15 = 250
	local f40_local16 = 390
	local f40_local17 = LUI.UIElement.new()
	f40_local17:setLeftRight(false, true, -f40_local8 - f40_local16, -f40_local8)
	f40_local17:setTopBottom(false, true, -f40_local14 - f40_local15, -f40_local14)
	f40_local0:addElement(f40_local17)
	f0_local21_L_m_q_h_k_m_u(f40_arg0.m_ownerController, f40_local17)
	f40_arg0.statsTabContainer.xpBarWidget = CoD.AfterActionReport.GetXPBarWidget(controller)
	f40_arg0.statsTabContainer:addElement(f40_arg0.statsTabContainer.xpBarWidget)
	f40_arg0.statsTabContainer:registerEventHandler("animate_xp_bar", CoD.AfterActionReport.AnimateXPBarWidget)
	f40_arg0.statsTabContainer:processEvent({
		name = "animate_xp_bar",
		duration = 0
	})
end
function CoD.AfterActionReport.GetScoreboardWidget(f41_arg0)
	local f41_local0 = LUI.UIElement.new()
	f41_local0:setLeftRight(false, false, -CoD.AfterActionReport.ScoreBoardWidgetContainerWidth / 2, CoD.AfterActionReport.ScoreBoardWidgetContainerWidth / 2)
	f41_local0:setTopBottom(true, true, CoD.AfterActionReport.ScoreBoardWidgetContainerTopOffset, -CoD.AfterActionReport.ScoreBoardWidgetContainerBottomOffset)
	CreateScoreBoardBody(f41_local0, f41_arg0, true)
	return f41_local0
end
local function f0_local25_v_o_s_b_c_r_i(f42_arg0, f42_arg1)
	f0_local5__s_f_q_a_2_a_F(f42_arg0)
	if f42_arg0.scoreboardTabContainer then
		f42_arg0.scoreboardTabContainer:show()
		return
	end
	local f42_local0 = LUI.UIElement.new()
	f42_local0:setLeftRight(true, true, 0, 0)
	f42_local0:setTopBottom(true, true, 0, 0)
	f42_arg0.scoreboardTabContainer = f42_local0
	f42_arg0:addElement(f42_local0)
	local f42_local1 = CoD.AfterActionReport.GetScoreboardWidget(f42_arg0.m_ownerController)
	f42_arg0.scoreboardTabContainer:addElement(f42_local1)
end
local function f0_local26_9_x_a_a_2_a_i(f43_arg0, f43_arg1)
	f0_local5__s_f_q_a_2_a_F(f43_arg0)
	if f43_arg0.leaguesTabContainer then
		f43_arg0.leaguesTabContainer:show()
		return
	end
	local f43_local0 = LUI.UIElement.new()
	f43_local0:setLeftRight(true, true, 0, 0)
	f43_local0:setTopBottom(true, true, 0, 0)
	f43_arg0.leaguesTabContainer = f43_local0
	f43_arg0:addElement(f43_local0)
	CoD.AfterActionReport.SetupSummaryPageForLeagues(f43_arg0.m_ownerController, f43_local0)
	f43_arg0.leaguesTabContainer.xpBarWidget = CoD.AfterActionReport.GetXPBarWidget(f43_arg0.m_ownerController)
	f43_arg0.leaguesTabContainer:addElement(f43_arg0.leaguesTabContainer.xpBarWidget)
	f43_arg0.leaguesTabContainer:registerEventHandler("animate_xp_bar", CoD.AfterActionReport.AnimateXPBarWidget)
end
local function f0_local27_j_e_k_o_m_b_(f44_arg0, f44_arg1)
	local f44_local0 = CoD.Menu.TitleHeight
	local f44_local1 = CoD.ButtonPrompt.Height
	local f44_local2 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f44_local0 - f44_local1,
		bottom = f44_local0
	}
	f44_arg0.tabManager = CoD.TabManager.new(f44_local2, nil, LUI.Alignment.Right)
	f44_arg0:addElement(f44_arg0.tabManager)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		f44_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_LADDER_RESULTS")))
	else
		f44_arg0.tabManager:addTab(Engine.Localize("MPUI_MEDALS_CAPS"))
		f44_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_STATS")))
	end
	f44_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MPUI_SCOREBOARD")))
	f44_arg0.tabManager:setCurrentTab()
end
local function f0_local28_e_v_k_a_w_y_v(f45_arg0, f45_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		f45_arg0:processEvent({
			name = CoD.AfterActionReport.Leagues.TabEvents[f45_arg1.tabIndex],
			controller = controller
		})
	else
		f45_arg0:processEvent({
			name = CoD.AfterActionReport.General.TabEvents[f45_arg1.tabIndex],
			controller = controller
		})
	end
end
function CoD.AfterActionReport.CheckForAchievements(f46_arg0, f46_arg1)
	if f46_arg1 ~= nil then
		local f46_local0 = f46_arg1.wins
		if f46_local0 ~= nil and f46_local0 >= 5 then
			Engine.Exec(f46_arg0, "awardAchievement MP_MISC_3")
		end
	else
		local f46_local0 = UIExpression.DvarInt(nil, "bot_enemies")
		if f46_local0 == 1 then
			local f46_local1 = UIExpression.GetDStat(f46_arg0, "combatTrainingWins")
			if f46_local1 >= 10 then
				Engine.Exec(f46_arg0, "awardAchievement MP_MISC_4")
			end
		end
		local f46_local1 = Engine.TableFindRows(CoD.gametypesTable, 0, "0", 9, "party")
		if f46_local1 ~= nil then
			local f46_local2 = 0
			for f46_local6 = 1, #f46_local1 do
				local f46_local7 = f46_local1[f46_local6]
				local f46_local8 = Engine.TableGetColumnValueForRow(CoD.gametypesTable, f46_local7, 1)
				f46_local2 = f46_local2 + UIExpression.GetDStat(f46_arg0, "PlayerStatsByGameType", f46_local8, "WINS", "statValue")
			end
			if f46_local2 >= 10 then
				Engine.Exec(f46_arg0, "awardAchievement MP_MISC_5")
			end
		end
	end
end
local function f0_local29_n_t_g_a_P_s_h(f47_arg0, f47_arg1, f47_arg2)
	f47_arg0:processEvent({
		name = "button_prompt_back"
	})
	if CoD.AfterActionReport.RateMatchQoSLastMatchLogged == nil then
		CoD.AfterActionReport.RateMatchQoSLastMatchLogged = UIExpression.DvarString(nil, "dw_logging_last_match_logged")
	end
	if CoD.AfterActionReport.RateMatchQoSLastMatchLogged ~= "nil" and CoD.AfterActionReport.RateMatchQoSLastMatchLogged ~= "0" then
		local f47_local0 = UIExpression.DvarFloat(nil, "tu_10_matchRatingSampleChance") * 1000
		if CoD.AfterActionReport.RateMatchChanceEvaluated == false then
			math.randomseed(os.time())
			if math.random(0, 1000) < f47_local0 then
				CoD.AfterActionReport.RateMatchSelectedForSurvey = true
			end
			CoD.AfterActionReport.RateMatchChanceEvaluated = true
		end
		if CoD.AfterActionReport.RateMatchSelectedForSurvey == true and CoD.AfterActionReport.RateMatchSurveyComplete == false then
			local f47_local1 = CoD.AfterActionReport.Stats
			local f47_local2
			if f47_local1.currentStats ~= nil then
				f47_local2 = f47_local1.currentStats.AfterActionReportStats.demoFileID:get()
			end
			if f47_local2 == CoD.AfterActionReport.RateMatchQoSLastMatchLogged then
				f47_arg0:openPopup("RateMatchPopup", f47_arg1.controller)
			end
		end
	end
end
function CoD.AfterActionReport.ShouldShowAAR(f48_arg0)
	return Engine.GetPlayerStats(f48_arg0) ~= nil and Engine.GetPlayerStats(f48_arg0, CoD.STATS_LOCATION_STABLE) ~= nil
end
LUI.createMenu.AfterActionReport = function (f49_arg0, f49_arg1)
	local f49_local0 = CoD.Menu.New("AfterActionReport")
	f49_local0:addLargePopupBackground()
	CoD.Menu.addTitle(f49_local0, UIExpression.ToUpper(nil, Engine.Localize("MPUI_AFTER_ACTION_REPORT")), LUI.Alignment.Left)
	f49_local0:setOwner(f49_arg0)
	f49_local0.isPartyLobby = nil
	if f49_arg1 then
		f49_local0.isPartyLobby = f49_arg1.isPartyLobby
	end
	CoD.AfterActionReport.AddButtonPrompts(f49_local0, "show_rate_match", f49_arg0)
	f0_local0__l_k_Z_b_h_u_n(f49_local0)
	f49_local0:registerEventHandler("tab_changed", f0_local28_e_v_k_a_w_y_v)
	f49_local0:registerEventHandler("setup_leagues_tab", f0_local26_9_x_a_a_2_a_i)
	f49_local0:registerEventHandler("setup_medals_tab", f0_local15_Z_x_b_b_j_c_j)
	f49_local0:registerEventHandler("setup_stats_tab", f0_local24_Z_v_g_a_V_s_b)
	f49_local0:registerEventHandler("setup_scoreboard_tab", f0_local25_v_o_s_b_c_r_i)
	f49_local0:registerEventHandler("show_rate_match", f0_local29_n_t_g_a_P_s_h)
	f49_local0.animateIn = CoD.NullFunction
	f0_local27_j_e_k_o_m_b_(f49_local0, f49_arg0)
	local f49_local1
	if f49_arg1 == nil or f49_arg1.animateXPbar ~= true then
		f49_local1 = 0
	end
	f49_local0:dispatchEventToChildren({
		name = "animate_xp_bar",
		duration = f49_local1
	})
	CoD.AfterActionReport.CheckForAchievements(f49_arg0, nil)
	return f49_local0
end
