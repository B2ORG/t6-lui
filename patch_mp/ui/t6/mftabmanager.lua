require("T6.SideBrackets")
CoD.MFTabManager = {}
CoD.MFTabManager.LeftShoulderActionSFX = "cac_safearea"
CoD.MFTabManager.RightShoulderActionSFX = "cac_safearea"
CoD.MFTabManager.TabTitleFontName = "Default"
CoD.MFTabManager.TabHeight = CoD.textSize[CoD.MFTabManager.TabTitleFontName]
local function f0_local0__2_b_m_a_S_Z_e(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = CoD.fonts[CoD.MFTabManager.TabTitleFontName]
	local f1_local1 = CoD.MFTabManager.TabHeight
	local f1_local2 = 30
	local f1_local3 = {
		GetTextDimensions(Engine.Localize(f1_arg1), f1_local0, f1_local1)
	}
	local f1_local4 = f1_local3[3]
	local f1_local5 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f1_local4 + f1_local2,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f1_local1
	})
	f1_arg0.tabHeaderPane:addElement(f1_local5)
	local f1_local6 = 5
	local f1_local7 = f1_local6 * 2 + f1_local4
	f1_local5.tabBg = LUI.UIImage.new()
	f1_local5.tabBg:setLeftRight(false, false, -f1_local7 / 2, f1_local7 / 2)
	f1_local5.tabBg:setTopBottom(true, true, 0, 2)
	f1_local5.tabBg:setImage(RegisterMaterial("white"))
	f1_local5.tabBg:setRGB(0, 0, 0)
	f1_local5.tabBg:setAlpha(0)
	if CoD.isMultiplayer and not f1_arg2 then
		f1_local5:addElement(f1_local5.tabBg)
	end
	local f1_local8 = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -1,
		right = 1,
		topAnchor = false,
		bottomAnchor = false,
		top = -f1_local1 / 2,
		bottom = f1_local1 / 2,
		font = f1_local0,
		alpha = 0.25,
		red = 1,
		green = 1,
		blue = 1
	})
	if f1_arg0.selectionColor ~= nil then
		f1_local8:registerAnimationState("selected", {
			alpha = 1,
			red = f1_arg0.selectionColor.r,
			green = f1_arg0.selectionColor.g,
			blue = f1_arg0.selectionColor.b
		})
	else
		f1_local8:registerAnimationState("selected", {
			alpha = 1
		})
	end
	f1_local8:setText(Engine.Localize(f1_arg1))
	f1_local8.titleWidth = f1_local4 + f1_local2
	f1_local5:addElement(f1_local8)
	f1_local5.titleBox = f1_local8
	return f1_local5
end
function CoD.MFTabManager.buttonLeftShoulder(f2_arg0, f2_arg1)
	if f2_arg0.m_enabled == false then
		return
	end
	if f2_arg0 ~= nil then
		if f2_arg0.tabSelected == 1 then
			f2_arg0.tabSelected = #f2_arg0.tabsList
		else
			f2_arg0.tabSelected = f2_arg0.tabSelected - 1
		end
		Engine.PlaySound(CoD.MFTabManager.LeftShoulderActionSFX)
		CoD.MFTabManager.LoadTab(f2_arg0, f2_arg1.controller, f2_arg0.tabSelected)
	end
end
function CoD.MFTabManager.buttonRightShoulder(f3_arg0, f3_arg1)
	if f3_arg0.m_enabled == false then
		return
	end
	if f3_arg0 ~= nil then
		f3_arg0.tabSelected = f3_arg0.tabSelected % #f3_arg0.tabsList + 1
		Engine.PlaySound(CoD.MFTabManager.RightShoulderActionSFX)
		CoD.MFTabManager.LoadTab(f3_arg0, f3_arg1.controller, f3_arg0.tabSelected)
	end
end
function CoD.MFTabManager.TabClicked(f4_arg0, f4_arg1)
	if f4_arg0.m_enabled == false then
		return
	end
	Engine.PlaySound(CoD.MFTabManager.LeftShoulderActionSFX)
	f4_arg0.tabSelected = f4_arg1.tabIndex
	CoD.MFTabManager.LoadTab(f4_arg0, f4_arg1.controller, f4_arg0.tabSelected)
end
function CoD.MFTabManager.Enable(f5_arg0)
	f5_arg0.m_enabled = true
end
function CoD.MFTabManager.Disable(f6_arg0)
	f6_arg0.m_enabled = false
end
function CoD.MFTabManager.new(f7_arg0, f7_arg1, f7_arg2, f7_arg3)
	local f7_local0 = LUI.UIElement.new(f7_arg1)
	f7_local0.tabContentPane = f7_arg0
	f7_local0.m_isHidden = f7_arg2
	f7_local0.m_enabled = true
	local f7_local1 = LUI.UIElement.new()
	f7_local1:setLeftRight(true, false, 0, CoD.ButtonPrompt.Height)
	f7_local1:setTopBottom(true, false, 0, CoD.ButtonPrompt.Height)
	f7_local0:addElement(f7_local1)
	f7_local0.leftTopButtonBar = f7_local1
	local f7_local2 = CoD.ButtonPrompt.new("shoulderl", "", f7_local0, "aar_button_prompt_shoulderl")
	f7_local1:addElement(f7_local2)
	f7_local0:registerEventHandler("aar_button_prompt_shoulderl", CoD.MFTabManager.buttonLeftShoulder)
	local f7_local3 = LUI.UIElement.new()
	f7_local3:setLeftRight(false, true, -CoD.ButtonPrompt.Height, 0)
	f7_local3:setTopBottom(true, false, 0, CoD.ButtonPrompt.Height)
	f7_local0:addElement(f7_local3)
	f7_local0.rightTopButtonBar = f7_local3
	local f7_local4 = CoD.ButtonPrompt.new("shoulderr", "", f7_local0, "aar_button_prompt_shoulderr")
	f7_local3:addElement(f7_local4)
	f7_local0:registerEventHandler("aar_button_prompt_shoulderr", CoD.MFTabManager.buttonRightShoulder)
	if CoD.isPC then
		f7_local0:registerEventHandler("tab_clicked", CoD.MFTabManager.TabClicked)
		f7_local2.prompt2 = "^BBUTTON_CYCLE_LEFT_ACTIVE^"
		f7_local2:registerEventHandler("mouseenter", CoD.MFTabManager.ButtonPrompt_MouseEnter)
		f7_local2:registerEventHandler("mouseleave", CoD.MFTabManager.ButtonPrompt_MouseLeave)
		f7_local4.prompt2 = "^BBUTTON_CYCLE_RIGHT_ACTIVE^"
		f7_local4:registerEventHandler("mouseenter", CoD.MFTabManager.ButtonPrompt_MouseEnter)
		f7_local4:registerEventHandler("mouseleave", CoD.MFTabManager.ButtonPrompt_MouseLeave)
	end
	if f7_local0.m_isHidden == true then
		f7_local4:setAlpha(0)
		f7_local2:setAlpha(0)
	end
	local f7_local5 = LUI.UIHorizontalList.new()
	f7_local5:setLeftRight(true, true, CoD.ButtonPrompt.Height + 5, -(CoD.ButtonPrompt.Height + 5))
	f7_local5:setTopBottom(true, true, 0, 0)
	f7_local5:setAlignment(LUI.Alignment.Left)
	f7_local0:addElement(f7_local5)
	f7_local0.tabHeaderPane = f7_local5
	f7_local0.addTab = CoD.MFTabManager.AddTab
	f7_local0.refreshTab = CoD.MFTabManager.Refresh
	f7_local0.loadTab = CoD.MFTabManager.LoadTab
	f7_local0.setTabSpacing = CoD.MFTabManager.SetTabSpacing
	f7_local0.setTabAlignment = CoD.MFTabManager.SetTabAlignment
	f7_local0.keepRightBumperAlignedToHeader = CoD.MFTabManager.KeepRightBumperAlignedToHeader
	f7_local0.enable = CoD.MFTabManager.Enable
	f7_local0.disable = CoD.MFTabManager.Disable
	f7_local0.selectionColor = f7_arg3
	f7_local0.tabSelected = 1
	return f7_local0
end
function CoD.MFTabManager.SetTabSpacing(f8_arg0, f8_arg1)
	f8_arg0.tabHeaderPane:registerAnimationState("default", {
		spacing = f8_arg1
	})
	f8_arg0.tabHeaderPane:animateToState("default")
end
function CoD.MFTabManager.SetTabAlignment(f9_arg0, f9_arg1)
	f9_arg0.tabHeaderPane:registerAnimationState("default", {
		alignment = f9_arg1
	})
	f9_arg0.tabHeaderPane:animateToState("default")
end
function CoD.MFTabManager.KeepRightBumperAlignedToHeader(f10_arg0, f10_arg1)
	f10_arg0.tabHeaderPane.rightBumperAlignedToHeader = f10_arg1
end
function CoD.MFTabManager.RefeshRightBumperAlignment(f11_arg0)
	if f11_arg0.tabHeaderPane.rightBumperAlignedToHeader ~= nil and f11_arg0.tabHeaderPane.rightBumperAlignedToHeader == true then
		local f11_local0 = 0
		for f11_local4 = 1, #f11_arg0.tabsList do
			local f11_local5 = f11_arg0.tabsList[f11_local4]
			f11_local0 = f11_local0 + f11_local5.tabHeader.titleBox.titleWidth
		end
		local f11_local1 = CoD.ButtonPrompt.Height + 5 + f11_local0 + 5
		local f11_local2 = f11_local1 + CoD.ButtonPrompt.Height
		f11_arg0.rightTopButtonBar:setLeftRight(true, false, f11_local1, f11_local2)
	end
end
function CoD.MFTabManager.AddTab(f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4)
	if f12_arg0.tabsList == nil then
		f12_arg0.tabsList = {}
	end
	if f12_arg4 == nil then
		f12_arg4 = false
	end
	local f12_local0 = {}
	f12_local0.tabCreatorFn = f12_arg3
	f12_local0.tabHeader = f0_local0__2_b_m_a_S_Z_e(f12_arg0, f12_arg2, f12_arg4)
	table.insert(f12_arg0.tabsList, f12_local0)
	f12_local0.tabIndex = table.getn(f12_arg0.tabsList)
	if CoD.isPC then
		f12_local0.tabHeader:setHandleMouse(true)
		f12_local0.tabHeader:registerEventHandler("mouseenter", CoD.MFTabManager.TabHeader_MouseEnter)
		f12_local0.tabHeader:registerEventHandler("mouseleave", CoD.MFTabManager.TabHeader_MouseLeave)
		f12_local0.tabHeader:registerEventHandler("leftmousedown", CoD.MFTabManager.TabHeader_LeftMouseDown)
		f12_local0.tabHeader.id = "MFTabHeader"
		f12_local0.tabHeader.index = #f12_arg0.tabsList
	end
	CoD.MFTabManager.RefeshRightBumperAlignment(f12_arg0)
	return f12_local0.tabIndex
end
function CoD.MFTabManager.Refresh(f13_arg0, f13_arg1)
	CoD.MFTabManager.LoadTab(f13_arg0, f13_arg1, f13_arg0.tabSelected)
end
function CoD.MFTabManager.LoadTab(f14_arg0, f14_arg1, f14_arg2)
	f14_arg0.tabSelected = f14_arg2
	if f14_arg0.tabCreated ~= nil then
		f14_arg0.tabCreated:processEvent({
			name = "close_tab"
		})
		f14_arg0.tabCreated:close()
	end
	collectgarbage("collect")
	collectgarbage("collect")
	f14_arg0.tabCreated = f14_arg0.tabsList[f14_arg2].tabCreatorFn(f14_arg0, f14_arg1)
	if f14_arg0.m_isHidden == nil or f14_arg0.m_isHidden == false then
		f14_arg0.tabContentPane:addElement(f14_arg0.tabCreated)
	end
	if f14_arg0.currentTabHeader ~= nil then
		f14_arg0.currentTabHeader.isCurrentlySelected = false
		f14_arg0.currentTabHeader.titleBox:animateToState("default", 250)
		f14_arg0.currentTabHeader.tabBg:beginAnimation("default", 250)
		f14_arg0.currentTabHeader.tabBg:setAlpha(0)
	end
	f14_arg0.currentTabHeader = f14_arg0.tabsList[f14_arg2].tabHeader
	f14_arg0.currentTabHeader.isCurrentlySelected = true
	f14_arg0.currentTabHeader.titleBox:animateToState("selected", 250)
	f14_arg0.currentTabHeader.tabBg:beginAnimation("selected", 250)
	f14_arg0.currentTabHeader.tabBg:setAlpha(1)
	f14_arg0:dispatchEventToParent({
		name = "tab_changed",
		tabIndex = f14_arg0.tabSelected
	})
end
function CoD.MFTabManager.TabHeader_MouseEnter(f15_arg0, f15_arg1)
	f15_arg0.titleBox:beginAnimation("mouse_enter", 100)
	f15_arg0.titleBox:setAlpha(1)
end
function CoD.MFTabManager.TabHeader_MouseLeave(f16_arg0, f16_arg1)
	if not f16_arg0.isCurrentlySelected then
		f16_arg0.titleBox:animateToState("default", 100)
	end
end
function CoD.MFTabManager.TabHeader_LeftMouseDown(f17_arg0, f17_arg1)
	if not f17_arg0.isCurrentlySelected then
		f17_arg0:dispatchEventToParent({
			name = "tab_clicked",
			controller = f17_arg1.controller,
			tabIndex = f17_arg0.index
		})
	end
end
function CoD.MFTabManager.ButtonPrompt_MouseEnter(f18_arg0, f18_arg1)
	if f18_arg0.prompt2 then
		f18_arg0.buttonImage:setText(f18_arg0.prompt2)
	end
end
function CoD.MFTabManager.ButtonPrompt_MouseLeave(f19_arg0, f19_arg1)
	if f19_arg0.prompt then
		f19_arg0.buttonImage:setText(f19_arg0.prompt)
	end
end
