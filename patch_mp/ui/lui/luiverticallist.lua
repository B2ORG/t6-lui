LUI.UIVerticalList = {}
function LUI.UIVerticalList.AddSpacer(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f1_arg1
	})
	f1_local0:setPriority(f1_arg2)
	f1_arg0:addElement(f1_local0)
	return f1_local0
end
function LUI.UIVerticalList.new(f2_arg0)
	local f2_local0 = LUI.UIElement.new(f2_arg0)
	f2_local0.id = "LUIVerticalList"
	f2_local0:setupUIVerticalList()
	f2_local0.addSpacer = LUI.UIVerticalList.AddSpacer
	f2_local0.addElement = LUI.UIVerticalList.AddElement
	f2_local0.removeElement = LUI.UIVerticalList.RemoveElement
	f2_local0.addElementToTop = LUI.UIVerticalList.AddElementToTop
	f2_local0.selectElementIndex = LUI.UIVerticalList.SelectElementIndex
	f2_local0.addNavigationFailSound = LUI.UIVerticalList.AddNavigationFailSound
	f2_local0.addNavigationFocusSound = LUI.UIVerticalList.AddNavigationFocusSound
	f2_local0:registerEventHandler("gain_focus", LUI.UIVerticalList.gainFocus)
	f2_local0:registerEventHandler("gain_focus_skip_disabled", LUI.UIVerticalList.gainFocusSkipDisabled)
	return f2_local0
end
function LUI.UIVerticalList.AddElement(f3_arg0, f3_arg1)
	LUI.UIElement.addElement(f3_arg0, f3_arg1)
	f3_arg0:setLayoutCached(false)
	LUI.UIVerticalList.UpdateNavigation(f3_arg0)
end
function LUI.UIVerticalList.RemoveElement(f4_arg0, f4_arg1)
	LUI.UIElement.removeElement(f4_arg0, f4_arg1)
	f4_arg0:setLayoutCached(false)
	LUI.UIVerticalList.UpdateNavigation(f4_arg0)
end
function LUI.UIVerticalList.AddElementToTop(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg0:getFirstChild()
	if f5_local0 ~= nil then
		LUI.UIElement.addElementBefore(f5_arg1, f5_local0)
		f5_arg0:setLayoutCached(false)
		LUI.UIVerticalList.UpdateNavigation(f5_arg0)
	else
		LUI.UIVerticalList.AddElement(f5_arg0, f5_arg1)
		f5_arg0:setLayoutCached(false)
		LUI.UIVerticalList.UpdateNavigation(f5_arg0)
	end
end
function LUI.UIVerticalList.SelectElementIndex(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg0:getFirstChild()
	local f6_local1 = 0
	while f6_local0 ~= nil do
		if f6_local0.m_focusable then
			f6_local1 = f6_local1 + 1
			if f6_local1 == f6_arg1 then
				f6_local0:processEvent({
					name = "gain_focus"
				})
			else
				f6_local0:processEvent({
					name = "lose_focus"
				})
			end
		end
		f6_local0 = f6_local0:getNextSibling()
	end
end
function LUI.UIVerticalList.UpdateNavigation(f7_arg0)
	local f7_local0
	local f7_local1
	local f7_local2 = f7_arg0:getFirstChild()
	while f7_local2 ~= nil do
		if f7_local2.m_focusable then
			if f7_local0 == nil then
				f7_local0 = f7_local2
			end
			if f7_local1 ~= nil then
				f7_local1.navigation.down = f7_local2
				f7_local2.navigation.up = f7_local1
			end
			if f7_local2.navigation ~= nil and f7_arg0.navigation ~= nil then
				if f7_local2.navigation.left == nil and f7_arg0.navigation.left ~= nil then
					f7_local2.navigation.left = f7_arg0.navigation.left
				end
				if f7_local2.navigation.right == nil and f7_arg0.navigation.right ~= nil then
					f7_local2.navigation.right = f7_arg0.navigation.right
				end
			end
			if f7_arg0.navigationFocusSound ~= nil then
				f7_local2.gainFocusSFX = f7_arg0.navigationFocusSound
			end
			if f7_local2.navigationSounds then
				f7_local2.navigationSounds.up = nil
				f7_local2.navigationSounds.down = nil
			end
			f7_local1 = f7_local2
		end
		f7_local2 = f7_local2:getNextSibling()
	end
	if f7_local1 ~= nil and not f7_arg0.disableWrapping then
		if f7_arg0.navigation ~= nil and f7_arg0.navigation.down ~= nil and f7_arg0.navigation.down.m_focusable == true then
			f7_local1.navigation.down = f7_arg0.navigation.down
			f7_arg0.navigation.down.navigation.up = f7_local1
		elseif f7_local1 ~= f7_local0 then
			f7_local1.navigation.down = f7_local0
			f7_local0.navigation.up = f7_local1
		else
			f7_local1.navigation.down = nil
			f7_local1.navigation.up = nil
		end
		if f7_arg0.navigation ~= nil and f7_arg0.navigation.up ~= nil and f7_arg0.navigation.up.m_focusable == true then
			f7_local0.navigation.up = f7_arg0.navigation.up
			f7_arg0.navigation.up.navigation.down = f7_local0
		end
	elseif f7_local1 ~= nil and f7_arg0.disableWrapping and f7_arg0.navigationFailSound then
		f7_local0.navigationSounds = {}
		f7_local1.navigationSounds = {}
		f7_local0.navigationSounds.up = f7_arg0.navigationFailSound
		f7_local1.navigationSounds.down = f7_arg0.navigationFailSound
	end
end
function LUI.UIVerticalList.gainFocus(f8_arg0)
	local f8_local0
	local f8_local1 = f8_arg0:getFirstChild()
	while f8_local1 ~= nil do
		if f8_local1.m_focusable and f8_local0 == nil then
			f8_local0 = f8_local1
		end
		f8_local1 = f8_local1:getNextSibling()
	end
	if f8_local0 ~= nil then
		f8_local0:processEvent({
			name = "gain_focus"
		})
	end
end
function LUI.UIVerticalList.gainFocusSkipDisabled(f9_arg0)
	local f9_local0
	local f9_local1
	local f9_local2 = f9_arg0:getFirstChild()
	while f9_local2 ~= nil do
		if f9_local2.m_focusable then
			if f9_local0 == nil then
				f9_local0 = f9_local2
			end
			if not f9_local2.disabled then
				f9_local1 = f9_local2
				break
			end
		end
		f9_local2 = f9_local2:getNextSibling()
	end
	if f9_local1 ~= nil then
		f9_local0 = f9_local1
	end
	if f9_local0 ~= nil then
		f9_local0:processEvent({
			name = "gain_focus"
		})
	end
end
function LUI.UIVerticalList.AddNavigationFocusSound(f10_arg0, f10_arg1)
	f10_arg0.navigationFocusSound = f10_arg1
	LUI.UIVerticalList.UpdateNavigation(f10_arg0)
end
function LUI.UIVerticalList.AddNavigationFailSound(f11_arg0, f11_arg1)
	f11_arg0.navigationFailSound = f11_arg1
	LUI.UIVerticalList.UpdateNavigation(f11_arg0)
end
