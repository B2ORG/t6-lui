require("T6.ListBox")
require("T6.CoDBase")
CoD.Leaderboard = {}
CoD.Leaderboard.PADDING = 5
local f0_local0_E_z_a_a_d_u_n
function CoD.Leaderboard.CareerButtonData(f1_arg0, f1_arg1, f1_arg2, f1_arg3)
	local f1_local0 = f1_arg1 == f1_arg3:getTotalItems()
	local f1_local1
	if not f1_local0 or not f1_arg3.fakeEntry then
		f1_local1 = Engine.GetLeaderboardRow(f1_arg0, f1_arg1)
	end
	local f1_local2
	local f1_local3
	local f1_local4
	local f1_local5 = UIExpression.GetXUID(f1_arg0)
	if f1_local1 ~= nil then
		f1_local2 = f1_local1.lbrow[1]
		f1_local3 = f1_local1.lbrow[2]
		f1_local4 = f1_local1.lbrow[3]
	else
		f1_local2 = f1_arg1
		if f1_local0 then
			f1_local3 = UIExpression.GetSelfGamertag()
		else
			f1_local3 = "--"
		end
		f1_local4 = "--"
	end
	if f1_local1 == nil and f1_local0 or f1_local1 ~= nil and f1_local5 == f1_local1.lbrow.xuid and f1_local5 ~= f1_arg2.xuid then
		f1_arg2.name:setRGB(CoD.CareerOverviewMenu.Teal.r, CoD.CareerOverviewMenu.Teal.g, CoD.CareerOverviewMenu.Teal.b)
		f1_arg2.score:setRGB(CoD.CareerOverviewMenu.Teal.r, CoD.CareerOverviewMenu.Teal.g, CoD.CareerOverviewMenu.Teal.b)
		if f1_arg2.lbrank ~= nil then
			f1_arg2.lbrank:setRGB(CoD.CareerOverviewMenu.Teal.r, CoD.CareerOverviewMenu.Teal.g, CoD.CareerOverviewMenu.Teal.b)
		end
	end
	if f1_arg2.lbrank ~= nil then
		f1_arg2.lbrank:setText(f1_arg1)
	end
	if f1_arg2.name ~= nil then
		f1_arg2.name:setText(f1_local3)
	end
	if f1_arg2.score ~= nil then
		f1_arg2.score:setText(f1_local4)
	end
	f1_arg2.playerName = f1_local3
	if f1_local1 ~= nil then
		f1_arg2.xuid = f1_local1.lbrow.xuid
	else
		f1_arg2.xuid = f1_local5
	end
	if f1_arg2.xuid == f1_local5 then
		f1_arg2:getParent().clickable = false
	else
		f1_arg2:getParent().clickable = true
	end
	if f1_arg3.loaded == nil then
		f1_arg3.loaded = true
		f1_arg3.loadedXuid = f1_arg2.xuid
		if f1_arg3:getTotalItems() == 1 or f1_local5 ~= f1_arg2.xuid then
			f1_arg2:processEvent({
				name = "click"
			})
		end
	end
end
local function f0_local1_q_s_v_f_c_d_y(f2_arg0, f2_arg1)
	CoD.viewGamerCard(f2_arg1.controller, f2_arg0.playerName, f2_arg0.xuid, CoD.playerListType.platform)
end
function CoD.Leaderboard.ButtonGainFocus(f3_arg0, f3_arg1)
	f3_arg0.border:processEvent({
		name = "gain_focus"
	})
	if CoD.isXBOX or CoD.isPS3 or CoD.isPC then
		f3_arg0:registerEventHandler("view_gamer_card", f0_local1_q_s_v_f_c_d_y)
	end
end
function CoD.Leaderboard.ButtonLoseFocus(f4_arg0, f4_arg1)
	f4_arg0.border:processEvent({
		name = "lose_focus"
	})
	if CoD.isXBOX or CoD.isPS3 or CoD.isPC then
		f4_arg0:registerEventHandler("view_gamer_card", nil)
	end
end
function CoD.Leaderboard.ButtonClick(f5_arg0, f5_arg1)
	local f5_local0 = {}
	f5_local0.name = "leaderboard_button_action"
	f5_local0.button = {}
	f5_local0.button.xuid = f5_arg0.xuid
	f5_local0.button.playerName = f5_arg0.playerName
	local f5_local1 = UIExpression.GetXUID(controller)
	local f5_local2 = CoD.AARUtility.OtherPlayerStatColor
	if f5_local1 ~= f5_arg0.xuid then
		if f5_arg0.lbrank ~= nil then
			f5_arg0.lbrank:setRGB(f5_local2.r, f5_local2.g, f5_local2.b)
		end
		if f5_arg0.name ~= nil then
			f5_arg0.name:setRGB(f5_local2.r, f5_local2.g, f5_local2.b)
		end
		if f5_arg0.score ~= nil then
			f5_arg0.score:setRGB(f5_local2.r, f5_local2.g, f5_local2.b)
		end
	end
	if f5_arg0.listBoxButton ~= nil then
		f5_arg0.listBoxButton:dispatchEventToParent(f5_local0)
	else
		f5_arg0:dispatchEventToParent(f5_local0)
	end
end
function CoD.Leaderboard.ButtonUnclick(f6_arg0, f6_arg1)
	local f6_local0 = CoD.white
	local f6_local1 = UIExpression.GetXUID(controller)
	if f6_arg0.xuid == f6_local1 then
		f6_local0 = CoD.CareerOverviewMenu.Teal
	end
	if f6_arg0.lbrank ~= nil then
		f6_arg0.lbrank:setRGB(f6_local0.r, f6_local0.g, f6_local0.b)
	end
	if f6_arg0.name ~= nil then
		f6_arg0.name:setRGB(f6_local0.r, f6_local0.g, f6_local0.b)
	end
	if f6_arg0.score ~= nil then
		f6_arg0.score:setRGB(f6_local0.r, f6_local0.g, f6_local0.b)
	end
end
function CoD.Leaderboard.GetListBox(f7_arg0)
	if f7_arg0 ~= nil then
		return f7_arg0.listBox
	end
end
function f0_local0_E_z_a_a_d_u_n(f8_arg0)
	if f8_arg0 ~= nil then
		f8_arg0.minDelay = 110
	end
end
function CoD.Leaderboard.RepeaterSetup(f9_arg0)
	if f9_arg0.listBox ~= nil then
		f0_local0_E_z_a_a_d_u_n(f9_arg0.listBox.buttonRepeaterUp)
		f0_local0_E_z_a_a_d_u_n(f9_arg0.listBox.buttonRepeaterDown)
	end
end
