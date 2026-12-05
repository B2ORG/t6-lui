require("T6.DualButtonPrompt")
CoD.SpectatePlayercard = InheritFrom(LUI.UIElement)
CoD.SpectatePlayercard.HorizontalPadding = 50
CoD.SpectatePlayercard.VerticalPadding = 65
CoD.SpectatePlayercard.SwitchPlayerBarHeight = 22
CoD.SpectatePlayercard.BodyStart = CoD.SpectatePlayercard.SwitchPlayerBarHeight
CoD.SpectatePlayercard.TextSize = CoD.textSize.Default
CoD.SpectatePlayercard.EmblemSideLength = 38
CoD.SpectatePlayercard.Width = 353
CoD.SpectatePlayercard.Height = CoD.SpectatePlayercard.SwitchPlayerBarHeight + CoD.SpectatePlayercard.EmblemSideLength
local function f0_local0_t_Z_z_a_e_v_x(f1_arg0, f1_arg1)
	if Engine.IsDemoShoutcaster() and CoD.ExeProfileVarBool(f1_arg1, "demo_shoutcaster_nameplate") or not Engine.IsDemoShoutcaster() and CoD.ExeProfileVarBool(f1_arg1, "shoutcaster_nameplate") then
		CoD.SpectatePlayercard.Show(f1_arg0)
	else
		CoD.SpectatePlayercard.Hide(f1_arg0)
	end
end
function CoD.SpectatePlayercard.PlayerSelected(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.info
	local f2_local1
	if f2_local0 ~= nil then
		if f2_local0.teamID == CoD.TEAM_SPECTATOR then
			f2_arg0.m_teamID = TEAM_SPECTATOR
			f2_arg0:setAlpha(0)
			return
		end
		local f2_local2 = ""
		if f2_local0.clanTag ~= nil then
			f2_local2 = CoD.getClanTag(f2_local0.clanTag)
		end
		if f2_local0.name ~= nil then
			f2_arg0.playerName:setText(f2_local2 .. f2_local0.name)
		else
			f2_arg0.playerName:setText("")
		end
		if f2_local0.teamID ~= f2_arg0.m_teamID then
			if f2_local0.teamID ~= CoD.TEAM_FREE then
				local f2_local3 = CoD.GetTeamName(f2_local0.teamID)
				f2_arg0.teamName:setText(Engine.Localize("MPUI_SPECTATE_TEAM_VIEWING_CAPS") .. " " .. Engine.Localize("MPUI_" .. f2_local3 .. "_SHORT"))
			end
			f2_arg0.m_teamID = f2_local0.teamID
		end
		if f2_local0.teamID == CoD.TEAM_FREE then
			f2_arg0.playerEmblem:setAlpha(1)
			f2_arg0.playerEmblem:setupPlayerEmblemServer(f2_local0.playerClientNum)
			f2_arg0.teamEmblem:setAlpha(0)
		else
			f2_arg0.playerEmblem:setAlpha(0)
			f2_local1 = CoD.SpectateHUD.GetTeamIcon(f2_local0.teamID)
			if f2_local1 then
				f2_arg0.teamEmblem:setImage(f2_local1)
				f2_arg0.teamEmblem:setAlpha(1)
			else
				f2_arg0.teamEmblem:setAlpha(0)
			end
		end
		f2_arg0.bgPulse:completeAnimation()
		if f2_arg0.m_teamID == CoD.TEAM_FREE then
			f2_arg0.bgPulse:setRGB(0.6, 0.6, 0.6)
		else
			local f2_local3, f2_local4, f2_local5 = CoD.SpectateHUD.GetTeamColor(f2_arg0.m_teamID)
			f2_arg0.bgPulse:setRGB(f2_local3, f2_local4, f2_local5)
		end
		f2_arg0.bgPulse:setAlpha(0.5)
		f2_arg0.bgPulse:beginAnimation("pulse_out", 1000)
		f2_arg0.bgPulse:setAlpha(0)
	end
	f0_local0_t_Z_z_a_e_v_x(f2_arg0, f2_arg1.controller)
end
function CoD.SpectatePlayercard.Hide(f3_arg0, f3_arg1)
	f3_arg0:setAlpha(0)
end
function CoD.SpectatePlayercard.Show(f4_arg0, f4_arg1)
	if f4_arg0.m_teamID ~= TEAM_SPECTATOR then
		f4_arg0:setAlpha(1)
	end
end
function CoD.SpectatePlayercard.Update(f5_arg0, f5_arg1)
	if f5_arg0.m_teamID ~= CoD.TEAM_SPECTATOR then
		f0_local0_t_Z_z_a_e_v_x(f5_arg0, f5_arg1.controller)
	end
end
function CoD.SpectatePlayercard.HideSwitchPlayerBar(f6_arg0, f6_arg1)
	f6_arg0.switchPlayerBar:setAlpha(0)
end
function CoD.SpectatePlayercard.ShowSwitchPlayerBar(f7_arg0, f7_arg1)
	if Engine.IsDemoShoutcaster() then
		return
	end
	f7_arg0.switchPlayerBar:setAlpha(1)
end
function CoD.SpectatePlayercard.Dock(f8_arg0, f8_arg1, f8_arg2, f8_arg3)
	local f8_local0 = f8_arg2 + f8_arg3 - CoD.SpectatePlayercard.Height
	f8_arg0:beginAnimation("move", 200)
	f8_arg0:setLeftRight(true, false, f8_arg1, f8_arg1 + CoD.SpectatePlayercard.Width)
end
function CoD.SpectatePlayercard.Undock(f9_arg0)
	f9_arg0:beginAnimation("move", 200)
	f9_arg0:setLeftRight(true, false, CoD.SpectatePlayercard.HorizontalPadding, CoD.SpectatePlayercard.HorizontalPadding + CoD.SpectatePlayercard.Width)
end
function CoD.SpectatePlayercard.new(f10_arg0)
	local f10_local0 = LUI.UIElement.new()
	f10_local0:setLeftRight(true, false, CoD.SpectatePlayercard.HorizontalPadding, CoD.SpectatePlayercard.HorizontalPadding + CoD.SpectatePlayercard.Width)
	f10_local0:setTopBottom(false, true, -CoD.SpectatePlayercard.Height - CoD.SpectatePlayercard.VerticalPadding, -CoD.SpectatePlayercard.VerticalPadding)
	f10_local0:setClass(CoD.SpectatePlayercard)
	f10_local0.m_ownerController = f10_arg0
	f10_local0.m_teamID = TEAM_SPECTATOR
	local f10_local1 = LUI.UIImage.new()
	f10_local1:setLeftRight(true, false, 0, 512)
	f10_local1:setTopBottom(true, false, CoD.SpectatePlayercard.BodyStart, 128)
	f10_local1:setImage(RegisterMaterial("hud_shoutcasting_viewing_box"))
	f10_local1:setAlpha(1)
	f10_local0.bgPulse = LUI.UIImage.new()
	f10_local0.bgPulse:setLeftRight(true, false, 0, 512)
	f10_local0.bgPulse:setTopBottom(true, false, CoD.SpectatePlayercard.BodyStart, 128)
	f10_local0.bgPulse:setImage(RegisterMaterial("hud_shoutcasting_viewing_glow"))
	f10_local0.bgPulse:setAlpha(0)
	f10_local0.teamEmblem = LUI.UIImage.new()
	f10_local0.teamEmblem:setLeftRight(true, false, 10, 10 + CoD.SpectatePlayercard.EmblemSideLength)
	f10_local0.teamEmblem:setTopBottom(true, false, CoD.SpectatePlayercard.BodyStart, CoD.SpectatePlayercard.BodyStart + CoD.SpectatePlayercard.EmblemSideLength)
	f10_local0.teamEmblem:setAlpha(0)
	f10_local0.playerEmblem = LUI.UIElement.new()
	f10_local0.playerEmblem:setLeftRight(true, false, 10, 10 + CoD.SpectatePlayercard.EmblemSideLength)
	f10_local0.playerEmblem:setTopBottom(true, false, CoD.SpectatePlayercard.BodyStart, CoD.SpectatePlayercard.BodyStart + CoD.SpectatePlayercard.EmblemSideLength)
	f10_local0.playerEmblem:setAlpha(0)
	local f10_local2 = CoD.SpectatePlayercard.Height - CoD.SpectatePlayercard.BodyStart
	local f10_local3 = CoD.SpectatePlayercard.BodyStart + f10_local2 / 2 - CoD.SpectatePlayercard.TextSize / 2 + 5
	f10_local0.playerName = LUI.UITightText.new()
	f10_local0.playerName:setLeftRight(true, true, 0, 0)
	f10_local0.playerName:setTopBottom(true, false, f10_local3, f10_local3 + CoD.SpectatePlayercard.TextSize)
	f10_local0.playerName:setAlignment(LUI.Alignment.Center)
	local f10_local4 = f10_local3 + CoD.SpectatePlayercard.TextSize + 8
	f10_local0.teamName = LUI.UITightText.new()
	f10_local0.teamName:setLeftRight(true, true, 0, 0)
	f10_local0.teamName:setTopBottom(true, false, f10_local4, f10_local4 + CoD.SpectatePlayercard.TextSize * 0.75)
	f10_local0.teamName:setAlignment(LUI.Alignment.Center)
	local f10_local5 = LUI.UIImage.new()
	f10_local5:setLeftRight(true, false, 0, 256)
	f10_local5:setTopBottom(true, false, 0, 64)
	f10_local5:setImage(RegisterMaterial("hud_shoutcasting_change_tab"))
	f10_local0.switchPlayerBar = LUI.UIElement.new()
	f10_local0.switchPlayerBar:setLeftRight(true, false, 92, 259)
	f10_local0.switchPlayerBar:setTopBottom(true, false, -3, 29)
	local f10_local6 = 5
	local f10_local7 = Engine.Localize("MPUI_SWITCH_PLAYER_CAPS")
	local f10_local8 = {
		GetTextDimensions(f10_local7, CoD.fonts.ExtraSmall, CoD.textSize.Default)
	}
	local f10_local9 = f10_local8[3]
	local f10_local10 = CoD.DualButtonPrompt.new("shoulderl", f10_local7, "shoulderr", nil, nil, nil, false, nil, 0, "mouse1", "mouse2")
	f10_local10:setLeftRight(false, false, -f10_local9 / 2 - f10_local6 - 12, -f10_local9 / 2 - f10_local6)
	f10_local10:setTopBottom(false, false, -10, 10)
	f10_local0.switchPlayerBar:addElement(f10_local5)
	f10_local0.switchPlayerBar:addElement(f10_local10)
	f10_local0:addElement(f10_local1)
	f10_local0:addElement(f10_local0.bgPulse)
	f10_local0:addElement(f10_local0.switchPlayerBar)
	f10_local0:addElement(f10_local0.playerEmblem)
	f10_local0:addElement(f10_local0.teamEmblem)
	f10_local0:addElement(f10_local0.playerName)
	f10_local0:addElement(f10_local0.teamName)
	f10_local0.dock = CoD.SpectatePlayercard.Dock
	f10_local0.undock = CoD.SpectatePlayercard.Undock
	f10_local0.playerName:setText("")
	f10_local0:setAlpha(0)
	return f10_local0
end
CoD.SpectatePlayercard:registerEventHandler("spectate_player_selected", CoD.SpectatePlayercard.PlayerSelected)
CoD.SpectatePlayercard:registerEventHandler("hide_spectate_hud", CoD.SpectatePlayercard.Hide)
CoD.SpectatePlayercard:registerEventHandler("show_spectate_hud", CoD.SpectatePlayercard.Show)
CoD.SpectatePlayercard:registerEventHandler("update_spectate_hud", CoD.SpectatePlayercard.Update)
CoD.SpectatePlayercard:registerEventHandler("hide_switch_player_bar", CoD.SpectatePlayercard.HideSwitchPlayerBar)
CoD.SpectatePlayercard:registerEventHandler("show_switch_player_bar", CoD.SpectatePlayercard.ShowSwitchPlayerBar)
