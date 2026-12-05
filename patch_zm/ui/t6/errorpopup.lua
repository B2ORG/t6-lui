CoD.ComErrorPopup = {}
CoD.ComErrorPopup.Width = 480
CoD.ComErrorPopup.Height = 330
function CoD.ComErrorPopup.MenuChanged(f1_arg0, f1_arg1)
	if f1_arg0.occludedMenu == f1_arg1.prevMenu then
		f1_arg0:setOccludedMenu(f1_arg1.nextMenu)
	end
end
function CoD.ComErrorPopup.GoBack(f2_arg0, f2_arg1)
	CoD.Menu.goBack(f2_arg0, f2_arg1)
	Engine.ClearError()
	if UIExpression.IsInGame() == 1 and CoD.isSinglePlayer then
		Engine.LockInput(f2_arg1, false)
		Engine.SetUIActive(f2_arg1, false)
		CoD.ErrorPopupOpen = 0
	end
end
LUI.createMenu.ErrorPopup = function (f3_arg0)
	local f3_local0 = ""
	if UIExpression.DvarString(nil, "ui_errorMessage") ~= "" then
		f3_local0 = Engine.Localize(Dvar.ui_errorMessage:get())
	end
	local f3_local1 = math.max(4, Engine.GetNumTextLines(f3_local0, CoD.fonts.Default, CoD.textSize.Default, CoD.Menu.SmallPopupWidth))
	local f3_local2 = CoD.textSize.Default * f3_local1 + 160
	local f3_local3 = CoD.Menu.NewSmallPopup("ErrorPopup", nil, nil, CoD.Menu.SmallPopupWidth, f3_local2)
	f3_local3.anyControllerAllowed = true
	if UIExpression.IsInGame(f3_arg0) == 1 then
		f3_local3:setOwner(f3_arg0)
	end
	f3_local3:addSelectButton()
	f3_local3:addBackButton()
	f3_local3:registerEventHandler("menu_changed", CoD.ComErrorPopup.MenuChanged)
	f3_local3.goBack = CoD.ComErrorPopup.GoBack
	local f3_local4 = 0
	local f3_local5 = LUI.UIText.new()
	f3_local5:setLeftRight(true, false, 0, 1)
	f3_local5:setTopBottom(true, false, f3_local4, f3_local4 + CoD.textSize.Big)
	f3_local5:setFont(CoD.fonts.Big)
	f3_local5:setAlignment(LUI.Alignment.Left)
	f3_local3:addElement(f3_local5)
	local f3_local6 = UIExpression.DvarString(nil, "ui_errorTitle")
	local f3_local7 = f3_local6
	if string.sub(f3_local6, 1, 1) == "@" then
		f3_local7 = Engine.Localize(f3_local6)
	end
	f3_local5:setText(f3_local7)
	f3_local4 = f3_local4 + CoD.textSize.Big
	local f3_local8 = LUI.UIText.new()
	f3_local8:setLeftRight(true, true, 0, 0)
	f3_local8:setTopBottom(true, false, f3_local4, f3_local4 + CoD.textSize.Default)
	f3_local8:setFont(CoD.fonts.Default)
	f3_local8:setAlignment(LUI.Alignment.Left)
	f3_local3:addElement(f3_local8)
	f3_local8:setText(f3_local0)
	CoD.Popup.SetWidthHeight(f3_local3, CoD.Menu.SmallPopupWidth, f3_local2)
	f3_local4 = f3_local4 + CoD.textSize.Default * 3
	local f3_local9 = LUI.UIText.new()
	f3_local9:setLeftRight(true, true, 0, 0)
	f3_local9:setTopBottom(true, false, f3_local4, f3_local4 + CoD.textSize.Default)
	f3_local9:setFont(CoD.fonts.Default)
	f3_local9:setAlignment(LUI.Alignment.Left)
	f3_local3:addElement(f3_local9)
	f3_local9:setText(UIExpression.DvarString(nil, "ui_errorMessageDebug"))
	local f3_local10 = -CoD.ButtonPrompt.Height - CoD.CoD9Button.Height * 2 + 10
	if f3_local2 >= 300 then
		f3_local10 = f3_local10 - 20
	end
	f3_local3.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = true,
		top = f3_local10,
		bottom = 0
	})
	f3_local3:addElement(f3_local3.buttonList)
	local f3_local11 = f3_local3.buttonList:addButton(Engine.Localize("MENU_OK"))
	f3_local11:setActionEventName("button_prompt_back")
	f3_local11:processEvent({
		name = "gain_focus"
	})
	if CoD.isMultiplayer then
		Engine.ClearError()
	end
	return f3_local3
end
