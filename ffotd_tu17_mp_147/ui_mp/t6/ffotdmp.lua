if CoD.isXbox then
	CoD.Popup.CONNECTINGDW_MAX_WAIT_TIME = 60000
end
EnableGlobals()
MOTD_NA_Only = function (f1_arg0)
	if CoD.isPS3 == false then
		return false
	end
	local f1_local0 = "BLUS31011"
	local f1_local1 = Dvar.com_sku:get()
	if f1_local1 == f1_local0 then
		return true
	end
	return false
end
MOTD_ROW_Only = function (f2_arg0)
	if CoD.isPS3 == false then
		return false
	end
	local f2_local0 = {
		"BLES01717",
		"BLES01718",
		"BLES01719",
		"BLES01720",
		"BLUS31141",
		"BLUS31140",
		"BLJM60548",
		"BLJM60549",
		"NPUB31054",
		"NPUB31056",
		"NPUB31055",
		"NPEB01205",
		"NPEB01206",
		"NPEB01207",
		"NPEB01204"
	}
	local f2_local1 = Dvar.com_sku:get()
	if f2_local0[f2_local1] then
		return true
	end
	return false
end
MOTD_SeasonPassholder = function (f3_arg0)
	local f3_local0 = Engine.IsContentAvailableByPakName("seasonpass")
	if f3_local0 then
		return true
	end
	return false
end
MOTD_NA_SeasonPassholder = function (f4_arg0)
	local f4_local0 = MOTD_SeasonPassholder(f4_arg0)
	local f4_local1 = MOTD_NA_Only(f4_arg0)
	if f4_local0 and f4_local1 then
		return true
	end
	return false
end
MOTD_ROW_SeasonPassholder = function (f5_arg0)
	local f5_local0 = MOTD_SeasonPassholder(f5_arg0)
	local f5_local1 = MOTD_ROW_Only(f5_arg0)
	if f5_local0 and f5_local1 then
		return true
	end
	return false
end
DisableGlobals()
