require("T6.ListBoxButton")
CoD.ListBox = {}
CoD.ListBox.POSITION_TEXT_DEFAULT = "MENU_LISTBOX_POSITION_TEXT"
local function f0_local0_i_v_Z_a_1_u_j(f1_arg0)
	if f1_arg0.m_pageStartIndex and f1_arg0.m_pageStartIndex < 1 then
		error("LUI Error: Listbox page start index (" .. f1_arg0.m_pageStartIndex .. ") underflow. Clamping to 1")
		f1_arg0.m_pageStartIndex = 1
	elseif f1_arg0.m_pageStartIndex and f1_arg0.m_totalItems > 0 and f1_arg0.m_pageStartIndex > f1_arg0.m_totalItems then
		error("LUI Error: Listbox page start index (" .. f1_arg0.m_pageStartIndex .. ") overflow. Clamping to " .. f1_arg0.m_totalItems)
		f1_arg0.m_pageStartIndex = f1_arg0.m_totalItems
	end
end
local function f0_local1_d_h_f_a_M_w_Z(f2_arg0)
	if f2_arg0.m_pageArrowsOn == false or f2_arg0.m_totalItems == 0 then
		f2_arg0.m_positionText.upArrow:hide()
		f2_arg0.m_positionText.downArrow:hide()
		return
	end
	f2_arg0.m_positionText.upArrow:show()
	f2_arg0.m_positionText.downArrow:show()
	if f2_arg0.m_pageStartIndex > 1 then
		f2_arg0.m_positionText.upArrow:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	else
		f2_arg0.m_positionText.upArrow:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	end
	if math.max(1, f2_arg0.m_totalItems - f2_arg0.m_numButtons) > f2_arg0.m_pageStartIndex then
		f2_arg0.m_positionText.downArrow:setRGB(CoD.white.r, CoD.white.g, CoD.white.b)
	else
		f2_arg0.m_positionText.downArrow:setRGB(CoD.offGray.r, CoD.offGray.g, CoD.offGray.b)
	end
end
local function f0_local2_i_s_t_a_P_q_r(f3_arg0, f3_arg1)
	if f3_arg0.m_scrollBarContainer == nil then
		return
	end
	if f3_arg0.m_totalItems <= f3_arg0.m_numButtons and f3_arg0.m_scrollBarContainer then
		f3_arg0.m_scrollBarContainer:hide()
		return
	else
		f3_arg0.m_scrollBarContainer:show()
	end
	local f3_local0
	local f3_local1
	local f3_local2
	if f3_arg0.m_scrollBarContainer and f3_arg0.m_scrollBarContainer.scrollBar then
		f3_local0 = f3_arg0.m_scrollBarContainer.scrollBar
		f3_local0:beginAnimation("scroll", 100)
	else
		f3_local0 = LUI.UIElement.new()
		f3_local0.barBG = LUI.UIImage.new()
		f3_local0.barBgGrad = LUI.UIImage.new()
	end
	local f3_local3 = 2
	local f3_local4 = f3_arg0.m_totalHeight
	local f3_local5 = f3_arg0.m_totalItems
	local f3_local6 = f3_arg0.m_numButtons / f3_local5 * f3_local4 - f3_local3 * 2
	local f3_local7 = f3_arg0.m_pageStartIndex - 1
	local f3_local8 = f3_local7 / f3_local5 * f3_local4 + f3_local3
	f3_local0:setLeftRight(true, true, f3_local3, -f3_local3)
	f3_local0:setTopBottom(true, false, f3_local8, f3_local8 + f3_local6)
	f3_local1 = f3_local0.barBG
	f3_local1:setLeftRight(true, true, 0, 0)
	f3_local1:setTopBottom(true, true, 0, 0)
	f3_local1:setRGB(CoD.gray.r, CoD.gray.g, CoD.gray.b)
	f3_local0:addElement(f3_local1)
	f3_local2 = f3_local0.barBgGrad
	f3_local2:setLeftRight(true, true, 0, 0)
	f3_local2:setTopBottom(true, true, 0, 0)
	f3_local2:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
	f3_local2:setAlpha(0.4)
	f3_local0:addElement(f3_local2)
	f3_arg0.m_scrollBarContainer.scrollBar = f3_local0
	f3_arg0.m_scrollBarContainer:addElement(f3_local0)
end
local function f0_local3_g_a_y_f_p_e_t(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.m_positionText.textField
	if f4_arg0.m_focussedButton == nil or f4_arg1 == nil or f4_arg0.m_totalItems == 0 then
		f4_local0:setText("")
	else
		local f4_local1 = ""
		if f4_arg0.m_positionTextString ~= nil then
			f4_local1 = Engine.Localize(f4_arg0.m_positionTextString, f4_arg1, f4_arg0.m_totalItems)
		end
		f4_local0:setText(f4_local1)
		local f4_local2, f4_local3, f4_local4, f4_local5 = GetTextDimensions(f4_local1 .. " ", f4_local0.font, f4_local0.fontHeight)
		f4_local0:setLeftRight(false, false, 0, math.abs(f4_local4))
		f0_local1_d_h_f_a_M_w_Z(f4_arg0)
		f0_local2_i_s_t_a_P_q_r(f4_arg0, f4_arg1)
	end
end
local function f0_local4_q_j_f_a_Y_t_l(f5_arg0, f5_arg1)
	local f5_local0, f5_local1, f5_local2, f5_local3 = f5_arg0:getRect()
	local f5_local4 = f5_local3 - f5_local1
	local f5_local5 = (f5_arg1.y - f5_local1) / f5_local4
	f5_arg0:dispatchEventToParent({
		name = "listbox_scrollbar_repositioned",
		scrollBarPos = f5_local5
	})
end
function CoD.ListBox.AddScrollBar(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = 14
	local f6_local1 = 15
	local f6_local2 = f6_arg0.m_buttonLength + f6_local1
	local f6_local3 = LUI.UIElement.new()
	f6_local3:setLeftRight(true, false, f6_local2, f6_local2 + f6_local0)
	f6_local3:setTopBottom(true, false, 0, f6_arg0.m_totalHeight)
	f6_local3:addElement(CoD.Border.new(1, 1, 1, 1, 0.05))
	local f6_local4 = LUI.UIImage.new()
	f6_local4:setLeftRight(true, true, 1, -1)
	f6_local4:setTopBottom(true, true, 1, -1)
	f6_local4:setRGB(0, 0, 0)
	f6_local4:setAlpha(0.4)
	f6_local3:addElement(f6_local4)
	local f6_local5 = LUI.UIImage.new()
	f6_local5:setLeftRight(true, true, 2, -2)
	f6_local5:setTopBottom(true, true, 2, -2)
	f6_local5:setImage(RegisterMaterial(CoD.MPZM("menu_mp_cac_grad_stretch", "menu_zm_cac_grad_stretch")))
	f6_local5:setAlpha(0.1)
	f6_local3:addElement(f6_local5)
	if CoD.useMouse then
		f6_local3:setHandleMouse(true)
		f6_local3:registerEventHandler("leftmousedown", CoD.NullFunction)
		f6_local3:registerEventHandler("leftmouseup", f0_local4_q_j_f_a_Y_t_l)
		f6_local3:registerEventHandler("mousedrag", f0_local4_q_j_f_a_Y_t_l)
	end
	f6_local3.scrollBarHeight = f6_arg1
	f6_local3.scrollBarWidth = f6_arg2
	f6_arg0.m_scrollBarContainer = f6_local3
	f6_arg0:addElement(f6_arg0.m_scrollBarContainer)
end
local function f0_local5_n_t_d_a_4_n_y(f7_arg0, f7_arg1, f7_arg2)
	if f7_arg0.m_clickedButton == nil then
		f7_arg0.m_clickedButton = f7_arg1
	end
	if f7_arg0.m_focussedButton == f7_arg1 and not f7_arg2 then
		f0_local3_g_a_y_f_p_e_t(f7_arg0, f7_arg0.m_focussedButton.m_index)
		return
	end
	if CoD.useMouse and f7_arg0.m_currentMouseFocus and f7_arg0.m_currentMouseFocs ~= f7_arg1 then
		f7_arg0.m_currentMouseFocus:processEvent({
			name = "lose_focus",
			button = f7_arg0.m_focussedButton,
			controller = f7_arg0.m_controller
		})
	end
	if f7_arg0.m_focussedButton ~= nil then
		f7_arg0.m_focussedButton:processEvent({
			name = "lose_focus",
			button = f7_arg0.m_focussedButton,
			controller = f7_arg0.m_controller
		})
	end
	f7_arg0.m_focussedButton = f7_arg1
	f7_arg0.m_focussedButton:processEvent({
		name = "gain_focus",
		button = f7_arg0.m_focussedButton,
		controller = f7_arg0.m_controller
	})
	f0_local3_g_a_y_f_p_e_t(f7_arg0, f7_arg0.m_focussedButton.m_index)
	f7_arg0:dispatchEventToParent({
		name = "listbox_focus_changed",
		index = f7_arg0.m_focussedButton.m_index,
		controller = f7_arg0.m_controller
	})
end
local function f0_local6_f_q_j_a_J_i_i(f8_arg0)
	local f8_local0 = f8_arg0.m_firstButton
	while f8_local0 ~= nil do
		f8_local0:setVisible(false)
		f8_local0 = f8_local0.nextButton
	end
end
local function f0_local7_J_l_d_a_F_m_t(f9_arg0, f9_arg1, f9_arg2, f9_arg3)
	if f9_arg0.m_totalItems == 0 then
		f0_local6_f_q_j_a_J_i_i(f9_arg0)
		f0_local3_g_a_y_f_p_e_t(f9_arg0, nil)
		return
	end
	f9_arg0.m_pageStartIndex = f9_arg1
	f0_local0_i_v_Z_a_1_u_j(f9_arg0)
	local f9_local0 = f9_arg0.m_firstButton
	local f9_local1 = 0
	while f9_local0 ~= nil do
		f9_local0.m_index = f9_arg0.m_pageStartIndex + f9_local1
		if f9_local0.m_index <= f9_arg0.m_totalItems then
			f9_local0.dataCallback(f9_arg0.m_controller, f9_local0.m_index, f9_local0.body.m_mutables, f9_arg0)
			f9_local0:setVisible(true)
		else
			f9_local0:setVisible(false)
		end
		f9_local0 = f9_local0.nextButton
		f9_local1 = f9_local1 + 1
	end
	f0_local5_n_t_d_a_4_n_y(f9_arg0, f9_arg2, f9_arg3)
end
local function f0_local8_L_d_a_4_f_u_(f10_arg0)
	local f10_local0 = f10_arg0.m_totalItems - f10_arg0.m_numButtons + 1
	local f10_local1 = 0
	if f10_local0 < 1 then
		f10_local1 = 1 - f10_local0
		f10_local0 = 1
	end
	local f10_local2 = f10_arg0.m_lastButton
	if f10_local1 > 0 and f10_local1 < f10_arg0.m_numButtons then
		for f10_local6 = 1, f10_local1 do
			f10_local2 = f10_local2.prevButton
		end
	end
	Engine.PlaySound(f10_arg0.focusSFX)
	f0_local7_J_l_d_a_F_m_t(f10_arg0, f10_local0, f10_local2)
end
function CoD.ListBox.JumpToTop(f11_arg0)
	if f11_arg0 == nil or f11_arg0.m_totalItems == 0 or f11_arg0.m_errorState == true then
		return
	end
	Engine.PlaySound(f11_arg0.focusSFX)
	f0_local7_J_l_d_a_F_m_t(f11_arg0, 1, f11_arg0.m_firstButton)
end
local function f0_local9_2_p_b_a_c_l_c(f12_arg0)
	local f12_local0 = f12_arg0.m_firstButton.m_index - f12_arg0.m_numButtons
	local f12_local1 = 0
	if f12_local0 < 1 then
		f12_local1 = 1 - f12_local0
		f12_local0 = 1
	end
	local f12_local2 = f12_arg0.m_lastButton
	if f12_local1 > 0 and f12_local1 < f12_arg0.m_numButtons then
		for f12_local6 = 1, f12_local1 do
			f12_local2 = f12_local2.prevButton
		end
	end
	f0_local7_J_l_d_a_F_m_t(f12_arg0, f12_local0, f12_local2)
end
local function f0_local10__m_c_n_b_i_w_f(f13_arg0)
	local f13_local0 = f13_arg0.m_lastButton.m_index + 1
	f0_local7_J_l_d_a_F_m_t(f13_arg0, f13_local0, f13_arg0.m_firstButton)
end
function CoD.ListBox.PageUp(f14_arg0)
	if f14_arg0 == nil or f14_arg0.m_totalItems == 0 or f14_arg0.m_errorState == true then
		return
	end
	Engine.PlaySound(f14_arg0.focusSFX)
	f14_arg0:generate(f14_arg0.m_focussedButton.m_index - f14_arg0.m_numButtons)
end
function CoD.ListBox.PageDown(f15_arg0)
	if f15_arg0 == nil or f15_arg0.m_totalItems == 0 or f15_arg0.m_errorState == true then
		return
	end
	Engine.PlaySound(f15_arg0.focusSFX)
	f15_arg0:generate(math.min(f15_arg0.m_focussedButton.m_index + f15_arg0.m_numButtons, f15_arg0.m_totalItems))
end
local function f0_local11__a_8_n_o_s_c(f16_arg0, f16_arg1, f16_arg2)
	if f16_arg0.m_totalItems <= 1 or f16_arg0.disabled or f16_arg0.m_focussedButton == nil or f16_arg0.m_errorState == true then
		return true
	end
	if f16_arg0.m_focussedButton.prevButton ~= nil then
		f16_arg0:generate(f16_arg0.m_focussedButton.m_index - 1)
	elseif f16_arg0.m_focussedButton == f16_arg0.m_firstButton then
		if f16_arg0.m_firstButton.m_index ~= 1 then
			f0_local9_2_p_b_a_c_l_c(f16_arg0)
		else
			f0_local8_L_d_a_4_f_u_(f16_arg0)
		end
	end
	if f16_arg2 == nil and f16_arg0.m_focussedButton ~= nil and f16_arg0.m_focussedButton.body ~= nil and f16_arg0.m_focussedButton.body.clickable ~= nil and not f16_arg0.m_focussedButton.body.clickable then
		f0_local11__a_8_n_o_s_c(f16_arg0, f16_arg1, false)
	end
	Engine.PlaySound(f16_arg0.focusSFX)
	return true
end
local function f0_local12__m_c_n_a_6_w_f(f17_arg0, f17_arg1, f17_arg2)
	if f17_arg0.m_totalItems <= 1 or f17_arg0.disabled or f17_arg0.m_focussedButton == nil or f17_arg0.m_errorState == true then
		return true
	end
	if f17_arg0.m_focussedButton.m_index >= f17_arg0.m_totalItems then
		f17_arg0:jumpToTop()
		if f17_arg2 == nil and f17_arg0.m_focussedButton ~= nil and f17_arg0.m_focussedButton.body ~= nil and f17_arg0.m_focussedButton.body.clickable ~= nil and not f17_arg0.m_focussedButton.body.clickable then
			f0_local12__m_c_n_a_6_w_f(f17_arg0, f17_arg1, false)
		end
		return true
	end
	if f17_arg0.m_focussedButton.nextButton ~= nil then
		f17_arg0:generate(f17_arg0.m_focussedButton.m_index + 1)
	elseif f17_arg0.m_focussedButton == f17_arg0.m_lastButton then
		f0_local10__m_c_n_b_i_w_f(f17_arg0)
	end
	if f17_arg2 == nil and f17_arg0.m_focussedButton ~= nil and f17_arg0.m_focussedButton.body ~= nil and f17_arg0.m_focussedButton.body.clickable ~= nil and not f17_arg0.m_focussedButton.body.clickable then
		f0_local12__m_c_n_a_6_w_f(f17_arg0, f17_arg1, false)
	end
	Engine.PlaySound(f17_arg0.focusSFX)
end
local function f0_local13__I_d_v_x_k_k(f18_arg0, f18_arg1)
	if f18_arg0.m_focussedButton ~= nil and f18_arg0.m_focussedButton.body ~= nil and f18_arg0.m_focussedButton.body.clickable ~= nil and not f18_arg0.m_focussedButton.body.clickable then
		return
	end
	if f18_arg0 ~= nil and f18_arg0.m_focussedButton ~= nil then
		f18_arg0.m_focussedButton:processEvent({
			name = "click",
			controller = f18_arg1.controller
		})
		if f18_arg0.m_clickedButton ~= f18_arg0.m_focussedButton then
			if f18_arg0.m_clickedButton ~= nil then
				f18_arg0.m_clickedButton:processEvent({
					name = "unclick"
				})
			end
			f18_arg0.m_clickedButton = f18_arg0.m_focussedButton
		end
	end
end
local function f0_local14__N_u_o_Z_a_y(f19_arg0, f19_arg1)
	if f19_arg0 ~= nil and f19_arg0.m_focussedButton ~= nil then
		f19_arg0.m_focussedButton:processEvent({
			name = "unclick"
		})
	end
end
local function f0_local15__l_a_s_a_9_c_v(f20_arg0, f20_arg1)
	if f20_arg1.button.m_focusable then
		f0_local5_n_t_d_a_4_n_y(f20_arg0, f20_arg1.button)
		f20_arg0.m_currentMouseFocus = f20_arg1.button
		Engine.PlaySound(f20_arg0.focusSFX)
	end
end
local function f0_local16__m_r_u_u_b_m(f21_arg0, f21_arg1)
	f0_local5_n_t_d_a_4_n_y(f21_arg0, f21_arg1.button)
	f21_arg0.m_currentMouseFocus = f21_arg1.button
	f0_local13__I_d_v_x_k_k(f21_arg0, {
		name = "listbox_focussed_button_click",
		controller = f21_arg1.controller
	})
	f21_arg0:dispatchEventToParent({
		name = "listbox_clicked",
		controller = f21_arg1.controller
	})
end
local function f0_local17__m_d_e_a_2_w_q(f22_arg0, f22_arg1)
	local f22_local0 = LUI.clamp(math.floor(f22_arg0.m_totalItems * f22_arg1.scrollBarPos), 1, f22_arg0.m_totalItems)
	f22_arg0:generate(f22_local0)
end
local function f0_local18__X_a_0_h_a_h_m()
	local f23_local0 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false
	})
	f23_local0.textField = LUI.UIText.new({
		left = 0,
		top = -(CoD.textSize.Default / 2),
		right = 0,
		bottom = CoD.textSize.Default / 2,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false
	})
	f23_local0.textField:setAlignment(LUI.Alignment.Center)
	f23_local0.textField:setText(Engine.Localize("MENU_LISTBOX_LOADING"))
	f23_local0:addElement(f23_local0.textField)
	return f23_local0
end
local function f0_local19__5_s_e_a_q_t_d(f24_arg0)
	local f24_local0 = 0
	if f24_arg0.m_buttonPadding ~= nil then
		f24_local0 = f24_arg0.m_buttonPadding
	end
	local f24_local1 = f24_arg0.m_buttonHeight * f24_arg0.m_numButtons + f24_local0 * f24_arg0.m_numButtons + f24_arg0.m_numButtons
	local f24_local2 = LUI.UIHorizontalList.new()
	f24_local2:setLeftRight(true, true, 0, 0)
	f24_local2:setTopBottom(true, false, f24_local1, f24_local1 + CoD.CoD9Button.Height)
	f24_local2:setAlignment(LUI.Alignment.Center)
	f24_local2.textField = LUI.UIText.new({
		left = 0,
		top = -CoD.textSize.ExtraSmall / 2,
		right = 0,
		bottom = CoD.textSize.ExtraSmall / 2,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		font = CoD.fonts.ExtraSmall,
		alignment = LUI.Alignment.Left
	})
	f24_local2.textField.font = CoD.fonts.ExtraSmall
	f24_local2.textField.fontHeight = -CoD.textSize.ExtraSmall / 2 - CoD.textSize.ExtraSmall / 2
	f24_local2:addElement(f24_local2.textField)
	local f24_local3 = 0
	local f24_local4 = 15
	local f24_local5 = 15
	local f24_local6 = 20
	local f24_local7 = LUI.UIImage.new()
	f24_local7:setLeftRight(false, false, -f24_local6 / 2, f24_local6 / 2)
	f24_local7:setTopBottom(false, false, -f24_local6 / 2, f24_local6 / 2)
	f24_local7:setZRot(90)
	f24_local7:setImage(RegisterMaterial("ui_arrow_right"))
	f24_local7:hide()
	f24_local2:addElement(f24_local7)
	f24_local2.upArrow = f24_local7
	f24_local3 = f24_local3 + f24_local5
	local f24_local8 = LUI.UIImage.new()
	f24_local8:setLeftRight(false, false, -f24_local6 / 2, f24_local6 / 2)
	f24_local8:setTopBottom(false, false, -f24_local6 / 2, f24_local6 / 2)
	f24_local8:setZRot(-90)
	f24_local8:setImage(RegisterMaterial("ui_arrow_right"))
	f24_local8:hide()
	f24_local2:addElement(f24_local8)
	f24_local2.downArrow = f24_local8
	return f24_local2
end
function CoD.ListBox.Generate(f25_arg0, f25_arg1)
	if f25_arg0.m_totalItems == 0 then
		f0_local6_f_q_j_a_J_i_i(f25_arg0)
		if f25_arg0.noDataText == nil then
			f25_arg0.noDataText = Engine.Localize("MPUI_NO_DATA")
		end
		f25_arg0.m_messageElement.textField:setText(f25_arg0.noDataText)
		f25_arg0.m_messageElement.textField:setAlpha(1)
		f0_local3_g_a_y_f_p_e_t(f25_arg0, nil)
		f0_local1_d_h_f_a_M_w_Z(f25_arg0)
		f0_local2_i_s_t_a_P_q_r(f25_arg0, index)
		return
	end
	f25_arg0.m_messageElement.textField:setText("")
	if f25_arg0.m_focussedButton ~= nil then
		f25_arg0.m_focussedButton:processEvent({
			name = "lose_focus",
			button = f25_arg0.m_focussedButton
		})
		f25_arg0.m_focussedButton = nil
	end
	local f25_local0
	if f25_arg0.createButtonMutables ~= nil then
		for f25_local4 = 1, f25_arg0.m_numButtons do
			local f25_local5 = CoD.ListBoxButton.new({
				left = 0,
				top = 0,
				right = 0,
				bottom = CoD.CoD9Button.Height,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false
			}, f25_arg0.m_highlightedZ)
			f25_local5.dataCallback = f25_arg0.getButtonData
			f25_local5.body.m_mutables = LUI.UIElement.new({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = true
			})
			f25_arg0.createButtonMutables(f25_arg0.m_controller, f25_local5.body.m_mutables, f25_local5)
			f25_local5.body:addElement(f25_local5.body.m_mutables)
			local f25_local6 = 0
			if f25_arg0.m_buttonPadding ~= nil then
				f25_local6 = f25_arg0.m_buttonPadding
			end
			local f25_local7 = 1 + (f25_local4 - 1) * f25_arg0.m_buttonHeight + (f25_local4 - 1) * f25_local6
			local f25_local8 = LUI.UIElement.new({
				left = 0,
				top = f25_local7,
				right = f25_arg0.m_buttonLength,
				bottom = f25_local7 + f25_arg0.m_buttonHeight,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false
			})
			f25_local8:addElement(f25_local5)
			f25_arg0:addElement(f25_local8)
			if f25_local0 ~= nil then
				f25_local0.nextButton = f25_local5
				f25_local5.prevButton = f25_local0
			end
			f25_local0 = f25_local5
			if f25_local4 == f25_arg0.m_numButtons then
				f25_arg0.m_lastButton = f25_local5
			end
			if f25_local4 == 1 then
				f25_arg0.m_firstButton = f25_local5
			end
		end
	end
	f25_arg0.createButtonMutables = nil
	local f25_local1 = f25_arg0.m_firstButton
	local f25_local2 = 1
	if f25_arg1 ~= nil and f25_arg0.m_totalItems > 0 then
		f25_local2 = f25_arg1 - f25_arg0.m_numButtons / 2
		if f25_local2 < 1 then
			f25_local2 = 1
		end
		f25_local2 = math.floor(f25_local2 + 0.5)
		if f25_arg0.m_totalItems - f25_arg0.m_numButtons / 2 <= f25_arg1 then
			f25_local2 = f25_arg0.m_totalItems - f25_arg0.m_numButtons + 1
		end
		if f25_local2 < 1 then
			f25_local2 = 1
		end
		local f25_local3 = f25_arg1 - f25_local2
		if f25_local3 > 0 and f25_local3 <= f25_arg0.m_numButtons then
			for f25_local7 = 1, f25_local3 do
				f25_local1 = f25_local1.nextButton
			end
		end
	end
	f0_local7_J_l_d_a_F_m_t(f25_arg0, f25_local2, f25_local1)
end
function CoD.ListBox.SetTotalItems(f26_arg0, f26_arg1, f26_arg2)
	f26_arg0.m_totalItems = f26_arg1
	f26_arg0:generate(f26_arg2)
end
function CoD.ListBox.GetTotalItems(f27_arg0)
	if f27_arg0 ~= nil then
		return f27_arg0.m_totalItems
	end
	return 0
end
function CoD.ListBox.GetFocussedIndex(f28_arg0)
	if f28_arg0 ~= nil and f28_arg0.m_focussedButton ~= nil then
		return f28_arg0.m_focussedButton.m_index
	end
	return nil
end
function CoD.ListBox.GetFocussedMutables(f29_arg0)
	if f29_arg0 ~= nil and f29_arg0.m_focussedButton ~= nil and f29_arg0.m_focussedButton.body ~= nil then
		return f29_arg0.m_focussedButton.body.m_mutables
	end
	return nil
end
function CoD.ListBox.GetFocusedButton(f30_arg0)
	if f30_arg0 ~= nil and f30_arg0.m_focussedButton ~= nil then
		return f30_arg0.m_focussedButton
	end
	return nil
end
function CoD.ListBox.Refresh(f31_arg0, f31_arg1)
	if f31_arg0 ~= nil then
		f0_local7_J_l_d_a_F_m_t(f31_arg0, f31_arg0.m_pageStartIndex, f31_arg0.m_focussedButton, f31_arg1)
	end
end
function CoD.ListBox.ShowError(f32_arg0, f32_arg1)
	if f32_arg0 ~= nil then
		f32_arg0:showMessage(f32_arg1)
		f32_arg0.m_errorState = true
	end
end
function CoD.ListBox.ClearError(f33_arg0)
	if f33_arg0 ~= nil then
		f33_arg0.m_messageElement.textField:setText("")
		f33_arg0.m_errorState = nil
	end
end
function CoD.ListBox.ShowMessage(f34_arg0, f34_arg1)
	if f34_arg0 ~= nil then
		f0_local6_f_q_j_a_J_i_i(f34_arg0)
		f34_arg0.m_messageElement.textField:setText(f34_arg1)
	end
end
function CoD.ListBox.HideMessage(f35_arg0, f35_arg1)
	if f35_arg0 ~= nil and f35_arg0.m_messageElement ~= nil then
		if f35_arg1 == true then
			f35_arg0.m_messageElement.textField:setAlpha(0)
		else
			f35_arg0.m_messageElement.textField:setAlpha(1)
		end
	end
end
function CoD.ListBox.EnablePageArrows(f36_arg0)
	f36_arg0.m_pageArrowsOn = true
end
function CoD.ListBox.new(f37_arg0, f37_arg1, f37_arg2, f37_arg3, f37_arg4, f37_arg5, f37_arg6, f37_arg7, f37_arg8)
	local f37_local0 = LUI.UIElement.new(f37_arg0)
	f37_local0.id = "ListBox"
	f37_local0.m_controller = f37_arg1
	f37_local0.m_numButtons = f37_arg2
	f37_local0.m_buttonHeight = f37_arg3
	f37_local0.m_buttonLength = f37_arg4
	f37_local0.m_totalHeight = f37_local0.m_numButtons * f37_local0.m_buttonHeight
	f37_local0.m_totalItems = 0
	f37_local0.m_pageStartIndex = 1
	f37_local0.m_highlightedZ = f37_arg7 or 0
	f37_local0.m_buttonPadding = f37_arg8
	f37_local0.m_messageElement = f0_local18__X_a_0_h_a_h_m()
	f37_local0.m_positionText = f0_local19__5_s_e_a_q_t_d(f37_local0)
	f37_local0.m_positionTextString = CoD.ListBox.POSITION_TEXT_DEFAULT
	f37_local0.m_errorState = false
	f37_local0.m_clickedButton = nil
	f37_local0.m_pageArrowsOn = false
	f37_local0.generate = CoD.ListBox.Generate
	f37_local0.setTotalItems = CoD.ListBox.SetTotalItems
	f37_local0.getTotalItems = CoD.ListBox.GetTotalItems
	f37_local0.createButtonMutables = f37_arg5
	f37_local0.getButtonData = f37_arg6
	f37_local0.getFocussedIndex = CoD.ListBox.GetFocussedIndex
	f37_local0.getFocussedMutables = CoD.ListBox.GetFocussedMutables
	f37_local0.getFocusedButton = CoD.ListBox.GetFocusedButton
	f37_local0.refresh = CoD.ListBox.Refresh
	f37_local0.showError = CoD.ListBox.ShowError
	f37_local0.clearError = CoD.ListBox.ClearError
	f37_local0.jumpToTop = CoD.ListBox.JumpToTop
	f37_local0.pageUp = CoD.ListBox.PageUp
	f37_local0.pageDown = CoD.ListBox.PageDown
	f37_local0.showMessage = CoD.ListBox.ShowMessage
	f37_local0.addScrollBar = CoD.ListBox.AddScrollBar
	f37_local0.enablePageArrows = CoD.ListBox.EnablePageArrows
	f37_local0:addElement(f37_local0.m_messageElement)
	f37_local0:addElement(f37_local0.m_positionText)
	f37_local0.buttonRepeaterUp = LUI.UIButtonRepeater.new("up", "listbox_move_up")
	f37_local0:addElement(f37_local0.buttonRepeaterUp)
	f37_local0.buttonRepeaterDown = LUI.UIButtonRepeater.new("down", "listbox_move_down")
	f37_local0:addElement(f37_local0.buttonRepeaterDown)
	f37_local0.buttonRepeaterClick = LUI.UIButtonRepeater.new("primary", "listbox_focussed_button_click")
	f37_local0.buttonRepeaterClick.delay = 500
	f37_local0.buttonRepeaterClick.MinDelay = 500
	f37_local0:addElement(f37_local0.buttonRepeaterClick)
	f37_local0.focusSFX = "cac_grid_nav"
	f37_local0.actionSFX = "cac_grid_equip_item"
	f37_local0:registerEventHandler("listbox_move_up", f0_local11__a_8_n_o_s_c)
	f37_local0:registerEventHandler("listbox_move_down", f0_local12__m_c_n_a_6_w_f)
	f37_local0:registerEventHandler("listbox_focussed_button_click", f0_local13__I_d_v_x_k_k)
	f37_local0:registerEventHandler("listbox_focussed_button_unclick", f0_local14__N_u_o_Z_a_y)
	if CoD.isPC then
		f37_local0:setHandleMouseButton(true)
		f37_local0:registerEventHandler("listbox_button_mouseenter", f0_local15__l_a_s_a_9_c_v)
		f37_local0:registerEventHandler("listbox_button_clicked", f0_local16__m_r_u_u_b_m)
		f37_local0:registerEventHandler("listbox_scrollbar_repositioned", f0_local17__m_d_e_a_2_w_q)
	end
	return f37_local0
end
