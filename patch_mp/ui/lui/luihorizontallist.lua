LUI.UIHorizontalList = {}
local function f0_local0__0_K_j_a_A_V_d(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f1_arg1,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	})
	f1_local0:setPriority(f1_arg2)
	f1_arg0:addElement(f1_local0)
	return f1_local0
end
function LUI.UIHorizontalList.new(f2_arg0)
	local f2_local0 = LUI.UIElement.new(f2_arg0)
	f2_local0.id = "LUIHorizontalList"
	f2_local0:setupUIHorizontalList()
	f2_local0.addSpacer = f0_local0__0_K_j_a_A_V_d
	f2_local0.addElement = LUI.UIHorizontalList.AddElement
	f2_local0.removeElement = LUI.UIHorizontalList.RemoveElement
	f2_local0:registerEventHandler("gain_focus", LUI.UIHorizontalList.gainFocus)
	return f2_local0
end
function LUI.UIHorizontalList.AddElement(f3_arg0, f3_arg1)
	LUI.UIElement.addElement(f3_arg0, f3_arg1)
	f3_arg0:setLayoutCached(false)
	LUI.UIHorizontalList.UpdateNavigation(f3_arg0)
end
function LUI.UIHorizontalList.RemoveElement(f4_arg0, f4_arg1)
	LUI.UIElement.removeElement(f4_arg0, f4_arg1)
	f4_arg0:setLayoutCached(false)
	LUI.UIHorizontalList.UpdateNavigation(f4_arg0)
end
function LUI.UIHorizontalList.UpdateNavigation(f5_arg0)
	local f5_local0
	local f5_local1
	local f5_local2 = f5_arg0:getFirstChild()
	while f5_local2 ~= nil do
		if f5_local2.m_focusable then
			if f5_local0 == nil then
				f5_local0 = f5_local2
			end
			if f5_local1 ~= nil then
				f5_local1.navigation.right = f5_local2
				f5_local2.navigation.left = f5_local1
			end
			if f5_local2.navigation ~= nil and f5_arg0.navigation ~= nil then
				if f5_local2.navigation.down == nil and f5_arg0.navigation.down ~= nil then
					f5_local2.navigation.down = f5_arg0.navigation.down
				end
				if f5_local2.navigation.up == nil and f5_arg0.navigation.up ~= nil then
					f5_local2.navigation.up = f5_arg0.navigation.up
				end
			end
			f5_local1 = f5_local2
		end
		f5_local2 = f5_local2:getNextSibling()
	end
	if f5_local1 ~= nil then
		if f5_arg0.navigation ~= nil and f5_arg0.navigation.right ~= nil and f5_arg0.navigation.right.m_focusable == true then
			f5_local1.navigation.right = f5_arg0.navigation.right
			f5_arg0.navigation.right.navigation.left = f5_local1
		elseif f5_local1 ~= f5_local0 then
			f5_local1.navigation.right = f5_local0
			f5_local0.navigation.left = f5_local1
		end
		if f5_arg0.navigation ~= nil and f5_arg0.navigation.left ~= nil and f5_arg0.navigation.left.m_focusable == true then
			f5_local0.navigation.left = f5_arg0.navigation.left
			f5_arg0.navigation.left.navigation.right = f5_local0
		end
	end
end
function LUI.UIHorizontalList.gainFocus(f6_arg0)
	local f6_local0
	local f6_local1 = f6_arg0:getFirstChild()
	while f6_local1 ~= nil do
		if f6_local1.m_focusable and f6_local0 == nil then
			f6_local0 = f6_local1
		end
		f6_local1 = f6_local1:getNextSibling()
	end
	if f6_local0 ~= nil then
		f6_local0:processEvent({
			name = "gain_focus"
		})
	end
end
