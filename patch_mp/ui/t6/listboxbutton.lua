CoD.ListBoxButton = {}
function CoD.ListBoxButton.click(f1_arg0, f1_arg1)
	f1_arg0:dispatchEventToParent({
		name = f1_arg1.name,
		controller = f1_arg1.controller,
		mutables = f1_arg0.body.m_mutables
	})
	f1_arg0.body:processEvent(f1_arg1)
end
function CoD.ListBoxButton.unclick(f2_arg0, f2_arg1)
	f2_arg0:animateToState("button_highlighted", 5)
	f2_arg0.body:processEvent(f2_arg1)
end
function CoD.ListBoxButton.gainFocus(f3_arg0, f3_arg1)
	LUI.UIElement.gainFocus(f3_arg0, f3_arg1)
	f3_arg0.body.buttonBorder:animateToState("bg_highlighted", 0)
	f3_arg0:animateToState("button_highlighted", 0)
	f3_arg0:dispatchEventToParent({
		name = "listbox_button_gain_focus",
		controller = f3_arg1.controller,
		mutables = f3_arg0.body.m_mutables
	})
end
function CoD.ListBoxButton.loseFocus(f4_arg0, f4_arg1)
	LUI.UIElement.loseFocus(f4_arg0, f4_arg1)
	f4_arg0.body.buttonBorder:animateToState("bg_not_highlighted", 0)
	f4_arg0:animateToState("button_not_highlighted", 0)
	f4_arg0:dispatchEventToParent({
		name = "listbox_button_lose_focus",
		controller = f4_arg1.controller,
		mutables = f4_arg0.body.m_mutables
	})
end
function CoD.ListBoxButton.setVisible(f5_arg0, f5_arg1)
	if f5_arg1 == true then
		if f5_arg0.m_visible == false then
			f5_arg0:addElement(f5_arg0.body)
			f5_arg0.m_visible = true
		end
		f5_arg0:makeFocusable()
	else
		if f5_arg0.body ~= nil and f5_arg0.m_visible == true then
			f5_arg0:removeElement(f5_arg0.body)
			f5_arg0.m_visible = false
		end
		f5_arg0:makeNotFocusable()
	end
end
function CoD.ListBoxButton.GetBodyUIElement(f6_arg0)
	if f6_arg0 ~= nil then
		return f6_arg0.body
	end
	return nil
end
function CoD.ListBoxButton.GetBackgroundUIImage(f7_arg0)
	if f7_arg0 ~= nil and f7_arg0.body ~= nil then
		return f7_arg0.body.buttonBg
	end
	return nil
end
function CoD.ListBoxButton.DisableHighlighting(f8_arg0)
	if f8_arg0:getBackgroundUIImage() ~= nil then
		f8_arg0:getBackgroundUIImage():registerAnimationState("bg_highlighted", {})
		f8_arg0:getBackgroundUIImage():registerAnimationState("bg_not_highlighted", {})
	end
end
function CoD.ListBoxButton.DisableZooming(f9_arg0)
	f9_arg0:registerAnimationState("button_clicked", {})
end
function CoD.ListBoxButton.MouseEnter(f10_arg0, f10_arg1)
	f10_arg0:dispatchEventToParent({
		name = "listbox_button_mouseenter",
		controller = f10_arg1.controller,
		button = f10_arg0
	})
end
function CoD.ListBoxButton.LeftMouseUp(f11_arg0, f11_arg1)
	if f11_arg0.m_visible then
		f11_arg0:dispatchEventToParent({
			name = "listbox_button_clicked",
			controller = f11_arg1.controller,
			button = f11_arg0
		})
	end
end
function CoD.ListBoxButton.new(f12_arg0, f12_arg1, f12_arg2)
	local f12_local0 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f12_local0.body = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f12_local0.id = "ListBoxButton"
	f12_local0.m_visible = false
	f12_local0.backgroundHighlightAlpha = 0.5
	f12_local0.backgroundNonHighlightAlpha = 0.2
	f12_local0.getBodyUIElement = CoD.ListBoxButton.GetBodyUIElement
	f12_local0.getBackgroundUIImage = CoD.ListBoxButton.GetBackgroundUIImage
	f12_local0.disableHighlighting = CoD.ListBoxButton.DisableHighlighting
	f12_local0.disableZooming = CoD.ListBoxButton.DisableZooming
	f12_local0:makeNotFocusable()
	f12_local0.getData = f12_arg2
	f12_local0.setVisible = CoD.ListBoxButton.setVisible
	local f12_local1 = LUI.UIImage.new()
	f12_local1:setLeftRight(true, true, 0, 0)
	f12_local1:setTopBottom(true, true, 0, 0)
	f12_local1:setAlpha(0.1)
	f12_local1:setRGB(0, 0, 0)
	local f12_local2 = LUI.UIImage.new()
	f12_local2:setLeftRight(true, true, 0, 0)
	f12_local2:setTopBottom(true, true, 0, 0)
	f12_local2:setAlpha(0.1)
	f12_local2:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
	local f12_local3 = CoD.Border.new(1, CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b, 0)
	f12_local3:registerAnimationState("bg_highlighted", {
		alpha = 1
	})
	f12_local3:registerAnimationState("bg_not_highlighted", {
		alpha = 0
	})
	f12_local0:registerAnimationState("button_highlighted", {
		zoom = f12_arg1
	})
	f12_local0:registerAnimationState("button_not_highlighted", {
		zoom = 0
	})
	f12_local0:registerAnimationState("button_clicked", {
		zoom = -5
	})
	f12_local0.body.buttonBorder = f12_local3
	f12_local0.body.buttonBg = f12_local1
	f12_local0.body:addElement(f12_local1)
	f12_local0.body:addElement(f12_local2)
	f12_local0.body:addElement(f12_local3)
	f12_local0:registerEventHandler("gain_focus", CoD.ListBoxButton.gainFocus)
	f12_local0:registerEventHandler("lose_focus", CoD.ListBoxButton.loseFocus)
	f12_local0:registerEventHandler("click", CoD.ListBoxButton.click)
	f12_local0:registerEventHandler("unclick", CoD.ListBoxButton.unclick)
	if CoD.useMouse then
		f12_local0:setHandleMouse(true)
		f12_local0:registerEventHandler("mouseenter", CoD.ListBoxButton.MouseEnter)
		f12_local0:registerEventHandler("leftmouseup", CoD.ListBoxButton.LeftMouseUp)
		f12_local0:registerEventHandler("leftmousedown", CoD.NullFunction)
	end
	return f12_local0
end
