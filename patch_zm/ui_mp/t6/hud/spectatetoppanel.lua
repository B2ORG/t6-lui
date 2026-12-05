require("T6.HUD.SpectateGameStatusMultiTeam")
require("T6.HUD.SpectateGameStatusTwoTeam")
require("T6.HUD.SpectateGameModeStatus")
require("T6.HUD.SpectateGameModeStatus_ctf")
require("T6.HUD.SpectateGameModeStatus_dem")
require("T6.HUD.SpectateGameModeStatus_dom")
require("T6.HUD.SpectateGameModeStatus_hq")
require("T6.HUD.SpectateGameModeStatus_koth")
require("T6.HUD.SpectateGameModeStatus_oneflag")
require("T6.HUD.SpectateGameModeStatus_sd")
CoD.SpectateTopPanel = InheritFrom(LUI.UIElement)
CoD.SpectateTopPanel.GameModeWidth = 480
CoD.SpectateTopPanel.GameModeHeight = 30
CoD.SpectateTopPanel.GameModeTop = 75
function CoD.SpectateTopPanel.Update(f1_arg0, f1_arg1)
	if not CoD.IsShoutcaster(f1_arg1.controller) or CoD.ExeProfileVarBool(f1_arg1.controller, "shoutcaster_scorepanel") then
		CoD.SpectateTopPanel.Show(f1_arg0)
	else
		CoD.SpectateTopPanel.Hide(f1_arg0)
	end
end
function CoD.SpectateTopPanel.Hide(f2_arg0, f2_arg1)
	f2_arg0:setAlpha(0)
end
function CoD.SpectateTopPanel.Show(f3_arg0, f3_arg1)
	f3_arg0:setAlpha(1)
end
function CoD.SpectateTopPanel.new(f4_arg0)
	local f4_local0 = LUI.UIElement.new()
	f4_local0:setLeftRight(true, true, 0, 0)
	f4_local0:setTopBottom(true, true, 0, 0)
	f4_local0:setClass(CoD.SpectateTopPanel)
	local f4_local1 = Engine.GetGametypeSetting("teamCount")
	if f4_local1 == 2 then
		f4_local0.gameStatus = CoD.SpectateGameStatusTwoTeam.new(f4_arg0, f4_local1)
	else
		f4_local0.gameStatus = CoD.SpectateGameStatusMultiTeam.new(f4_arg0, f4_local1)
	end
	if f4_local0.gameStatus ~= nil then
		f4_local0:addElement(f4_local0.gameStatus)
	end
	f4_local0:processEvent({
		name = "update_spectate_hud",
		controller = f4_arg0
	})
	return f4_local0
end
CoD.SpectateTopPanel:registerEventHandler("update_spectate_hud", CoD.SpectateTopPanel.Update)
CoD.SpectateTopPanel:registerEventHandler("hide_spectate_hud", CoD.SpectateTopPanel.Hide)
CoD.SpectateTopPanel:registerEventHandler("show_spectate_hud", CoD.SpectateTopPanel.Show)
