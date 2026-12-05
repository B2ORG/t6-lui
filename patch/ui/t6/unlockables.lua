CoD.Unlockables = {}
local f0_local0 = 16
local f0_local1 = 24
local f0_local2 = 29
local f0_local3 = 30
local f0_local4
local f0_local5
local f0_local6_g_u_p_a_5_w_k
local f0_local7_u_r_r_t_k_n_
local f0_local8_0_w_u_e_n_g_t
local f0_local9_A_t_m_v_z_l_
local f0_local10__N_f_a_T_c_i
local f0_local11__b_h_k_a_B_Z_o
local f0_local12__p_k_d_d_Z_c_b
local f0_local13__A_r_a_a_2_g
local f0_local14__9_Z_h_a_0_j_f
local f0_local15__W_h_b_v_n_w
local f0_local16__e_m_j_a_o_s_y
local f0_local17__X_j_e_a_r_j
local f0_local18__X_n_y_c_w_t_w
local f0_local19__h_p_d_s_g_j
function basen(f1_arg0, f1_arg1)
	f1_arg0 = math.floor(f1_arg0)
	if not f1_arg1 or f1_arg1 == 10 then
		return tostring(f1_arg0)
	end
	local f1_local0 = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	local f1_local1 = {}
	local f1_local2 = ""
	if f1_arg0 < 0 then
		f1_local2 = "-"
		f1_arg0 = -f1_arg0
	end
	repeat
		local f1_local3 = f1_arg0 % f1_arg1 + 1
		f1_arg0 = math.floor(f1_arg0 / f1_arg1)
		table.insert(f1_local1, 1, f1_local0:sub(f1_local3, f1_local3))
	until f1_arg0 == 0
	return f1_local2 .. table.concat(f1_local1, "")
end
function f0_local6_g_u_p_a_5_w_k(f2_arg0)
	if f0_local1 < f2_arg0 then
		DebugPrint("LUI WARNING: camoIndex of " .. f2_arg0 .. " is invalid since max supported camos is " .. f0_local1)
		return false
	end
	return true
end
function f0_local7_u_r_r_t_k_n_(f3_arg0)
	if f0_local3 < f3_arg0 then
		DebugPrint("LUI WARNING: attachmentIndex of " .. f3_arg0 .. " is invalid since max supported attachments is " .. f0_local3)
		return false
	end
	return true
end
function f0_local16__e_m_j_a_o_s_y(f4_arg0)
	Engine.SetProfileVar(controller, "ui_menuCamoUnlocks", tostring(f4_arg0))
	Engine.Exec(controller, "updategamerprofile")
end
function f0_local15__W_h_b_v_n_w()
	local f5_local0 = UIExpression.GetPrimaryController()
	return UIExpression.ProfileString(f5_local0, "ui_menuCamoUnlocks")
end
function f0_local19__h_p_d_s_g_j(f6_arg0)
	Engine.SetProfileVar(controller, "ui_menuAttachUnlocks", tostring(f6_arg0))
	Engine.Exec(controller, "updategamerprofile")
end
function f0_local18__X_n_y_c_w_t_w()
	local f7_local0 = UIExpression.GetPrimaryController()
	return UIExpression.ProfileString(f7_local0, "ui_menuAttachUnlocks")
end
function f0_local8_0_w_u_e_n_g_t(f8_arg0)
	return basen(tonumber(f8_arg0, 32), 2)
end
function f0_local9_A_t_m_v_z_l_(f9_arg0)
	return basen(tonumber(f9_arg0, 2), 32)
end
function f0_local10__N_f_a_T_c_i()
	if f0_local4 == nil then
		local f10_local0 = f0_local8_0_w_u_e_n_g_t(f0_local15__W_h_b_v_n_w())
		f0_local4 = {}
		for f10_local4 = 1, string.len(f10_local0) do
			f0_local4[f10_local4] = tonumber(string.sub(f10_local0, -f10_local4, -f10_local4))
		end
		for f10_local4 = 1, 24 do
			if f0_local4[f10_local4] == nil then
				f0_local4[f10_local4] = 0
			end
		end
	end
	return f0_local4
end
function f0_local11__b_h_k_a_B_Z_o(f11_arg0)
	f0_local4 = f11_arg0
end
function f0_local14__9_Z_h_a_0_j_f()
	if f0_local4 ~= nil then
		f0_local16__e_m_j_a_o_s_y(f0_local9_A_t_m_v_z_l_(string.reverse(table.concat(f0_local4, ""))))
	end
	f0_local4 = nil
end
function f0_local12__p_k_d_d_Z_c_b()
	if f0_local5 == nil then
		local f13_local0 = f0_local18__X_n_y_c_w_t_w()
		local f13_local1 = f13_local0
		local f13_local2 = ""
		for f13_local6 = string.len(f13_local0), 5 do
			f13_local1 = 0 .. f13_local1
		end
		f13_local2 = f0_local8_0_w_u_e_n_g_t(string.sub(f13_local1, -3, -1))
		for f13_local6 = string.len(f13_local2), 14 do
			f13_local2 = 0 .. f13_local2
		end
		f13_local2 = f0_local8_0_w_u_e_n_g_t(string.sub(f13_local1, -6, -4)) .. f13_local2
		for f13_local6 = string.len(f13_local2), 29 do
			f13_local2 = 0 .. f13_local2
		end
		f0_local5 = {}
		for f13_local6 = 1, string.len(f13_local2) do
			f0_local5[f13_local6] = tonumber(string.sub(f13_local2, -f13_local6, -f13_local6))
		end
	end
	return f0_local5
end
function f0_local13__A_r_a_a_2_g(f14_arg0)
	f0_local5 = f14_arg0
end
function f0_local17__X_j_e_a_r_j()
	if f0_local5 ~= nil then
		local f15_local0 = string.reverse(table.concat(f0_local5, ""))
		local f15_local1 = f0_local9_A_t_m_v_z_l_(string.sub(f15_local0, -30, -16))
		f15_local1 = f15_local1 .. f0_local9_A_t_m_v_z_l_(string.sub(f15_local0, -15, -1))
		f0_local19__h_p_d_s_g_j(f15_local1)
	end
	f0_local5 = nil
end
function CoD.Unlockables.IsAttachmentUnlocked(f16_arg0, f16_arg1)
	local f16_local0 = UIExpression.GetPrimaryController()
	local f16_local1 = Engine.GetAttachmentName(f16_arg0, f16_arg1)
	local f16_local2 = tonumber(UIExpression.TableLookup(f16_local0, CoD.AARUtility.AttachmentTable, 3, f16_local1, 0))
	if not f0_local7_u_r_r_t_k_n_(f16_local2) then
		return false
	end
	local f16_local3 = f0_local12__p_k_d_d_Z_c_b()
	return f16_local3[f16_local2] == 1
end
function SetAttachmentUnlocked(f17_arg0, f17_arg1, f17_arg2)
	if not f0_local7_u_r_r_t_k_n_(f17_arg0) then
		return false
	end
	local f17_local0 = f0_local12__p_k_d_d_Z_c_b()
	if f17_arg1 then
		f17_local0[f17_arg0] = 1
	else
		f17_local0[f17_arg0] = 0
	end
	f0_local13__A_r_a_a_2_g(f17_local0)
	if f17_arg2 ~= nil and f17_arg2 then
		f0_local17__X_j_e_a_r_j()
	end
	return true
end
function CoD.Unlockables.SetAttachmentUnlocked(f18_arg0, f18_arg1, f18_arg2, f18_arg3)
	local f18_local0 = UIExpression.GetPrimaryController()
	local f18_local1 = Engine.GetAttachmentName(f18_arg0, f18_arg1)
	local f18_local2 = tonumber(UIExpression.TableLookup(f18_local0, CoD.AARUtility.AttachmentTable, 3, f18_local1, 0))
	return SetAttachmentUnlocked(f18_local2, f18_arg2, f18_arg3)
end
function CoD.Unlockables.IsCamoUnlocked(f19_arg0)
	if not f0_local6_g_u_p_a_5_w_k(f19_arg0) then
		return false
	end
	local f19_local0 = f0_local10__N_f_a_T_c_i()
	return f19_local0[f19_arg0] == 1
end
function CoD.Unlockables.SetCamoUnlocked(f20_arg0, f20_arg1, f20_arg2)
	if f20_arg0 == 0 then
		return true
	end
	if not f0_local6_g_u_p_a_5_w_k(f20_arg0) then
		return false
	end
	local f20_local0 = f0_local10__N_f_a_T_c_i()
	if f20_arg1 then
		f20_local0[f20_arg0] = 1
	else
		f20_local0[f20_arg0] = 0
	end
	f0_local11__b_h_k_a_B_Z_o(f20_local0)
	if f20_arg2 ~= nil and f20_arg2 then
		f0_local14__9_Z_h_a_0_j_f()
	end
	return true
end
function CoD.Unlockables.AddLevelUnlockables(f21_arg0, f21_arg1)
	if f21_arg1 == nil then
		f21_arg1 = true
	end
	local f21_local0 = Engine.GetNumWeaponOptions(CoD.CACUtility.weaponGroupNames.camo)
	local f21_local1 = UIExpression.GetPrimaryController()
	local f21_local2 = tonumber(UIExpression.TableLookup(f21_local1, CoD.AARUtility.LevelTable, 1, f21_arg0, 16, "1", 11))
	local f21_local3 = tonumber(UIExpression.TableLookup(f21_local1, CoD.AARUtility.LevelTable, 0, f21_local2, 11))
	if f21_local2 == -1 then
		f21_local3 = UIExpression.TableLookup(f21_local1, CoD.AARUtility.LevelTable, 1, f21_arg0, 2)
	end
	for f21_local7 = 1, f21_local0 do
		local f21_local8 = UIExpression.TableLookup(f21_local1, CoD.AARUtility.AttachmentTable, 0, f21_local7 .. "", 1, "camo", 13)
		local f21_local9 = tonumber(UIExpression.TableLookup(f21_local1, CoD.AARUtility.LevelTable, 2, f21_local8, 11))
		if f21_local2 == -1 and f21_local3 == f21_local8 then
			if tonumber(UIExpression.GetDStat(f21_local1, "PlayerCareerStats", "storypoints", "SO_" .. string.upper(f21_local3) .. "_SUCCESS")) > 0 then
				CoD.Unlockables.SetCamoUnlocked(f21_local7, f21_arg1, false)
			end
		elseif f21_local3 == f21_local9 then
			CoD.Unlockables.SetCamoUnlocked(f21_local7, f21_arg1, false)
		end
	end
	f0_local14__9_Z_h_a_0_j_f()
	for f21_local7 = 1, f0_local3 do
		local f21_local8 = UIExpression.TableLookup(f21_local1, CoD.AARUtility.AttachmentTable, 0, f21_local7 .. "", 2, "attachment", 3)
		local f21_local9 = UIExpression.TableLookup(f21_local1, CoD.AARUtility.AttachmentTable, 0, f21_local7 .. "", 2, "attachment", 13)
		local f21_local10 = tonumber(UIExpression.TableLookup(f21_local1, CoD.AARUtility.LevelTable, 2, f21_local9, 11))
		if f21_local2 == -1 and f21_local3 == f21_local9 then
			if tonumber(UIExpression.GetDStat(f21_local1, "PlayerCareerStats", "storypoints", "SO_" .. string.upper(f21_local3) .. "_SUCCESS")) > 0 then
				CoD.Unlockables.SetCamoUnlocked(f21_local7, f21_arg1, false)
			end
		elseif f21_local3 == f21_local10 then
			SetAttachmentUnlocked(f21_local7, f21_arg1, false)
		end
	end
	f0_local17__X_j_e_a_r_j()
end
function CoD.Unlockables.RollbackToLevel(f22_arg0)
	local f22_local0 = UIExpression.GetPrimaryController()
	local f22_local1 = {}
	local f22_local2 = UIExpression.GetDStat(f22_local0, "PlayerStatsList", "HIGHESTLEVELCOMPLETED", "statValue")
	local f22_local3 = tonumber(UIExpression.TableLookup(f22_local0, CoD.AARUtility.LevelTable, 1, f22_arg0, 0))
	for f22_local7 = f22_local3, f22_local2 do
		local f22_local8 = UIExpression.TableLookup(f22_local0, CoD.AARUtility.LevelTable, 0, f22_local7, 16, "1", 1)
		if f22_local8 ~= nil and f22_local8 ~= "" then
			CoD.Unlockables.AddLevelUnlockables(f22_local8, false)
		end
	end
end
function CoD.Unlockables.ClearLevelUnlockables()
	f0_local16__e_m_j_a_o_s_y("0")
	f0_local19__h_p_d_s_g_j("0")
	f0_local5 = nil
	f0_local4 = nil
	local f23_local0 = Engine.GetNumWeaponOptions(CoD.CACUtility.weaponGroupNames.camo)
	local f23_local1 = UIExpression.GetPrimaryController()
	for f23_local5 = 1, f23_local0 do
		local f23_local6 = UIExpression.TableLookup(f23_local1, CoD.AARUtility.AttachmentTable, 0, f23_local5 .. "", 1, "camo", 13)
		local f23_local7 = tonumber(UIExpression.TableLookup(f23_local1, CoD.AARUtility.LevelTable, 2, f23_local6, 11))
		if f23_local7 == "" or f23_local7 == nil then
			CoD.Unlockables.SetCamoUnlocked(f23_local5, true, false)
		end
	end
	for f23_local5 = 1, f0_local3 do
		local f23_local6 = UIExpression.TableLookup(f23_local1, CoD.AARUtility.AttachmentTable, 0, f23_local5 .. "", 2, "attachment", 13)
		local f23_local7 = tonumber(UIExpression.TableLookup(f23_local1, CoD.AARUtility.LevelTable, 2, f23_local6, 11))
		if f23_local6 == nil or f23_local6 == "" or f23_local7 == "" or f23_local7 == nil then
			SetAttachmentUnlocked(f23_local5, true, false)
		end
	end
	f0_local14__9_Z_h_a_0_j_f()
	f0_local17__X_j_e_a_r_j()
end
