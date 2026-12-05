CoD.ScrollingVerticalList = {}
CoD.ScrollingVerticalList.ScrollBarWidth = 4
CoD.ScrollingVerticalList.ScrollBarInactiveWidth = 2
function CoD.ScrollingVerticalList.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0.id = "ScrollingVerticalList"
	local f1_local1 = LUI.UIVerticalList.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		spacing = f1_arg1
	})
	f1_local1:setUseStencil(true)
	f1_local0:addElement(f1_local1)
	f1_local0.verticalList = f1_local1
	f1_local1:addElement(LUI.UIButtonRepeater.new("up", {
		name = "gamepad_button",
		button = "up",
		down = true
	}))
	f1_local1:addElement(LUI.UIButtonRepeater.new("down", {
		name = "gamepad_button",
		button = "down",
		down = true
	}))
	local f1_local2 = LUI.UIVerticalScrollbar.new(f1_local1, CoD.ScrollingVerticalList.ScrollBarInactiveWidth, CoD.ScrollingVerticalList.ScrollBarWidth, 1, 1, 1, 0.5, 0.1)
	f1_local0:addElement(f1_local2)
	f1_local0.scrollbar = f1_local2
	f1_local0.addElementToList = CoD.ScrollingVerticalList.AddElementToList
	if CoD.useMouse then
		f1_local0.verticalList:setRestrictMouseInsideElement(true)
		f1_local0:registerEventHandler("scrollbar_update", CoD.ScrollingVerticalList.ScrollBarUpdate)
	end
	return f1_local0
end
function CoD.ScrollingVerticalList.AddElementToList(f2_arg0, f2_arg1)
	f2_arg0.verticalList:addElement(f2_arg1)
	if f2_arg1.m_focusable then
		local f2_local0 = LUI.UIElement.new()
		f2_local0.id = "ScrollingVerticalList_GainFocusListener"
		f2_local0:registerEventHandler("gain_focus", CoD.ScrollingVerticalList.GainFocusListenerTriggered)
		if CoD.useMouse then
			f2_local0:setHandleMouseMove(true)
			f2_local0:setLeftRight(true, true, 0, 0)
			f2_local0:setTopBottom(true, true, 0, 0)
			f2_local0:registerEventHandler("mouseenter", CoD.ScrollingVerticalList.GainFocusListener_MouseEnter)
		end
		f2_local0.scrollingVerticalList = f2_arg0
		f2_arg1:addElement(f2_local0)
	end
end
function CoD.ScrollingVerticalList.GainFocusListenerTriggered(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.scrollingVerticalList
	f3_local0.scrollbar:processEvent({
		name = "focus_changed"
	})
end
function CoD.ScrollingVerticalList.GainFocusListener_MouseEnter(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.scrollingVerticalList
	if f4_local0.m_forceAutoScroll then
		f4_local0.m_forceAutoScroll = nil
		f4_local0.verticalList:setupUIVerticalList(0)
	end
end
function CoD.ScrollingVerticalList.ScrollBarUpdate(f5_arg0, f5_arg1)
	if not f5_arg0.m_forceAutoScroll then
		f5_arg0.verticalList:setupUIVerticalList(1)
		f5_arg0.m_forceAutoScroll = true
	end
	local f5_local0 = f5_arg1.scrollBarPos
	local f5_local1 = f5_arg0.verticalList:getNumChildren()
	local f5_local2 = math.floor(f5_local1 * f5_local0)
	local f5_local3
	local f5_local4
	local f5_local5 = f5_arg0.verticalList:getFirstChild()
	local f5_local6 = 0
	while f5_local5 ~= nil do
		if f5_local5.m_focusable then
			f5_local4 = f5_local5
			f5_local4:processEvent({
				name = "lose_focus"
			})
			if f5_local6 == f5_local2 then
				f5_local3 = f5_local4
			end
			f5_local6 = f5_local6 + 1
		end
		f5_local5 = f5_local5:getNextSibling()
	end
	if f5_local3 ~= nil then
		f5_local3:processEvent({
			name = "gain_focus"
		})
	end
end
