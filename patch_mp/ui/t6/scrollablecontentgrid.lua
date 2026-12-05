require("T6.ContentgridButton")
CoD.ScrollableContentGrid = {}
CoD.ScrollableContentGrid.Spacing = 5
CoD.ScrollableContentGrid.ItemSize = 100
CoD.ScrollableContentGrid.ItemWidth = 110
CoD.ScrollableContentGrid.ItemHeight = 90
CoD.ScrollableContentGrid.PositionTextFont = "ExtraSmall"
local function f0_local0_4_i_k_c_e_x_w(f1_arg0, f1_arg1)
	if f1_arg0.m_numTotalItems <= f1_arg0.m_numItems and f1_arg0.m_scrollBarContainer then
		f1_arg0.m_scrollBarContainer:close()
		return
	end
	local f1_local0
	local f1_local1
	local f1_local2
	if not f1_arg0.m_scrollBarContainer:getParent() then
		f1_arg0:addElement(f1_arg0.m_scrollBarContainer)
	end
	if f1_arg0.m_scrollBarContainer and f1_arg0.m_scrollBarContainer.scrollBar then
		f1_local0 = f1_arg0.m_scrollBarContainer.scrollBar
		f1_local0:beginAnimation("scroll", 100)
	else
		f1_local0 = LUI.UIElement.new()
		f1_local0.barBG = LUI.UIImage.new()
		f1_local0.barBgGrad = LUI.UIImage.new()
	end
	local f1_local3 = 2
	local f1_local4 = f1_arg0.m_totalHeight
	local f1_local5 = math.ceil(f1_arg0.m_numTotalItems / f1_arg0.m_numItemsWide)
	local f1_local6 = f1_arg0.m_numItemsTall / f1_local5 * f1_local4 - f1_local3 * 2
	local f1_local7 = math.ceil((f1_arg0.m_pageStartIndex - 1) / f1_arg0.m_numItemsWide)
	local f1_local8 = f1_local7 / f1_local5 * f1_local4 + f1_local3
	f1_local0:setLeftRight(true, true, f1_local3, -f1_local3)
	f1_local0:setTopBottom(true, false, f1_local8, f1_local8 + f1_local6)
	f1_local1 = f1_local0.barBG
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, true, 0, 0)
	f1_local1:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f1_local0:addElement(f1_local1)
	f1_local2 = f1_local0.barBgGrad
	f1_local2:setLeftRight(true, true, 0, 0)
	f1_local2:setTopBottom(true, true, 0, 0)
	f1_local2:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
	f1_local2:setAlpha(0.4)
	f1_local0:addElement(f1_local2)
	f1_arg0.m_scrollBarContainer.scrollBar = f1_local0
	f1_arg0.m_scrollBarContainer:addElement(f1_local0)
end
local function f0_local1_H_a_k_d_g_w_q(f2_arg0, f2_arg1)
	local f2_local0 = 20
	local f2_local1 = math.ceil(f2_arg0.m_numTotalItems / f2_arg0.m_numItemsWide)
	local f2_local2 = math.min(f2_local1, f2_arg0.m_numItemsTall)
	local f2_local3 = f2_local2 * f2_arg0.m_itemHeight + f2_arg0.m_spacing * (f2_local2 - 1) + f2_local0
	local f2_local4 = CoD.textSize[CoD.ScrollableContentGrid.PositionTextFont]
	local f2_local5 = CoD.fonts[CoD.ScrollableContentGrid.PositionTextFont]
	local f2_local6 = Engine.Localize("MENU_SHOWING_X_OF_Y", f2_arg1, f2_arg0.m_numTotalItems)
	local f2_local7, f2_local8, f2_local9, f2_local10 = GetTextDimensions(f2_local6, f2_local5, f2_local4)
	local f2_local11 = f2_local9 - f2_local7
	local f2_local12
	if not f2_arg0.m_positionTextContainer then
		local f2_local13 = 0
		local f2_local14 = 15
		local f2_local15 = 15
		local f2_local16 = 20
		local f2_local17 = f2_local11 + f2_local16 * 2 + f2_local14 + f2_local15
		f2_local12 = LUI.UIElement.new()
		local f2_local18 = 10
		f2_local13 = f2_arg0.m_totalWidth / 2 - f2_local17 / 2 + f2_local18
		f2_local12:setLeftRight(true, false, f2_local13, f2_local13 + f2_local17)
		f2_local12:setTopBottom(true, false, f2_local3, f2_local3 + f2_local4)
		f2_arg0:addElement(f2_local12)
		f2_arg0.m_positionTextContainer = f2_local12
		f2_local13 = 0
		local f2_local19 = LUI.UIText.new()
		f2_local19:setLeftRight(true, false, f2_local13, f2_local13 + f2_local11)
		f2_local19:setTopBottom(true, true, 0, 0)
		f2_local19:setFont(f2_local5)
		f2_local12.textElem = f2_local19
		f2_local12:addElement(f2_local19)
		f2_local12.textElem = f2_local19
		f2_local13 = f2_local13 + f2_local11 + f2_local14
		local f2_local20 = LUI.UIImage.new()
		f2_local20:setLeftRight(true, false, f2_local13, f2_local13 + f2_local16)
		f2_local20:setTopBottom(false, false, -f2_local16 / 2, f2_local16 / 2)
		f2_local20:setZRot(90)
		f2_local20:setImage(RegisterMaterial("ui_arrow_right"))
		f2_local12:addElement(f2_local20)
		f2_local12.upArrow = f2_local20
		f2_local13 = f2_local13 + f2_local15
		local f2_local21 = LUI.UIImage.new()
		f2_local21:setLeftRight(true, false, f2_local13, f2_local13 + f2_local16)
		f2_local21:setTopBottom(false, false, -f2_local16 / 2, f2_local16 / 2)
		f2_local21:setZRot(-90)
		f2_local21:setImage(RegisterMaterial("ui_arrow_right"))
		f2_local12:addElement(f2_local21)
		f2_local12.downArrow = f2_local21
	end
	f2_local12 = f2_arg0.m_positionTextContainer
	f2_local12.textElem:setText(f2_local6)
	if f2_arg0.m_numTotalItems <= f2_arg0.m_numItems then
		f2_local12.upArrow:hide()
		f2_local12.downArrow:hide()
		local f2_local13 = f2_local11
		local f2_local14 = f2_arg0.m_totalWidth / 2 - f2_local13 / 2
		f2_local12:setLeftRight(true, false, f2_local14, f2_local14 + f2_local13)
		f2_local12.textElem:setLeftRight(true, false, 0, f2_local11)
	else
		if math.ceil((f2_arg0.m_pageStartIndex - 1) / f2_arg0.m_numItemsWide) > 0 then
			f2_local12.upArrow:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		else
			f2_local12.upArrow:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
		end
		if f2_arg0.m_numTotalItems > f2_arg0.m_pageStartIndex - 1 + f2_arg0.m_numItems then
			f2_local12.downArrow:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		else
			f2_local12.downArrow:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
		end
	end
	f0_local0_4_i_k_c_e_x_w(f2_arg0, f2_arg1)
end
local function f0_local2_Z_k_e_d_s_y_(f3_arg0, f3_arg1)
	if f3_arg0 and f3_arg0.m_focussedItem and f3_arg0.m_focussedItem == f3_arg1 then
		f3_arg0:dispatchEventToParent({
			name = "grid_focus_changed",
			index = f3_arg0.m_focussedItem.m_index
		})
		f0_local1_H_a_k_d_g_w_q(f3_arg0, f3_arg0.m_focussedItem.m_index)
		return
	end
	if f3_arg0.m_focussedItem ~= nil then
		f3_arg0.m_focussedItem.button:processEvent({
			name = "lose_focus",
			controller = f3_arg0.m_controller
		})
	end
	f3_arg0.m_focussedItem = f3_arg1
	f3_arg0.m_focussedItem.button:processEvent({
		name = "gain_focus",
		controller = f3_arg0.m_controller
	})
	f0_local1_H_a_k_d_g_w_q(f3_arg0, f3_arg0.m_focussedItem.m_index)
	f3_arg0:dispatchEventToParent({
		name = "grid_focus_changed",
		index = f3_arg0.m_focussedItem.m_index
	})
	Engine.PlaySound("cac_grid_nav")
end
function CoD.ScrollableContentGrid.SetTotalItems(f4_arg0, f4_arg1)
	if f4_arg1 <= 0 and f4_arg0.m_scrollBarContainer then
		f4_arg0.m_scrollBarContainer:close()
	end
	if f4_arg0.m_numTotalItems == nil or f4_arg0.m_numTotalItems ~= f4_arg1 then
		f4_arg0.m_numTotalItems = f4_arg1
	end
	f4_arg0:generate()
end
local function f0_local3_9_a_I_b_y_t_p(f5_arg0)
	for f5_local3, f5_local4 in ipairs(f5_arg0.items) do
		f5_local4:hide()
	end
end
local function f0_local4_F_m_j_y_Z_n_(f6_arg0, f6_arg1)
	if f6_arg0.m_numTotalItems == 0 then
		f0_local3_9_a_I_b_y_t_p(f6_arg0)
		return
	end
	for f6_local3, f6_local4 in ipairs(f6_arg0.items) do
		f6_local4.m_index = f6_arg0.m_pageStartIndex + f6_local3 - 1
		if f6_local4.m_index <= f6_arg0.m_numTotalItems then
			f6_local4.dataCallback(f6_arg0.m_controller, f6_local4, f6_arg0)
			f6_local4:show()
		else
			f6_local4:hide()
		end
	end
	f0_local2_Z_k_e_d_s_y_(f6_arg0, f6_arg1)
end
local function f0_local5_W_y_t_d_m_f_w(f7_arg0)
	if f7_arg0.m_focussedItem == nil then
		return
	end
	local f7_local0 = f7_arg0.m_focussedItem.contentIndex
	local f7_local1 = f7_arg0.m_focussedItem.m_index
	local f7_local2 = f7_local0 - 1
	local f7_local3 = f7_local1 - f7_arg0.m_numItemsWide
	if f7_local0 == 1 and f7_local2 < 1 and f7_local3 >= 1 then
		f7_arg0.m_pageStartIndex = f7_arg0.m_pageStartIndex - f7_arg0.m_numItemsWide
		f0_local4_F_m_j_y_Z_n_(f7_arg0, f7_arg0.items[f7_arg0.m_numItemsWide])
		return
	end
	if f7_local2 >= 1 then
		f0_local2_Z_k_e_d_s_y_(f7_arg0, f7_arg0.items[f7_local2])
	end
end
local function f0_local6_6_y_t_d_m_j_k(f8_arg0)
	local f8_local0 = f8_arg0.m_focussedItem
	if f8_local0 == nil then
		return
	end
	local f8_local1 = f8_arg0.m_focussedItem.contentIndex
	local f8_local2 = f8_arg0.m_focussedItem.m_index
	local f8_local3 = f8_local1 + 1
	local f8_local4 = f8_local2 + 1
	if f8_local1 == f8_arg0.m_numItems and f8_arg0.m_numItems < f8_local3 and f8_local4 <= f8_arg0.m_numTotalItems then
		f8_arg0.m_pageStartIndex = f8_arg0.m_pageStartIndex + f8_arg0.m_numItemsWide
		local f8_local5 = f8_arg0.m_numItemsWide * (f8_arg0.m_numItemsTall - 1) + 1
		f0_local4_F_m_j_y_Z_n_(f8_arg0, f8_arg0.items[f8_local5])
		return
	end
	if f8_local3 <= f8_arg0.m_numItems and f8_local4 <= f8_arg0.m_numTotalItems then
		f0_local2_Z_k_e_d_s_y_(f8_arg0, f8_arg0.items[f8_local3])
	end
end
local function f0_local7_e_s_q_h_q_e_(f9_arg0)
	local f9_local0 = f9_arg0.m_focussedItem
	if f9_local0 == nil then
		return
	end
	local f9_local1 = f9_arg0.m_focussedItem.contentIndex
	local f9_local2 = f9_arg0.m_focussedItem.m_index
	local f9_local3 = f9_local1 - f9_arg0.m_numItemsWide
	local f9_local4 = f9_local2 - f9_arg0.m_numItemsWide
	if f9_local4 < 1 then
		return
	end
	if f9_local3 < 1 then
		f9_arg0.m_pageStartIndex = f9_arg0.m_pageStartIndex - f9_arg0.m_numItemsWide
		f0_local4_F_m_j_y_Z_n_(f9_arg0, f9_local0)
		return
	end
	f0_local2_Z_k_e_d_s_y_(f9_arg0, f9_arg0.items[f9_local3])
end
local function f0_local8_0_d_y_l_a_y_(f10_arg0)
	local f10_local0 = f10_arg0.m_focussedItem
	if f10_local0 == nil then
		return
	end
	local f10_local1 = f10_arg0.m_focussedItem.contentIndex
	local f10_local2 = f10_arg0.m_focussedItem.m_index
	local f10_local3 = f10_local1 + f10_arg0.m_numItemsWide
	local f10_local4 = f10_local2 + f10_arg0.m_numItemsWide
	local f10_local5
	if f10_local2 % f10_arg0.m_numItemsWide == 0 then
		f10_local5 = f10_local2 + 1
	else
		f10_local5 = f10_local2 + f10_arg0.m_numItemsWide - f10_local2 % f10_arg0.m_numItemsWide + 1
	end
	if f10_arg0.m_numTotalItems < f10_local5 or f10_local3 <= f10_arg0.m_numItems and f10_arg0.m_numTotalItems < f10_local4 then
		return
	end
	if f10_local4 <= f10_arg0.m_numTotalItems and f10_local3 <= f10_arg0.m_numItems then
		f0_local2_Z_k_e_d_s_y_(f10_arg0, f10_arg0.items[f10_local3])
		return
	end
	if f10_arg0.m_numItems < f10_local3 and f10_local4 <= f10_arg0.m_numTotalItems then
		f10_arg0.m_pageStartIndex = f10_arg0.m_pageStartIndex + f10_arg0.m_numItemsWide
		f0_local4_F_m_j_y_Z_n_(f10_arg0, f10_local0)
		return
	end
	local f10_local6 = f10_arg0.m_numItemsWide * (f10_arg0.m_numItemsTall - 1) + 1
	f10_arg0.m_pageStartIndex = f10_arg0.m_pageStartIndex + f10_arg0.m_numItemsWide
	f0_local4_F_m_j_y_Z_n_(f10_arg0, f10_arg0.items[f10_local6])
end
local function f0_local9_t_f_r_f_k_g_z(f11_arg0, f11_arg1)
	if f11_arg0.m_inputDisabled then
		return
	end
	if f11_arg1.down == true and f11_arg1.button == "left" then
		f0_local5_W_y_t_d_m_f_w(f11_arg0)
	elseif f11_arg1.down == true and f11_arg1.button == "right" then
		f0_local6_6_y_t_d_m_j_k(f11_arg0)
	elseif f11_arg1.down == true and f11_arg1.button == "up" then
		f0_local7_e_s_q_h_q_e_(f11_arg0)
	elseif f11_arg1.down == true and f11_arg1.button == "down" then
		f0_local8_0_d_y_l_a_y_(f11_arg0)
	end
	f11_arg0:dispatchEventToChildren(f11_arg1)
end
local function f0_local10__I_Z_v_x_e_a(f12_arg0, f12_arg1)
	if f12_arg1.gridItem.m_index <= f12_arg0.m_numTotalItems then
		f0_local2_Z_k_e_d_s_y_(f12_arg0, f12_arg1.gridItem)
	end
end
local function f0_local11__w_x_i_a_D_c_n(f13_arg0, f13_arg1)
	if f13_arg1.dragDirection == "up" then
		f0_local7_e_s_q_h_q_e_(f13_arg0)
	elseif f13_arg1.dragDirection == "down" then
		f0_local8_0_d_y_l_a_y_(f13_arg0)
	end
end
local function f0_local12__G_f_Z_b_k_g_s(f14_arg0, f14_arg1)
	f14_arg0:dispatchEventToParent({
		name = "griditem_mouseover",
		controller = f14_arg1.controller,
		gridItem = f14_arg0
	})
end
local function f0_local13__6_i_i_f_Z_a_v(f15_arg0, f15_arg1)
	f15_arg0.m_curY = f15_arg1.y
end
local function f0_local14__s_m_v_b_f_d_g(f16_arg0, f16_arg1)
	local f16_local0, f16_local1, f16_local2, f16_local3 = f16_arg0:getRect()
	local f16_local4 = f16_local3 - f16_local1
	local f16_local5 = f16_local4 * 0.1
	local f16_local6
	if f16_local5 < math.abs(f16_arg0.m_curY - f16_arg1.y) then
		if f16_arg0.m_curY < f16_arg1.y then
			f16_local6 = "down"
		elseif f16_arg0.m_curY > f16_arg1.y then
			f16_local6 = "up"
		end
		f16_arg0.m_curY = f16_arg1.y
		f16_arg0:dispatchEventToParent({
			name = "grid_scrollbar_drag",
			dragDirection = f16_local6
		})
	end
end
function CoD.ScrollableContentGrid.AddScrollBar(f17_arg0)
	local f17_local0 = 12
	local f17_local1 = 15
	local f17_local2 = f17_arg0.m_totalWidth + f17_local1
	local f17_local3 = LUI.UIElement.new()
	f17_local3:setLeftRight(true, false, f17_local2, f17_local2 + f17_local0)
	f17_local3:setTopBottom(true, false, 0, f17_arg0.m_totalHeight)
	f17_local3:addElement(CoD.Border.new(1, 1, 1, 1, 0.05))
	local f17_local4 = LUI.UIImage.new()
	f17_local4:setLeftRight(true, true, 1, -1)
	f17_local4:setTopBottom(true, true, 1, -1)
	f17_local4:setRGB(0, 0, 0)
	f17_local4:setAlpha(0.4)
	f17_local3:addElement(f17_local4)
	local f17_local5 = LUI.UIImage.new()
	f17_local5:setLeftRight(true, true, 2, -2)
	f17_local5:setTopBottom(true, true, 2, -2)
	f17_local5:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
	f17_local5:setAlpha(0.1)
	f17_local3:addElement(f17_local5)
	if CoD.useMouse then
		f17_local3:setHandleMouse(true)
		f17_local3:registerEventHandler("leftmousedown", f0_local13__6_i_i_f_Z_a_v)
		f17_local3:registerEventHandler("leftmouseup", CoD.NullFunction)
		f17_local3:registerEventHandler("mousedrag", f0_local14__s_m_v_b_f_d_g)
	end
	f17_arg0.m_scrollBarContainer = f17_local3
	f17_arg0:addElement(f17_arg0.m_scrollBarContainer)
end
function CoD.ScrollableContentGrid.new(f18_arg0, f18_arg1, f18_arg2, f18_arg3, f18_arg4, f18_arg5, f18_arg6, f18_arg7, f18_arg8)
	local f18_local0 = LUI.UIElement.new(f18_arg1)
	f18_local0.id = "scrollableContentGrid"
	f18_local0.m_controller = f18_arg0
	f18_local0.m_numItemsTall = f18_arg2
	f18_local0.m_numItemsWide = f18_arg3
	f18_local0.m_numItems = f18_local0.m_numItemsTall * f18_local0.m_numItemsWide
	f18_local0.m_numTotalItems = nil
	f18_local0.m_spacing = CoD.ScrollableContentGrid.Spacing
	f18_local0.m_itemWidth = CoD.ScrollableContentGrid.ItemWidth
	f18_local0.m_itemHeight = CoD.ScrollableContentGrid.ItemHeight
	f18_local0.generate = CoD.ScrollableContentGrid.Generate
	f18_local0.setTotalItems = CoD.ScrollableContentGrid.SetTotalItems
	f18_local0.createItemMutables = f18_arg4
	f18_local0.populateItemMutables = f18_arg5
	f18_local0.refresh = CoD.ScrollableContentGrid.Refresh
	f18_local0.items = {}
	if f18_arg8 then
		f18_local0.m_spacing = f18_arg8
	end
	if f18_arg6 then
		f18_local0.m_itemWidth = f18_arg6
	end
	if f18_arg7 then
		f18_local0.m_itemHeight = f18_arg7
	end
	f18_local0.m_totalWidth = f18_local0.m_itemWidth * f18_local0.m_numItemsWide + f18_local0.m_spacing * (f18_local0.m_numItemsWide - 1)
	f18_local0.m_totalHeight = f18_local0.m_itemHeight * f18_local0.m_numItemsTall + f18_local0.m_spacing * (f18_local0.m_numItemsTall - 1)
	CoD.ScrollableContentGrid.AddScrollBar(f18_local0)
	f18_local0:registerEventHandler("gamepad_button", f0_local9_t_f_r_f_k_g_z)
	if CoD.useMouse then
		f18_local0:registerEventHandler("griditem_mouseover", f0_local10__I_Z_v_x_e_a)
		f18_local0:registerEventHandler("grid_scrollbar_drag", f0_local11__w_x_i_a_D_c_n)
	end
	return f18_local0
end
function CoD.ScrollableContentGrid.Generate(f19_arg0)
	if f19_arg0.m_numTotalItems == 0 then
		f0_local3_9_a_I_b_y_t_p(f19_arg0)
		return
	end
	if f19_arg0.createItemMutables ~= nil then
		for f19_local3 = 1, f19_arg0.m_numItems do
			local f19_local4 = LUI.UIElement.new({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = true
			})
			f19_local4.button = CoD.ContentGridButton.new(f19_local3)
			f19_local4.dataCallback = f19_arg0.populateItemMutables
			f19_arg0.createItemMutables(f19_arg0.m_controller, f19_local4)
			f19_local4:addElement(f19_local4.button)
			local f19_local5 = f19_arg0.m_numItemsWide
			local f19_local6 = f19_local3 - 1
			local f19_local7 = f19_local6 % f19_local5
			local f19_local8 = (f19_local6 - f19_local7) / f19_local5
			local f19_local9 = f19_arg0.m_itemWidth
			local f19_local10 = f19_arg0.m_itemHeight
			local f19_local11 = f19_arg0.m_spacing
			local f19_local12 = f19_local7 * (f19_local9 + f19_local11)
			local f19_local13 = f19_local8 * (f19_local10 + f19_local11)
			f19_local4.itemHolder = LUI.UIElement.new({
				leftAnchor = true,
				rightAnchor = false,
				left = f19_local12,
				right = f19_local12 + f19_local9,
				topAnchor = true,
				bottomAnchor = false,
				top = f19_local13,
				bottom = f19_local13 + f19_local10
			})
			f19_local4.itemHolder:addElement(f19_local4)
			f19_arg0:addElement(f19_local4.itemHolder)
			f19_local4.contentIndex = f19_local3
			table.insert(f19_arg0.items, f19_local4)
			if CoD.useMouse then
				f19_local4:setHandleMouse(true)
				f19_local4:registerEventHandler("mouseover", f0_local12__G_f_Z_b_k_g_s)
			end
		end
	end
	f19_arg0.createItemMutables = nil
	f19_arg0.m_pageStartIndex = 1
	local f19_local0 = f19_arg0.items[1]
	f0_local4_F_m_j_y_Z_n_(f19_arg0, f19_local0)
end
