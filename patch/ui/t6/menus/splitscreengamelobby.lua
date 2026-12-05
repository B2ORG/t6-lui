require("T6.Menus.PrivateGameLobby")
CoD.SplitscreenGameLobby = {}
function CoD.SplitscreenGameLobby.PopulateButtons(f1_arg0)
	CoD.PrivateGameLobby.PopulateButtons(f1_arg0)
	if f1_arg0.body ~= nil then
		if f1_arg0.body.switchLobbiesButton ~= nil then
			f1_arg0.body.switchLobbiesButton:close()
		end
		if f1_arg0.body.barracksButton ~= nil then
			f1_arg0.body.barracksButton:close()
		end
		if f1_arg0.body.liveStreamingButton ~= nil then
			f1_arg0.body.liveStreamingButton:close()
		end
		if f1_arg0.body.startMatchButton ~= nil and CoD.isZombie == true then
			local f1_local0 = CoD.SplitscreenGameLobby.GetLocalMembers()
			if CoD.SplitscreenGameLobby.ShouldDisableStartMatchButton_Zombie(#f1_local0) == true then
				f1_arg0.body.startMatchButton:disable()
			else
				f1_arg0.body.startMatchButton:enable()
			end
		end
		if not f1_arg0:restoreState() and CoD.useController == true then
			f1_arg0.body.startMatchButton:processEvent({
				name = "gain_focus"
			})
		end
	end
end
function CoD.SplitscreenGameLobby.PopulateButtonPaneElements(f2_arg0)
	CoD.PrivateLocalGameLobby.PopulateButtons(f2_arg0)
end
function CoD.SplitscreenGameLobby.ShouldDisableStartMatchButton_Zombie(f3_arg0)
	local f3_local0 = UIExpression.DvarString(nil, "ui_zm_gamemodegroup")
	if CoD.Zombie.GameTypeGroups[f3_local0].maxPlayers < f3_arg0 or f3_arg0 < CoD.Zombie.GameTypeGroups[f3_local0].minPlayers then
		return true
	else
		return false
	end
end
function CoD.SplitscreenGameLobby.UpdateStartMatchButton_Zombie(f4_arg0, f4_arg1)
	local f4_local0 = 0
	if f4_arg1.members ~= nil then
		f4_local0 = #f4_arg1.members
	end
	if CoD.SplitscreenGameLobby.ShouldDisableStartMatchButton_Zombie(f4_local0) == true then
		f4_arg0.buttonPane.body.startMatchButton:disable()
	else
		f4_arg0.buttonPane.body.startMatchButton:enable()
	end
end
LUI.createMenu.SplitscreenGameLobby = function (f5_arg0)
	local f5_local0 = CoD.PrivateGameLobby.New("SplitscreenGameLobby", f5_arg0)
	if CoD.isMultiplayer then
		f5_local0:setPreviousMenu("MainMenu")
	end
	f5_local0:addTitle(Engine.Localize("MENU_LOCAL_CAPS"))
	f5_local0.populateButtonPaneElements = CoD.SplitscreenGameLobby.PopulateButtonPaneElements
	f5_local0.populateButtons = CoD.SplitscreenGameLobby.PopulateButtons
	f5_local0:updatePanelFunctions()
	local f5_local1 = f5_local0.lobbyPane.body.lobbyList
	f5_local1:registerEventHandler("stats_downloaded", CoD.SplitscreenGameLobby.DoNothing)
	if CoD.isZombie == true then
		f5_local0:registerEventHandler("update_start_match_button", CoD.SplitscreenGameLobby.UpdateStartMatchButton_Zombie)
		f5_local1.menu = f5_local0
	end
	CoD.SplitscreenGameLobby.PopulateButtons(f5_local0.buttonPane)
	CoD.Lobby.RemovePartyPrivacyButton(f5_local0)
	f5_local0.panelManager:setSlidingAllowed(false)
	return f5_local0
end
function CoD.SplitscreenGameLobby.StartMatch(f6_arg0, f6_arg1)
	Engine.StartServer(f6_arg1.controller)
end
function CoD.SplitscreenGameLobby.GetLocalMembers()
	local f7_local0 = UIExpression.GetUsedControllerCount()
	local f7_local1 = UIExpression.GetNonUsedControllerCount()
	local f7_local2 = UIExpression.GetMaxControllerCount()
	local f7_local3 = {}
	local f7_local4 = 0
	for f7_local8 = 0, f7_local2 - 1 do
		if Engine.IsControllerUsed(f7_local8) == true then
			local f7_local9 = {}
			f7_local9.background = RegisterMaterial("menu_mp_lobby_bar_name")
			f7_local9.xuid = Engine.GetXUIDStringForController(f7_local8)
			f7_local9.gamertag = Engine.GetGamertagForController(f7_local8)
			f7_local9.team = 0
			f7_local9.clientNum = Engine.GetLocalClientNum(f7_local8)
			table.insert(f7_local3, f7_local9)
			f7_local4 = f7_local4 + 1
		end
		if f7_local4 == f7_local0 then
			break
		end
	end
	table.sort(f7_local3, CoD.SplitscreenGameLobby.MemberComparisonFunction)
	return f7_local3
end
function CoD.SplitscreenGameLobby.MemberComparisonFunction(f8_arg0, f8_arg1)
	if f8_arg0.clientNum ~= f8_arg1.clientNum then
		return f8_arg0.clientNum < f8_arg1.clientNum
	end
	return f8_arg0.gamertag:lower() < f8_arg1.gamertag:lower()
end
function CoD.SplitscreenGameLobby.DoNothing(f9_arg0, f9_arg1)
end
