require("T6.Menus.CareerLeaderboard")
CoD.LeaderboardOverviewMenu = {}
local f0_local0 = 60
local f0_local1 = 430
local f0_local2 = 40
local f0_local3 = {
	r = 0.4,
	g = 0.91764706,
	b = 0.8627451
}
local f0_local4_Y_r_i_c_p_o_t
local f0_local5_Y_a_8_a_E_u_w
local f0_local6_O_i_g_b_p_e_g
local f0_local7_d_r_r_a_U_e_f
local f0_local8_6_k_w_a_Q_u_u
local f0_local9_P_x_u_a_S_k_q
local f0_local10__8_p_d_a_Z_l_n
local f0_local11__f_p_d_p_h_n
local f0_local12__V_r_v_a_a_I_z
local f0_local13__I_l_y_z_j_v
local f0_local14__x_r_v_f_v_f_z
function f0_local14__x_r_v_f_v_f_z(f1_arg0)
	local f1_local0 = {}
	local f1_local1 = f0_local9_P_x_u_a_S_k_q()
	local f1_local2 = Dvar.ui_mapname:get()
	local f1_local3 = UIExpression.GetXUID(controller)
	for f1_local7, f1_local8 in ipairs(CoD.AARUtility.MapList) do
		if not f1_local8.isDevLevel and not f1_local8.isRTSMap and f1_local8.doStats then
			Dvar.ui_mapname:set(f1_local8.name)
			local f1_local9 = Engine.Localize("SPUI_" .. f1_local8.alias .. "_MISSION_NAME")
			if f1_local7 <= f1_local1 then
				local f1_local10 = UIExpression.GetLevelBestStat(controller, "levelScore")
				if f1_local10 == 0 then
					f1_local10 = "--"
				end
				local f1_local11 = UIExpression.GetOtherPlayerLevelBestStat(controller, "levelScore")
				if f1_local11 == 0 or f1_local3 == f1_arg0.xuid then
					f1_local11 = "--"
				end
				table.insert(f1_local0, {
					f1_local9,
					f1_local10,
					f1_local11
				})
			end
		end
	end
	for f1_local7, f1_local8 in ipairs(CoD.AARUtility.MapList) do
		if not f1_local8.isDevLevel and f1_local8.isRTSMap and f1_local8.doStats then
			Dvar.ui_mapname:set(f1_local8.name)
			local f1_local9 = Engine.Localize("SPUI_" .. f1_local8.alias .. "_MISSION_NAME")
			if f1_local8.rtsStart <= f1_local1 then
				local f1_local10 = UIExpression.GetLevelBestStat(controller, "levelScore")
				if f1_local10 == 0 then
					f1_local10 = "--"
				end
				local f1_local11 = UIExpression.GetOtherPlayerLevelBestStat(controller, "levelScore")
				if f1_local11 == 0 or f1_local3 == f1_arg0.xuid then
					f1_local11 = "--"
				end
				table.insert(f1_local0, {
					f1_local9,
					f1_local10,
					f1_local11
				})
			end
		end
	end
	Dvar.ui_mapname:set(f1_local2)
	return f1_local0
end
function f0_local8_6_k_w_a_Q_u_u()
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(true, true, 0, 0)
	f2_local0:setTopBottom(true, true, 0, 0)
	local f2_local1 = LUI.UIElement.new()
	f2_local1:setLeftRight(true, true, 0, 0)
	f2_local1:setTopBottom(true, true, f0_local0, 0)
	f2_local0:addElement(f2_local1)
	f2_local0.contentPane = f2_local1
	f2_local0.compareboard = nil
	return f2_local0
end
function f0_local10__8_p_d_a_Z_l_n()
	Engine.LoadLeaderboard("LB_SP_CAMPAIGN", "TRK_ALLTIME")
	Engine.RequestLeaderboardData(UIExpression.GetPrimaryController(), CoD.LB_FILTER_FRIENDS)
end
function f0_local9_P_x_u_a_S_k_q()
	local f4_local0 = UIExpression.GetDStat(UIExpression.GetPrimaryController(), "PlayerStatsList", "HIGHESTLEVELCOMPLETED", "personalBest")
	return f4_local0 + 1
end
function f0_local11__f_p_d_p_h_n(f5_arg0, f5_arg1)
	DebugPrint("OnFriendSelection: \"" .. f5_arg1.button.playerName .. "\" xuid " .. f5_arg1.button.xuid)
	if not f5_arg0.inProgressFetch then
		f5_arg0.inProgressFetch = {
			name = f5_arg1.button.playerName,
			xuid = f5_arg1.button.xuid,
			button = f5_arg1.button
		}
		f5_arg0:registerEventHandler("service_record_fetched", f0_local12__V_r_v_a_a_I_z)
		f5_arg0:registerEventHandler("service_record_fetch_failed", OnPlayerDataFetchFail)
		Engine.Exec(f5_arg1.controller, "getServiceRecord " .. f5_arg1.button.xuid)
	end
end
function f0_local12__V_r_v_a_a_I_z(f6_arg0, f6_arg1)
	DebugPrint("OnPlayerDataFetchComplete \"" .. f6_arg0.inProgressFetch.name .. "\" xuid " .. f6_arg0.inProgressFetch.xuid)
	local f6_local0 = f6_arg0.inProgressFetch
	f6_arg0.inProgressFetch = nil
	if f6_arg0.compareboard then
		f6_arg0.compareboard:close()
		f6_arg0.compareboard = nil
	end
	f6_arg0.compareboard = f0_local4_Y_r_i_c_p_o_t(f6_arg1.controller, f6_local0)
	f6_arg0.contentPane:addElement(f6_arg0.compareboard)
	f6_arg0.previousCompletedFetch = f6_local0
end
function OnPlayerDataFetchFail(f7_arg0, f7_arg1)
	DebugPrint("OnPlayerDataFetchFail \"" .. f7_arg0.inProgressFetch.name .. "\" xuid " .. f7_arg0.inProgressFetch.xuid)
	local f7_local0 = f7_arg0.inProgressFetch
	f7_arg0.inProgressFetch = nil
	if f7_arg0.compareboard then
		f7_arg0.compareboard:close()
		f7_arg0.compareboard = nil
	end
	f7_arg0.previousCompletedFetch = f7_local0
end
function f0_local4_Y_r_i_c_p_o_t(f8_arg0, f8_arg1)
	local f8_local0 = LUI.UIElement.new()
	f8_local0:setLeftRight(true, true, f0_local1 + f0_local2, 0)
	f8_local0:setTopBottom(true, true, 0, 0)
	f8_local0:addElement(f0_local5_Y_a_8_a_E_u_w(f8_arg0, f8_arg1))
	return f8_local0
end
function f0_local13__I_l_y_z_j_v(f9_arg0, f9_arg1)
	if f9_arg1.totalresults == nil then
		f9_arg0:showError(Engine.Localize("MPUI_LB_ERROR"))
		return
	end
	if f0_local9_P_x_u_a_S_k_q() == 1 then
		f9_arg0.fakeEntry = true
		f9_arg0:setTotalItems(f9_arg1.totalresults + 1)
	else
		f9_arg0.fakeEntry = false
		f9_arg0:setTotalItems(f9_arg1.totalresults)
	end
	local f9_local0 = UIExpression.GetXUID(controller)
	if f9_arg0.loadedXuid == f9_local0 then
		f9_arg0:processEvent({
			name = "listbox_move_down"
		})
		f9_arg0:processEvent({
			name = "listbox_focussed_button_click"
		})
	end
end
function f0_local5_Y_a_8_a_E_u_w(f10_arg0, f10_arg1)
	local f10_local0 = LUI.UIElement.new()
	f10_local0:setLeftRight(true, true, 0, 0)
	f10_local0:setTopBottom(true, true, 0, 0)
	local f10_local1 = {
		220,
		100,
		-1
	}
	local f10_local2 = {
		LUI.Alignment.Left,
		LUI.Alignment.Center,
		LUI.Alignment.Center
	}
	local f10_local3 = {
		Engine.Localize("MENU_LEVEL_NAME_CAPS"),
		Engine.Localize("MENU_HIGH_SCORE_CAPS"),
		Engine.Localize("MENU_VERSUS_CAPS")
	}
	local f10_local4 = "Default"
	local f10_local5 = LUI.UIElement.new()
	local f10_local6 = CoD.textSize[f10_local4]
	f10_local5:setLeftRight(true, true, 0, 0)
	f10_local5:setTopBottom(true, false, 0, CoD.textSize[f10_local4])
	f10_local0:addElement(f10_local5)
	local f10_local7 = 0
	for f10_local11, f10_local12 in ipairs(f10_local1) do
		local f10_local13 = LUI.UIText.new()
		f10_local13:setFont(CoD.fonts[f10_local4])
		f10_local13:setRGB(CoD.visorBlue2.r, CoD.visorBlue2.g, CoD.visorBlue2.b)
		if f10_local12 >= 0 then
			f10_local13:setLeftRight(true, false, f10_local7, f10_local7 + f10_local12)
		else
			f10_local13:setLeftRight(true, true, f10_local7, 0)
		end
		f10_local13:setTopBottom(true, true, 0, 0)
		f10_local13:setAlignment(f10_local2[f10_local11])
		f10_local13:setText(f10_local3[f10_local11])
		f10_local5:addElement(f10_local13)
		f10_local7 = f10_local7 + f10_local12
	end
	local f10_local8 = f0_local14__x_r_v_f_v_f_z(f10_arg1)
	local f10_local9 = CoD.CoD9Button.Height * 0.95
	local f10_local10 = "Default"
	local f10_local11 = {
		CoD.white,
		f0_local3,
		CoD.AARUtility.OtherPlayerStatColor
	}
	local f10_local12 = CoD.ScrollingVerticalList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = f10_local6,
		bottom = 0
	}, 2)
	f10_local0:addElement(f10_local12)
	for f10_local16, f10_local17 in ipairs(f10_local8) do
		local f10_local18 = LUI.UIElement.new()
		f10_local18:setLeftRight(true, true, 0, 0)
		f10_local18:setTopBottom(true, false, 0, f10_local9)
		f10_local12:addElementToList(f10_local18)
		f10_local7 = 0
		local f10_local19 = {}
		local f10_local20 = {
			5,
			0,
			0
		}
		for f10_local24, f10_local25 in ipairs(f10_local1) do
			local f10_local26 = LUI.UIText.new()
			f10_local26:setFont(CoD.fonts[f10_local10])
			f10_local26:setRGB(f10_local11[f10_local24].r, f10_local11[f10_local24].g, f10_local11[f10_local24].b)
			f10_local26:setAlpha(1)
			if f10_local25 >= 0 then
				f10_local26:setLeftRight(true, false, f10_local20[f10_local24] + f10_local7, f10_local7 + f10_local25)
			else
				f10_local26:setLeftRight(true, true, f10_local20[f10_local24] + f10_local7, 0)
			end
			f10_local26:setTopBottom(true, true, 0, 0)
			local f10_local27 = Dvar.loc_language:get()
			if f10_local27 == CoD.LANGUAGE_FULLJAPANESE or f10_local27 == CoD.LANGUAGE_JAPANESE then
				local f10_local28 = CoD.CoD9Button.Height * 0.65
				f10_local26:setTopBottom(false, false, -f10_local28 / 2, f10_local28 / 2)
			end
			f10_local26:setAlignment(f10_local2[f10_local24])
			f10_local26:setText(f10_local17[f10_local24])
			local f10_local28 = LUI.UIImage.new()
			if f10_local25 >= 0 then
				f10_local28:setLeftRight(true, false, f10_local7, f10_local7 + f10_local25)
			else
				f10_local28:setLeftRight(true, true, f10_local7, 0)
			end
			f10_local28:setTopBottom(true, true, 0, 0)
			table.insert(f10_local19, f10_local28)
			f10_local18:addElement(f10_local28)
			f10_local18:addElement(f10_local26)
			f10_local7 = f10_local7 + f10_local25
		end
		CoD.AARUtility.DecorateButtonRow(f10_local19)
	end
	f10_local8 = nil
	return f10_local0
end
function f0_local6_O_i_g_b_p_e_g(f11_arg0, f11_arg1)
	local f11_local0 = UIExpression.GetPrimaryController()
	local f11_local1 = false
	local f11_local2 = false
	local f11_local3 = UIExpression.IsSignedInToLive(f11_local0) ~= 0
	if f11_arg0.checkSignIn and f11_local3 == f11_arg0.isSignedIn then
		return false
	end
	f11_arg0.isSignedIn = f11_local3
	if f11_local3 then
		f11_local1 = CoD.isPS3 and UIExpression.IsContentRatingAllowed(f11_local0) == 0
		f11_local2 = Engine.IsSignedInToDemonware(f11_local0) == true
	end
	if not f11_local1 and f11_local2 and f11_local3 then
		if f11_arg0.signInText then
			f11_arg0.signInText:close()
			f11_arg0.signInText = nil
		end
		if f11_arg0.leaderboardSection then
			if f11_arg0.leaderboardSection.listbox then
				f11_arg0.leaderboardSection.listbox:close()
			end
			f11_arg0.leaderboardSection:close()
			f11_arg0.leaderboardSection = nil
		end
		if f11_arg0.compareboard then
			f11_arg0.compareboard:close()
			f11_arg0.compareboard = nil
		end
		local f11_local4 = LUI.UIElement.new()
		f11_local4:setLeftRight(true, false, 0, f0_local1)
		f11_local4:setTopBottom(true, true, 0, 0)
		local f11_local5 = CoD.CareerLeaderboard.new({
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			right = f0_local1,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0
		}, f11_local0)
		f11_local4:addElement(f11_local5)
		f11_local4.listbox = f11_local5
		f11_local5:getListBox():registerEventHandler("leaderboardlist_update", f0_local13__I_l_y_z_j_v)
		f0_local10__8_p_d_a_Z_l_n()
		f11_arg0.contentPane:addElement(f11_local4)
		f11_arg0.leaderboardSection = f11_local4
		f11_arg0:dispatchEventToParent({
			name = "tab_changed",
			tabIndex = 3
		})
	else
		if f11_arg0.signInText == nil then
			local f11_local4 = LUI.UIText.new()
			f11_local4:setLeftRight(true, true, 0, 0)
			f11_local4:setTopBottom(false, false, -CoD.textSize.Condensed / 2, CoD.textSize.Condensed / 2)
			f11_local4:setFont(CoD.fonts.Condensed)
			f11_local4:setAlignment(LUI.Alignment.Center)
			f11_arg0:addElement(f11_local4)
			f11_arg0.signInText = f11_local4
		end
		if f11_arg0.leaderboardSection then
			if f11_arg0.leaderboardSection.listbox then
				f11_arg0.leaderboardSection.listbox:close()
			end
			f11_arg0.leaderboardSection:close()
			f11_arg0.leaderboardSection = nil
		end
		if f11_arg0.compareboard then
			f11_arg0.compareboard:close()
			f11_arg0.compareboard = nil
		end
		if f11_local1 then
			f11_arg0.signInText:setText(Engine.Localize("XBOXLIVE_MPNOTALLOWED"))
		elseif not f11_local3 then
			f11_arg0.signInText:setText(Engine.Localize("XBOXLIVE_LIVE_LEADERBOARD"))
			if not f11_arg0.checkSignIn and CoD.isPS3 then
				Engine.Exec(f11_local0, "xsigninlive")
			end
		else
			f11_arg0.signInText:setText(Engine.Localize("MENU_SERVER_NOT_AVAILABLE_TRY_LATER"))
		end
		f11_arg0:dispatchEventToParent({
			name = "tab_changed",
			tabIndex = 3
		})
	end
	f11_arg0.checkSignIn = true
	return false
end
function f0_local7_d_r_r_a_U_e_f(f12_arg0, f12_arg1)
	local f12_local0 = UIExpression.GetPrimaryController()
	local f12_local1 = false
	local f12_local2 = false
	local f12_local3 = UIExpression.IsSignedInToLive(f12_local0) ~= 0
	local f12_local4 = UIExpression.IsSignedIn(f12_local0) ~= 0
	if f12_local3 then
		f12_local1 = CoD.isPS3 and UIExpression.IsContentRatingAllowed(f12_local0) == 0
		f12_local2 = Engine.IsSignedInToDemonware(f12_local0) == true
	end
	if not f12_local1 and f12_local2 and f12_local3 then
		if f12_arg0.signInText then
			f12_arg0.signInText:close()
		end
		if f12_arg0.timer then
			f12_arg0.timer:close()
		end
		local f12_local5 = LUI.UIElement.new()
		f12_local5:setLeftRight(true, false, 0, f0_local1)
		f12_local5:setTopBottom(true, true, 0, 0)
		local f12_local6 = CoD.CareerLeaderboard.new({
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			right = f0_local1,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0
		}, f12_local0)
		f12_local5:addElement(f12_local6)
		f12_local6:getListBox():registerEventHandler("leaderboardlist_update", f0_local13__I_l_y_z_j_v)
		f0_local10__8_p_d_a_Z_l_n()
		f12_arg0.contentPane:addElement(f12_local5)
		f12_arg0:dispatchEventToParent({
			name = "tab_changed",
			tabIndex = 3
		})
		return true
	else
		if f12_arg0.signInText == nil then
			local f12_local5 = LUI.UIText.new()
			f12_local5:setLeftRight(true, true, 0, 0)
			f12_local5:setTopBottom(false, false, -CoD.textSize.Condensed / 2, CoD.textSize.Condensed / 2)
			f12_local5:setFont(CoD.fonts.Condensed)
			f12_local5:setAlignment(LUI.Alignment.Center)
			f12_arg0:addElement(f12_local5)
			f12_arg0.signInText = f12_local5
		end
		if f12_local1 then
			f12_arg0.signInText:setText(Engine.Localize("XBOXLIVE_MPNOTALLOWED"))
			if f12_arg0.timer then
				f12_arg0.timer:close()
			end
		elseif not f12_local3 then
			f12_arg0.signInText:setText(Engine.Localize("XBOXLIVE_LIVE_LEADERBOARD"))
			if not f12_arg0.checkSignIn and CoD.isPS3 then
				Engine.Exec(f12_local0, "xsigninlive")
			end
		else
			f12_arg0.signInText:setText(Engine.Localize("MENU_SERVER_NOT_AVAILABLE_TRY_LATER"))
		end
		f12_arg0.checkSignIn = true
	end
	return false
end
function CoD.LeaderboardOverviewMenu.new()
	local f13_local0 = f0_local8_6_k_w_a_Q_u_u()
	f13_local0:registerEventHandler("leaderboard_button_action", f0_local11__f_p_d_p_h_n)
	f13_local0.isSignedIn = false
	f13_local0.checkSignIn = false
	if CoD.isPS3 then
		local f13_local1 = f0_local6_O_i_g_b_p_e_g(f13_local0)
		if not f13_local1 then
			f13_local0.timer = LUI.UITimer.new(1000, "check_login", false, f13_local0)
			f13_local0:addElement(f13_local0.timer)
			f13_local0:registerEventHandler("check_login", f0_local6_O_i_g_b_p_e_g)
		end
	else
		local f13_local1 = f0_local7_d_r_r_a_U_e_f(f13_local0)
		if not f13_local1 then
			f13_local0.timer = LUI.UITimer.new(1000, "check_login", false, f13_local0)
			f13_local0:addElement(f13_local0.timer)
			f13_local0:registerEventHandler("check_login", f0_local7_d_r_r_a_U_e_f)
		end
	end
	return f13_local0
end
