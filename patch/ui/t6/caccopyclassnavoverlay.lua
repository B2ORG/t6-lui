require("T6.Overlay")
require("T6.AccordionGroups")
CoD.CACCopyClassNavOverlay = {}
LUI.createMenu.CACCopyClassNavOverlay = function (f1_arg0, f1_arg1)
	local f1_local0 = CoD.AccordionGroups.new()
	local f1_local1 = UIExpression.GetCopyClassDialogTitle(f1_arg1, UIExpression.DvarInt(f1_arg1, "ui_custom_class_highlighted"))
	local f1_local2 = f1_local0:addGroup(Engine.Localize(f1_local1))
	local f1_local3 = CoD.NavOverlay.new(f1_arg0, f1_local0)
	f1_local3.m_ownerController = f1_arg1
	f1_local3.leftButtonBar.m_ownerController = f1_arg1
	f1_local3.rightButtonBar.m_ownerController = f1_arg1
	f1_local3.title = Engine.Localize("")
	f1_local3:registerEventHandler("button_prompt_back", CoD.CACCopyClassNavOverlay.buttonPromptBack)
	local f1_local4 = 2
	local f1_local5 = 2
	local f1_local6 = 2
	local f1_local7 = 12
	local f1_local8 = 5
	local f1_local9 = 22
	local f1_local10 = 250
	local f1_local11 = 400
	f1_local3.classBackground = LUI.UIImage.new({
		left = -f1_local11 / 2,
		top = -f1_local11 / 2 - 25,
		right = f1_local11 / 2,
		bottom = f1_local11 / 2 - 25,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		alpha = 0
	})
	f1_local3.infoPane:addElement(f1_local3.classBackground)
	CoD.CACUtility.SetupElementForClassData(f1_local3)
	local f1_local12 = 2
	local f1_local13 = (f1_local10 - f1_local8 * (f1_local4 - 1)) / f1_local4
	local f1_local14 = f1_local13 * f1_local12
	local f1_local15 = 60
	local f1_local16 = 10
	local f1_local17 = f1_local13 * 0.2
	for f1_local21 = 1, f1_local4 do
		local f1_local22
		if f1_local21 == 1 then
			f1_local22 = LUI.UIImage.new({
				left = f1_local15,
				top = f1_local16,
				right = f1_local15 + f1_local14,
				bottom = f1_local16 + f1_local13,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0
			})
		else
			f1_local22 = LUI.UIImage.new({
				left = f1_local15 + f1_local17 * f1_local12,
				top = f1_local16,
				right = f1_local15 + f1_local14,
				bottom = f1_local16 + f1_local13 - f1_local17,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0
			})
		end
		f1_local3.infoPane:addElement(f1_local22)
		if f1_local21 == 1 then
			f1_local3.primaryWeaponImage = f1_local22
		else
			f1_local3.secondaryWeaponImage = f1_local22
		end
		f1_local16 = f1_local16 + f1_local13 + f1_local8
	end
	f1_local15 = f1_local15 + f1_local14 + f1_local8
	local f1_local18 = 1
	local f1_local19 = (f1_local10 - f1_local8 * (f1_local5 + f1_local6 - 1)) / (f1_local5 + f1_local6)
	local f1_local20 = f1_local19 * f1_local18
	f1_local16 = 0
	for f1_local24 = 1, f1_local5 do
		local f1_local25 = LUI.UIElement.new({
			left = f1_local15,
			top = f1_local16,
			right = f1_local15 + f1_local20,
			bottom = f1_local16 + f1_local19,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false
		})
		f1_local3.infoPane:addElement(f1_local25)
		local f1_local26 = LUI.UIImage.new({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0
		})
		f1_local25:addElement(f1_local26)
		f1_local3.grenadeImages[f1_local24] = f1_local26
		local f1_local27 = LUI.UIText.new({
			left = 0,
			top = -CoD.textSize.Default,
			right = 0,
			bottom = 0,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = true,
			red = 0,
			green = 0,
			blue = 0,
			alpha = CoD.textAlphaBlackDark,
			font = CoD.fonts.Default
		})
		f1_local25:addElement(f1_local27)
		f1_local3.grenadeCountLabels[f1_local24] = f1_local27
		f1_local16 = f1_local16 + f1_local19 + f1_local8
	end
	local f1_local21 = 1
	local f1_local22 = f1_local19
	local f1_local23 = f1_local22 * f1_local21
	for f1_local27 = 1, f1_local6 do
		local f1_local28 = LUI.UIElement.new({
			left = f1_local15,
			top = f1_local16,
			right = f1_local15 + f1_local23,
			bottom = f1_local16 + f1_local22,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false
		})
		f1_local3.infoPane:addElement(f1_local28)
		local f1_local29 = LUI.UIImage.new({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0
		})
		f1_local28:addElement(f1_local29)
		f1_local3.equipmentImages[f1_local27] = f1_local29
		local f1_local30 = LUI.UIText.new({
			left = 0,
			top = -CoD.textSize.Default,
			right = 0,
			bottom = 0,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = true,
			red = 0,
			green = 0,
			blue = 0,
			alpha = CoD.textAlphaBlackDark,
			font = CoD.fonts.Default
		})
		f1_local28:addElement(f1_local30)
		f1_local3.equipmentCountLabels[f1_local27] = f1_local30
		f1_local16 = f1_local16 + f1_local22 + f1_local8
	end
	f1_local15 = f1_local15 + f1_local23 + 35
	f1_local16 = 0
	local f1_local24 = 1
	local f1_local25 = f1_local19
	local f1_local26 = f1_local25 * f1_local24
	local f1_local27 = f1_local25 * 0.8
	local f1_local28 = f1_local27 * f1_local24
	local f1_local29 = f1_local15
	for f1_local33 = 1, f1_local7 do
		local f1_local34 = CoD.CACCopyClassNavOverlay.createSlotContainer({
			left = f1_local29,
			top = f1_local16,
			right = f1_local29 + f1_local26,
			bottom = f1_local16 + f1_local25,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false
		})
		f1_local3.infoPane:addElement(f1_local34)
		local f1_local35 = LUI.UIImage.new({
			left = -f1_local28 / 2,
			top = -f1_local27 / 2,
			right = f1_local28 / 2,
			bottom = f1_local27 / 2,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0
		})
		f1_local34:addElement(f1_local35)
		f1_local3.perkImages[f1_local33] = f1_local35
		if f1_local33 % 6 == 0 then
			f1_local16 = f1_local16 + f1_local25 + f1_local8
			f1_local29 = f1_local15
		else
			f1_local29 = f1_local29 + f1_local26 + f1_local8
		end
	end
	CoD.CACCopyClassNavOverlay.addButtons(f1_local3, f1_local2)
	f1_local2.classButtons[1]:processEvent({
		name = "gain_focus"
	})
	return f1_local3
end
function CoD.CACCopyClassNavOverlay.createSlotContainer(f2_arg0)
	local f2_local0 = LUI.UIElement.new(f2_arg0)
	local f2_local1 = LUI.UIImage.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 0,
		alpha = CoD.slotContainerAlpha
	})
	f2_local0:addElement(f2_local1)
	return f2_local0
end
function CoD.CACCopyClassNavOverlay.addButtons(f3_arg0, f3_arg1, f3_arg2)
	local f3_local0 = f3_arg0.accordionGroups
	local f3_local1 = 80
	local f3_local2 = 5
	local f3_local3 = f3_local2 * f3_local0.sectionHeight + (f3_local2 - 1) * f3_local1
	f3_arg2 = 0
	f3_arg1.classButtonList = LUI.UIHorizontalList.new({
		left = -f3_local3 / 2,
		top = 0,
		right = f3_local3 / 2,
		bottom = f3_local0.sectionHeight,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		spacing = f3_local1
	})
	f3_arg1:addElement(f3_arg1.classButtonList)
	f3_arg1.classButtons = {}
	for f3_local7 = 1, 5 do
		local f3_local8 = CoD.ClassButton.new(f3_arg0.m_ownerController, RegisterMaterial("playlist_generic_0" .. f3_local7), f3_local7 - 1, {
			left = 0,
			top = 0,
			right = f3_local0.sectionHeight,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = true
		}, f3_local0.sectionHeight)
		f3_local8.navOverlay = f3_arg0
		f3_local8:registerEventHandler("button_action", CoD.CACCopyClassNavOverlay.classButtonAction)
		f3_arg1.classButtonList:addElement(f3_local8)
		f3_arg1.classButtons[f3_local7] = f3_local8
	end
	f3_arg1.classButtons[1]:processEvent({
		name = "gain_focus"
	})
end
function CoD.CACCopyClassNavOverlay.classButtonAction(f4_arg0, f4_arg1)
	local f4_local0 = UIExpression.DvarInt(f4_arg1.controller, "ui_custom_class_highlighted")
	Engine.Exec(f4_arg1.controller, "copyClass " .. f4_local0 .. " " .. f4_arg0.classNumInternal)
	Engine.Exec(f4_arg1.controller, "updategamerprofile")
	f4_arg0.navOverlay.frame:replaceOverlay(f4_arg1.controller, f4_arg0.navOverlay, "CACNavOverlay")
end
function CoD.CACCopyClassNavOverlay.buttonPromptBack(f5_arg0, f5_arg1)
	f5_arg0:registerEventHandler("button_prompt_back", CoD.NavOverlay.Close)
	f5_arg0.frame:replaceOverlay(f5_arg1.controller, f5_arg0, "CACNavOverlay")
end
