require("T6.CoD9Button")
require("T6.MFPopup")
require("T6.Leaderboard")
require("T6.Menus.ClanTag")
if CoD.isZombie == false then
	require("T6.Menus.CombatRecord")
end
CoD.PlayercardPopup = {}
local f0_local0
local f0_local1
CoD.PlayercardPopup.Open = function (f1_arg0, f1_arg1)
	local f1_local0 = CoD.MFPopup.new(f1_arg0, nil, nil, Engine.Localize("MENU_BARRACKS_CAPS"))
	f1_local0:registerEventHandler("button_prompt_back", CoD.PlayercardPopup.buttonPressedBack)
	f1_local0.parent = f1_arg0
	f0_local0(f1_local0, f1_arg1)
	f1_local0:openPopup(nil, true)
end
local function f0_local2_8_q_i_a_p_z_t(f2_arg0)
	local f2_local0 = f2_arg0.panelManager
	f2_local0:closePanel("buttonPanel")
	f2_local0:closePanel("emblemDisplay")
	f2_local0:closePanel("xpBarPanel")
end
CoD.PlayercardPopup.Close = function (f3_arg0)
	f0_local2_8_q_i_a_p_z_t(f3_arg0)
	f3_arg0:closePopup(nil, true, nil, true)
	Engine.PartyHostClearUIState()
end
function CoD.PlayercardPopup.buttonOpenLeaderboard(f4_arg0, f4_arg1)
end
f0_local0 = function (f5_arg0, f5_arg1)
	local f5_local0 = f5_arg0.panelManager
	f5_arg0:addSelectButton()
	f5_arg0:addBackButton()
	local f5_local1 = f5_local0:createPanel("buttonPanel")
	f5_arg0.leftPane = f5_local1
	CoD.MFSlidePanelManager.AddPanelElements(f5_local1)
	local f5_local2 = CoD.ButtonList.new({
		left = CoD.CoD9Button.Height,
		top = CoD.CoD9Button.Height,
		right = CoD.ButtonList.DefaultWidth,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true
	})
	f5_local1:addElement(f5_local2)
	f5_local1.buttonList = f5_local2
	f5_local2:addSpacer(CoD.CoD9Button.Height)
	f5_local1.buttons = {}
	local f5_local3 = f5_local1.buttons
	local f5_local4 = f5_local2:addButton(Engine.Localize("MENU_EMBLEM_EDITOR_CAPS"))
	CoD.SetupButtonLock(f5_local4, f5_arg1, "FEATURE_EMBLEM", "MPUI_EMBLEM_EDITOR_DESC")
	f5_local3.editPlayercard = f5_local4
	local f5_local5 = f5_local2:addButton(Engine.Localize("MPUI_CLAN_TAG_CAPS"))
	f5_local5.playercardMenu = f5_arg0
	CoD.SetupButtonLock(f5_local5, f5_arg1, "FEATURE_CLAN_TAG", "MPUI_CLAN_TAG_DESC", PlayercardPopup_ButtonPressed_ClanTag)
	f5_local3.clanTag = f5_local5
	f5_local2:addSpacer(CoD.CoD9Button.Height / 2)
	local f5_local6 = f5_local2:addButton(Engine.Localize("MENU_CHALLENGES_CAPS"), Engine.Localize("MPUI_CHALLENGES_DESC"))
	CoD.SetupButtonLock(f5_local6, f5_arg1, "FEATURE_CHALLENGES", "MPUI_CHALLENGES_DESC")
	f5_local3.challenges = f5_local6
	local f5_local7 = f5_local2:addButton(Engine.Localize("MENU_COMBAT_RECORD_CAPS"))
	f5_local7.playercardMenu = f5_arg0
	CoD.SetupButtonLock(f5_local7, f5_arg1, "FEATURE_COMBAT_RECORD", "MPUI_COMBAT_RECORD_DESC", PlayercardPopup_ButtonPressed_CombatRecord)
	f5_local3.combatRecord = f5_local7
	local f5_local8 = f5_local2:addButton(Engine.Localize("MPUI_LEADERBOARDS_CAPS"), Engine.Localize("MPUI_LEADERBOARDS_DESC"))
	f5_local3.leaderboards = f5_local8
	f5_local8:registerEventHandler("button_action", CoD.PlayercardPopup.buttonOpenLeaderboard)
	f5_local8.parent = f5_arg0
	f5_local2:addSpacer(CoD.CoD9Button.Height / 2)
	local f5_local9 = f5_local2:addButton(Engine.Localize("MENU_FILESHARE_MYSHARE_CAPS"), Engine.Localize("MPUI_FILE_SHARE_DESC"))
	f5_local3.fileShare = f5_local9
	local f5_local10 = f5_local2:addButton(Engine.Localize("MENU_FILESHARE_MYRECENTGAMES_CAPS"), Engine.Localize("MPUI_MY_RECENT_GAMES_DESC"))
	f5_local3.recentGames = f5_local10
	local f5_local11 = f5_local2:addButton(Engine.Localize("MENU_FILESHARE_COMMUNITY_CAPS"), Engine.Localize("MPUI_COMMUNITY_DESC"))
	f5_local3.community = f5_local11
	f5_local2:addSpacer(CoD.CoD9Button.Height / 2)
	local f5_local12 = UIExpression.GetStatByName(f5_arg1, "HASPRESTIGED")
	if CoD.PrestigeFinish(f5_arg1) == false and CoD.PrestigeAvail(f5_arg1) == true then
		local f5_local13 = f5_local2:addButton(Engine.Localize("MPUI_PRESTIGE_MODE_CAPS"), Engine.Localize("MPUI_PRESTIGE_MODE_DESC"))
		if tonumber(f5_local12) == 0 then
			f5_local13:showNewIcon()
		end
		f5_local3.prestige = f5_local13
	elseif CoD.PrestigeFinish(f5_arg1) == false and CoD.PrestigeAvail(f5_arg1) == false then
		local f5_local13 = f5_local2:addButton(Engine.Localize("MPUI_PRESTIGE_MODE_CAPS"), Engine.Localize("MPUI_DESC_PRESTIGE2"))
		f5_local13:lock()
		f5_local3.prestige = f5_local13
	else
		f5_local2:addSpacer(CoD.CoD9Button.Height)
	end
	f5_local2:addSpacer(CoD.CoD9Button.Height / 2)
	local f5_local13 = f5_local0:createPanel("emblemDisplay", "right")
	local f5_local14 = 300
	local f5_local15 = 300
	local f5_local16 = LUI.UIImage.new({
		left = -f5_local14 / 2,
		top = -(f5_local15 / 2) - 50,
		right = f5_local14 / 2,
		bottom = f5_local15 / 2 - 50,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		material = RegisterMaterial("white"),
		alpha = 0.25
	})
	f5_local13:addElement(f5_local16)
	f5_local13.emblem = f5_local16
	local f5_local17 = f5_local0:createPanel("xpBarPanel", "bottom")
	if CoD.CanRankUp(f5_arg1) == true then
		local f5_local18 = 2
		local f5_local19 = 7
		local f5_local20 = 3
		local f5_local21 = UIExpression.GetDStat(f5_arg1, "PlayerStatsList", "RANK", "StatValue")
		local f5_local22 = UIExpression.GetDStat(f5_arg1, "PlayerStatsList", "PLEVEL", "StatValue")
		local f5_local23 = UIExpression.GetDStat(f5_arg1, "PlayerStatsList", "RANKXP", "StatValue")
		local f5_local24 = UIExpression.TableLookup(f5_arg1, CoD.rankTable, 0, f5_local21, f5_local18)
		local f5_local25 = UIExpression.TableLookup(f5_arg1, CoD.rankTable, 0, f5_local21, f5_local19)
		local f5_local26 = UIExpression.TableLookup(f5_arg1, CoD.rankTable, 0, f5_local21, f5_local20)
		local f5_local27 = UIExpression.LocString(f5_arg1, "MPUI_AAR_XP_NEEDED_CAPS", f5_local25 - f5_local23)
		local f5_local28 = UIExpression.TableLookup(f5_arg1, CoD.rankTable, 0, f5_local21 + 1, 14)
		local f5_local29 = {
			r = 0.42,
			g = 0.9,
			b = 0.46,
			a = 0.5
		}
		local f5_local30 = 600
		local f5_local31 = 20
		local f5_local32 = (f5_local23 - f5_local24) / f5_local26 * f5_local30
		local f5_local33 = LUI.UIElement.new({
			left = 0,
			top = -(CoD.CoD9Button.Height * 3),
			right = 0,
			bottom = -CoD.CoD9Button.Height,
			leftAnchor = true,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = true
		})
		f5_local17:addElement(f5_local33)
		f5_local17.xpBarBG = LUI.UIImage.new({
			left = -f5_local30 / 2,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = f5_local30 / 2,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			material = RegisterMaterial("white"),
			alpha = 0.3,
			red = 0,
			green = 0,
			blue = 0
		})
		f5_local33:addElement(f5_local17.xpBarBG)
		f5_local17.xpBarShadow = LUI.UIImage.new({
			left = -f5_local30 / 2,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = f5_local30 / 2,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			material = RegisterMaterial("menu_mp_bar_shadow"),
			alpha = 0.2,
			red = 1,
			green = 1,
			blue = 1
		})
		f5_local33:addElement(f5_local17.xpBarShadow)
		f5_local17.xpBar = LUI.UIImage.new({
			left = -f5_local30 / 2,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = -f5_local30 / 2 + f5_local32,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			material = RegisterMaterial("menu_mp_combatrecord_bar"),
			alpha = 0.4,
			red = f5_local29.r,
			green = f5_local29.g,
			blue = f5_local29.b
		})
		f5_local33:addElement(f5_local17.xpBar)
		f5_local17.xpBarArrow = LUI.UIImage.new({
			left = -f5_local30 / 2 + f5_local32 - 10,
			top = f5_local31 / 2,
			bottom = f5_local31 / 2 + 20,
			right = -f5_local30 / 2 + f5_local32 + 10,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			material = RegisterMaterial("ui_arrow_right"),
			alpha = f5_local29.a,
			red = f5_local29.r,
			green = f5_local29.g,
			blue = f5_local29.b,
			zRot = 90
		})
		f5_local33:addElement(f5_local17.xpBarArrow)
		f5_local17.nextLevelText = LUI.UIText.new({
			left = -f5_local30 / 2 - 100,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = -f5_local30 / 2,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 1,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false
		})
		f5_local17.nextLevelText:setText(Engine.Localize("MPUI_NEXT_LEVEL_CAPS"))
		f5_local33:addElement(f5_local17.nextLevelText)
		f5_local17.xpNeededToLevelUpText = LUI.UIText.new({
			left = -f5_local30 / 2 + 150,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = -f5_local30 / 2,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 1,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false
		})
		f5_local17.xpNeededToLevelUpText:setText(f5_local27)
		f5_local33:addElement(f5_local17.xpNeededToLevelUpText)
		f5_local17.nextLevelText = LUI.UIText.new({
			left = f5_local30 / 2 + 30,
			top = -f5_local31 / 2,
			bottom = f5_local31 / 2,
			right = f5_local30 / 2,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 1,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false
		})
		if CoD.PrestigeNext(f5_arg1) == true then
			f5_local17.nextLevelText:setText(CoD.PrestigeNextLevelText(f5_arg1))
		else
			f5_local17.nextLevelText:setText(f5_local28)
		end
		f5_local33:addElement(f5_local17.nextLevelText)
		local f5_local34 = 30
		local f5_local35 = 30
		local f5_local36
		if CoD.PrestigeNext(f5_arg1) == true then
			f5_local36 = UIExpression.TableLookup(f5_arg1, CoD.rankIconTable, 0, 0, f5_local22 + 2)
		else
			f5_local36 = UIExpression.TableLookup(f5_arg1, CoD.rankIconTable, 0, f5_local21 + 1, f5_local22 + 1)
		end
		f5_local17.nextLevelIcon = LUI.UIImage.new({
			left = f5_local30 / 2 + 30,
			top = -f5_local35 / 2,
			bottom = f5_local35 / 2,
			right = f5_local30 / 2 + 30 + f5_local34,
			material = RegisterMaterial(f5_local36),
			alpha = 1,
			leftAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			rightAnchor = false
		})
		f5_local33:addElement(f5_local17.nextLevelIcon)
	end
	f5_local0:openPanel("buttonPanel", nil, nil, nil, 0)
	f5_local0:openPanel("emblemDisplay", nil, nil, nil, 0)
	f5_local0:openPanel("xpBarPanel", nil, nil, nil, 0)
	if CoD.useController and not f5_arg0.leftPane:restoreState() then
		f5_arg0.leftPane.buttons.editPlayercard:processEvent({
			name = "gain_focus"
		})
	end
end
CoD.PlayercardPopup.buttonPressedBack = function (f6_arg0, f6_arg1)
	f6_arg0.leftPane:saveState()
	f0_local2_8_q_i_a_p_z_t(f6_arg0)
	f6_arg0:closePopup(nil, true)
	Engine.PartyHostClearUIState()
end
PlayercardPopup_ButtonPressed_ClanTag = function (f7_arg0, f7_arg1)
	CoD.ClanTagPopup.Open(f7_arg0.playercardMenu, f7_arg1.controller)
end
PlayercardPopup_ButtonPressed_CombatRecord = function (f8_arg0, f8_arg1)
	CoD.CombatRecordPopup.Open(f8_arg0.playercardMenu, f8_arg1.controller)
end
