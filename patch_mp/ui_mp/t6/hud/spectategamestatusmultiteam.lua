require("T6.HUD.SpectateTeamCardMultiTeam")
require("T6.CountdownTimer")
CoD.SpectateGameStatusMultiTeam = InheritFrom(LUI.UIElement)
CoD.SpectateGameStatusMultiTeam.MaxTeamsDisplayed = 3
CoD.SpectateGameStatusMultiTeam.GameTimerWidth = 100
CoD.SpectateGameStatusMultiTeam.GameTimerHeight = CoD.SpectateTeamCardMultiTeam.Height
CoD.SpectateGameStatusMultiTeam.Padding = 0
CoD.SpectateGameStatusMultiTeam.StatusPadding = 2
CoD.SpectateGameStatusMultiTeam.DockPadding = 20
CoD.SpectateGameStatusMultiTeam.Width = CoD.SpectateTeamCardMultiTeam.RealWidth * CoD.SpectateGameStatusMultiTeam.MaxTeamsDisplayed
CoD.SpectateGameStatusMultiTeam.Font = CoD.fonts.ExtraSmall
CoD.SpectateGameStatusMultiTeam.FontSize = CoD.textSize.ExtraSmall
CoD.SpectateGameStatusMultiTeam.GameTimerFont = CoD.SpectateGameStatusMultiTeam.Font
CoD.SpectateGameStatusMultiTeam.GameTimerFontSize = CoD.SpectateGameStatusMultiTeam.FontSize
CoD.SpectateGameStatusMultiTeam.UnlimitedGameTimerFontSize = CoD.SpectateGameStatusMultiTeam.FontSize
CoD.SpectateGameStatusMultiTeam.Height = 32 + CoD.SpectateTeamCardMultiTeam.Height
function CoD.SpectateGameStatusMultiTeam.Dock(f1_arg0, f1_arg1)
	local f1_local0 = f1_arg1.safeX + f1_arg1.viewportWidth / 2 - CoD.SpectateGameStatusMultiTeam.Width / 2
	local f1_local1 = f1_arg1.safeY - CoD.SpectateGameStatusMultiTeam.Height - CoD.SpectateGameStatusMultiTeam.DockPadding
	f1_arg0:beginAnimation("move", 200)
	f1_arg0:setLeftRight(true, false, f1_local0, f1_local0 + CoD.SpectateGameStatusMultiTeam.Width)
	f1_arg0:setTopBottom(true, false, f1_local1, f1_local1 + CoD.SpectateGameStatusMultiTeam.Height)
end
function CoD.SpectateGameStatusMultiTeam.Undock(f2_arg0, f2_arg1)
	f2_arg0:beginAnimation("move", 200)
	f2_arg0:setLeftRight(false, false, -(CoD.SpectateGameStatusMultiTeam.Width / 2), CoD.SpectateGameStatusMultiTeam.Width / 2)
	f2_arg0:setTopBottom(true, false, 0, CoD.SpectateGameStatusMultiTeam.Height)
end
function CoD.SpectateGameStatusMultiTeam.SetupGameTimer(f3_arg0)
	if Engine.GetGametypeSetting("timeLimit") == 0 then
		local f3_local0 = LUI.UIText.new()
		f3_local0:setLeftRight(true, true, 0, 0)
		f3_local0:setTopBottom(true, false, 0, CoD.SpectateGameStatusMultiTeam.UnlimitedGameTimerFontSize)
		f3_local0:setFont(CoD.SpectateGameStatusTwoTeam.GameTimerFont)
		f3_local0:setText(Engine.Localize("MPUI_UNLIMITED_TIME_CAPS"))
		return f3_local0
	end
	local f3_local0 = CoD.GameTimer.new()
	f3_local0:setLeftRight(true, true, 0, 0)
	f3_local0:setTopBottom(true, false, 0, CoD.SpectateGameStatusMultiTeam.GameTimerFontSize)
	f3_local0:setRGB(0.7, 0.7, 0.7)
	f3_local0:setAlpha(1)
	f3_local0.VSTitle = nil
	return f3_local0
end
function CoD.SpectateGameStatusMultiTeam.UpdateScoresSingleTeam(f4_arg0, f4_arg1)
	local f4_local0 = Engine.GetInGamePlayerList(f4_arg0.m_ownerController, CoD.TEAM_FREE)
	if #f4_local0 == 0 then
		return
	end
	local f4_local1 = false
	local f4_local2
	local f4_local3 = false
	if f4_local0[1].scoreBoardColumn1 > 0 then
		f4_local3 = true
	end
	local f4_local4 = f4_arg0.m_maxDisplayedTeams
	if #f4_local0 < f4_local4 then
		f4_local4 = #f4_local0
	end
	local f4_local5 = f4_arg0.m_maxDisplayedTeams
	if #f4_local0 < f4_local5 then
		f4_local5 = #f4_local0
	end
	for f4_local9 = 1, f4_arg0.m_maxDisplayedTeams do
		local f4_local10
		if f4_local9 <= f4_local5 then
			if f4_arg0.m_selectedTeam ~= nil then
				if f4_local0[f4_local9].clientNum == f4_arg0.m_selectedTeam then
					f4_local1 = true
					f4_local2 = f4_local9
				elseif f4_local1 == false and f4_local9 == f4_local5 then
					f4_local2 = f4_local5
					break
				end
			end
			if f4_local3 == true then
				f4_local10 = f4_local9
			end
			f4_arg0.m_teamCards[f4_local9]:populate(f4_local0[f4_local9].clientNum, f4_local10, f4_local0[f4_local9].scoreBoardColumn1, true)
		else
			f4_arg0.m_teamCards[f4_local9]:clear()
		end
	end
	if f4_arg0.m_selectedTeam ~= nil and f4_local1 == false then
		local f4_local6 = 0
		local f4_local7 = 0
		for f4_local11 = 1, #f4_local0 do
			if f4_local0[f4_local11].clientNum == f4_arg0.m_selectedTeam then
				f4_local6 = f4_local0[f4_local11].scoreBoardColumn1
				f4_local7 = f4_local11
				break
			end
		end
		local f4_local8
		if f4_local3 == true then
			f4_local8 = f4_local7
		end
		f4_arg0.m_teamCards[f4_local5]:populate(f4_arg0.m_selectedTeam, f4_local8, f4_local6, true)
	end
	if f4_arg1.shouldPulse == true and f4_local2 ~= nil then
		f4_arg0.m_teamCards[f4_local2]:processEvent({
			name = "spectate_teamstatuscard_pulse"
		})
	end
end
function CoD.SpectateGameStatusMultiTeam.UpdateScoresMultiTeam(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.teams
	if #f5_local0 == 0 then
		return
	end
	local f5_local1 = false
	local f5_local2
	local f5_local3 = false
	if f5_local0[1].score > 0 then
		f5_local3 = true
	end
	for f5_local7 = 1, f5_arg0.m_maxDisplayedTeams do
		if f5_arg0.m_selectedTeam ~= nil then
			if f5_local0[f5_local7].team == f5_arg0.m_selectedTeam then
				f5_local1 = true
				f5_local2 = f5_local7
			elseif f5_local1 == false and f5_local7 == f5_arg0.m_maxDisplayedTeams then
				f5_local2 = f5_arg0.m_maxDisplayedTeams
				break
			end
		end
		local f5_local8
		if f5_local3 == true and f5_local7 <= #f5_local0 then
			f5_local8 = f5_local7
		end
		f5_arg0.m_teamCards[f5_local7]:populate(f5_local0[f5_local7].team, f5_local8, f5_local0[f5_local7].score)
	end
	if f5_arg0.m_selectedTeam ~= nil and f5_local1 == false then
		local f5_local4 = 0
		local f5_local5 = 0
		for f5_local9 = 1, #f5_local0 do
			if f5_local0[f5_local9].team == f5_arg0.m_selectedTeam then
				f5_local4 = f5_local0[f5_local9].score
				f5_local5 = f5_local9
				break
			end
		end
		local f5_local6
		if f5_local3 == true then
			f5_local6 = f5_local5
		end
		f5_arg0.m_teamCards[f5_arg0.m_maxDisplayedTeams]:populate(f5_arg0.m_selectedTeam, f5_local6, f5_local4)
	end
	if f5_arg1.shouldPulse == true and f5_local2 ~= nil then
		f5_arg0.m_teamCards[f5_local2]:processEvent({
			name = "spectate_teamstatuscard_pulse"
		})
	end
end
function CoD.SpectateGameStatusMultiTeam.UpdateScores(f6_arg0, f6_arg1)
	if f6_arg0.m_teamCount == 1 then
		CoD.SpectateGameStatusMultiTeam.UpdateScoresSingleTeam(f6_arg0, f6_arg1)
	else
		CoD.SpectateGameStatusMultiTeam.UpdateScoresMultiTeam(f6_arg0, f6_arg1)
	end
end
function CoD.SpectateGameStatusMultiTeam.PlayerSelected(f7_arg0, f7_arg1)
	if f7_arg1.info.teamID == CoD.TEAM_SPECTATOR then
		return
	end
	if f7_arg0.m_teamCount == 1 then
		f7_arg0.m_selectedTeam = f7_arg1.info.clientNum
		f7_arg0.m_selectedClient = f7_arg1.info.clientNum
	else
		f7_arg0.m_selectedTeam = f7_arg1.info.teamID
		f7_arg0.m_selectedClient = f7_arg1.info.clientNum
	end
	f7_arg1.shouldPulse = true
	CoD.SpectateGameStatusMultiTeam.UpdateScores(f7_arg0, f7_arg1)
end
function CoD.SpectateGameStatusMultiTeam.new(f8_arg0, f8_arg1)
	local f8_local0 = LUI.UIElement.new()
	f8_local0:setLeftRight(false, false, -(CoD.SpectateGameStatusMultiTeam.Width / 2), CoD.SpectateGameStatusMultiTeam.Width / 2)
	f8_local0:setTopBottom(true, false, 0, CoD.SpectateGameStatusMultiTeam.Height)
	f8_local0:setClass(CoD.SpectateGameStatusMultiTeam)
	f8_local0.m_ownerController = f8_arg0
	f8_local0.m_teamCount = f8_arg1
	f8_local0.m_selectedTeam = nil
	f8_local0.m_selectedClient = nil
	f8_local0.m_teamCards = {}
	if f8_arg1 == 1 or CoD.SpectateGameStatusMultiTeam.MaxTeamsDisplayed <= f8_arg1 then
		f8_local0.m_maxDisplayedTeams = CoD.SpectateGameStatusMultiTeam.MaxTeamsDisplayed
	else
		f8_local0.m_maxDisplayedTeams = f8_arg1
	end
	local f8_local1 = LUI.UIImage.new()
	f8_local1:setLeftRight(true, true, 32, -32)
	f8_local1:setTopBottom(true, false, 0, 32)
	f8_local1:setImage(RegisterMaterial("hud_shoutcasting_bar_stretch"))
	f8_local1:setAlpha(1)
	local f8_local2 = LUI.UIImage.new()
	f8_local2:setLeftRight(true, false, 32, 0)
	f8_local2:setTopBottom(true, false, 0, 32)
	f8_local2:setImage(RegisterMaterial("hud_shoutcasting_bar_end"))
	f8_local2:setAlpha(1)
	local f8_local3 = LUI.UIImage.new()
	f8_local3:setLeftRight(false, true, -32, 0)
	f8_local3:setTopBottom(true, false, 0, 32)
	f8_local3:setImage(RegisterMaterial("hud_shoutcasting_bar_end"))
	f8_local3:setAlpha(1)
	local f8_local4 = LUI.UIText.new()
	f8_local4:setLeftRight(true, true, 0, 0)
	f8_local4:setTopBottom(true, false, 5, CoD.SpectateGameStatusMultiTeam.FontSize + 5)
	f8_local4:setFont(CoD.SpectateGameStatusMultiTeam.Font)
	f8_local4:setAlignment(LUI.Alignment.Center)
	f8_local4:setRGB(0.6, 0.6, 0.6)
	f8_local4:setAlpha(1)
	local f8_local5 = {
		Engine.Localize(UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, Dvar.ui_gametype:get(), 7)),
		" - ",
		Engine.Localize(UIExpression.TableLookup(nil, CoD.mapsTable, 0, Dvar.ui_mapname:get(), 3))
	}
	local f8_local6 = Engine.GetGametypeSetting("roundLimit")
	local f8_local7 = Engine.GetRoundsPlayed(f8_arg0)
	if f8_local7 ~= nil and f8_local6 ~= 1 then
		table.insert(f8_local5, " - ")
		if f8_local6 == 0 then
			table.insert(f8_local5, Engine.Localize("MPUI_ROUND_X", f8_local7 + 1))
		else
			table.insert(f8_local5, Engine.Localize("MPUI_ROUND_X_OF_Y", f8_local7 + 1, f8_local6))
		end
	end
	f8_local4:setText(table.concat(f8_local5))
	local f8_local8 = CoD.SpectateGameStatusMultiTeam.SetupGameTimer(f8_arg0)
	f8_local8:setFont(CoD.SpectateGameStatusMultiTeam.Font)
	f8_local8:setAlignment(LUI.Alignment.Left)
	f8_local8:setRGB(0.6, 0.6, 0.6)
	f8_local8:setAlpha(1)
	local f8_local9 = LUI.UIElement.new()
	f8_local9:setLeftRight(true, false, 25, 25 + CoD.SpectateGameStatusMultiTeam.GameTimerWidth)
	f8_local9:setTopBottom(true, false, 5, CoD.SpectateGameStatusMultiTeam.GameTimerHeight + 5)
	f8_local9:addElement(f8_local8)
	f8_local0.statusList = LUI.UIHorizontalList.new()
	f8_local0.statusList:setLeftRight(true, true, 0, 0)
	f8_local0.statusList:setTopBottom(true, true, 32, 0)
	f8_local0.statusList:setSpacing(-75)
	f8_local0.statusList:setAlignment(LUI.Alignment.Right)
	f8_local0:addElement(f8_local2)
	f8_local0:addElement(f8_local1)
	f8_local0:addElement(f8_local3)
	f8_local0:addElement(f8_local4)
	f8_local0:addElement(f8_local9)
	f8_local0:addElement(f8_local0.statusList)
	local f8_local10 = false
	if f8_arg1 == 1 then
		f8_local10 = true
	end
	for f8_local14 = 1, f8_local0.m_maxDisplayedTeams do
		local f8_local15 = f8_local0.m_maxDisplayedTeams - f8_local14 + 1
		f8_local0.m_teamCards[f8_local15] = CoD.SpectateTeamCardMultiTeam.new(f8_arg0, f8_local10)
		if f8_arg1 == 1 then
			f8_local0.m_teamCards[f8_local15]:populate(CoD.TEAM_FREE, "", "0")
		else
			f8_local0.m_teamCards[f8_local15]:populate(f8_local15, "", "0")
		end
		f8_local0.statusList:addElement(f8_local0.m_teamCards[f8_local15])
	end
	f8_local0.modeStatus = CoD.SpectateGameModeStatus.GetMenu(f8_arg0, CoD.SpectateGameStatusMultiTeam.Height - 10, CoD.SpectateTeamCardMultiTeam.Width)
	if f8_local0.modeStatus ~= nil then
		f8_local0.modeStatus.m_gameStatus = f8_local0
		f8_local0.modeStatus:processEvent({
			name = "initialize_game_mode_status",
			controller = f8_arg0
		})
		f8_local0:addElement(f8_local0.modeStatus)
	end
	return f8_local0
end
CoD.SpectateGameStatusMultiTeam:registerEventHandler("hud_update_scores", CoD.SpectateGameStatusMultiTeam.UpdateScores)
CoD.SpectateGameStatusMultiTeam:registerEventHandler("spectate_player_selected", CoD.SpectateGameStatusMultiTeam.PlayerSelected)
CoD.SpectateGameStatusMultiTeam:registerEventHandler("spectate_dock", CoD.SpectateGameStatusMultiTeam.Dock)
CoD.SpectateGameStatusMultiTeam:registerEventHandler("spectate_undock", CoD.SpectateGameStatusMultiTeam.Undock)
