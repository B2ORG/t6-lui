CoD.SpectateTeamCardMultiTeam = InheritFrom(LUI.UIElement)
CoD.SpectateTeamCardMultiTeam.Height = 64
CoD.SpectateTeamCardMultiTeam.Width = 256
CoD.SpectateTeamCardMultiTeam.RealWidth = 179
CoD.SpectateTeamCardMultiTeam.ScoreFont = CoD.fonts.Big
CoD.SpectateTeamCardMultiTeam.ScoreFontSize = CoD.textSize.Big * 0.9
CoD.SpectateTeamCardMultiTeam.ScoreWidth = 115
CoD.SpectateTeamCardMultiTeam.PositionFont = CoD.fonts.Default
CoD.SpectateTeamCardMultiTeam.PositionFontSize = CoD.textSize.Default
CoD.SpectateTeamCardMultiTeam.PositionWidth = 40
CoD.SpectateTeamCardMultiTeam.IconWidth = 40
CoD.SpectateTeamCardMultiTeam.IconAreaWidth = CoD.SpectateTeamCardMultiTeam.PositionWidth + CoD.SpectateTeamCardMultiTeam.IconWidth
CoD.SpectateTeamCardMultiTeam.Padding = -12
CoD.SpectateTeamCardMultiTeam.IconDimension = 50
function CoD.SpectateTeamCardMultiTeam.Hide(f1_arg0, f1_arg1)
	f1_arg0:setAlpha(0)
end
function CoD.SpectateTeamCardMultiTeam.Show(f2_arg0, f2_arg1)
	f2_arg0:setAlpha(1)
end
function CoD.SpectateTeamCardMultiTeam.Pulse(f3_arg0)
	local f3_local0
	local f3_local1
	local f3_local2
	if f3_arg0.m_isClient == true then
		f3_local0 = 0.6
		f3_local1 = 0.6
		f3_local2 = 0.6
	else
		f3_local0, f3_local1, f3_local2 = CoD.SpectateHUD.GetTeamColor(f3_arg0.m_team)
	end
	f3_arg0.bgPulse:completeAnimation()
	f3_arg0.bgPulse:setRGB(f3_local0, f3_local1, f3_local2)
	f3_arg0.bgPulse:setAlpha(0.5)
	f3_arg0.bgPulse:beginAnimation("pulse_out", 750)
	f3_arg0.bgPulse:setAlpha(0)
end
function SpectateTeamCardMultiTeam_TeamPosToText(f4_arg0)
	local f4_local0 = tonumber(f4_arg0)
	if f4_local0 ~= nil and f4_local0 >= 1 and f4_local0 <= 12 then
		return Engine.Localize("MPUI_POSITION_" .. f4_local0)
	else
		return ""
	end
end
function CoD.SpectateTeamCardMultiTeam.Clear(f5_arg0)
	f5_arg0.teamIcon:setAlpha(0)
	f5_arg0.playerIcon:setAlpha(0)
	f5_arg0.position:setText("")
	f5_arg0.positionSup:setText("")
	f5_arg0.score:setText("")
end
function CoD.SpectateTeamCardMultiTeam.Populate(f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4)
	local f6_local0
	if f6_arg4 == true then
		local f6_local1 = Engine.GetCalloutPlayerData(f6_arg0.m_ownerController, f6_arg1)
		if f6_local1 ~= nil then
			f6_arg0.playerIcon:setAlpha(1)
			f6_arg0.playerIcon:setupPlayerEmblemServer(f6_local1.playerClientNum)
			f6_arg0.teamIcon:setAlpha(0)
		end
	else
		f6_arg0.playerIcon:setAlpha(0)
		f6_local0 = CoD.SpectateHUD.GetTeamIcon(f6_arg1)
		if f6_local0 ~= nil then
			f6_arg0.teamIcon:setImage(f6_local0)
			f6_arg0.teamIcon:setAlpha(1)
		else
			f6_arg0.teamIcon:setAlpha(0)
		end
	end
	f6_arg0.m_team = f6_arg1
	f6_arg0.position:setText(SpectatePlayerInfo_TeamPosToText(f6_arg2))
	f6_arg0.positionSup:setText(SpectatePlayerInfo_TeamPosToSuperscript(f6_arg2))
	f6_arg0.score:setText(f6_arg3)
end
function CoD.SpectateTeamCardMultiTeam.new(f7_arg0, f7_arg1)
	local f7_local0 = LUI.UIElement.new()
	f7_local0:setLeftRight(false, false, -(CoD.SpectateTeamCardMultiTeam.Width / 2), CoD.SpectateTeamCardMultiTeam.Width / 2)
	f7_local0:setTopBottom(true, false, 0, CoD.SpectateTeamCardMultiTeam.Height)
	f7_local0:setClass(CoD.SpectateTeamCardMultiTeam)
	f7_local0.m_ownerController = f7_arg0
	f7_local0.m_isClient = f7_arg1
	local f7_local1 = Dvar.loc_language:get()
	if f7_local1 == CoD.LANGUAGE_FULLJAPANESE or f7_local1 == CoD.LANGUAGE_JAPANESE then
		CoD.SpectateTeamCardMultiTeam.ScoreFontSize = CoD.textSize.Big * 0.7
	end
	local f7_local2 = LUI.UIImage.new()
	f7_local2:setTopBottom(true, true, 0, 0)
	f7_local2:setLeftRight(true, true, 0, 0)
	f7_local2:setImage(RegisterMaterial("hud_shoutcasting_boxes"))
	f7_local2:setAlpha(1)
	f7_local0.bgPulse = LUI.UIImage.new()
	f7_local0.bgPulse:setTopBottom(true, true, 0, 0)
	f7_local0.bgPulse:setLeftRight(true, true, 0, 0)
	f7_local0.bgPulse:setImage(RegisterMaterial("hud_shoutcasting_boxes_glow"))
	f7_local0.bgPulse:setAlpha(0)
	f7_local0.score = LUI.UIText.new()
	f7_local0.score:setLeftRight(true, true, 0, 0)
	f7_local0.score:setTopBottom(false, false, -(CoD.SpectateTeamCardMultiTeam.ScoreFontSize / 2), CoD.SpectateTeamCardMultiTeam.ScoreFontSize / 2)
	f7_local0.score:setFont(CoD.SpectateTeamCardTwoTeam.ScoreFont)
	f7_local0.score:setAlignment(LUI.Alignment.Center)
	local f7_local3 = LUI.UIElement.new()
	f7_local3:setLeftRight(false, true, -75, -4)
	f7_local3:setTopBottom(true, false, 2, 55)
	f7_local3:addElement(f7_local0.score)
	f7_local0.position = LUI.UIText.new()
	f7_local0.position:setLeftRight(true, false, 0, CoD.SpectateTeamCardMultiTeam.PositionWidth / 2)
	f7_local0.position:setTopBottom(false, false, -(CoD.SpectateTeamCardMultiTeam.PositionFontSize / 2), CoD.SpectateTeamCardMultiTeam.PositionFontSize / 2)
	f7_local0.position:setFont(CoD.SpectateTeamCardMultiTeam.PositionFont)
	f7_local0.position:setAlignment(LUI.Alignment.Right)
	f7_local0.positionSup = LUI.UIText.new()
	f7_local0.positionSup:setLeftRight(true, true, CoD.SpectateTeamCardMultiTeam.PositionWidth / 2, 0)
	f7_local0.positionSup:setTopBottom(true, false, 10, 28)
	f7_local0.positionSup:setFont(CoD.SpectateTeamCardMultiTeam.PositionFont)
	f7_local0.positionSup:setAlignment(LUI.Alignment.Left)
	local f7_local4
	if f7_arg1 == true then
		f7_local4 = CoD.SpectateTeamCardMultiTeam.IconDimension - 5
	else
		f7_local4 = CoD.SpectateTeamCardMultiTeam.IconDimension
	end
	local f7_local5 = CoD.SpectateTeamCardMultiTeam.PositionWidth + CoD.SpectateTeamCardMultiTeam.IconWidth / 2 - f7_local4 / 2
	f7_local0.teamIcon = LUI.UIImage.new()
	f7_local0.teamIcon:setLeftRight(true, false, f7_local5, f7_local5 + f7_local4)
	f7_local0.teamIcon:setTopBottom(false, false, -(f7_local4 / 2), f7_local4 / 2)
	f7_local0.teamIcon:setAlpha(0)
	f7_local0.playerIcon = LUI.UIElement.new()
	f7_local0.playerIcon:setLeftRight(true, false, f7_local5, f7_local5 + f7_local4)
	f7_local0.playerIcon:setTopBottom(false, false, -(f7_local4 / 2), f7_local4 / 2)
	f7_local0.playerIcon:setAlpha(0)
	local f7_local6 = LUI.UIElement.new()
	f7_local6:setLeftRight(false, true, -174, -88)
	f7_local6:setTopBottom(true, false, 2, 55)
	f7_local6:addElement(f7_local0.playerIcon)
	f7_local6:addElement(f7_local0.teamIcon)
	f7_local6:addElement(f7_local0.position)
	f7_local6:addElement(f7_local0.positionSup)
	f7_local0:addElement(f7_local2)
	f7_local0:addElement(f7_local0.bgPulse)
	f7_local0:addElement(f7_local6)
	f7_local0:addElement(f7_local3)
	f7_local0.m_team = nil
	f7_local0.populate = CoD.SpectateTeamCardMultiTeam.Populate
	f7_local0.clear = CoD.SpectateTeamCardMultiTeam.Clear
	return f7_local0
end
CoD.SpectateTeamCardMultiTeam:registerEventHandler("spectate_teamstatuscard_pulse", CoD.SpectateTeamCardMultiTeam.Pulse)
