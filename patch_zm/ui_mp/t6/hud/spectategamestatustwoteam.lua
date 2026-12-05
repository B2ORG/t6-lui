require("T6.HUD.SpectateTeamCardTwoTeam")
require("T6.CountdownTimer")
CoD.SpectateGameStatusTwoTeam = InheritFrom(LUI.UIElement)
CoD.SpectateGameStatusTwoTeam.GameTimerWidth = 128
CoD.SpectateGameStatusTwoTeam.GameTimerRealWidth = 84
CoD.SpectateGameStatusTwoTeam.GameTimerHeight = 128
CoD.SpectateGameStatusTwoTeam.Padding = 0
CoD.SpectateGameStatusTwoTeam.DockPadding = 40
CoD.SpectateGameStatusTwoTeam.Width = CoD.SpectateGameStatusTwoTeam.GameTimerRealWidth + CoD.SpectateTeamCardTwoTeam.RealWidth * 2
CoD.SpectateGameStatusTwoTeam.Font = CoD.fonts.ExtraSmall
CoD.SpectateGameStatusTwoTeam.FontSize = CoD.textSize.ExtraSmall
CoD.SpectateGameStatusTwoTeam.GameTimerFont = CoD.fonts.Condensed
CoD.SpectateGameStatusTwoTeam.GameTimerFontSize = CoD.textSize.Condensed
CoD.SpectateGameStatusTwoTeam.UnlimitedGameTimerFontSize = CoD.textSize.Condensed * 0.7
CoD.SpectateGameStatusTwoTeam.Height = CoD.SpectateGameStatusTwoTeam.FontSize + CoD.SpectateTeamCardTwoTeam.Height
function CoD.SpectateGameStatusTwoTeam.SetupGameTimer(f1_arg0)
	if Engine.GetGametypeSetting("timeLimit") == 0 then
		local f1_local0 = LUI.UIText.new()
		f1_local0:setLeftRight(false, false, -30, 30)
		f1_local0:setTopBottom(true, false, 5, CoD.SpectateGameStatusTwoTeam.UnlimitedGameTimerFontSize + 5)
		f1_local0:setFont(CoD.SpectateGameStatusTwoTeam.GameTimerFont)
		f1_local0:setAlignment(LUI.Alignment.Center)
		f1_local0:setRGB(0.8, 0.8, 0.8)
		f1_local0:setAlpha(1)
		f1_local0:setText(Engine.Localize("MPUI_UNLIMITED_TIME_CAPS"))
		return f1_local0
	end
	local f1_local0 = CoD.GameTimer.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, false, 10, CoD.SpectateGameStatusTwoTeam.GameTimerFontSize + 10)
	f1_local0:setRGB(0.7, 0.7, 0.7)
	f1_local0:setAlpha(1)
	f1_local0.VSTitle = nil
	return f1_local0
end
function CoD.SpectateGameStatusTwoTeam.UpdateScore(f2_arg0, f2_arg1, f2_arg2, f2_arg3)
	local f2_local0
	if f2_arg1 == CoD.TEAM_ALLIES then
		f2_arg0.m_alliesTeamCard:populate(CoD.TEAM_ALLIES, f2_arg2)
		f2_local0 = f2_arg0.m_alliesTeamCard
	else
		f2_arg0.m_axisTeamCard:populate(CoD.TEAM_AXIS, f2_arg2)
		f2_local0 = f2_arg0.m_axisTeamCard
	end
	if f2_arg3 == true and f2_local0 ~= nil then
		f2_local0:processEvent({
			name = "spectate_teamstatuscard_pulse"
		})
	end
end
function CoD.SpectateGameStatusTwoTeam.UpdateScores(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg1.teams
	for f3_local4 = 1, 2 do
		local f3_local5 = false
		if f3_arg1.shouldPulse == true and f3_local0[f3_local4].team == f3_arg0.m_selectedTeam then
			f3_local5 = true
		end
		CoD.SpectateGameStatusTwoTeam.UpdateScore(f3_arg0, f3_local0[f3_local4].team, f3_local0[f3_local4].score, f3_local5)
	end
end
function CoD.SpectateGameStatusTwoTeam.PlayerSelected(f4_arg0, f4_arg1)
	f4_arg0.m_selectedTeam = f4_arg1.info.teamID
	f4_arg1.shouldPulse = true
	CoD.SpectateGameStatusTwoTeam.UpdateScores(f4_arg0, f4_arg1)
end
function CoD.SpectateGameStatusTwoTeam.Dock(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.safeX + f5_arg1.viewportWidth / 2 - CoD.SpectateGameStatusTwoTeam.Width / 2
	local f5_local1 = f5_arg1.safeY - CoD.SpectateGameStatusTwoTeam.Height - CoD.SpectateGameStatusTwoTeam.DockPadding
	f5_arg0:beginAnimation("move", 200)
	f5_arg0:setLeftRight(true, false, f5_local0, f5_local0 + CoD.SpectateGameStatusTwoTeam.Width)
	f5_arg0:setTopBottom(true, false, f5_local1, f5_local1 + CoD.SpectateGameStatusTwoTeam.Height)
end
function CoD.SpectateGameStatusTwoTeam.Undock(f6_arg0, f6_arg1)
	f6_arg0:beginAnimation("move", 200)
	f6_arg0:setLeftRight(false, false, -(CoD.SpectateGameStatusTwoTeam.Width / 2), CoD.SpectateGameStatusTwoTeam.Width / 2)
	f6_arg0:setTopBottom(true, false, 0, CoD.SpectateGameStatusTwoTeam.Height)
end
function CoD.SpectateGameStatusTwoTeam.new(f7_arg0, f7_arg1)
	local f7_local0 = LUI.UIElement.new()
	f7_local0:setLeftRight(false, false, -(CoD.SpectateGameStatusTwoTeam.Width / 2), CoD.SpectateGameStatusTwoTeam.Width / 2)
	f7_local0:setTopBottom(true, false, 0, CoD.SpectateGameStatusTwoTeam.Height)
	f7_local0:setClass(CoD.SpectateGameStatusTwoTeam)
	f7_local0.m_ownerController = f7_arg0
	f7_local0.m_teamCount = f7_arg1
	f7_local0.m_selectedTeam = nil
	f7_local0.m_alliesTeamCard = nil
	f7_local0.m_axisTeamCard = nil
	local f7_local1 = LUI.UIImage.new()
	f7_local1:setLeftRight(true, true, 32, -32)
	f7_local1:setTopBottom(true, false, 0, 32)
	f7_local1:setImage(RegisterMaterial("hud_shoutcasting_bar_stretch"))
	f7_local1:setAlpha(1)
	local f7_local2 = LUI.UIImage.new()
	f7_local2:setLeftRight(true, false, 32, 0)
	f7_local2:setTopBottom(true, false, 0, 32)
	f7_local2:setImage(RegisterMaterial("hud_shoutcasting_bar_end"))
	f7_local2:setAlpha(1)
	local f7_local3 = LUI.UIImage.new()
	f7_local3:setLeftRight(false, true, -32, 0)
	f7_local3:setTopBottom(true, false, 0, 32)
	f7_local3:setImage(RegisterMaterial("hud_shoutcasting_bar_end"))
	f7_local3:setAlpha(1)
	local f7_local4 = LUI.UIText.new()
	f7_local4:setLeftRight(true, true, 0, 0)
	f7_local4:setTopBottom(true, false, 5, CoD.SpectateGameStatusTwoTeam.FontSize + 5)
	f7_local4:setFont(CoD.SpectateGameStatusTwoTeam.Font)
	f7_local4:setAlignment(LUI.Alignment.Center)
	f7_local4:setRGB(0.6, 0.6, 0.6)
	f7_local4:setAlpha(1)
	local f7_local5 = {
		Engine.Localize(UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, Dvar.ui_gametype:get(), 7)),
		" - ",
		Engine.Localize(UIExpression.TableLookup(nil, CoD.mapsTable, 0, Dvar.ui_mapname:get(), 3))
	}
	local f7_local6 = Engine.GetGametypeSetting("roundLimit")
	local f7_local7 = Engine.GetRoundsPlayed(f7_arg0)
	if f7_local7 ~= nil and f7_local6 ~= 1 then
		table.insert(f7_local5, " - ")
		if f7_local6 == 0 then
			table.insert(f7_local5, Engine.Localize("MPUI_ROUND_X", f7_local7 + 1))
		else
			table.insert(f7_local5, Engine.Localize("MPUI_ROUND_X_OF_Y", f7_local7 + 1, f7_local6))
		end
	end
	f7_local4:setText(table.concat(f7_local5))
	local f7_local8 = LUI.UIImage.new()
	f7_local8:setLeftRight(true, true, 0, 0)
	f7_local8:setTopBottom(true, true, 0, 0)
	f7_local8:setImage(RegisterMaterial("hud_shoutcasting_time_box"))
	f7_local8:setAlpha(1)
	local f7_local9 = CoD.SpectateGameStatusTwoTeam.SetupGameTimer(f7_arg0)
	local f7_local10 = LUI.UIElement.new()
	f7_local10:setLeftRight(false, false, -(CoD.SpectateGameStatusTwoTeam.GameTimerWidth / 2), CoD.SpectateGameStatusTwoTeam.GameTimerWidth / 2)
	f7_local10:setTopBottom(true, false, 0, CoD.SpectateGameStatusTwoTeam.GameTimerHeight)
	f7_local10:addElement(f7_local8)
	f7_local10:addElement(f7_local9)
	f7_local0.statusList = LUI.UIHorizontalList.new()
	f7_local0.statusList:setLeftRight(true, true, 0, 0)
	f7_local0.statusList:setTopBottom(true, true, 32, 0)
	f7_local0.statusList:setSpacing(-20)
	f7_local0.statusList:setAlignment(LUI.Alignment.Center)
	f7_local0.m_alliesTeamCard = CoD.SpectateTeamCardTwoTeam.new(f7_arg0, false)
	f7_local0.m_alliesTeamCard:populate(CoD.TEAM_ALLIES, "0")
	f7_local0.m_axisTeamCard = CoD.SpectateTeamCardTwoTeam.new(f7_arg0, true)
	f7_local0.m_axisTeamCard:populate(CoD.TEAM_AXIS, "0")
	f7_local0.modeStatus = CoD.SpectateGameModeStatus.GetMenu(f7_arg0, CoD.SpectateGameStatusTwoTeam.Height, CoD.SpectateGameStatusTwoTeam.GameTimerWidth - 12)
	f7_local0.statusList:addElement(f7_local0.m_alliesTeamCard)
	f7_local0.statusList:addElement(f7_local10)
	f7_local0.statusList:addElement(f7_local0.m_axisTeamCard)
	f7_local0:addElement(f7_local2)
	f7_local0:addElement(f7_local1)
	f7_local0:addElement(f7_local3)
	f7_local0:addElement(f7_local4)
	f7_local0:addElement(f7_local0.statusList)
	if f7_local0.modeStatus ~= nil then
		f7_local0.modeStatus:processEvent({
			name = "initialize_game_mode_status",
			controller = f7_arg0
		})
		f7_local0:addElement(f7_local0.modeStatus)
	end
	return f7_local0
end
CoD.SpectateGameStatusTwoTeam:registerEventHandler("hud_update_scores", CoD.SpectateGameStatusTwoTeam.UpdateScores)
CoD.SpectateGameStatusTwoTeam:registerEventHandler("spectate_player_selected", CoD.SpectateGameStatusTwoTeam.PlayerSelected)
CoD.SpectateGameStatusTwoTeam:registerEventHandler("spectate_dock", CoD.SpectateGameStatusTwoTeam.Dock)
CoD.SpectateGameStatusTwoTeam:registerEventHandler("spectate_undock", CoD.SpectateGameStatusTwoTeam.Undock)
