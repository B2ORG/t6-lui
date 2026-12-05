CoD.SpectateTeamCardTwoTeam = InheritFrom(LUI.UIElement)
CoD.SpectateTeamCardTwoTeam.Height = 64
CoD.SpectateTeamCardTwoTeam.Width = 256
CoD.SpectateTeamCardTwoTeam.RealWidth = 179
CoD.SpectateTeamCardTwoTeam.ScoreFont = CoD.fonts.Big
CoD.SpectateTeamCardTwoTeam.ScoreFontSize = CoD.textSize.Big * 0.9
CoD.SpectateTeamCardTwoTeam.IconDimension = CoD.SpectateTeamCardTwoTeam.Height
function CoD.SpectateTeamCardTwoTeam.Hide(f1_arg0, f1_arg1)
	f1_arg0:setAlpha(0)
end
function CoD.SpectateTeamCardTwoTeam.Pulse(f2_arg0)
	local f2_local0, f2_local1, f2_local2 = CoD.SpectateHUD.GetTeamColor(f2_arg0.m_team)
	f2_arg0.bgPulse:completeAnimation()
	f2_arg0.bgPulse:setRGB(f2_local0, f2_local1, f2_local2)
	f2_arg0.bgPulse:setAlpha(0.5)
	f2_arg0.bgPulse:beginAnimation("pulse_out", 750)
	f2_arg0.bgPulse:setAlpha(0)
end
function CoD.SpectateTeamCardTwoTeam.Populate(f3_arg0, f3_arg1, f3_arg2)
	f3_arg0.m_team = f3_arg1
	local f3_local0 = CoD.SpectateHUD.GetTeamIcon(f3_arg1)
	if f3_local0 ~= nil then
		f3_arg0.icon:setImage(f3_local0)
		f3_arg0.icon:setAlpha(1)
	else
		f3_arg0.icon:setAlpha(0)
	end
	f3_arg0.score:setText(f3_arg2)
end
function CoD.SpectateTeamCardTwoTeam.new(f4_arg0, f4_arg1)
	local f4_local0 = LUI.UIElement.new()
	f4_local0:setLeftRight(false, true, -CoD.SpectateTeamCardTwoTeam.Width, 0)
	f4_local0:setTopBottom(true, false, 0, CoD.SpectateTeamCardTwoTeam.Height)
	f4_local0:setClass(CoD.SpectateTeamCardTwoTeam)
	f4_local0.m_ownerController = f4_arg0
	local f4_local1 = LUI.UIImage.new()
	f4_local1:setTopBottom(true, true, 0, 0)
	f4_local1:setLeftRight(true, true, 0, 0)
	f4_local1:setImage(RegisterMaterial("hud_shoutcasting_boxes"))
	f4_local1:setAlpha(1)
	f4_local0.bgPulse = LUI.UIImage.new()
	f4_local0.bgPulse:setTopBottom(true, true, 0, 0)
	f4_local0.bgPulse:setLeftRight(true, true, 0, 0)
	f4_local0.bgPulse:setImage(RegisterMaterial("hud_shoutcasting_boxes_glow"))
	f4_local0.bgPulse:setAlpha(0)
	f4_local0.score = LUI.UIText.new()
	f4_local0.score:setLeftRight(true, true, 0, 0)
	f4_local0.score:setTopBottom(false, false, -(CoD.SpectateTeamCardTwoTeam.ScoreFontSize / 2), CoD.SpectateTeamCardTwoTeam.ScoreFontSize / 2)
	f4_local0.score:setFont(CoD.SpectateTeamCardTwoTeam.ScoreFont)
	f4_local0.score:setAlignment(LUI.Alignment.Center)
	local f4_local2 = LUI.UIElement.new()
	f4_local2:setLeftRight(false, true, -75, -4)
	f4_local2:setTopBottom(true, false, 2, 55)
	f4_local2:addElement(f4_local0.score)
	local f4_local3 = CoD.SpectateTeamCardTwoTeam.IconDimension
	f4_local0.icon = LUI.UIImage.new()
	f4_local0.icon:setLeftRight(false, false, -(f4_local3 / 2), f4_local3 / 2)
	f4_local0.icon:setTopBottom(false, false, -(f4_local3 / 2), f4_local3 / 2)
	f4_local0.icon:setAlpha(0)
	local f4_local4 = LUI.UIElement.new()
	f4_local4:setLeftRight(false, true, -174, -88)
	f4_local4:setTopBottom(true, false, 2, 55)
	f4_local4:addElement(f4_local0.icon)
	if f4_arg1 == true then
		f4_local1:setLeftRight(true, true, CoD.SpectateTeamCardTwoTeam.Width, -CoD.SpectateTeamCardTwoTeam.Width)
		f4_local0.bgPulse:setLeftRight(true, true, CoD.SpectateTeamCardTwoTeam.Width, -CoD.SpectateTeamCardTwoTeam.Width)
		f4_local2:setLeftRight(true, false, 75, 4)
		f4_local4:setLeftRight(true, false, 174, 88)
	end
	f4_local0:addElement(f4_local1)
	f4_local0:addElement(f4_local0.bgPulse)
	f4_local0:addElement(f4_local4)
	f4_local0:addElement(f4_local2)
	f4_local0.m_team = nil
	f4_local0.populate = CoD.SpectateTeamCardTwoTeam.Populate
	return f4_local0
end
CoD.SpectateTeamCardTwoTeam:registerEventHandler("spectate_teamstatuscard_pulse", CoD.SpectateTeamCardTwoTeam.Pulse)
