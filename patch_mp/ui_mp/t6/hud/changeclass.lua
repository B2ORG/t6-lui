require("T6.HUD.InGameMenus")
require("T6.Menus.CACUtility")
require("T6.SplitscreenClassPreview")
CoD.ChangeClass = {}
CoD.ChangeClass.Width = 840
CoD.ChangeClass.Height = 600
function CoD.ChangeClass.IsOnlineGame()
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false and UIExpression.SessionMode_IsSystemlinkGame() == 0 then
		return true
	else
		return false
	end
end
function CoD.ChangeClass.SetProfileLoadoutChoice(f2_arg0, f2_arg1)
	local f2_local0 = "lastLoadoutSystemlink"
	if CoD.ChangeClass.IsOnlineGame() == true then
		if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
			f2_local0 = "lastLoadoutLeague"
		else
			f2_local0 = "lastLoadoutOnline"
		end
	end
	Engine.SetProfileVar(f2_arg0, f2_local0, f2_arg1)
	Engine.CommitProfileChanges(f2_arg0)
end
function CoD.ChangeClass.GetProfileLoadoutChoice(f3_arg0)
	local f3_local0 = "lastLoadoutSystemlink"
	if CoD.ChangeClass.IsOnlineGame() == true then
		if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
			f3_local0 = "lastLoadoutLeague"
		else
			f3_local0 = "lastLoadoutOnline"
		end
	end
	return Engine.GetProfileVarInt(f3_arg0, f3_local0)
end
function CoD.ChangeClass.Button_RowGainFocus(f4_arg0, f4_arg1)
	CoD.CoD9Button.GainFocus(f4_arg0, f4_arg1)
	f4_arg0:dispatchEventToParent({
		name = "row_gain_focus",
		button = f4_arg0
	})
end
function CoD.ChangeClass.RowGainFocus(f5_arg0, f5_arg1)
	if f5_arg1.button.disabled == nil then
		f5_arg0.classPreview:update(f5_arg1.button.controller, f5_arg1.button.classIndex, f5_arg1.button.className)
	else
		f5_arg0.informationPane:animateToState("hide", 0)
	end
end
function CoD.ChangeClass.Button_RowLoseFocus(f6_arg0, f6_arg1)
	CoD.CoD9Button.LoseFocus(f6_arg0, f6_arg1)
end
function CoD.ChangeClass.CheckFocus(f7_arg0)
	if f7_arg0.buttonList:getFirstChild() then
		local f7_local0 = f7_arg0.buttonList:getFirstChild():getFirstInFocus()
		if not f7_local0 then
			f7_arg0.buttonList:processEvent({
				name = "gain_focus"
			})
		end
	end
end
function CoD.ChangeClass.AddButton(f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7)
	local f8_local0 = f8_arg0.buttonList:addButton(f8_arg2)
	f8_local0.classIndex = f8_arg6
	f8_local0.className = f8_arg5
	f8_local0.controller = f8_arg1
	f8_local0:setActionEventName(f8_arg3)
	f8_local0:registerEventHandler("gain_focus", CoD.ChangeClass.Button_RowGainFocus)
	f8_local0:registerEventHandler("lose_focus", CoD.ChangeClass.Button_RowLoseFocus)
	if f8_arg5 then
		f8_arg6 = Engine.GetClassIndexFromName(f8_arg5)
	else
		local f8_local1 = Engine.GetCustomClass(f8_arg1, f8_arg6)
		if f8_local1.allocationSpent > Engine.GetMaxAllocation(f8_arg1) then
			f8_arg4 = true
		end
	end
	local f8_local1 = Engine.GetCustomClass(f8_arg1, f8_arg6)
	local f8_local2 = f8_local1.primary
	local f8_local3 = f8_local1.secondary
	if f8_local2 and not Engine.HasDLCForItem(f8_arg1, f8_local2) or f8_local3 and not Engine.HasDLCForItem(f8_arg1, f8_local3) then
		f8_arg4 = true
	end
	if f8_arg4 == true then
		f8_local0:disable()
		f8_local0:lock()
		f8_local0.lockImage:setLeftRight(true, false, -CoD.CoD9Button.Height, -6)
		f8_local0:makeNotFocusable()
	elseif f8_arg7 == f8_arg6 then
		f8_local0:processEvent({
			name = "gain_focus"
		})
	end
end
function CoD.ChangeClass.CustomClassText(f9_arg0, f9_arg1)
	return CoD.CACUtility.GetLoadoutNameFromIndex(f9_arg1, f9_arg0):get()
end
function CoD.ChangeClass.SendMenuResponseCustomClassSelected(f10_arg0, f10_arg1)
	f10_arg0:saveState()
	f10_arg0:goBack(f10_arg1.controller)
	local f10_local0
	if f10_arg1.button.className ~= nil then
		Engine.SendMenuResponse(f10_arg1.button.controller, "changeclass", f10_arg1.button.className)
		f10_local0 = Engine.GetClassIndexFromName(f10_arg1.button.className)
	else
		Engine.SendMenuResponse(f10_arg1.button.controller, "changeclass", "custom" .. f10_arg1.button.classIndex)
		f10_local0 = f10_arg1.button.classIndex
	end
	CoD.ChangeClass.SetProfileLoadoutChoice(controller, f10_local0)
	HUD_IngameMenuClosed()
	local f10_local1 = LUI.roots.UIRootDrc
	if f10_local1 and f10_local1.drcChangeClassOpen and f10_arg1.controller == f10_local1.controller then
		f10_local1:processEvent({
			name = "press_view_panel_button",
			buttonName = "change_class"
		})
		local f10_local2 = Engine.GetCustomClass(f10_arg1.controller, f10_local0)
		local f10_local3 = UIExpression.GetItemImage(nil, f10_local2.primary)
		f10_local1:processEvent({
			name = "change_class_button_material",
			material = f10_local3
		})
	end
	Engine.StreamSetCustomClass(f10_arg1.controller, f10_arg1.button.classIndex)
end
local function f0_local0__7_a_3_h_a_A_S(f11_arg0, f11_arg1)
	return UIExpression.IsItemLocked(f11_arg0, UIExpression.GetItemIndex(f11_arg0, f11_arg1)) == 1 and CoD.ChangeClass.IsOnlineGame() == true
end
local function f0_local1__P_h_o_a_B_q_c(f12_arg0)
	return f0_local0__7_a_3_h_a_A_S(f12_arg0, "FEATURE_CREATE_A_CLASS") or Engine.GetGametypeSetting("disableCAC") == 1
end
function CoD.ChangeClass.AddPrestigeClassButtons(f13_arg0, f13_arg1, f13_arg2)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) == true then
		return
	end
	local f13_local0 = f0_local1__P_h_o_a_B_q_c(f13_arg1) == false
	local f13_local1 = Engine.GetCustomClassCount(f13_arg1)
	if f13_local1 == nil then
		return
	end
	for f13_local5 = 5, 9 do
		if f13_local0 and CoD.ChangeClass.IsOnlineGame() == true and f13_local5 < f13_local1 then
			CoD.ChangeClass.AddButton(f13_arg0, f13_arg1, CoD.CACUtility.GetLoadoutNameFromIndex(f13_arg1, f13_local5):get(), "sendMenuResponse_CustomClassSelected", nil, nil, f13_local5, f13_arg2)
		end
	end
end
function CoD.ChangeClass.AddCustomClassButtons(f14_arg0, f14_arg1, f14_arg2)
	local f14_local0 = f0_local1__P_h_o_a_B_q_c(f14_arg1)
	for f14_local4 = 0, 4 do
		CoD.ChangeClass.AddButton(f14_arg0, f14_arg1, CoD.ChangeClass.CustomClassText(f14_local4, f14_arg1), "sendMenuResponse_CustomClassSelected", f14_local0, nil, f14_local4, f14_arg2)
	end
	f14_arg0.buttonList:addSpacer(CoD.CoD9Button.Height / 2)
end
function CoD.ChangeClass.IsDefaultClassButtonDisabled(f15_arg0, f15_arg1)
	local f15_local0 = Engine.GetCustomClassCount(f15_arg0)
	if f15_local0 == nil then
		return false
	end
	if CoD.ChangeClass.IsOnlineGame() == true and not Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) and not f0_local1__P_h_o_a_B_q_c(f15_arg0) and f15_arg1 < f15_local0 then
		return true
	else
		return false
	end
end
function CoD.ChangeClass.AddDefaultClassButtons(f16_arg0, f16_arg1, f16_arg2)
	local f16_local0 = Engine.GetClientNum(f16_arg1)
	local f16_local1 = CoD.TEAM_FREE
	if Engine.GetGametypeSetting("teamCount") >= 2 then
		f16_local1 = Engine.GetTeamID(f16_arg1, f16_local0)
	end
	CoD.CACUtility.SetGametypeSettingsCACRoot(f16_arg0:getOwner(), f16_local1)
	local f16_local2 = CoD.CACUtility.GetLoadoutNames(f16_arg0:getOwner())
	if not CoD.ChangeClass.IsDefaultClassButtonDisabled(f16_arg1, 5) then
		CoD.ChangeClass.AddButton(f16_arg0, f16_arg1, Engine.Localize(f16_local2[0]:get()), "sendMenuResponse_CustomClassSelected", nil, "class_smg", 10, f16_arg2)
	end
	if not CoD.ChangeClass.IsDefaultClassButtonDisabled(f16_arg1, 6) then
		CoD.ChangeClass.AddButton(f16_arg0, f16_arg1, Engine.Localize(f16_local2[1]:get()), "sendMenuResponse_CustomClassSelected", nil, "class_cqb", 11, f16_arg2)
	end
	if not CoD.ChangeClass.IsDefaultClassButtonDisabled(f16_arg1, 7) then
		CoD.ChangeClass.AddButton(f16_arg0, f16_arg1, Engine.Localize(f16_local2[2]:get()), "sendMenuResponse_CustomClassSelected", nil, "class_assault", 12, f16_arg2)
	end
	if not CoD.ChangeClass.IsDefaultClassButtonDisabled(f16_arg1, 8) then
		CoD.ChangeClass.AddButton(f16_arg0, f16_arg1, Engine.Localize(f16_local2[3]:get()), "sendMenuResponse_CustomClassSelected", f0_local0__7_a_3_h_a_A_S(f16_arg1, "FEATURE_CLOSEASSAULT"), "class_lmg", 13, f16_arg2)
	end
	if not CoD.ChangeClass.IsDefaultClassButtonDisabled(f16_arg1, 9) then
		CoD.ChangeClass.AddButton(f16_arg0, f16_arg1, Engine.Localize(f16_local2[4]:get()), "sendMenuResponse_CustomClassSelected", f0_local0__7_a_3_h_a_A_S(f16_arg1, "FEATURE_SNIPER"), "class_sniper", 14, f16_arg2)
	end
	CoD.CACUtility.SetDefaultCACRoot(f16_arg0:getOwner())
end
function CoD.ChangeClass.PrepareButtonList(f17_arg0, f17_arg1)
	local f17_local0 = CoD.SplitscreenScaler.new(nil, 1.45)
	f17_local0:setLeftRight(true, false, 0, 0)
	f17_local0:setTopBottom(true, false, 0, 0)
	f17_arg1:addElement(f17_local0)
	local f17_local1 = 0
	if UIExpression.IsInGame() == 1 and Engine.IsSplitscreen() == true then
		f17_local1 = CoD.Menu.SplitscreenSideOffset
	end
	f17_arg1.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f17_local1,
		right = f17_local1 + 250,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.Menu.TitleHeight,
		bottom = CoD.Menu.TitleHeight + 720
	})
	f17_local0:addElement(f17_arg1.buttonList)
	if not Engine.IsSplitscreen() and (Engine.SessionModeIsMode(CoD.SESSIONMODE_ONLINE) or Engine.SessionModeIsMode(CoD.SESSIONMODE_PRIVATE)) then
		local f17_local2 = Engine.GetNumberOfClassSetsOwned(f17_arg0)
		if f17_local2 and f17_local2 > 0 then
			local f17_local3 = LUI.UIText.new()
			f17_local3:setLeftRight(true, false, 0, 0)
			f17_local3:setTopBottom(true, false, 0, CoD.textSize.Condensed)
			f17_local3:setFont(CoD.fonts.Condensed)
			f17_arg1.buttonList:addElement(f17_local3)
			local f17_local4 = Engine.GetCurrentClassSetIndex(f17_arg0)
			local f17_local5 = Engine.GetClassSetName(f17_arg0, f17_local4)
			f17_local3:setText(f17_local5)
			f17_arg1.buttonList:addSpacer(CoD.CoD9Button.Height / 2)
		end
	end
	local f17_local2 = CoD.ChangeClass.GetProfileLoadoutChoice(f17_arg0)
	CoD.ChangeClass.AddCustomClassButtons(f17_arg1, f17_arg0, f17_local2)
	if not Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) then
		CoD.ChangeClass.AddPrestigeClassButtons(f17_arg1, f17_arg0, f17_local2)
	end
	CoD.ChangeClass.AddDefaultClassButtons(f17_arg1, f17_arg0, f17_local2)
	CoD.ChangeClass.CheckFocus(f17_arg1)
	LUI.UIVerticalList.UpdateNavigation(f17_arg1.buttonList)
end
function CoD.ChangeClass.TouchWeaponTextures(f18_arg0, f18_arg1)
	Engine.StreamTouchWeaponTextures(f18_arg0:getOwner())
end
LUI.createMenu.changeclass = function (f19_arg0)
	local f19_local0 = UIExpression.ToUpper(nil, Engine.Localize("MPUI_CHOOSE_CLASS_CAPS"))
	local f19_local1 = CoD.InGameMenu.New("changeclass", f19_arg0, f19_local0)
	local f19_local2 = 20
	if UIExpression.IsInGame() == 1 and Engine.IsSplitscreen() == true then
		f19_local1:sizeToSafeArea(f19_arg0)
		f19_local2 = 0
		f19_local1:updateTitleForSplitscreen()
		f19_local1:updateButtonPromptBarsForSplitscreen()
	end
	CoD.CACUtility.SetDefaultCACRoot(f19_arg0)
	f19_local1:setOwner(f19_arg0)
	f19_local1:addButtonPrompts()
	local f19_local3 = CoD.SplitscreenScaler.new(nil, 1.5)
	f19_local3:setLeftRight(false, true, 0, 0)
	f19_local3:setTopBottom(true, false, CoD.Menu.TitleHeight, 0)
	f19_local1:addElement(f19_local3)
	local f19_local4 = 0
	local f19_local5 = CoD.Menu.Width - CoD.ButtonList.DefaultWidth + 110 - f19_local2
	if Engine.IsSplitscreen() then
		f19_local4 = -CoD.Menu.SplitscreenSideOffset
		f19_local5 = CoD.Menu.Width - CoD.ButtonList.DefaultWidth * 1.5
		f19_local1.classPreview = CoD.SplitscreenClassPreview.New(f19_arg0, f19_local5)
	else
		f19_local1.classPreview = CoD.ClassPreview.New(f19_arg0, f19_local5)
	end
	f19_local1.classPreview:setLeftRight(false, true, f19_local4 - f19_local5, f19_local4)
	f19_local1.classPreview:setTopBottom(true, true, 0, 0)
	f19_local1.classPreview:setAlpha(1)
	f19_local3:addElement(f19_local1.classPreview)
	f19_local1:registerEventHandler("row_gain_focus", CoD.ChangeClass.RowGainFocus)
	f19_local1:registerEventHandler("sendMenuResponse_CustomClassSelected", CoD.ChangeClass.SendMenuResponseCustomClassSelected)
	f19_local1:registerEventHandler("changeclass_streamtextures", CoD.ChangeClass.TouchWeaponTextures)
	f19_local1:addElement(LUI.UITimer.new(50, "changeclass_streamtextures", false, f19_local1))
	CoD.ChangeClass.PrepareButtonList(f19_arg0, f19_local1)
	local f19_local6 = LUI.roots.UIRootDrc
	if f19_local6 and not f19_local6.drcChangeClassOpen and f19_local6.controller == f19_arg0 then
		f19_local6:processEvent({
			name = "press_view_panel_button",
			buttonName = "change_class"
		})
		f19_local6.initialOpenClass = true
	end
	return f19_local1
end
