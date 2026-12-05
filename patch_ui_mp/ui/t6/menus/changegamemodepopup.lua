require("T6.CategoryButton")
CoD.ChangeGameMode = {}
CoD.ChangeGameMode.Categories = {
	"standard",
	"party",
	"saved"
}
CoD.ChangeGameMode.CategoryIconNames = {
	"playlist_standard",
	"playlist_party",
	"playlist_party"
}
LUI.createMenu.ChangeGameMode = function (f1_arg0)
	local f1_local0 = CoD.Menu.New("ChangeGameMode")
	f1_local0:addTitle(Engine.Localize("MPUI_CHANGE_GAME_MODE_CAPS"))
	f1_local0:addLargePopupBackground()
	f1_local0.m_ownerController = f1_arg0
	f1_local0:addSelectButton()
	f1_local0:addBackButton()
	local f1_local1 = CoD.CoD9Button.Height
	local f1_local2 = (CoD.Menu.Width - f1_local1 * 2) / 3
	local f1_local3 = 0
	f1_local0.categoryContainer = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f1_local3,
		right = f1_local3 + f1_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.Menu.TitleHeight,
		bottom = 0,
		alpha = 1
	})
	f1_local0.categoryContainer:registerAnimationState("disabled", {
		alpha = 0.5
	})
	f1_local0:addElement(f1_local0.categoryContainer)
	f1_local0.categoryButtonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f1_local0.categoryButtonList.id = f1_local0.categoryButtonList.id .. ".CategoryButtonList"
	f1_local0.categoryContainer:addElement(f1_local0.categoryButtonList)
	f1_local3 = f1_local3 + f1_local2 - f1_local1
	f1_local0.gamemodeContainer = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f1_local3,
		right = f1_local3 + f1_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.Menu.TitleHeight,
		bottom = 0
	})
	f1_local0:addElement(f1_local0.gamemodeContainer)
	f1_local0.gameModeButtonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f1_local0.gameModeButtonList.id = f1_local0.gameModeButtonList.id .. ".gameModeButtonList"
	f1_local0.gamemodeContainer:addElement(f1_local0.gameModeButtonList)
	f1_local3 = f1_local3 + f1_local2
	if CoD.useMouse then
		f1_local0.gameModeButtonList:setHandleMouseButton(true)
		f1_local0.gameModeButtonList:registerEventHandler("leftmouseup_outside", CoD.MainMenu.FlyoutBack)
	end
	local f1_local4 = f1_local2 + f1_local1 * 2
	f1_local0.infoContainer = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = f1_local3,
		right = f1_local3 + f1_local4,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.Menu.TitleHeight,
		bottom = 0
	})
	f1_local0:addElement(f1_local0.infoContainer)
	local f1_local5 = f1_local4 - 100
	local f1_local6 = f1_local5
	local f1_local7 = 0
	f1_local0.infoContainer.icon = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f1_local5 / 2,
		right = f1_local5 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local7,
		bottom = f1_local7 + f1_local6,
		alpha = 0
	})
	f1_local0.infoContainer:addElement(f1_local0.infoContainer.icon)
	local f1_local8 = f1_local6 * 1.7
	f1_local0.infoContainer.infoWidth = f1_local8
	f1_local7 = f1_local7 + f1_local6 + 15
	f1_local0.infoContainer.titleElement = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f1_local8 / 2,
		right = f1_local8 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local7,
		bottom = f1_local7 + CoD.textSize.Big,
		font = CoD.fonts.Big,
		alignment = LUI.Alignment.Left
	})
	f1_local0.infoContainer.titleElement:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f1_local0.infoContainer:addElement(f1_local0.infoContainer.titleElement)
	f1_local7 = f1_local7 + CoD.textSize.Big + 5
	f1_local0.infoContainer.description = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f1_local8 / 2,
		right = f1_local8 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f1_local7,
		bottom = f1_local7 + CoD.textSize.Default,
		font = CoD.fonts.Default,
		alignment = LUI.Alignment.Left
	})
	f1_local0.infoContainer.description:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f1_local0.infoContainer:addElement(f1_local0.infoContainer.description)
	f1_local0:registerEventHandler("category_button_gain_focus", CoD.ChangeGameMode.Button_GainFocus)
	f1_local0:registerEventHandler("category_button_lose_focus", CoD.ChangeGameMode.Button_LoseFocus)
	f1_local0:registerEventHandler("category_button_action", CoD.ChangeGameMode.CategoryButtonAction)
	f1_local0:registerEventHandler("game_mode_button_gain_focus", CoD.ChangeGameMode.Button_GainFocus)
	f1_local0:registerEventHandler("game_mode_button_lose_focus", CoD.ChangeGameMode.Button_LoseFocus)
	f1_local0:registerEventHandler("game_mode_button_action", CoD.ChangeGameMode.GameModeSelected)
	f1_local0.updateInfo = CoD.ChangeGameMode.UpdateInfo
	f1_local0.addGameModeButtons = CoD.ChangeGameMode.AddGameModeButtons
	CoD.ChangeGameMode.AddCategoryButtons(f1_local0)
	return f1_local0
end
function CoD.ChangeGameMode.GameModeSelected(f2_arg0, f2_arg1)
	Engine.PlaySound("cac_slide_equip_item")
	f2_arg0.gameModeButtonList:saveState()
	Engine.Exec(f2_arg1.controller, "resetCustomGametype")
	local f2_local0 = CoD.IsGametypeTeamBased()
	Engine.SetGametype(f2_arg1.itemInfo.gametype)
	local f2_local1 = CoD.IsGametypeTeamBased()
	if f2_local0 ~= f2_local1 then
		Engine.SetDvar("bot_friends", 0)
		Engine.SetDvar("bot_enemies", 0)
		Engine.SetDvar("bot_difficulty", 1)
	end
	Engine.Exec(f2_arg1.controller, "xupdatepartystate")
	Engine.SetProfileVar(f2_arg1.controller, CoD.profileKey_gametype, f2_arg1.itemInfo.gametype)
	Engine.PartyHostClearUIState()
	Engine.CommitProfileChanges(f2_arg0.m_ownerController)
	Engine.SystemNeedsUpdate(nil, "game_options")
	Engine.SystemNeedsUpdate(nil, "lobby")
	f2_arg0:goBack(f2_arg0.m_ownerController)
end
function CoD.ChangeGameMode.CategoryBack(f3_arg0, f3_arg1)
	f3_arg0.categoryButtonList:saveState()
	Engine.PartyHostClearUIState()
	Engine.CommitProfileChanges(f3_arg0.m_ownerController)
	CoD.Menu.ButtonPromptBack(f3_arg0, f3_arg1)
end
function CoD.ChangeGameMode.GameModeBack(f4_arg0, f4_arg1)
	f4_arg0.gameModeButtonList:saveState()
	f4_arg0:registerEventHandler("button_prompt_back", CoD.ChangeGameMode.CategoryBack)
	f4_arg0.gameModeButtonList:removeAllChildren()
	CoD.ButtonList.DisableInput(f4_arg0.gameModeButtonList)
	CoD.ButtonList.EnableInput(f4_arg0.categoryButtonList)
	f4_arg0.categoryContainer:animateToState("default")
	f4_arg0.categoryButtonList:restoreState()
	if CoD.useMouse then
		f4_arg0.gameModeButtonList.m_backReady = nil
	end
end
function CoD.ChangeGameMode.Button_GainFocus(f5_arg0, f5_arg1)
	f5_arg0.infoContainer.owner = f5_arg1.owner
	f5_arg0:updateInfo(f5_arg1.itemInfo)
end
function CoD.ChangeGameMode.Button_LoseFocus(f6_arg0, f6_arg1)
	if f6_arg0.infoContainer.owner == f6_arg1.owner then
		f6_arg0:updateInfo(nil)
	end
end
function CoD.ChangeGameMode.UpdateInfo(f7_arg0, f7_arg1)
	local f7_local0 = ""
	local f7_local1 = ""
	local f7_local2
	if f7_arg1 ~= nil then
		f7_local0 = f7_arg1.name
		f7_local1 = f7_arg1.description
		f7_local2 = f7_arg1.iconMaterial
	end
	f7_arg0.infoContainer.titleElement:setText(f7_local0)
	f7_arg0.infoContainer.description:setText(f7_local1)
	if f7_local2 ~= nil then
		f7_arg0.infoContainer.icon:registerAnimationState("icon", {
			material = f7_local2,
			alpha = 1
		})
		f7_arg0.infoContainer.icon:animateToState("icon")
	else
		f7_arg0.infoContainer.icon:animateToState("default")
	end
end
function CoD.ChangeGameMode.CreateCategoryItemInfo()
	local f8_local0 = {}
	for f8_local4, f8_local5 in ipairs(CoD.ChangeGameMode.Categories) do
		if f8_local5 ~= "saved" or Engine.SessionModeIsMode(CoD.SESSIONMODE_ONLINE) then
			local f8_local6 = {}
			if f8_local5 == "custom" then
				f8_local6.locked = true
			else
				f8_local6.locked = false
			end
			f8_local6.ref = f8_local5
			f8_local6.name = Engine.Localize("MPUI_CATEGORY_" .. f8_local5 .. "_CAPS")
			f8_local6.description = Engine.Localize("MPUI_CATEGORY_" .. f8_local5 .. "_DESC")
			f8_local6.iconMaterial = RegisterMaterial(CoD.ChangeGameMode.CategoryIconNames[f8_local4])
			table.insert(f8_local0, f8_local6)
		end
	end
	return f8_local0
end
function CoD.ChangeGameMode.AddCategoryButtons(f9_arg0)
	local f9_local0 = CoD.ChangeGameMode.CreateCategoryItemInfo()
	local f9_local1 = UIExpression.DvarString(nil, "ui_gametype")
	local f9_local2 = UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f9_local1, 9)
	local f9_local3 = 1
	f9_arg0.categoryButtons = {}
	for f9_local7, f9_local8 in ipairs(f9_local0) do
		local f9_local9 = {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = false,
			top = 0,
			bottom = CoD.CoD9Button.Height
		}
		local f9_local10 = CoD.CategoryButton.new(f9_local9, "category_button_action", "category_button_gain_focus", "category_button_lose_focus", f9_local8)
		f9_local10:setLabel(f9_local8.name)
		f9_arg0.categoryButtonList:addElement(f9_local10)
		table.insert(f9_arg0.categoryButtons, f9_local10)
		if f9_local8.locked == true then
			f9_local10:disable()
		end
		if f9_local8.ref == f9_local2 then
			f9_local3 = f9_local7
		end
	end
	if #f9_arg0.categoryButtons > 0 then
		if CoD.useController and not f9_arg0.categoryButtonList:restoreState() then
			f9_arg0.categoryButtons[f9_local3]:processEvent({
				name = "gain_focus"
			})
		end
		f9_arg0:registerEventHandler("button_prompt_back", CoD.ChangeGameMode.CategoryBack)
	end
end
function CoD.ChangeGameMode.CategoryButtonAction(f10_arg0, f10_arg1)
	Engine.PlaySound("cac_slide_equip_item")
	f10_arg0.categoryButtonList:saveState()
	CoD.ButtonList.DisableInput(f10_arg0.categoryButtonList)
	CoD.ButtonList.EnableInput(f10_arg0.gameModeButtonList)
	f10_arg0.categoryContainer:animateToState("disabled")
	if f10_arg1.itemInfo.ref == "saved" then
		if UIExpression.IsGuest(f10_arg1.controller) == 1 then
			CoD.ButtonList.EnableInput(f10_arg0.categoryButtonList)
			f10_arg0.categoryContainer:animateToState("default")
			local f10_local0 = f10_arg0:openPopup("Error", controller)
			f10_local0:setMessage(Engine.Localize("XBOXLIVE_NOGUESTACCOUNTS"))
		elseif Engine.CanViewContent() == false then
			CoD.ButtonList.EnableInput(f10_arg0.categoryButtonList)
			f10_arg0.categoryContainer:animateToState("default")
			f10_arg0:openPopup("popup_contentrestricted", f10_arg1.controller)
		else
			CoD.perController[f10_arg1.controller].codtvRoot = "customgames"
			f10_arg0:openMenu("CODTv", f10_arg1.controller)
			f10_arg0:close()
		end
	else
		f10_arg0:addGameModeButtons(f10_arg1.controller, f10_arg1.itemInfo.ref)
	end
end
function CoD.ChangeGameMode.CreateGameModeInfo(f11_arg0, f11_arg1)
	local f11_local0 = {}
	f11_local0.name = Engine.Localize(f11_arg1.name)
	f11_local0.gametype = f11_arg1.gametype
	f11_local0.description = Engine.Localize(UIExpression.TableLookup(f11_arg0, CoD.gametypesTable, 0, 0, 1, f11_arg1.gametype, 3))
	f11_local0.iconMaterial = RegisterMaterial(UIExpression.TableLookup(f11_arg0, CoD.gametypesTable, 0, 0, 1, f11_arg1.gametype, 4))
	return f11_local0
end
function CoD.ChangeGameMode.AddGameModeButtons(f12_arg0, f12_arg1, f12_arg2)
	local f12_local0 = UIExpression.DvarString(nil, "ui_gametype")
	local f12_local1 = 1
	local f12_local2 = 0
	f12_arg0.gameModeButtons = {}
	local f12_local3 = Engine.GetGametypesBase()
	for f12_local7, f12_local8 in pairs(f12_local3) do
		if f12_local8.category == f12_arg2 then
			local f12_local9 = CoD.ChangeGameMode.CreateGameModeInfo(f12_arg1, f12_local8)
			local f12_local10 = {
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				topAnchor = true,
				bottomAnchor = false,
				top = 0,
				bottom = CoD.CoD9Button.Height
			}
			local f12_local11 = CoD.PlaylistButton.new(f12_local10, "game_mode_button_action", "game_mode_button_gain_focus", "game_mode_button_lose_focus", f12_local9, f12_local7)
			f12_local11:setLabel(f12_local9.name)
			f12_arg0.gameModeButtonList:addElement(f12_local11)
			table.insert(f12_arg0.gameModeButtons, f12_local11)
			f12_local2 = f12_local2 + 1
			if f12_local8.gametype == f12_local0 then
				f12_local1 = f12_local2
			end
		end
	end
	if #f12_arg0.gameModeButtons > 0 then
		if CoD.useController and not f12_arg0.gameModeButtonList:restoreState() then
			f12_arg0.gameModeButtons[f12_local1]:processEvent({
				name = "gain_focus"
			})
		end
		f12_arg0:registerEventHandler("button_prompt_back", CoD.ChangeGameMode.GameModeBack)
	end
end
