CoD.LeaguePostGameLobbyInfo = {}
CoD.LeaguePostGameLobbyInfo.TitleTextSizeAndFont = "Default"
CoD.LeaguePostGameLobbyInfo.StatusTextSizeAndFont = "Default"
CoD.LeaguePostGameLobbyInfo.OutcomeTextSizeAndFont = "Condensed"
CoD.LeaguePostGameLobbyInfo.ProTipTextSizeAndFont = "Default"
function CoD.LeaguePostGameLobbyInfo.new(f1_arg0)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	CoD.LeaguePostGameLobbyInfo.SetupElements(f1_local0)
	f1_local0.update = CoD.LeaguePostGameLobbyInfo.Update
	local f1_local1 = LUI.UIImage.new()
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, true, 0, 0)
	return f1_local0
end
function CoD.LeaguePostGameLobbyInfo.Update(f2_arg0, f2_arg1)
	if f2_arg0.statusText and f2_arg0.outcomeText and f2_arg0.leagueIcon then
		CoD.GameLobby.UpdateStatusTextInternal(f2_arg0.statusText)
		local f2_local0 = Engine.GetLeagueStats(f2_arg1)
		local f2_local1 = Engine.GetLeague()
		local f2_local2 = Engine.Localize("MENU_FILESHARE_DEFEAT")
		if f2_local0.matchOutcome == CoD.LeaguesData.LEAGUE_OUTCOME_WINNER then
			f2_local2 = Engine.Localize("MENU_FILESHARE_VICTORY")
		end
		f2_arg0.outcomeText:setText(f2_local2)
		f2_arg0.leagueIcon:setImage(f2_local1.icon)
		f2_arg0.leagueIcon:show()
	end
end
local function f0_local0__a_r_x_a_Q_j_y(f3_arg0, f3_arg1, f3_arg2)
	local f3_local0 = LUI.UIElement.new()
	f3_local0:setLeftRight(true, true, 0, 0)
	f3_local0:setTopBottom(true, false, 0, CoD.textSize[f3_arg0])
	local f3_local1 = LUI.UIText.new()
	f3_local1:setLeftRight(true, true, 0, 0)
	f3_local1:setTopBottom(true, true, 0, 0)
	f3_local1:setFont(CoD.fonts[f3_arg0])
	f3_local1:setText(f3_arg1)
	if f3_arg2 then
		f3_local1:setAlignment(LUI.Alignment[f3_arg2])
	end
	f3_local0:addElement(f3_local1)
	f3_local0.textElem = f3_local1
	return f3_local0
end
local function f0_local1__O_a_z_a_P_n_m(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
	local f4_local0 = LUI.UIImage.new()
	f4_local0:setLeftRight(true, true, 0, 0)
	f4_local0:setTopBottom(true, true, 0, 0)
	f4_local0:setRGB(f4_arg0, f4_arg1, f4_arg2)
	f4_local0:setAlpha(f4_arg3)
	return f4_local0
end
function CoD.LeaguePostGameLobbyInfo.SetupElements(f5_arg0)
	local f5_local0 = LUI.UIElement.new()
	f5_local0:setLeftRight(true, false, 0, CoD.MapInfoImage.MapImageWidth)
	f5_local0:setTopBottom(true, true, 0, 0)
	local f5_local1 = 5
	local f5_local2 = LUI.UIElement.new()
	local f5_local3 = -CoD.MapInfoImage.MapImageBottom
	f5_local2:setLeftRight(true, true, 10, 0)
	f5_local2:setTopBottom(false, true, -f5_local3, 0)
	local f5_local4 = LUI.UIImage.new()
	f5_local4:setLeftRight(true, true, 0, 0)
	f5_local4:setTopBottom(true, true, 0, 0)
	f5_local4:setImage(RegisterMaterial("menu_mp_map_frame"))
	local f5_local5 = LUI.UIVerticalList.new()
	f5_local5:setLeftRight(true, true, 0, 0)
	f5_local5:setTopBottom(true, true, 0, 0)
	local f5_local6 = f0_local0__a_r_x_a_Q_j_y(CoD.LeaguePostGameLobbyInfo.TitleTextSizeAndFont, UIExpression.ToUpper(nil, Engine.Localize("MENU_LAST_GAME_RESULT")), "Left")
	f5_local5:addElement(f5_local6)
	local f5_local7 = f0_local0__a_r_x_a_Q_j_y(CoD.LeaguePostGameLobbyInfo.OutcomeTextSizeAndFont, "", "Left")
	f5_local5:addElement(f5_local7)
	local f5_local8 = 6
	local f5_local9 = LUI.UIElement.new()
	f5_local9:setLeftRight(true, false, f5_local8, f5_local8 + CoD.MapInfoImage.MapImageWidth)
	f5_local9:setTopBottom(true, true, 0, -f5_local3)
	local f5_local10 = LUI.UIImage.new()
	f5_local10:setLeftRight(true, true, 0, 0)
	f5_local10:setTopBottom(true, true, 0, 0)
	f5_local9:addElement(f5_local10)
	local f5_local11 = LUI.UIElement.new()
	f5_local11:setLeftRight(true, true, f5_local1, 0)
	f5_local11:setTopBottom(true, false, -CoD.textSize[CoD.LeaguePostGameLobbyInfo.StatusTextSizeAndFont], 0)
	local f5_local12 = f0_local0__a_r_x_a_Q_j_y(CoD.LeaguePostGameLobbyInfo.StatusTextSizeAndFont, "", "Left")
	f5_local11:addElement(f5_local12)
	f5_local2:addElement(f5_local5)
	f5_local0:addElement(f5_local11)
	f5_local0:addElement(f5_local4)
	f5_local0:addElement(f5_local2)
	f5_local0:addElement(f5_local9)
	f5_arg0.leagueIcon = f5_local10
	f5_arg0.statusText = f5_local12.textElem
	f5_arg0.outcomeText = f5_local7.textElem
	f5_arg0.leagueIcon:hide()
	f5_arg0:addElement(f5_local0)
end
