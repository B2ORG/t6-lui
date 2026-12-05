LUI.UIElement = {
	id = "LUIElement",
	m_defaultAnimationState = {
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1,
		alphaMultiplier = 1
	}
}
LUI.UIContainer = {}
function LUI.UIElement.addElement(f1_arg0, f1_arg1)
	if f1_arg0:canAddElement(f1_arg1) then
		f1_arg0:addElementToC(f1_arg1)
	end
end
function LUI.UIElement.addElementBefore(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1:getParent()
	if not f2_local0 then
		error("LUI Error: Element has no parent!")
		return
	end
	if f2_local0:canAddElement(f2_arg0) then
		f2_arg0:addElementBeforeInC(f2_arg1)
	end
end
function LUI.UIElement.addElementAfter(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg1:getParent()
	if not f3_local0 then
		error("LUI Error: Element has no parent!")
		return
	end
	if f3_local0:canAddElement(f3_arg0) then
		f3_arg0:addElementAfterInC(f3_arg1)
	end
end
function LUI.UIElement.canAddElement(f4_arg0, f4_arg1)
	if f4_arg1 == nil then
		error("LUI Error: Tried to add nil element!")
		return false
	end
	if f4_arg1:getParent() == f4_arg0 then
		return false
	end
	return true
end
function LUI.UIElement.isClosed(f5_arg0)
	return f5_arg0:getParent() == nil
end
function LUI.UIElement.close(f6_arg0)
	local f6_local0 = f6_arg0:getParent()
	if f6_local0 ~= nil then
		f6_local0:removeElement(f6_arg0)
	end
end
function LUI.UIElement.closeAndRefocus(f7_arg0, f7_arg1)
	if f7_arg0:isInFocus() then
		f7_arg0:processEvent(LUI.UIButton.LoseFocusEvent)
		f7_arg1:processEvent(LUI.UIButton.GainFocusEvent)
	end
	f7_arg0:close()
end
function LUI.UIElement.getFullID(f8_arg0)
	local f8_local0 = f8_arg0.id
	local f8_local1 = f8_arg0:getParent()
	while f8_local1 do
		f8_local0 = f8_local1.id .. "/" .. f8_local0
		f8_local1 = f8_local1:getParent()
	end
	return f8_local0
end
function LUI.UIElement.isInputDisabledOnChain(f9_arg0)
	while f9_arg0 do
		if f9_arg0.m_inputDisabled then
			return true
		end
		f9_arg0 = f9_arg0:getParent()
	end
	return false
end
function LUI.UIElement.setMouseDisabled(f10_arg0, f10_arg1)
	f10_arg0.m_leftMouseDown = nil
	f10_arg0.m_rightMouseDown = nil
	f10_arg0.m_mouseDisabled = f10_arg1
	if CoD.isPC then
		CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_NORMAL)
	end
end
function LUI.UIElement.setRestrictMouseInsideElement(f11_arg0, f11_arg1)
	f11_arg0.m_restrictMouseInside = f11_arg1
end
function LUI.UIElement.setHandleMouseAnim(f12_arg0, f12_arg1)
	f12_arg0.handleMouseAnim = f12_arg1
end
function LUI.UIElement.setHandleMouse(f13_arg0, f13_arg1)
	f13_arg0.handleMouseMove = f13_arg1
	f13_arg0.handleMouseButton = f13_arg1
end
function LUI.UIElement.setHandleMouseMove(f14_arg0, f14_arg1)
	f14_arg0.handleMouseMove = f14_arg1
end
function LUI.UIElement.setHandleMouseButton(f15_arg0, f15_arg1)
	f15_arg0.handleMouseButton = f15_arg1
end
function LUI.UIElement.IsMouseInsideElement(f16_arg0, f16_arg1)
	local f16_local0 = false
	local f16_local1, f16_local2 = ProjectRootCoordinate(f16_arg1.rootName, f16_arg1.x, f16_arg1.y)
	if f16_local1 == nil or f16_local2 == nil then
		return f16_local0
	end
	local f16_local3, f16_local4, f16_local5, f16_local6 = f16_arg0:getRect()
	if f16_local3 ~= nil and f16_local4 <= f16_local2 and f16_local2 <= f16_local6 and f16_local3 <= f16_local1 and f16_local1 <= f16_local5 then
		f16_local0 = true
	end
	return f16_local0, f16_local1, f16_local2
end
function LUI.UIElement.MouseClear(f17_arg0, f17_arg1)
	f17_arg0.m_leftMouseDown = nil
	f17_arg0.m_rightMouseDown = nil
	f17_arg0:dispatchEventToChildren(f17_arg1)
end
function LUI.UIElement.MouseMoveEvent(f18_arg0, f18_arg1)
	if f18_arg0.m_inputDisabled or f18_arg0.m_mouseDisabled then
		return
	end
	if f18_arg0.handleMouseMove and not f18_arg1.waitingForKeyBind then
		local f18_local0, f18_local1, f18_local2 = LUI.UIElement.IsMouseInsideElement(f18_arg0, f18_arg1)
		if f18_local0 then
			if f18_arg0.m_focusable and not f18_arg0:isInFocus() then
				if LUI.currentMouseFocus ~= nil then
					LUI.currentMouseFocus:processEvent({
						name = "lose_focus",
						controller = f18_arg1.controller
					})
					LUI.currentMouseFocus.m_mouseOver = nil
				end
				f18_arg0:processEvent({
					name = "gain_focus",
					controller = f18_arg1.controller
				})
				if f18_arg0.gainFocusSFX ~= nil then
					Engine.PlaySound(f18_arg0.gainFocusSFX)
				end
				LUI.currentMouseFocus = f18_arg0
			end
			if f18_arg0.m_mouseOver == nil then
				f18_arg0.m_mouseOver = true
				if f18_arg0.m_eventHandlers.mouseenter ~= nil then
					f18_arg0.m_eventHandlers.mouseenter(f18_arg0, {
						name = "mouseenter",
						controller = f18_arg1.controller,
						root = f18_arg1.root,
						x = f18_local1,
						y = f18_local2
					})
				end
			end
			if f18_arg0.m_eventHandlers.mouseover ~= nil then
				f18_arg0.m_eventHandlers.mouseover(f18_arg0, {
					name = "mouseover",
					controller = f18_arg1.controller,
					root = f18_arg1.root,
					x = f18_local1,
					y = f18_local2
				})
			end
			if f18_arg0.handleMouseAnim and f18_arg0.m_leftMouseDown == nil then
				CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_GRABOPEN)
				CoD.Mouse.InGrabMode = true
			end
		elseif f18_arg0 ~= LUI.currentMouseFocus then
			if f18_arg0:isInFocus() then
				f18_arg0:processEvent({
					name = "lose_focus",
					controller = f18_arg1.controller
				})
			end
			if f18_arg0.m_mouseOver ~= nil then
				f18_arg0.m_mouseOver = nil
				if f18_arg0.m_eventHandlers.mouseleave ~= nil then
					f18_arg0.m_eventHandlers.mouseleave(f18_arg0, {
						name = "mouseleave",
						controller = f18_arg1.controller,
						root = f18_arg1.root
					})
				end
				if f18_arg0.handleMouseAnim and f18_arg0.m_leftMouseDown == nil then
					CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_NORMAL)
				end
			end
		end
		if f18_arg0.m_eventHandlers.mousedrag ~= nil and f18_arg0.m_leftMouseDown ~= nil then
			f18_arg0.m_eventHandlers.mousedrag(f18_arg0, {
				name = "mousedrag",
				controller = f18_arg1.controller,
				root = f18_arg1.root,
				x = f18_local1,
				y = f18_local2
			})
		end
	end
	if not f18_arg0.m_restrictMouseInside or LUI.UIElement.IsMouseInsideElement(f18_arg0, f18_arg1) then
		f18_arg0:dispatchEventToChildren(f18_arg1)
	end
end
function LUI.UIElement.MouseButtonEvent(f19_arg0, f19_arg1)
	if f19_arg0.m_inputDisabled or f19_arg0.m_mouseDisabled then
		return
	end
	if f19_arg0.handleMouseButton then
		local f19_local0, f19_local1, f19_local2 = LUI.UIElement.IsMouseInsideElement(f19_arg0, f19_arg1)
		if f19_arg1.name == "mouseup" or f19_arg1.name == "touchpad_up" then
			if f19_arg1.button == "left" then
				if f19_arg0.handleMouseAnim then
					if f19_local0 then
						CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_GRABOPEN)
					else
						CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_NORMAL)
					end
				end
				if f19_arg0.m_leftMouseDown ~= nil or f19_arg1.name == "touchpad_up" then
					f19_arg0.m_leftMouseDown = nil
					if f19_arg0.m_eventHandlers.leftmouseup ~= nil then
						local f19_local3 = f19_arg0.m_eventHandlers.leftmouseup(f19_arg0, {
							name = "leftmouseup",
							controller = f19_arg1.controller,
							root = f19_arg1.root,
							x = f19_local1,
							y = f19_local2,
							inside = f19_local0
						})
						if f19_local3 then
							return f19_local3
						end
					end
				elseif not f19_local0 and f19_arg0.m_eventHandlers.leftmouseup_outside ~= nil then
					local f19_local3 = f19_arg0.m_eventHandlers.leftmouseup_outside(f19_arg0, {
						name = "leftmouseup_outside",
						controller = f19_arg1.controller,
						root = f19_arg1.root,
						x = f19_local1,
						y = f19_local2,
						inside = f19_local0
					})
					if f19_local3 then
						return f19_local3
					end
				end
			end
			if f19_arg1.button == "right" and f19_arg0.m_rightMouseDown ~= nil then
				f19_arg0.m_rightMouseDown = nil
				if f19_arg0.m_eventHandlers.rightmouseup ~= nil then
					local f19_local3 = f19_arg0.m_eventHandlers.rightmouseup(f19_arg0, {
						name = "rightmouseup",
						controller = f19_arg1.controller,
						root = f19_arg1.root,
						x = f19_local1,
						y = f19_local2,
						inside = f19_local0
					})
					if f19_local3 then
						return f19_local3
					end
				end
			end
		end
		if f19_local0 and (f19_arg1.name == "mousedown" or f19_arg1.name == "touchpad_down") then
			if f19_arg1.button == "left" and f19_arg0.m_eventHandlers.leftmousedown ~= nil and f19_arg0.m_leftMouseDown == nil then
				f19_arg0.m_leftMouseDown = true
				f19_arg0.m_eventHandlers.leftmousedown(f19_arg0, {
					name = "leftmousedown",
					controller = f19_arg1.controller,
					root = f19_arg1.root,
					x = f19_local1,
					y = f19_local2,
					inside = f19_local0
				})
				if f19_arg0.handleMouseAnim then
					CoD.Mouse.SetCursorState(CoD.Mouse.CURSOR_GRABCLOSE)
				end
			end
			if f19_arg1.button == "right" and f19_arg0.m_eventHandlers.rightmousedown ~= nil and f19_arg0.m_rightMouseDown == nil then
				f19_arg0.m_rightMouseDown = true
				f19_arg0.m_eventHandlers.rightmousedown(f19_arg0, {
					name = "rightmousedown",
					controller = f19_arg1.controller,
					root = f19_arg1.root,
					x = f19_local1,
					y = f19_local2,
					inside = f19_local0
				})
			end
		end
	end
	if not f19_arg0.m_restrictMouseInside or LUI.UIElement.IsMouseInsideElement(f19_arg0, f19_arg1) then
		f19_arg0:dispatchEventToChildren(f19_arg1)
	end
end
function LUI.UIElement.GamepadButton(f20_arg0, f20_arg1)
	if f20_arg0.m_inputDisabled then
		return
	end
	if not f20_arg0:handleGamepadButton(f20_arg1) then
		local f20_local0 = f20_arg0.m_ownerController
		if f20_local0 == nil or f20_arg0.m_ownerController == f20_arg1.controller then
			return f20_arg0:dispatchEventToChildren(f20_arg1)
		end
	else
		return true
	end
end
function LUI.UIElement.GamepadButton_DPadOnly(f21_arg0, f21_arg1)
	if f21_arg1.qualifier ~= "dpad" then
		return
	end
	LUI.UIElement.GamepadButton(f21_arg0, f21_arg1)
end
function LUI.UIElement.handleGamepadButton(f22_arg0, f22_arg1)
	if f22_arg0:isInFocus() and f22_arg1.down == true and f22_arg0.m_disableNavigation ~= true then
		if f22_arg0.navigationSounds and f22_arg0.navigationSounds[f22_arg1.button] then
			Engine.PlaySound(f22_arg0.navigationSounds[f22_arg1.button])
		end
		if f22_arg0.navigation[f22_arg1.button] and f22_arg0.navigation[f22_arg1.button].m_focusable then
			f22_arg0:processEvent({
				name = "lose_focus",
				controller = f22_arg1.controller,
				button = f22_arg1.button
			})
			f22_arg0.navigation[f22_arg1.button]:processEvent({
				name = "gain_focus",
				controller = f22_arg1.controller,
				button = f22_arg1.button
			})
			if f22_arg0.navigation[f22_arg1.button].gainFocusSFX then
				Engine.PlaySound(f22_arg0.navigation[f22_arg1.button].gainFocusSFX)
			end
			return true
		end
	end
end
function LUI.UIElement.gainFocus(f23_arg0, f23_arg1)
	if f23_arg0.m_focusable then
		f23_arg0:setFocus(true)
		LUI.currentMouseFocus = f23_arg0
	end
	f23_arg0:dispatchEventToChildren(f23_arg1)
end
function LUI.UIElement.loseFocus(f24_arg0, f24_arg1)
	if f24_arg0.m_focusable and f24_arg0:isInFocus() then
		f24_arg0:setFocus(false)
	end
	f24_arg0:dispatchEventToChildren(f24_arg1)
end
function LUI.UIElement.processEvent(f25_arg0, f25_arg1)
	local f25_local0 = f25_arg0.m_eventHandlers[f25_arg1.name]
	if f25_local0 ~= nil then
		return f25_local0(f25_arg0, f25_arg1)
	else
		return f25_arg0:dispatchEventToChildren(f25_arg1)
	end
end
function LUI.UIElement.dispatchEventToRoot(f26_arg0, f26_arg1)
	local f26_local0 = f26_arg0:getParent()
	while f26_local0 do
		local f26_local1 = f26_local0:getParent()
		if f26_local1 == nil then
			local f26_local2 = f26_local0.m_eventHandlers[f26_arg1.name]
			if f26_local2 ~= nil then
				f26_local2(f26_local0, f26_arg1)
			end
			f26_local0:dispatchEventToChildren(f26_arg1)
			return
		end
		f26_local0 = f26_local1
	end
end
function LUI.UIElement.dispatchEventToParent(f27_arg0, f27_arg1)
	local f27_local0 = f27_arg0:getParent()
	while f27_local0 do
		local f27_local1 = f27_local0.m_eventHandlers[f27_arg1.name]
		if f27_local1 then
			return f27_local1(f27_local0, f27_arg1)
		end
		f27_local0 = f27_local0:getParent()
	end
end
function LUI.UIElement.dispatchEventToChildren(f28_arg0, f28_arg1)
	local f28_local0 = f28_arg0:getFirstChild()
	if f28_local0 == nil then
		return
	end
	while f28_local0 ~= nil do
		local f28_local1 = f28_local0:getNextSibling()
		local f28_local2 = f28_local0:processEvent(f28_arg1)
		if f28_local2 then
			return f28_local2
		end
		f28_local0 = f28_local1
	end
end
function LUI.UIElement.registerChildEventHandler(f29_arg0, f29_arg1)
	f29_arg0.m_eventsHandledByChildren[f29_arg1] = true
	local f29_local0 = f29_arg0:getParent()
	if f29_local0 ~= nil then
		f29_local0:registerChildEventHandler(f29_arg1)
	end
end
function LUI.UIElement.registerEventHandler(f30_arg0, f30_arg1, f30_arg2)
	f30_arg0.m_eventHandlers[f30_arg1] = f30_arg2
end
function LUI.UIElement.isFocusable(f31_arg0)
	return f31_arg0.m_focusable
end
function LUI.UIElement.makeFocusable(f32_arg0)
	f32_arg0.m_focusable = true
	f32_arg0.navigation = {}
end
function LUI.UIElement.makeNotFocusable(f33_arg0)
	f33_arg0.m_focusable = false
end
function LUI.UIElement.isIDNamed(f34_arg0)
	if string.find(f34_arg0.id, ".") then
		return true
	end
	return false
end
function LUI.UIElement.getFirstInFocus(f35_arg0)
	if f35_arg0:isInFocus() then
		return f35_arg0
	end
	local f35_local0 = f35_arg0:getFirstChild()
	while f35_local0 do
		local f35_local1 = f35_local0:getFirstInFocus()
		if f35_local1 then
			return f35_local1
		end
		f35_local0 = f35_local0:getNextSibling()
	end
	local f35_local1 = f35_arg0:getNextSibling()
	if f35_local1 then
		return f35_local1:getFirstInFocus()
	end
end
function LUI.UIElement.saveState(f36_arg0)
	if not f36_arg0:isIDNamed() then
		error("LUI Error: Tried to save menu state, but element has no name: " .. f36_arg0:getFullID())
		return
	end
	if f36_arg0:getFirstChild() then
		local f36_local0 = f36_arg0:getFirstChild():getFirstInFocus()
		if f36_local0 then
			if not f36_local0:isIDNamed() then
				error("LUI Error: Tried to save menu state, but focused element has no name: " .. f36_local0:getFullID())
				return
			end
			LUI.savedMenuStates[f36_arg0.id] = {
				id = f36_local0.id,
				data = f36_local0.saveData
			}
		else
			LUI.savedMenuStates[f36_arg0.id] = nil
		end
	end
end
function LUI.UIElement.clearSavedState(f37_arg0)
	if not f37_arg0:isIDNamed() then
		error("LUI Error: Tried to save menu state, but element has no name: " .. f37_arg0:getFullID())
		return
	end
	LUI.savedMenuStates[f37_arg0.id] = nil
end
function LUI.UIElement.restoreState(f38_arg0)
	if not f38_arg0:isIDNamed() then
		error("LUI Error: Tried to restore menu state, but element has no name: " .. f38_arg0:getFullID())
		return
	end
	local f38_local0 = LUI.savedMenuStates[f38_arg0.id]
	if f38_local0 ~= nil and f38_local0.id then
		return f38_arg0:processEvent({
			name = "restore_focus",
			id = f38_local0.id,
			data = f38_local0.data
		})
	end
end
function LUI.UIElement.restoreFocus(f39_arg0, f39_arg1)
	if f39_arg0.id == f39_arg1.id then
		f39_arg0:processEvent({
			name = "gain_focus"
		})
		return true
	end
	return f39_arg0:dispatchEventToChildren(f39_arg1)
end
function LUI.UIElement.animate(f40_arg0, f40_arg1)
	if f40_arg0.m_animationStates[f40_arg1.animationStateName] then
		f40_arg0:animateToState(f40_arg1.animationStateName, f40_arg1.duration, f40_arg1.easeIn, f40_arg1.easeOut)
		if f40_arg1.animateChildren then
			f40_arg0:dispatchEventToChildren(f40_arg1)
		end
	else
		f40_arg0:dispatchEventToChildren(f40_arg1)
	end
end
function LUI.UIElement.hide(f41_arg0)
	f41_arg0:setAlpha(0)
	f41_arg0.m_inputDisabled = true
end
function LUI.UIElement.show(f42_arg0)
	f42_arg0:setAlpha(1)
	f42_arg0.m_inputDisabled = nil
end
function LUI.UIElement.rotateRandomly(f43_arg0, f43_arg1)
	if not f43_arg0.m_eventHandlers.rotate_randomly then
		f43_arg0:registerEventHandler("rotate_randomly", LUI.UIElement.rotateRandomly)
		f43_arg0:addElement(LUI.UITimer.new(2500, "rotate_randomly", false, f43_arg0))
	end
	f43_arg0:beginAnimation("rotate_randomly", 2500, true, true)
	f43_arg0:setXRot(math.random(-45, 45))
	f43_arg0:setYRot(math.random(-45, 45))
end
function LUI.UIElement.spinRandomly(f44_arg0, f44_arg1)
	if not f44_arg0.m_eventHandlers.spin_randomly then
		f44_arg0:registerEventHandler("spin_randomly", LUI.UIElement.rotateRandomly)
		f44_arg0:addElement(LUI.UITimer.new(2500, "spin_randomly", false, f44_arg0))
	end
	f44_arg0:beginAnimation("rotate_randomly", 2500, true, true)
	f44_arg0:setZRot(math.random(-90, 90))
end
function LUI.UIElement.flicker(f45_arg0, f45_arg1, f45_arg2, f45_arg3, f45_arg4, f45_arg5, f45_arg6)
	if not f45_arg1 then
		f45_arg1 = 1000
	end
	if not f45_arg2 then
		f45_arg2 = 1
	end
	if not f45_arg3 then
		f45_arg3 = 0.2
	end
	if not f45_arg4 then
		f45_arg4 = 0.7
	end
	if not f45_arg5 then
		f45_arg5 = 50
	end
	if not f45_arg6 then
		f45_arg6 = 150
	end
	f45_arg0.lowFlickerAlpha = f45_arg3
	f45_arg0.highFlickerAlpha = f45_arg4
	f45_arg0.endFlickerAlpha = f45_arg2
	f45_arg0:registerEventHandler("close_flicker_timer", LUI.UIElement.CloseFlickerTimer)
	f45_arg0:alternateStates(f45_arg1, LUI.UIElement.LowFlickerAlternate, LUI.UIElement.HighFlickerAlternate, f45_arg5, f45_arg6, LUI.UIElement.EndFlickerAlternate)
end
function LUI.UIElement.LowFlickerAlternate(f46_arg0, f46_arg1)
	f46_arg0:beginAnimation("lower_alpha", f46_arg1)
	f46_arg0:setAlpha(f46_arg0.lowFlickerAlpha)
end
function LUI.UIElement.HighFlickerAlternate(f47_arg0, f47_arg1)
	f47_arg0:beginAnimation("raise_alpha", f47_arg1)
	f47_arg0:setAlpha(f47_arg0.highFlickerAlpha)
end
function LUI.UIElement.EndFlickerAlternate(f48_arg0, f48_arg1)
	f48_arg0:beginAnimation("end_alpha", f48_arg1)
	f48_arg0:setAlpha(f48_arg0.endFlickerAlpha)
	f48_arg0.lowFlickerAlpha = nil
	f48_arg0.highFlickerAlpha = nil
	f48_arg0.endFlickerAlpha = nil
end
function LUI.UIElement.CloseFlickerTimer(f49_arg0, f49_arg1)
	if f49_arg0.lowFlickerAlpha then
		f49_arg0:closeStateAlternator()
	end
end
function LUI.UIElement.closeStateAlternator(f50_arg0)
	if f50_arg0.alternatorTimer then
		f50_arg0.alternatorTimer:close()
		f50_arg0.alternatorTimer = nil
	end
	if f50_arg0.alternatorEnd then
		f50_arg0:alternatorEnd()
		f50_arg0.alternatorEnd = nil
	end
end
function LUI.UIElement.UpdateStateAlternater(f51_arg0, f51_arg1)
	if f51_arg1.next ~= "first" and f51_arg1.next ~= "second" then
		f51_arg0:closeStateAlternator()
		return
	end
	local f51_local0 = "first"
	local f51_local1 = f51_arg1.func2
	if f51_arg1.next == "first" then
		f51_local0 = "second"
		f51_local1 = f51_arg1.func1
	end
	local f51_local2 = math.random(f51_arg1.lowTime, f51_arg1.highTime)
	if f51_arg1.timeLeft <= f51_local2 and not f51_arg1.isInfinite then
		f51_local2 = f51_arg1.timeLeft + 1
		f51_local0 = "final"
	end
	f51_local1(f51_arg0, f51_local2)
	local f51_local3 = -1
	if not f51_arg1.isInfinite then
		f51_local3 = f51_arg1.timeLeft - f51_local2
	end
	f51_arg0.alternatorTimer = LUI.UITimer.new(f51_local2, {
		name = "update_state_alternate",
		isInfinite = f51_arg1.isInfinite,
		next = f51_local0,
		func1 = f51_arg1.func1,
		func2 = f51_arg1.func2,
		timeLeft = f51_local3,
		lowTime = f51_arg1.lowTime,
		highTime = f51_arg1.highTime
	}, true, f51_arg0)
	f51_arg0:addElement(f51_arg0.alternatorTimer)
end
function LUI.UIElement.alternateStates(f52_arg0, f52_arg1, f52_arg2, f52_arg3, f52_arg4, f52_arg5, f52_arg6)
	if f52_arg0.alternatorEnd then
		return
	end
	if not f52_arg1 then
		f52_arg1 = 1000
	end
	if f52_arg2 == nil or f52_arg3 == nil then
		return
	end
	if f52_arg6 == nil then
		f52_arg6 = f52_arg3
	end
	if not f52_arg4 then
		f52_arg4 = 50
	end
	if not f52_arg5 then
		f52_arg5 = 150
	end
	f52_arg0.alternatorEnd = f52_arg6
	f52_arg0:registerEventHandler("update_state_alternate", LUI.UIElement.UpdateStateAlternater)
	f52_arg0:processEvent({
		name = "update_state_alternate",
		isInfinite = f52_arg1 == 0,
		next = "first",
		func1 = f52_arg2,
		func2 = f52_arg3,
		timeLeft = f52_arg1,
		lowTime = f52_arg4,
		highTime = f52_arg5
	})
end
function LUI.UIElement.CloseAnimationQueue(f53_arg0)
	if f53_arg0.queueTimer then
		f53_arg0.queueTimer:close()
		f53_arg0.queueTimer = nil
	end
end
function LUI.UIElement.QueueAnimation(f54_arg0, f54_arg1)
	if #f54_arg1.queue == 0 or not f54_arg0.queueTimer then
		LUI.UIElement.CloseAnimationQueue(f54_arg0)
		return
	end
	local f54_local0 = f54_arg1.queue
	local f54_local1 = f54_local0[1].funct
	local f54_local2 = f54_local0[1].time
	if f54_local2 == nil then
		f54_local2 = 0
	end
	if f54_local1 then
		f54_local1(f54_arg0, f54_local2, f54_local0[1])
	end
	if f54_arg1.repeats then
		table.insert(f54_local0, f54_local0[1])
	end
	table.remove(f54_local0, 1)
	f54_arg0.queueTimer.interval = f54_local2
end
function LUI.UIElement.animationQueue(f55_arg0, f55_arg1, f55_arg2, f55_arg3)
	if f55_arg0.queueTimer or not f55_arg1 then
		return
	end
	f55_arg0:registerEventHandler("queue_animation", LUI.UIElement.QueueAnimation)
	local f55_local0 = 0
	if f55_arg2 then
		f55_local0 = f55_arg2
	end
	f55_arg0.queueTimer = LUI.UITimer.new(f55_local0, {
		name = "queue_animation",
		repeats = f55_arg3,
		queue = f55_arg1
	}, false, f55_arg0)
	f55_arg0:addElement(f55_arg0.queueTimer)
end
function LUI.UIElement.ViewportAnimation(f56_arg0, f56_arg1)
	if not f56_arg0.viewportScaleTime then
		f56_arg0.viewportScaleTime = f56_arg1.timeElapsed
	else
		f56_arg0.viewportScaleTime = f56_arg0.viewportScaleTime + f56_arg1.timeElapsed
	end
	local f56_local0 = f56_arg0.viewportScaleTime / f56_arg1.scaleDuration
	if f56_local0 > 1 then
		f56_local0 = 1
		f56_arg1.timer:close()
		f56_arg0.viewportScaleTime = nil
	end
	local f56_local1 = f56_arg1.startScale + (f56_arg1.endScale - f56_arg1.startScale) * f56_local0
	Engine.SetViewport(f56_arg1.controller, 0.1 - f56_local1 / 10, 0.5 - f56_local1 / 2, f56_local1)
end
function LUI.UIElement.animateViewport(f57_arg0, f57_arg1, f57_arg2, f57_arg3, f57_arg4)
	f57_arg0:addElement(LUI.UITimer.new(1, {
		name = "viewport_animation",
		controller = f57_arg1,
		startScale = f57_arg2,
		endScale = f57_arg3,
		scaleDuration = f57_arg4
	}, false, f57_arg0))
end
function LUI.UIElement.animateToNextState(f58_arg0, f58_arg1, f58_arg2, f58_arg3, f58_arg4)
	return function (f59_arg0, f59_arg1)
		if not f59_arg1.interrupted then
			f59_arg0:animateToState(f58_arg1, f58_arg2, f58_arg3, f58_arg4)
		end
	end
end
function LUI.UIElement.CompleteAnimationEvent(f60_arg0, f60_arg1)
	f60_arg0:completeAnimation()
	f60_arg0:dispatchEventToChildren(f60_arg1)
end
function LUI.UIElement.UpdateSafeArea(f61_arg0, f61_arg1, f61_arg2)
	if f61_arg2 == nil and f61_arg1 ~= nil then
		f61_arg2 = f61_arg1.controller
	end
	local f61_local0, f61_local1, f61_local2, f61_local3 = Engine.GetUserSafeAreaForController(f61_arg2)
	f61_arg0:setLeftRight(false, false, f61_local0, f61_local2)
	f61_arg0:setTopBottom(false, false, f61_local1, f61_local3)
end
function LUI.UIElement.sizeToSafeArea(f62_arg0, f62_arg1)
	f62_arg0:UpdateSafeArea(nil, f62_arg1)
	f62_arg0:registerEventHandler("update_safe_area", f62_arg0.UpdateSafeArea)
end
function LUI.UIElement.playBitchinFX(f63_arg0, f63_arg1, f63_arg2, f63_arg3)
	f63_arg0:setShaderVector(0, 0, 0, 0, 0)
	f63_arg0:beginAnimation("bitchin", f63_arg1, f63_arg2, f63_arg3)
	f63_arg0:setShaderVector(0, 1, 0, 0, 0)
end
function LUI.UIElement.playBitchinFXReverse(f64_arg0, f64_arg1, f64_arg2, f64_arg3)
	f64_arg0:setShaderVector(0, 1, 0, 0, 0)
	f64_arg0:beginAnimation("bitchin", f64_arg1, f64_arg2, f64_arg3)
	f64_arg0:setShaderVector(0, 0, 0, 0, 0)
end
function LUI.UIElement.setClass(f65_arg0, f65_arg1)
	local f65_local0 = getmetatable(f65_arg0)
	local f65_local1 = f65_local0.__newindex
	local f65_local2 = getmetatable(f65_local1)
	if not f65_local2 then
		f65_local2 = {
			__index = f65_arg1
		}
		setmetatable(f65_local1, f65_local2)
	else
		f65_local2.__index = f65_arg1
	end
	local f65_local3 = getmetatable(f65_local1.m_eventHandlers)
	if not f65_local3 then
		f65_local3 = {
			__index = f65_arg1.m_eventHandlers
		}
		setmetatable(f65_local1.m_eventHandlers, f65_local3)
	else
		f65_local3.__index = f65_arg1.m_eventHandlers
	end
end
LUI.UIElement.m_eventHandlers = {
	complete_animation = LUI.UIElement.CompleteAnimationEvent,
	mousemove = LUI.UIElement.MouseMoveEvent,
	mousedown = LUI.UIElement.MouseButtonEvent,
	mouseup = LUI.UIElement.MouseButtonEvent,
	mouseclear = LUI.UIElement.MouseClear,
	gamepad_button = LUI.UIElement.GamepadButton,
	gain_focus = LUI.UIElement.gainFocus,
	lose_focus = LUI.UIElement.loseFocus,
	restore_focus = LUI.UIElement.restoreFocus,
	close = LUI.UIElement.close,
	animate = LUI.UIElement.animate,
	viewport_animation = LUI.UIElement.ViewportAnimation,
	touchpad_move = LUI.UIElement.MouseMoveEvent,
	touchpad_down = LUI.UIElement.MouseButtonEvent,
	touchpad_up = LUI.UIElement.MouseButtonEvent
}
function LUI.UIElement.new(f66_arg0)
	local f66_local0 = ConstructLUIElement()
	LUI.UIElement.setClass(f66_local0, LUI.UIElement)
	f66_local0:setLayoutCached(false)
	if not f66_arg0 then
		f66_local0:registerAnimationState("default", LUI.UIElement.m_defaultAnimationState)
	else
		f66_local0:registerAnimationState("default", f66_arg0)
	end
	f66_local0:animateToState("default")
	return f66_local0
end
LUI.UIElement.ContainerState = {
	left = 0,
	top = 0,
	right = 0,
	bottom = 0,
	leftAnchor = true,
	topAnchor = true,
	rightAnchor = true,
	bottomAnchor = true
}
function LUI.UIContainer.new()
	return LUI.UIElement.new(LUI.UIElement.ContainerState)
end
