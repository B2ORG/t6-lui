require("T6.CoDBase")
require("T6.RTSTutorialCard")
CoD.RTSTutorialCardCarousel = {}
local f0_local0 = 0.01
local f0_local1 = 0.08
local f0_local2 = 0.08
local f0_local3 = 0.025
local f0_local4 = 0.065
local f0_local5 = "Condensed"
local f0_local6 = CoD.fonts[f0_local5]
local f0_local7 = {
	r = 1,
	g = 1,
	b = 1
}
local f0_local8 = CoD.RTSColors.yellow
local f0_local9 = {
	r = 0.16470589,
	g = 0.14901961,
	b = 0.15294118
}
local f0_local10 = "uin_tab_cycle"
local f0_local11__V_d_v_a_j_l_b
local f0_local12__v_e_h_a_V_p_z
local f0_local13__n_Z_v_s_m_w
local f0_local14__h_q_e_e_u_a_l
local f0_local15__N_y_o_a_O_o_a
local f0_local16__G_h_w_b_e_q_f
local f0_local17__G_h_w_b_e_q_u
local f0_local18__p_a_i_b_l_d_f
local f0_local19__A_o_z_c_y_e_b
local f0_local20__5_d_a_d_c_l_t
local f0_local21__n_m_d_l_k_s
local f0_local22__A_m_v_c_c_v_m
local f0_local23__6_a_4_d_p_y_l
local f0_local24__K_Z_p_a_W_v_v
local f0_local25__1_t_s_a_z_a_6
local f0_local26__1_t_s_a_y_x_h
function f0_local21__n_m_d_l_k_s(f1_arg0)
	if f1_arg0 ~= nil then
		f1_arg0.background:setAlpha(1)
		f1_arg0.backgroundCorner:setAlpha(1)
		f1_arg0.text:setRGB(f0_local8.r, f0_local8.g, f0_local8.b)
		f1_arg0.isCurrentlySelected = true
	end
end
function f0_local22__A_m_v_c_c_v_m(f2_arg0)
	if f2_arg0 ~= nil then
		f2_arg0.background:setAlpha(0)
		f2_arg0.backgroundCorner:setAlpha(0)
		f2_arg0.text:setRGB(f0_local9.r, f0_local9.g, f0_local9.b)
		f2_arg0.isCurrentlySelected = false
	end
end
function f0_local11__V_d_v_a_j_l_b(f3_arg0, f3_arg1, f3_arg2)
	if f3_arg0 ~= nil and f3_arg1 ~= nil and f3_arg2 ~= nil then
		local f3_local0, f3_local1, f3_local2, f3_local3 = GetTextDimensions(f3_arg0, f3_arg1, f3_arg2)
		return f3_local2
	end
end
function f0_local13__n_Z_v_s_m_w(f4_arg0, f4_arg1, f4_arg2)
	if f4_arg1 ~= nil then
		local f4_local0 = LUI.UIImage.new()
		f4_local0:setLeftRight(true, true, 0, -f4_arg0.TitleButtonCornerWidth)
		f4_local0:setTopBottom(true, true, 0, 0)
		f4_local0:setImage(RegisterMaterial("hud_strikeforce_grey_section_center"))
		f4_arg1:addElement(f4_local0)
		local f4_local1 = LUI.UIImage.new()
		f4_local1:setLeftRight(false, true, -f4_arg0.TitleButtonCornerWidth, 0)
		f4_local1:setTopBottom(true, true, 0, 0)
		f4_local1:setImage(RegisterMaterial("hud_strikeforce_grey_section"))
		f4_arg1:addElement(f4_local1)
		f4_arg1.background = f4_local0
		f4_arg1.backgroundCorner = f4_local1
	end
end
function f0_local12__v_e_h_a_V_p_z(f5_arg0, f5_arg1)
	if f5_arg0 ~= nil and f5_arg1 ~= nil then
		local f5_local0 = f0_local11__V_d_v_a_j_l_b(f5_arg1, f0_local6, f5_arg0.TitleFontHeight)
		local f5_local1 = f5_local0 + f5_arg0.TitleButtonCornerWidth - f5_arg0.TitleButtonCornerOffsetWidth
		local f5_local2 = LUI.UIElement.new()
		f5_local2:setLeftRight(true, false, f5_arg0.tabWidth, f5_arg0.tabWidth + f5_local1)
		f5_local2:setTopBottom(true, false, -f5_arg0.TitleButtonHeight, 0)
		f0_local13__n_Z_v_s_m_w(f5_arg0, f5_local2, f5_local1)
		local f5_local3 = LUI.UIText.new()
		f5_local3:setLeftRight(true, true, f5_arg0.TitleButtonPadding, 0)
		f5_local3:setTopBottom(false, false, -f5_arg0.TitleFontHeight / 2, f5_arg0.TitleFontHeight / 2)
		f5_local3:setRGB(f0_local8.r, f0_local8.g, f0_local8.b)
		f5_local3:setFont(f0_local6)
		f5_local3:setText(f5_arg1)
		f5_local3:setAlignment(LUI.Alignment.Left)
		f5_local2:addElement(f5_local3)
		f5_local2.text = f5_local3
		f5_arg0.tabWidth = f5_arg0.tabWidth + f5_local1
		return f5_local2
	end
end
function f0_local14__h_q_e_e_u_a_l(f6_arg0, f6_arg1, f6_arg2)
	if f6_arg0 ~= nil then
		if f6_arg1 ~= nil and f6_arg1.id == "RTSTutorialCard" then
			local f6_local0 = f0_local12__v_e_h_a_V_p_z(f6_arg0, f6_arg2)
			table.insert(f6_arg0.cards, f6_arg1)
			table.insert(f6_arg0.tabs, f6_local0)
			f6_arg0:addElement(f6_local0)
			f6_arg0:addElement(f6_arg1)
			f6_arg0.size = f6_arg0.size + 1
			if f6_arg0.size ~= 1 then
				f6_arg1:setAlpha(0)
				f0_local22__A_m_v_c_c_v_m(f6_local0)
				f6_local0.isCurrentlySelected = false
			else
				f6_local0.isCurrentlySelected = true
			end
			if CoD.useMouse then
				f6_local0:setHandleMouse(true)
				f6_local0:registerEventHandler("leftmousedown", CoD.NullFunction)
				f6_local0:registerEventHandler("leftmouseup", f0_local24__K_Z_p_a_W_v_v)
				f6_local0:registerEventHandler("mouseenter", f0_local25__1_t_s_a_z_a_6)
				f6_local0:registerEventHandler("mouseleave", f0_local26__1_t_s_a_y_x_h)
				f6_local0.index = table.getn(f6_arg0.tabs)
			end
		else
			error("The rtsTutorialCard parameter is not a RTSTutorialCard object.")
		end
	end
end
function f0_local18__p_a_i_b_l_d_f(f7_arg0, f7_arg1)
	if f7_arg0 ~= nil and f7_arg1 ~= nil and f7_arg0.cards ~= nil then
		for f7_local3, f7_local4 in pairs(f7_arg0.cards) do
			if f7_local3 == f7_arg1 then
				if f7_local4 ~= nil then
					f7_local4:setAlpha(1)
					f0_local21__n_m_d_l_k_s(f7_arg0.tabs[f7_local3])
				end
			elseif f7_local4 ~= nil then
				f7_local4:setAlpha(0)
				f0_local22__A_m_v_c_c_v_m(f7_arg0.tabs[f7_local3])
			end
		end
		if f7_arg1 == f7_arg0.size then
			f7_arg0.seenLast = true
		end
		Engine.PlaySound(f0_local10)
	end
end
function f0_local16__G_h_w_b_e_q_f(f8_arg0)
	if f8_arg0 ~= nil then
		return f8_arg0.size
	end
end
function f0_local15__N_y_o_a_O_o_a(f9_arg0)
	if f9_arg0 ~= nil then
		return f9_arg0.height
	end
end
function f0_local17__G_h_w_b_e_q_u(f10_arg0)
	if f10_arg0 ~= nil then
		return f10_arg0.width
	end
end
function f0_local19__A_o_z_c_y_e_b(f11_arg0, f11_arg1)
	f11_arg0.currentCard = f11_arg0.currentCard + 1
	if f11_arg0.currentCard > table.getn(f11_arg0.cards) then
		f11_arg0.currentCard = 1
	end
	f0_local18__p_a_i_b_l_d_f(f11_arg0, f11_arg0.currentCard)
end
function f0_local20__5_d_a_d_c_l_t(f12_arg0, f12_arg1)
	f12_arg0.currentCard = f12_arg0.currentCard - 1
	if f12_arg0.currentCard < 1 then
		f12_arg0.currentCard = table.getn(f12_arg0.cards)
	end
	f0_local18__p_a_i_b_l_d_f(f12_arg0, f12_arg0.currentCard)
end
function CoD.RTSTutorialCardCarousel.new(f13_arg0, f13_arg1)
	local f13_local0 = LUI.UIElement.new()
	f13_local0.width = f13_arg0
	f13_local0.height = f13_arg1
	if f13_local0.width == nil or f13_local0.height == nil then
		f13_local0.width, f13_local0.height = Engine.GetUserSafeArea()
	end
	f13_local0:setTopBottom(false, false, -f13_local0.height / 2, f13_local0.height / 2)
	f13_local0:setLeftRight(false, false, -f13_local0.width / 2, f13_local0.width / 2)
	f13_local0:addElement(LUI.UIButtonRepeater.new("right", "right_card"))
	f13_local0:addElement(LUI.UIButtonRepeater.new("left", "left_card"))
	f13_local0:registerEventHandler("right_card", f0_local19__A_o_z_c_y_e_b)
	f13_local0:registerEventHandler("left_card", f0_local20__5_d_a_d_c_l_t)
	if CoD.useMouse then
		f13_local0:registerEventHandler("tab_clicked", f0_local23__6_a_4_d_p_y_l)
	end
	f13_local0.tabs = {}
	f13_local0.cards = {}
	f13_local0.size = 0
	f13_local0.seenLast = false
	f13_local0.tabWidth = 0
	f13_local0.currentCard = 1
	f13_local0.TitleButtonHeight = f13_local0.height * f0_local1
	f13_local0.TitleButtonPadding = f13_local0.width * f0_local0
	f13_local0.TitleButtonCornerWidth = f13_local0.width * f0_local2
	f13_local0.TitleButtonCornerOffsetWidth = f13_local0.width * f0_local3
	f13_local0.TitleFontHeight = f13_local0.height * f0_local4
	f13_local0.addCard = f0_local14__h_q_e_e_u_a_l
	f13_local0.getHeight = f0_local15__N_y_o_a_O_o_a
	f13_local0.getSize = f0_local16__G_h_w_b_e_q_f
	f13_local0.getWidth = f0_local17__G_h_w_b_e_q_u
	f13_local0.selectCard = f0_local18__p_a_i_b_l_d_f
	f13_local0.rightCard = f0_local19__A_o_z_c_y_e_b
	f13_local0.leftCard = f0_local20__5_d_a_d_c_l_t
	return f13_local0
end
function f0_local23__6_a_4_d_p_y_l(f14_arg0, f14_arg1)
	f14_arg0.currentCard = f14_arg1.index
	if f14_arg0.currentCard > table.getn(f14_arg0.cards) then
		f14_arg0.currentCard = 1
	end
	local f14_local0 = table.getn(f14_arg0.cards)
	if f14_local0 < f14_arg0.currentCard then
		f14_arg0.currentCard = f14_local0
	end
	f0_local18__p_a_i_b_l_d_f(f14_arg0, f14_arg0.currentCard)
end
function f0_local24__K_Z_p_a_W_v_v(f15_arg0, f15_arg1)
	if not f15_arg0.isCurrentlySelected then
		f15_arg0:dispatchEventToParent({
			name = "tab_clicked",
			controller = f15_arg1.controller,
			index = f15_arg0.index
		})
	end
end
function f0_local25__1_t_s_a_z_a_6(f16_arg0, f16_arg1)
	if not f16_arg0.isCurrentlySelected then
		f16_arg0.text:setRGB(f0_local8.r, f0_local8.g, f0_local8.b)
	end
end
function f0_local26__1_t_s_a_y_x_h(f17_arg0, f17_arg1)
	if not f17_arg0.isCurrentlySelected then
		f17_arg0.text:setRGB(f0_local9.r, f0_local9.g, f0_local9.b)
	end
end
