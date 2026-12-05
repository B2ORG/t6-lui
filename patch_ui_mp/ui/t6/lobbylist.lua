require("T6.PlayerList")
require("T6.Menus.SignInPopup")
CoD.LobbyList = {}
function CoD.LobbyList.AddSplitscreenRow(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = CoD.PlayerListRow.CreateSplitscreenRow(f1_arg1, f1_arg2)
	f1_arg0.verticalList:addElement(f1_local0)
	f1_arg0.rowCount = f1_arg0.rowCount + 1
	return f1_local0
end
function CoD.LobbyList.IsPrimaryControllerInList(f2_arg0)
	local f2_local0 = UIExpression.GetPrimaryController()
	local f2_local1 = UIExpression.GetXUID(f2_local0)
	return CoD.PlayerList.IsXuidInList(f2_arg0, f2_local1)
end
function CoD.LobbyList.ResetListAnimation(f3_arg0)
	f3_arg0:registerAnimationState("default", {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = 0
	})
	f3_arg0:animateToState("default")
end
function CoD.LobbyList.Update(f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4)
	if f4_arg0.splitscreenSignInRow ~= nil then
		f4_arg0.splitscreenSignInRow:close()
		f4_arg0.splitscreenSignInRow = nil
	end
	f4_arg0:clearList()
	f4_arg0.localPlayerCount = 0
	f4_arg0.playerCount = 0
	f4_arg0.rowCount = 0
	f4_arg0:resetListAnimation()
	if f4_arg0.splitscreenSignInAllowed == false then
		return
	end
	if Engine.PartyHostIsReadyToStart() == true then
		return
	end
	local f4_local0 = UIExpression.DvarInt(nil, "party_maxplayers")
	if f4_arg1 ~= nil and f4_local0 <= #f4_arg1 then
		return
	end
	local f4_local1 = UIExpression.GetUsedControllerCount()
	if f4_arg0.maxLocalPlayers ~= nil and f4_arg0.maxLocalPlayers <= f4_local1 then
		return
	end
	local f4_local2
	local f4_local3
	local f4_local4 = UIExpression.GetNonUsedControllerCount()
	if f4_local4 > 0 then
		if f4_local1 == 0 then
			f4_local2 = Engine.Localize("PLATFORM_FEEDER_PRIMARY_CONTROLLER_PLAY")
		elseif Dvar.r_dualPlayEnable:get() == true and f4_local1 >= 2 then
			f4_local2 = Engine.Localize("MPUI_SPLITSCREEN_DUALVIEW_RESTRICTION")
		elseif CoD.isZombie == true and Dvar.r_stereo3DOn:get() and f4_local1 >= 2 then
			f4_local2 = Engine.Localize("MPUI_SPLITSCREEN_3D_RESTRICTION")
		else
			f4_local2 = Engine.Localize("PLATFORM_FEEDER_SECONDARY_CONTROLLER_PLAY")
		end
		f4_local3 = true
	else
		local f4_local5 = UIExpression.GetMaxControllerCount()
		if f4_local1 ~= nil and f4_local5 ~= nil and f4_local5 - f4_local1 > 0 then
			f4_local2 = Engine.Localize("PLATFORM_FEEDER_SECONDARY_CONTROLLER_PLUGIN")
		end
	end
	if f4_local2 ~= nil then
		f4_arg0.splitscreenSignInRow = f4_arg0:addSplitscreenRow(f4_local2, f4_local3)
		local f4_local5 = CoD.PlayerListRow.Height * f4_arg2
		local f4_local6 = CoD.PlayerListRow.Height * f4_arg0:getRowCount()
		f4_arg0:registerAnimationState("default", {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = false,
			top = f4_local5,
			bottom = f4_local5 + f4_local6
		})
		f4_arg0:animateToState("default")
	end
end
function CoD.LobbyList.SignClientIn(f5_arg0, f5_arg1, f5_arg2)
	if Engine.GameModeIsMode(CoD.GAMEMODE_PUBLIC_MATCH) then
		if Engine.ProbationCheckInProbation(CoD.GAMEMODE_PUBLIC_MATCH, f5_arg1) then
			f5_arg0:dispatchEventToParent({
				name = "sign_in_failed_probation",
				controller = f5_arg1,
				popup = "popup_public_inprobation"
			})
			return
		elseif Engine.ProbationCheckForProbation(CoD.GAMEMODE_PUBLIC_MATCH, f5_arg1) then
			f5_arg0:dispatchEventToParent({
				name = "sign_in_failed_probation",
				controller = f5_arg1,
				popup = "popup_public_givenprobation"
			})
			return
		end
	elseif Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
		if Engine.ProbationCheckInProbation(CoD.GAMEMODE_LEAGUE_MATCH, f5_arg1) then
			f5_arg0:dispatchEventToParent({
				name = "sign_in_failed_probation",
				controller = f5_arg1,
				popup = "popup_league_inprobation"
			})
			return
		elseif Engine.ProbationCheckForProbation(CoD.GAMEMODE_LEAGUE_MATCH, f5_arg1) then
			f5_arg0:dispatchEventToParent({
				name = "sign_in_failed_probation",
				controller = f5_arg1,
				popup = "popup_league_givenprobation"
			})
			return
		end
	end
	if f5_arg2 == true or f5_arg2 == 1 then
		Engine.Exec(f5_arg1, "signclientin 1")
	else
		Engine.Exec(f5_arg1, "signclientin")
	end
end
function CoD.LobbyList.SignIn(f6_arg0, f6_arg1)
	if f6_arg0.splitscreenSignInRow ~= nil and f6_arg0.splitscreenSignInRow.allowJoin == true then
		CoD.LobbyList.SignClientIn(f6_arg0, f6_arg1.controller, false)
	end
end
function CoD.LobbyList.SignInLocal(f7_arg0, f7_arg1)
	if CoD.LobbyList.IsOfflineGame() and f7_arg0.splitscreenSignInRow ~= nil and f7_arg0.splitscreenSignInRow.allowJoin == true then
		CoD.LobbyList.SignClientIn(f7_arg0, f7_arg1.controller, false)
	end
end
function CoD.LobbyList.GuestSignIn(f8_arg0, f8_arg1)
	if f8_arg0.splitscreenSignInRow ~= nil and f8_arg0.splitscreenSignInRow.allowJoin == true then
		CoD.LobbyList.SignClientIn(f8_arg0, f8_arg1.controller, true)
	end
end
function CoD.LobbyList.IsOfflineGame()
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true or UIExpression.SessionMode_IsSystemlinkGame() ~= 0 then
		return true
	end
	return false
end
function CoD.LobbyList.UnusedGamepadButton(f10_arg0, f10_arg1)
	local f10_local0 = UIExpression.GetUsedControllerCount()
	if f10_arg1.button == "primary" and f10_arg1.down == true and UIExpression.IsControllerBeingUsed(f10_arg1.controller) == 0 and (f10_arg0.maxLocalPlayers == nil or f10_local0 < f10_arg0.maxLocalPlayers) and f10_arg0.splitscreenSignInRow ~= nil and f10_arg0.splitscreenSignInRow.allowJoin == true and (Dvar.r_dualPlayEnable:get() ~= true or not (f10_local0 >= 2)) and (CoD.isZombie ~= true or not Dvar.r_stereo3DOn:get() or not (f10_local0 >= 2)) then
		if CoD.LobbyList.IsOfflineGame() == true and UIExpression.IsSignedIn(f10_arg1.controller) ~= 0 then
			CoD.LobbyList.SignClientIn(f10_arg0, f10_arg1.controller, UIExpression.IsGuest(f10_arg1.controller))
		elseif UIExpression.IsSignedInToLive(f10_arg1.controller) ~= 0 then
			CoD.LobbyList.SignClientIn(f10_arg0, f10_arg1.controller, UIExpression.IsGuest(f10_arg1.controller))
		elseif not CoD.isWIIU then
			if CoD.isPS3 then
				if CoD.LobbyList.IsOfflineGame() == true then
					Engine.Exec(f10_arg1.controller, "xsigninguest")
				else
					f10_arg0:dispatchEventToParent({
						name = "open_sign_in",
						controller = f10_arg1.controller
					})
				end
			elseif Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false and UIExpression.SessionMode_IsSystemlinkGame() == 0 then
				Engine.Exec(f10_arg1.controller, "xsigninlive")
			else
				Engine.Exec(f10_arg1.controller, "xsignin")
			end
		end
		return true
	end
end
function CoD.LobbyList.SetSplitscreenSignInAllowed(f11_arg0, f11_arg1)
	f11_arg0.splitscreenSignInAllowed = f11_arg1
end
function CoD.LobbyList.New(f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4, f12_arg5)
	local f12_local0 = CoD.PlayerList.New(f12_arg0, false, f12_arg1, f12_arg2, f12_arg3, f12_arg4)
	f12_local0.addSplitscreenRow = CoD.LobbyList.AddSplitscreenRow
	f12_local0.setSplitscreenSignInAllowed = CoD.LobbyList.SetSplitscreenSignInAllowed
	f12_local0.update = CoD.LobbyList.Update
	f12_local0.resetListAnimation = CoD.LobbyList.ResetListAnimation
	f12_local0.maxLocalPlayers = 0
	if f12_arg5 ~= nil then
		f12_local0.maxLocalPlayers = f12_arg5
	end
	f12_local0:registerEventHandler("unused_gamepad_button", CoD.LobbyList.UnusedGamepadButton)
	f12_local0:registerEventHandler("signed_into_live", CoD.LobbyList.SignIn)
	f12_local0:registerEventHandler("signed_in_local", CoD.LobbyList.SignInLocal)
	f12_local0:registerEventHandler("stats_downloaded", CoD.LobbyList.SignIn)
	f12_local0:registerEventHandler("guest_signed_into_live", CoD.LobbyList.GuestSignIn)
	return f12_local0
end
