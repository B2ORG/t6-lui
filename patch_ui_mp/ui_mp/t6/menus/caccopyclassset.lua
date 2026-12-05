CoD.CopyClassSet = {}
LUI.createMenu.CopyClassSet = function (f1_arg0)
	local f1_local0 = CoD.Menu.SmallPopupHeight + 8 * CoD.CoD9Button.Height
	local f1_local1 = CoD.Menu.NewSmallPopup("CopyClassSet", nil, nil, CoD.Menu.SmallPopupWidth, f1_local0)
	f1_local1:setOwner(f1_arg0)
	f1_local1:registerEventHandler("copy_class_set", CoD.CopyClassSet.Copy)
	f1_local1:registerEventHandler("purchase_class_sets", CoD.CopyClassSet.PurchaseClassSets)
	f1_local1:addSelectButton()
	f1_local1:addBackButton()
	local f1_local2 = CoD.fonts.Condensed
	local f1_local3 = CoD.textSize.Condensed
	local f1_local4 = 0
	local f1_local5 = 0
	f1_local1.header = LUI.UIText.new()
	f1_local1.header:setLeftRight(true, true, 0, 0)
	f1_local1.header:setTopBottom(true, false, 0, f1_local3)
	f1_local1.header:setFont(f1_local2)
	f1_local1.header:setAlignment(LUI.Alignment.Left)
	f1_local1:addElement(f1_local1.header)
	local f1_local6 = Engine.GetCurrentClassSetIndex(f1_arg0)
	local f1_local7 = Engine.GetClassSetName(f1_arg0, f1_local6)
	f1_local1.header:setText(Engine.Localize("MPUI_COPY_CLASS_TITLE", f1_local7))
	f1_local1.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = true,
		top = -CoD.ButtonPrompt.Height - CoD.CoD9Button.Height * 14 - 5,
		bottom = 0
	})
	f1_local1:addElement(f1_local1.buttonList)
	local f1_local8 = Dvar.tu8_purchasedClassSetCount:get()
	local f1_local9 = Engine.GetNumberOfClassSetsOwned(f1_arg0)
	local f1_local10 = Engine.Localize("MENU_CLASS_SET_OPTIONS1", f1_local7)
	f1_local1.buttons = {}
	for f1_local14 = 0, f1_local8 - 1 do
		local f1_local15 = Engine.GetClassSetName(f1_arg0, f1_local14)
		local f1_local16 = f1_local1.buttonList:addButton(f1_local15)
		f1_local16.classSetIndex = f1_local14
		f1_local16:setActionEventName("copy_class_set")
		table.insert(f1_local1.buttons, f1_local16)
		if f1_local14 == f1_local6 then
			f1_local16:disable()
		elseif f1_local9 <= f1_local14 then
			f1_local16.downloadImage = LUI.UIImage.new()
			f1_local16.downloadImage:setLeftRight(false, true, -CoD.CoD9Button.Height, -6)
			f1_local16.downloadImage:setTopBottom(true, true, 3, -3)
			f1_local16.downloadImage:setImage(RegisterMaterial("menu_purchase_unlock_token_64"))
			f1_local16:addElement(f1_local16.downloadImage)
			f1_local16:setActionEventName("purchase_class_sets")
			f1_local16:setActionPromptString(Engine.Localize("MENU_PURCHASE"))
		end
		f1_local16.hintText = f1_local10
	end
	f1_local1.buttons[1]:processEvent({
		name = "gain_focus"
	})
	return f1_local1
end
function CoD.CopyClassSet.Copy(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.button.classSetIndex
	Engine.CopyToClassSet(f2_arg1.controller, f2_local0)
	local f2_local1 = f2_arg0.occludedMenu
	f2_arg0:goBack(f2_arg1.controller)
	f2_local1:processEvent({
		name = "class_set_copied",
		classSetIndex = f2_local0
	})
end
function CoD.CopyClassSet.PurchaseClassSets(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.occludedMenu
	f3_arg0:goBack(f3_arg1.controller)
	f3_local0:processEvent(f3_arg1)
end
