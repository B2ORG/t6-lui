require("T6.ScrollingVerticalList")
require("T6.ServerListButton")
CoD.ServerList = {}
CoD.ServerList.ColumnWidth = {}
CoD.ServerList.ColumnWidth[1] = 250
CoD.ServerList.ColumnWidth[2] = 200
CoD.ServerList.ColumnWidth[3] = 100
CoD.ServerList.ColumnWidth[4] = 200
CoD.ServerList.ColumnWidth[5] = 93
CoD.ServerList.RowHeight = CoD.CoD9Button.Height
CoD.ServerList.ColumnSpacing = 5
local function f0_local0__m_v_r_x_g_Z(f1_arg0, f1_arg1)
	CoD.SwitchToSystemLinkGame(f1_arg1.controller)
	Engine.ServerListJoinServer(f1_arg1.controller, f1_arg0.serverIndex)
end
local function f0_local1__F_w_v_d_a_g_l(f2_arg0, f2_arg1)
	Engine.PlaySound("cac_grid_equip_item")
	Engine.ServerListRefreshServers(f2_arg1.controller)
end
local function f0_local2__j_n_b_a_9_u_m(f3_arg0, f3_arg1)
	return string.lower(f3_arg0.hostname) < string.lower(f3_arg1.hostname)
end
local function f0_local3__u_z_l_a_n_s_q(f4_arg0)
	f4_arg0.verticalList:removeAllChildren()
	local f4_local0 = Engine.ServerListGetServers()
	if f4_local0 == nil or #f4_local0 == 0 then
		DebugPrint("No available servers.")
		return
	end
	table.sort(f4_local0, f0_local2__j_n_b_a_9_u_m)
	local f4_local1 = 0
	for f4_local5, f4_local6 in ipairs(f4_local0) do
		if CoD.isZombie == true then
			if f4_local6.isInGame ~= "1" then
				local f4_local7 = CoD.ServerListButton.new(f4_local5, f4_local6, {
					left = 0,
					top = 0,
					right = 0,
					bottom = CoD.ServerList.RowHeight,
					leftAnchor = true,
					topAnchor = true,
					rightAnchor = true,
					bottomAnchor = false,
					spacing = CoD.ServerList.ColumnSpacing
				})
				f4_local7:registerEventHandler("button_action", f0_local0__m_v_r_x_g_Z)
				f4_arg0:addElementToList(f4_local7)
				if f4_local1 == 0 then
					f4_local1 = f4_local5
				end
				if f4_local5 == f4_local1 and CoD.useController then
					f4_local7:processEvent({
						name = "gain_focus"
					})
				end
			end
		else
			local f4_local7 = CoD.ServerListButton.new(f4_local5, f4_local6, {
				left = 0,
				top = 0,
				right = 0,
				bottom = CoD.ServerList.RowHeight,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				spacing = CoD.ServerList.ColumnSpacing
			})
			f4_local7:registerEventHandler("button_action", f0_local0__m_v_r_x_g_Z)
			f4_arg0:addElementToList(f4_local7)
			if f4_local5 == 1 and CoD.useController then
				f4_local7:processEvent({
					name = "gain_focus"
				})
			end
		end
	end
end
function CoD.ServerList.new(f5_arg0)
	local f5_local0 = CoD.ScrollingVerticalList.new(f5_arg0)
	f5_local0.id = "ServerList"
	f5_local0:registerEventHandler("server_list_refresh", f0_local3__u_z_l_a_n_s_q)
	f5_local0:registerEventHandler("button_prompt_refresh", f0_local1__F_w_v_d_a_g_l)
	f0_local3__u_z_l_a_n_s_q(f5_local0)
	return f5_local0
end
