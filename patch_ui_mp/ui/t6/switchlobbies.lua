if CoD == nil then
	CoD = {}
end
function CoD.GetDefaultMap(f1_arg0)
	local f1_local0 = CoD.LEVEL_COOP_FIRST
	if CoD.isZombie then
		f1_local0 = CoD.Zombie.MAP_ZM_TRANSIT
	elseif CoD.isMultiplayer then
		f1_local0 = UIExpression.TableLookup(f1_arg0, UIExpression.GetCurrentMapTableName(f1_arg0), 5, 0, 0)
	end
	return f1_local0
end
function CoD.GetDefaultMapStartLocationGameType_Zombie(f2_arg0)
	return CoD.Zombie.START_LOCATION_TRANSIT, CoD.Zombie.GAMETYPE_ZCLASSIC
end
local function f0_local0_7_s_m_a_v_q_u(f3_arg0)
	if f3_arg0 == "" then
		return false
	end
	if not Engine.IsMapValid(f3_arg0) then
		return false
	end
	return true
end
local function f0_local1_I_o_e_w_z_q_(f4_arg0)
	local f4_local0 = UIExpression.ProfileValueAsString(f4_arg0, CoD.profileKey_map)
	if not f0_local0_7_s_m_a_v_q_u(f4_local0) then
		f4_local0 = CoD.GetDefaultMap(f4_arg0)
	end
	return f4_local0
end
local function f0_local2_0_W_d_e_z_s_(f5_arg0)
	local f5_local0 = f0_local1_I_o_e_w_z_q_(f5_arg0)
	local f5_local1 = UIExpression.TableLookup(f5_arg0, UIExpression.GetCurrentMapTableName(f5_arg0), 0, f5_local0, 10)
	if f5_local1 == "NO" then
		f5_local0 = CoD.GetDefaultMap(f5_arg0)
	end
	return f5_local0
end
local function f0_local3_R_o_k_u_c_b_(f6_arg0)
	local f6_local0 = ""
	if CoD.isZombie then
		f6_local0 = CoD.Zombie.GAMETYPE_ZCLASSIC
	elseif CoD.isMultiplayer then
		f6_local0 = "tdm"
	end
	return f6_local0
end
local function f0_local4_3_t_c_i_s_a_(f7_arg0)
	if f7_arg0 == "" then
		return false
	end
	return true
end
local function f0_local5_M_o_s_f_b_v_q(f8_arg0)
	local f8_local0 = UIExpression.ProfileValueAsString(f8_arg0, CoD.profileKey_gametype)
	if not f0_local4_3_t_c_i_s_a_(f8_local0) then
		f8_local0 = f0_local3_R_o_k_u_c_b_(f8_arg0)
	end
	return f8_local0
end
local function f0_local6_W_r_s_e_Z_i_p(f9_arg0)
	local f9_local0 = f0_local5_M_o_s_f_b_v_q(f9_arg0)
	local f9_local1 = UIExpression.TableLookup(f9_arg0, CoD.gametypesTable, 0, 0, 1, f9_local0, 6)
	if f9_local1 == "NO" then
		f9_local0 = f0_local3_R_o_k_u_c_b_(f9_arg0)
	end
	return f9_local0
end
local function f0_local7_R_u_w_z_z_s_(f10_arg0, f10_arg1, f10_arg2, f10_arg3)
	CoD.resetGameModes()
	if f10_arg3 == nil or f10_arg3 == true then
		f10_arg1 = Engine.GetMaxUserPlayerCount(f10_arg0)
	end
	Engine.PartySetMaxPlayerCount(f10_arg1)
	Engine.SetDvar("party_maxlocalplayers", f10_arg2)
end
local function f0_local8_0_d_v_b_o_r_p(f11_arg0)
	Engine.Exec(f11_arg0, "xstartprivateparty")
	Engine.Exec(f11_arg0, "xstartpartyhost")
	Engine.Exec(f11_arg0, "party_statechanged")
end
function CoD.SwitchToPlayerMatchLobby(f12_arg0)
	Engine.ExecNow(f12_arg0, "xstopparty")
	f0_local7_R_u_w_z_z_s_(f12_arg0, UIExpression.DvarInt(f12_arg0, "party_maxplayers_playermatch"), UIExpression.DvarInt(f12_arg0, "party_maxlocalplayers_playermatch"))
	Engine.SessionModeSetPrivate(false)
	Engine.SessionModeSetOnlineGame(true)
	Engine.SetGametype(f0_local5_M_o_s_f_b_v_q(f12_arg0))
	Engine.GameModeSetMode(CoD.GAMEMODE_PUBLIC_MATCH, true)
	Engine.Exec(f12_arg0, "party_statechanged")
end
local function f0_local9_f_o_f_a_g_e_d(f13_arg0)
	if CoD.isMultiplayer then
		f0_local7_R_u_w_z_z_s_(f13_arg0, UIExpression.DvarInt(f13_arg0, "party_maxplayers_privatematch"), UIExpression.DvarInt(f13_arg0, "party_maxlocalplayers_privatematch"))
	else
		f0_local7_R_u_w_z_z_s_(f13_arg0, 4, 2)
	end
end
local function f0_local10__k_y_j_r_q_k(f14_arg0)
	if CoD.isMultiplayer then
		Engine.ExecNow(f14_arg0, "exec default_private.cfg")
		Engine.SetGametype(f0_local5_M_o_s_f_b_v_q(f14_arg0))
		Engine.ExecNow(f14_arg0, "ui_mapname " .. f0_local1_I_o_e_w_z_q_(f14_arg0))
	else
		Engine.SetDvar("ui_mapname", CoD.LEVEL_COOP_FIRST)
	end
end
function CoD.SwitchToPrivateLobby(f15_arg0)
	f0_local9_f_o_f_a_g_e_d(f15_arg0)
	Engine.SessionModeSetPrivate(true)
	Engine.SessionModeSetOnlineGame(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_PRIVATE_MATCH, true)
	f0_local10__k_y_j_r_q_k(f15_arg0)
	f0_local8_0_d_v_b_o_r_p(f15_arg0)
end
function CoD.SwitchToLeagueMatchLobby(f16_arg0)
	Engine.ExecNow(f16_arg0, "xstopparty")
	f0_local7_R_u_w_z_z_s_(f16_arg0, UIExpression.DvarInt(f16_arg0, "party_maxplayers_leaguematch"), UIExpression.DvarInt(f16_arg0, "party_maxlocalplayers_leaguematch"))
	Engine.SessionModeSetPrivate(false)
	Engine.SessionModeSetOnlineGame(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_LEAGUE_MATCH, true)
	Engine.Exec(f16_arg0, "party_statechanged")
end
function CoD.SwitchToSystemLinkLobby(f17_arg0)
	Engine.ExecNow(f17_arg0, "leaveAllParties")
	f0_local7_R_u_w_z_z_s_(f17_arg0, UIExpression.DvarInt(f17_arg0, "party_maxplayers_systemlink"), UIExpression.DvarInt(f17_arg0, "party_maxlocalplayers_systemlink"), false)
	Engine.SessionModeSetOnlineGame(false)
	Engine.SessionModeSetSystemLink(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_PRIVATE_MATCH, true)
	Engine.ExecNow(f17_arg0, "exec default_private.cfg")
	Engine.SetGametype(f0_local5_M_o_s_f_b_v_q(f17_arg0))
	Engine.ExecNow(f17_arg0, "ui_mapname " .. f0_local1_I_o_e_w_z_q_(f17_arg0))
	Engine.ExecNow(f17_arg0, "xstartlocalprivateparty")
	Engine.ExecNow(f17_arg0, "xstartpartyhost")
	Dvar.party_maxplayers:set(Dvar.party_maxplayers_systemlink:get())
	Engine.Exec(f17_arg0, "party_statechanged")
end
function CoD.SwitchToSystemLinkGame(f18_arg0)
	Engine.ExecNow(f18_arg0, "leaveAllParties")
	f0_local7_R_u_w_z_z_s_(f18_arg0, UIExpression.DvarInt(f18_arg0, "party_maxplayers_systemlink"), UIExpression.DvarInt(f18_arg0, "party_maxlocalplayers_systemlink"), false)
	Engine.SessionModeSetOnlineGame(false)
	Engine.SessionModeSetSystemLink(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_PRIVATE_MATCH, false)
end
function CoD.SwitchToLocalLobby(f19_arg0)
	Engine.ExecNow(f19_arg0, "leaveAllParties")
	f0_local7_R_u_w_z_z_s_(f19_arg0, UIExpression.DvarInt(f19_arg0, "party_maxplayers_local_splitscreen"), UIExpression.DvarInt(f19_arg0, "party_maxlocalplayers_local_splitscreen"), false)
	Engine.SessionModeSetOffline(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN, true)
	Engine.ExecNow(f19_arg0, "exec default_splitscreen.cfg")
	Engine.SetGametype(f0_local6_W_r_s_e_Z_i_p(f19_arg0))
	Engine.ExecNow(f19_arg0, "ui_mapname " .. f0_local2_0_W_d_e_z_s_(f19_arg0))
	Engine.ExecNow(f19_arg0, "xstartlocalprivateparty")
	Engine.ExecNow(f19_arg0, "xstartpartyhost")
	Dvar.party_maxplayers:set(Dvar.party_maxplayers_local_splitscreen:get())
	if CoD.isWIIU and CoD.isZombie then
		Engine.SetDvar("party_maxplayers", 2)
		Engine.SetDvar("party_maxlocalplayers", 2)
	end
end
function CoD.SwitchToTheaterLobby(f20_arg0)
	Engine.ExecNow(f20_arg0, "xstopparty")
	f0_local7_R_u_w_z_z_s_(f20_arg0, UIExpression.DvarInt(f20_arg0, "party_maxplayers_theater"), UIExpression.DvarInt(f20_arg0, "party_maxlocalplayers_theater"), false)
	Engine.SessionModeSetPrivate(true)
	Engine.SessionModeSetOnlineGame(true)
	Engine.GameModeSetMode(CoD.GAMEMODE_THEATER, true)
	Engine.Exec(f20_arg0, "exec default_private.cfg")
	Engine.SetDvar("ui_demoname", "")
	Engine.SetTheaterFileInfo(false)
	f0_local8_0_d_v_b_o_r_p(f20_arg0)
end
function CoD.SwitchToMainLobby(f21_arg0)
	f0_local7_R_u_w_z_z_s_(f21_arg0, UIExpression.DvarInt(f21_arg0, "party_maxplayers_privatematch"), UIExpression.DvarInt(f21_arg0, "party_maxlocalplayers_privatematch"))
	Engine.SessionModeSetPrivate(false)
	Engine.SessionModeSetOnlineGame(true)
	Engine.Exec(f21_arg0, "party_statechanged")
end
local function f0_local11__y_l_s_k_l_s(f22_arg0)
	if CoD.isMultiplayer then
		f0_local7_R_u_w_z_z_s_(f22_arg0, UIExpression.DvarInt(f22_arg0, "party_maxplayers_partylobby"), UIExpression.DvarInt(f22_arg0, "party_maxlocalplayers_playermatch"))
	else
		f0_local7_R_u_w_z_z_s_(f22_arg0, 4, 2)
	end
end
function CoD.StartMainLobby(f23_arg0)
	Engine.ExecNow(f23_arg0, "setclientbeingusedandprimary")
	f0_local11__y_l_s_k_l_s(f23_arg0)
	Engine.SessionModeSetOnlineGame(true)
	if Engine.IsSignedInToDemonware(f23_arg0) == true and Engine.HasMPPrivileges(f23_arg0) == true then
		Engine.Exec(f23_arg0, "xstartprivateparty")
		Engine.Exec(f23_arg0, "party_statechanged")
	end
end
function CoD.EndLobby(f24_arg0)
	Engine.ExecNow(f24_arg0, "xstopallparties")
	CoD.resetGameModes()
end
