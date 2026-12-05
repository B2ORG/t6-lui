require("T6.RTSTutorialUnitPanel")
require("T6.Border")
CoD.RTSTutorialCard = {}
local f0_local0 = 0.04
local f0_local1 = 0.45
local f0_local2 = 0.4
local f0_local3 = 0.0305
local f0_local4 = 0.02
local f0_local5 = 0.07
local f0_local6 = 0.035
local f0_local7 = 0.1
local f0_local8 = 0.07
local f0_local9 = 0.015
local f0_local10 = 0.003
local f0_local11 = 0.008
local f0_local12 = 0.48
local f0_local13 = 0.0125
local f0_local14 = "Default"
local f0_local15 = CoD.fonts[f0_local14]
local f0_local16 = CoD.textSize[f0_local14] * 0.975
local f0_local17 = {
	r = 0.1254902,
	g = 0.10980392,
	b = 0.11372549
}
local f0_local18 = CoD.offWhite
local f0_local19 = "Default"
local f0_local20 = CoD.fonts[f0_local19]
local f0_local21 = CoD.textSize[f0_local19]
local f0_local22 = CoD.RTSColors.blue
local f0_local23 = CoD.RTSColors.yellow
local f0_local24 = {
	r = 0.16470589,
	g = 0.14901961,
	b = 0.15294118
}
local f0_local25 = 0.925
local f0_local26 = 0.3
local f0_local27__I_x_m_a_y_b_s
local f0_local28__H_p_v_e_j_g_l
local f0_local29__h_i_z_b_h_a_7
local f0_local30__a_0_S_a_r_u_l
local f0_local31__j_x_f_a_x_h_r
local f0_local32__P_h_d_i_b_a
local f0_local33__P_d_q_e_d_n
local f0_local34__z_f_Z_a_b_b_m
local f0_local35__p_f_s_d_v_d_i
local f0_local36__q_c_i_a_J_z_Z
local f0_local37__q_c_i_a_J_v_b
local f0_local38__E_d_d_c_b_z_z
local f0_local39__i_w_m_b_h_m_i
local f0_local40__a_p_v_d_Z_n_r
local f0_local41__M_v_q_b_h_r
local f0_local42__T_Z_y_a_U_z_Z
local f0_local43__7_r_f_a_a_d_c
local f0_local44__7_r_f_a_a_g_u
local f0_local45__T_b_v_a_w_p_z
local f0_local46__Y_i_r_d_e_h_q
local f0_local47__w_u_z_c_b_a_k
function f0_local27__I_x_m_a_y_b_s(f1_arg0, f1_arg1, f1_arg2, f1_arg3)
	local f1_local0 = 0
	local f1_local1, f1_local2, f1_local3, f1_local4 = GetTextDimensions(" ", f1_arg1, f1_arg2)
	local f1_local5 = f1_local3
	local f1_local6
	for f1_local10 in string.gmatch(f1_arg0, "[^\r\n]+") do
		f1_local6 = 0
		for f1_local14 in string.gmatch(f1_local10, "[^ ]+") do
			f1_local1, f1_local2, f1_local3, f1_local4 = GetTextDimensions(f1_local14, f1_arg1, f1_arg2)
			if f1_local6 ~= 0 then
				f1_local6 = f1_local6 + f1_local5
			end
			if f1_arg3 < f1_local6 + f1_local3 then
				f1_local0 = f1_local0 + f1_local2
				f1_local6 = f1_local3
			else
				f1_local6 = f1_local6 + f1_local3
			end
		end
	end
	for f1_local10 in string.gmatch(f1_arg0, "[\r\n]") do
		f1_local0 = f1_local0 + f1_local2
	end
	f1_local0 = f1_local0 + f1_local2
	return f1_local0
end
function f0_local28__H_p_v_e_j_g_l(f2_arg0)
	if f2_arg0 ~= nil then
		local f2_local0 = LUI.UIImage.new()
		f0_local30__a_0_S_a_r_u_l(f2_local0)
		f2_local0:setRGB(f0_local24.r, f0_local24.g, f0_local24.b)
		f2_local0:setAlpha(f0_local25)
		f2_arg0:addElement(f2_local0)
	end
end
function f0_local29__h_i_z_b_h_a_7(f3_arg0)
	if f3_arg0 ~= nil then
		f3_arg0:beginAnimation("fade_in", 500)
		f3_arg0:setAlpha(1)
	end
end
function f0_local30__a_0_S_a_r_u_l(f4_arg0)
	if f4_arg0 ~= nil then
		f4_arg0:setTopBottom(true, true, 0, 0)
		f4_arg0:setLeftRight(true, true, 0, 0)
	end
end
function Center(f5_arg0, f5_arg1, f5_arg2)
	if f5_arg0 ~= nil then
		f5_arg0:setTopBottom(false, false, -f5_arg2 / 2, f5_arg2 / 2)
		f5_arg0:setLeftRight(false, false, -f5_arg1 / 2, f5_arg1 / 2)
	end
end
function f0_local32__P_h_d_i_b_a(f6_arg0, f6_arg1)
	f6_arg0.rightColumnHeight = f6_arg0.rightColumnHeight + f6_arg1
end
function f0_local47__w_u_z_c_b_a_k(f7_arg0)
	if f7_arg0 ~= nil then
		if f7_arg0.rightColumnItems > 0 then
			f7_arg0:addRightSpacer(f7_arg0.screenShotBorderPaddingSize)
		end
		local f7_local0 = f7_arg0.screenShotWidth - f7_arg0.screenShotOffset
		local f7_local1 = CoD.RTSTutorialUnitPanel.new(f7_local0 / 4, f7_arg0.screenShotHeight / 2.25)
		local f7_local2 = LUI.UIImage.new()
		f7_local2:setTopBottom(true, true, -1, 1)
		f7_local2:setLeftRight(true, true, -1, 1)
		f7_local2:setRGB(f0_local23.r, f0_local23.g, f0_local23.b)
		f7_local1:addElement(f7_local2)
		local f7_local3 = LUI.UIImage.new()
		f0_local30__a_0_S_a_r_u_l(f7_local3)
		f7_local3:setRGB(f0_local17.r, f0_local17.g, f0_local17.b)
		f7_local1:addElement(f7_local3)
		f7_local1:addUnitButton("hud_rts_talon", CoD.RTSTutorialUnitPanel.Direction.West, 2, false)
		f7_local1:setTopBottom(false, true, -f7_arg0.borderSize - f7_arg0.screenShotHeight / 2.25, -f7_arg0.borderSize)
		f7_local1:setLeftRight(false, true, -f7_arg0.borderSize - f7_local0, -f7_arg0.borderSize - 3 * f7_local0 / 4)
		f7_arg0.rightColumnHeight = f7_arg0.rightColumnHeight + f7_arg0.screenShotHeight / 2
		f7_arg0.rightColumnItems = f7_arg0.rightColumnItems + 1
		f7_arg0:addElement(f7_local1)
	end
end
function f0_local46__Y_i_r_d_e_h_q(f8_arg0)
	if f8_arg0 ~= nil then
		if f8_arg0.rightColumnItems > 0 then
			f8_arg0:addRightSpacer(f8_arg0.screenShotBorderPaddingSize)
		end
		local f8_local0 = f8_arg0.screenShotWidth - f8_arg0.screenShotOffset
		local f8_local1 = CoD.RTSTutorialUnitPanel.new(f8_local0 / 4, f8_arg0.screenShotHeight / 2.25)
		local f8_local2 = LUI.UIImage.new()
		f8_local2:setTopBottom(true, true, -1, 1)
		f8_local2:setLeftRight(true, true, -1, 1)
		f8_local2:setRGB(f0_local23.r, f0_local23.g, f0_local23.b)
		f8_local1:addElement(f8_local2)
		local f8_local3 = LUI.UIImage.new()
		f0_local30__a_0_S_a_r_u_l(f8_local3)
		f8_local3:setRGB(f0_local17.r, f0_local17.g, f0_local17.b)
		f8_local1:addElement(f8_local3)
		f8_local1:addUnitButton("hud_rts_troops", CoD.RTSTutorialUnitPanel.Direction.West, 4, false)
		f8_local1:addUnitButton("hud_rts_sentry_gun", CoD.RTSTutorialUnitPanel.Direction.North, 3, false)
		f8_local1:addUnitButton("hud_rts_troops2_lit", CoD.RTSTutorialUnitPanel.Direction.East, 4, true)
		f8_local1:addUnitButton("hud_rts_claw", CoD.RTSTutorialUnitPanel.Direction.South, 1, false)
		f8_local1:setTopBottom(true, false, f8_arg0.rightColumnHeight, f8_arg0.rightColumnHeight + f8_arg0.screenShotHeight / 2.25)
		f8_local1:setLeftRight(false, true, -f8_arg0.borderSize - f8_local0, -f8_arg0.borderSize)
		f8_arg0.rightColumnHeight = f8_arg0.rightColumnHeight + f8_arg0.screenShotHeight / 2
		f8_arg0.rightColumnItems = f8_arg0.rightColumnItems + 1
		f8_arg0:addElement(f8_local1)
	end
end
function f0_local31__j_x_f_a_x_h_r(f9_arg0, f9_arg1)
	if f9_arg0 ~= nil then
		if f9_arg0.rightColumnItems > 0 then
			f9_arg0:addRightSpacer(f9_arg0.screenShotBorderPaddingSize)
		end
		local f9_local0 = LUI.UIStreamedImage.new()
		f9_local0:setTopBottom(true, false, f9_arg0.rightColumnHeight, f9_arg0.rightColumnHeight + f9_arg0.screenShotHeight)
		f9_local0:setLeftRight(false, true, -f9_arg0.borderSize - f9_arg0.screenShotWidth, -f9_arg0.borderSize + f9_arg0.screenShotBorderPaddingSize)
		f9_local0:setImage(RegisterMaterial(f9_arg1))
		f9_local0:setAlpha(0)
		f9_local0:registerEventHandler("streamed_image_ready", f0_local29__h_i_z_b_h_a_7)
		f9_arg0.rightColumnHeight = f9_arg0.rightColumnHeight + f9_arg0.screenShotHeight
		f9_arg0.rightColumnItems = f9_arg0.rightColumnItems + 1
		f9_arg0:addElement(f9_local0)
	end
end
function f0_local44__7_r_f_a_a_g_u(f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4)
	if f10_arg0 ~= nil then
		local f10_local0 = f10_arg0.width * f10_arg3
		local f10_local1 = f10_arg0.height * f10_arg4
		local f10_local2 = f10_arg0.width * f10_arg1
		local f10_local3 = LUI.UIImage.new()
		f10_local3:setTopBottom(true, false, f10_local1 - 1, f10_local1 + 1)
		f10_local3:setLeftRight(true, false, f10_local0 - f10_local2 / 2, f10_local0 + f10_local2 / 2)
		f10_local3:setRGB(f0_local23.r, f0_local23.g, f0_local23.b)
		f10_local3:setZRot(f10_arg2)
		f10_arg0:addElement(f10_local3)
		return f10_local3
	end
end
function f0_local45__T_b_v_a_w_p_z(f11_arg0, f11_arg1, f11_arg2, f11_arg3, f11_arg4, f11_arg5)
	if f11_arg0 ~= nil then
		local f11_local0 = f11_arg5
		if f11_local0 == nil then
			f11_local0 = CoD.white
		end
		local f11_local1 = f11_arg0.width * f11_arg1
		local f11_local2 = f11_arg0.height * f11_arg2
		local f11_local3 = f11_arg0.width * f11_arg3
		local f11_local4 = f11_arg0.height * f11_arg4
		local f11_local5 = LUI.UIElement.new()
		f11_local5:setTopBottom(true, false, f11_local2, f11_local2 + f11_local4)
		f11_local5:setLeftRight(true, false, f11_local1, f11_local1 + f11_local3)
		f11_local5:addElement(CoD.Border.new(1, f11_arg5.r, f11_arg5.g, f11_arg5.b, 1, -1))
		f11_local5:setRGB(f11_local0.r, f11_local0.g, f11_local0.b)
		f11_arg0:addElement(f11_local5)
		return f11_local5
	end
end
function f0_local43__7_r_f_a_a_d_c(f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4)
	if f12_arg0 ~= nil then
		local f12_local0 = f12_arg4
		if f12_local0 == nil then
			f12_local0 = CoD.white
		end
		local f12_local1 = f12_arg0.width * f12_arg2
		local f12_local2 = f12_arg0.height * f12_arg3
		local f12_local3, f12_local4, f12_local5, f12_local6 = GetTextDimensions(f12_arg1, f0_local15, f0_local16)
		local f12_local7 = LUI.UIText.new()
		f12_local7:setTopBottom(true, false, f12_local2 - f0_local16 / 2, f12_local2 + f0_local16 / 2)
		f12_local7:setLeftRight(true, false, f12_local1 - f12_local5 / 1.95, f12_local1 + f12_local5 / 1.95)
		f12_local7:setAlignment(LUI.Alignment.Center)
		f12_local7:setText(f12_arg1)
		f12_local7:setRGB(f12_local0.r, f12_local0.g, f12_local0.b)
		f12_local7:setFont(f0_local15)
		f12_arg0:addElement(f12_local7)
		return f12_local7
	end
end
function f0_local42__T_Z_y_a_U_z_Z(f13_arg0, f13_arg1, f13_arg2, f13_arg3, f13_arg4, f13_arg5)
	if f13_arg0 ~= nil then
		local f13_local0 = f13_arg0.width * f13_arg2
		local f13_local1 = f13_arg0.height * f13_arg3
		local f13_local2 = f13_arg0.width * f13_arg4
		local f13_local3 = f13_arg0.height * f13_arg5
		local f13_local4 = LUI.UIStreamedImage.new()
		f13_local4:setTopBottom(true, false, f13_local1 - f13_local3 / 2, f13_local1 + f13_local3 / 2)
		f13_local4:setLeftRight(true, false, f13_local0 - f13_local2 / 2, f13_local0 + f13_local2 / 2)
		f13_local4:setImage(RegisterMaterial(f13_arg1))
		f13_local4:registerEventHandler("streamed_image_ready", f0_local29__h_i_z_b_h_a_7)
		f13_arg0:addElement(f13_local4)
		return f13_local4
	end
end
function f0_local39__i_w_m_b_h_m_i(f14_arg0, f14_arg1, f14_arg2)
	if f14_arg0 ~= nil then
		local f14_local0 = LUI.UIImage.new()
		f14_local0:setTopBottom(true, false, f14_arg2 - f14_arg0.textDotSize / 2, f14_arg2 + f14_arg0.textDotSize / 2)
		f14_local0:setLeftRight(true, false, f14_arg1 - f14_arg0.textDotSize / 2, f14_arg1 + f14_arg0.textDotSize / 2)
		f14_local0:setImage(RegisterMaterial("hud_strikeforce_yellow_dot"))
		return f14_local0
	end
end
function f0_local40__a_p_v_d_Z_n_r(f15_arg0, f15_arg1, f15_arg2, f15_arg3)
	if f15_arg0 ~= nil then
		local f15_local0 = LUI.UIText.new()
		f15_local0:setTopBottom(true, false, f15_arg3 - f15_arg0.textDotSize / 2, f15_arg3 + f15_arg0.textDotSize / 2)
		f15_local0:setLeftRight(true, false, f15_arg2 - f15_arg0.textDotSize / 2, f15_arg2 + f15_arg0.textDotSize / 2)
		f15_local0:setAlignment(LUI.Alignment.Center)
		f15_local0:setText(f15_arg1)
		f15_local0:setRGB(0, 0, 0)
		f15_local0:setFont(f0_local15)
		return f15_local0
	end
end
function f0_local33__P_d_q_e_d_n(f16_arg0, f16_arg1)
	f16_arg0.leftColumnHeight = f16_arg0.leftColumnHeight + f16_arg1
end
function f0_local41__M_v_q_b_h_r(f17_arg0, f17_arg1, f17_arg2)
	if f17_arg0 ~= nil then
		local f17_local0 = f17_arg0.width * f17_arg1
		local f17_local1 = f17_arg0.height * f17_arg2
		local f17_local2 = LUI.UIImage.new()
		f17_local2:setTopBottom(true, false, f17_local1 - f17_arg0.circleSize / 2, f17_local1 + f17_arg0.circleSize / 2)
		f17_local2:setLeftRight(true, false, f17_local0 - f17_arg0.circleSize / 2, f17_local0 + f17_arg0.circleSize / 2)
		f17_local2:setImage(RegisterMaterial("hud_strikeforce_yellow_target_circle"))
		f17_arg0:addElement(f17_local2)
	end
end
function AddManualTextDot(f18_arg0, f18_arg1, f18_arg2, f18_arg3)
	if f18_arg0 ~= nil then
		local f18_local0 = f0_local39__i_w_m_b_h_m_i(f18_arg0, f18_arg0.width * f18_arg2, f18_arg0.height * f18_arg3)
		f18_arg0:addElement(f18_local0)
		local f18_local1 = f0_local40__a_p_v_d_Z_n_r(f18_arg0, f18_arg1, f18_arg0.width * f18_arg2, f18_arg0.height * f18_arg3)
		f18_arg0:addElement(f18_local1)
	end
end
function f0_local38__E_d_d_c_b_z_z(f19_arg0)
	if f19_arg0 ~= nil then
		local f19_local0 = 0
		if f19_arg0.lastItemWasText then
			f19_local0 = f0_local16 - f19_arg0.textPaddingRatio * 2
		end
		f19_arg0.dots = f19_arg0.dots + 1
		local f19_local1 = f19_arg0.leftColumnHeight + f19_arg0.textPaddingRatio + f19_local0 + f0_local16 / 2
		local f19_local2 = f0_local39__i_w_m_b_h_m_i(f19_arg0, f19_arg0.borderSize / 2, f19_local1)
		f19_arg0:addElement(f19_local2)
		local f19_local3 = f0_local40__a_p_v_d_Z_n_r(f19_arg0, f19_arg0.dots, f19_arg0.borderSize / 2, f19_local1)
		f19_arg0:addElement(f19_local3)
	end
end
function f0_local34__z_f_Z_a_b_b_m(f20_arg0, f20_arg1)
	if f20_arg0 ~= nil then
		f20_arg0.lastItemWasText = false
		if f20_arg0.leftColumnItems > 0 then
			f20_arg0:addLeftSpacer(f20_arg0.screenShotBorderPaddingSize)
		end
		local f20_local0 = LUI.UIImage.new()
		f20_local0:setTopBottom(true, false, f20_arg0.leftColumnHeight - f20_arg0.titleBackgroundHeightOffset, f20_arg0.leftColumnHeight + f20_arg0.titleHeight + f20_arg0.titleBackgroundHeightOffset)
		f20_local0:setLeftRight(true, false, f20_arg0.borderSize - f20_arg0.titleBackgroundLeftOffset, f20_arg0.borderSize + f20_arg0.leftColumnWidth + f20_arg0.titleBackgroundRightOffset)
		f20_local0:setImage(RegisterMaterial("hud_strikeforce_square_grid01"))
		f20_local0:setAlpha(f0_local26)
		f20_arg0:addElement(f20_local0)
		if f20_arg1 ~= nil then
			local f20_local1 = LUI.UIText.new()
			f20_local1:setTopBottom(true, false, f20_arg0.leftColumnHeight + f20_arg0.titleHeight / 2 - f0_local21 / 2, f20_arg0.leftColumnHeight + f20_arg0.titleHeight / 2 + f0_local21 / 2)
			f20_local1:setLeftRight(true, true, f20_arg0.borderSize + f20_arg0.textPaddingRatio, f20_arg0.borderSize + f20_arg0.leftColumnWidth - f20_arg0.textPaddingRatio)
			f20_local1:setFont(f0_local20)
			f20_local1:setAlignment(LUI.Alignment.Left)
			f20_local1:setText(f20_arg1)
			f20_local1:setRGB(f0_local22.r, f0_local22.g, f0_local22.b)
			f20_arg0:addElement(f20_local1)
		end
		f20_arg0.leftColumnHeight = f20_arg0.leftColumnHeight + f20_arg0.titleHeight
		f20_arg0.leftColumnItems = f20_arg0.leftColumnItems + 1
	end
end
function f0_local36__q_c_i_a_J_z_Z(f21_arg0, f21_arg1)
	if f21_arg0 ~= nil then
		local f21_local0 = LUI.UIImage.new()
		f21_local0:setTopBottom(false, true, -f21_arg0.leftColumnBottomHeight - f21_arg0.titleHeight - f21_arg0.titleBackgroundHeightOffset, -f21_arg0.leftColumnBottomHeight + f21_arg0.titleBackgroundHeightOffset)
		f21_local0:setLeftRight(true, false, f21_arg0.borderSize - f21_arg0.titleBackgroundLeftOffset, f21_arg0.borderSize + f21_arg0.leftColumnWidth + f21_arg0.titleBackgroundRightOffset)
		f21_local0:setImage(RegisterMaterial("hud_strikeforce_square_grid01"))
		f21_local0:setAlpha(f0_local26)
		f21_arg0:addElement(f21_local0)
		if f21_arg1 ~= nil then
			local f21_local1 = LUI.UIText.new()
			f21_local1:setTopBottom(false, true, -f21_arg0.leftColumnBottomHeight - f21_arg0.titleHeight / 2 - f0_local21 / 2, -f21_arg0.leftColumnBottomHeight - f21_arg0.titleHeight / 2 + f0_local21 / 2)
			f21_local1:setLeftRight(true, true, f21_arg0.borderSize + f21_arg0.textPaddingRatio, f21_arg0.borderSize + f21_arg0.leftColumnWidth - f21_arg0.textPaddingRatio)
			f21_local1:setFont(f0_local20)
			f21_local1:setAlignment(LUI.Alignment.Left)
			f21_local1:setText(f21_arg1)
			f21_local1:setRGB(f0_local22.r, f0_local22.g, f0_local22.b)
			f21_arg0:addElement(f21_local1)
		end
		f21_arg0.leftColumnHeight = f21_arg0.leftColumnHeight + f21_arg0.titleHeight
		f21_arg0.leftColumnItems = f21_arg0.leftColumnItems + 1
	end
end
function f0_local37__q_c_i_a_J_v_b(f22_arg0, f22_arg1)
	if f22_arg0 ~= nil and f22_arg1 ~= nil then
		local f22_local0 = f0_local27__I_x_m_a_y_b_s(f22_arg1, f0_local15, f0_local16, f22_arg0.leftColumnWidth - f22_arg0.textPaddingRatio * 2) + f22_arg0.textPaddingRatio * 2
		local f22_local1 = LUI.UIImage.new()
		f22_local1:setLeftRight(true, false, f22_arg0.borderSize, f22_arg0.borderSize + f22_arg0.leftColumnWidth)
		f22_local1:setTopBottom(false, true, -f22_arg0.leftColumnBottomHeight - f22_local0, -f22_arg0.leftColumnBottomHeight)
		f22_local1:setRGB(f0_local17.r, f0_local17.g, f0_local17.b)
		f22_arg0:addElement(f22_local1)
		local f22_local2 = LUI.UIText.new()
		f22_local2:setTopBottom(false, true, -f22_arg0.leftColumnBottomHeight + f22_arg0.textPaddingRatio - f22_local0, -f22_arg0.leftColumnBottomHeight + f22_arg0.textPaddingRatio - f22_local0 + f0_local16)
		f22_local2:setLeftRight(true, false, f22_arg0.borderSize + f22_arg0.textPaddingRatio, f22_arg0.borderSize + f22_arg0.leftColumnWidth - f22_arg0.textPaddingRatio)
		f22_local2:setRGB(f0_local18.r, f0_local18.g, f0_local18.b)
		f22_local2:setFont(f0_local15)
		f22_local2:setAlignment(LUI.Alignment.Left)
		f22_local2:setText(f22_arg1)
		f22_arg0:addElement(f22_local2)
		f22_arg0.leftColumnBottomHeight = f22_arg0.leftColumnBottomHeight + f22_local0
	end
end
function f0_local35__p_f_s_d_v_d_i(f23_arg0, f23_arg1)
	if f23_arg0 ~= nil and f23_arg1 ~= nil then
		local f23_local0 = f0_local27__I_x_m_a_y_b_s(f23_arg1, f0_local15, f0_local16, f23_arg0.leftColumnWidth - f23_arg0.textPaddingRatio * 2) + f23_arg0.textPaddingRatio * 2
		local f23_local1 = 0
		if f23_arg0.lastItemWasText then
			f23_local1 = f0_local16 - f23_arg0.textPaddingRatio * 2
		end
		local f23_local2 = LUI.UIImage.new()
		f23_local2:setLeftRight(true, false, f23_arg0.borderSize, f23_arg0.borderSize + f23_arg0.leftColumnWidth)
		f23_local2:setTopBottom(true, false, f23_arg0.leftColumnHeight, f23_arg0.leftColumnHeight + f23_local0 + f23_local1)
		f23_local2:setRGB(f0_local17.r, f0_local17.g, f0_local17.b)
		f23_arg0:addElement(f23_local2)
		local f23_local3 = LUI.UIText.new()
		f23_local3:setTopBottom(true, false, f23_arg0.leftColumnHeight + f23_arg0.textPaddingRatio + f23_local1, f23_arg0.leftColumnHeight + f0_local16 + f23_arg0.textPaddingRatio + f23_local1)
		f23_local3:setLeftRight(true, false, f23_arg0.borderSize + f23_arg0.textPaddingRatio, f23_arg0.borderSize + f23_arg0.leftColumnWidth - f23_arg0.textPaddingRatio)
		f23_local3:setRGB(f0_local18.r, f0_local18.g, f0_local18.b)
		f23_local3:setFont(f0_local15)
		f23_local3:setAlignment(LUI.Alignment.Left)
		f23_local3:setText(f23_arg1)
		f23_arg0:addElement(f23_local3)
		f23_arg0.leftColumnHeight = f23_arg0.leftColumnHeight + f23_local0 + f23_local1
		f23_arg0.leftColumnItems = f23_arg0.leftColumnItems + 1
		f23_arg0.lastItemWasText = true
		return f23_local3
	end
	return nil
end
function CoD.RTSTutorialCard.new(f24_arg0, f24_arg1)
	local f24_local0 = LUI.UIElement.new()
	f24_local0.width = f24_arg0
	f24_local0.height = f24_arg1
	if f24_local0.width == nil or f24_local0.height == nil then
		f24_local0.width, f24_local0.height = Engine.GetUserSafeArea()
	end
	Center(f24_local0, f24_local0.width, f24_local0.height)
	f0_local28__H_p_v_e_j_g_l(f24_local0)
	f24_local0.id = "RTSTutorialCard"
	f24_local0.rightColumnItems = 0
	f24_local0.leftColumnItems = 0
	f24_local0.lastItemWasText = false
	f24_local0.dots = 0
	f24_local0.borderSize = f24_local0.height * f0_local5
	f24_local0.screenShotBorderPaddingSize = f24_local0.height * f0_local0
	f24_local0.screenShotBorderSize = f24_local0.height * f0_local4
	f24_local0.screenShotHeight = f24_local0.height * f0_local2
	f24_local0.screenShotWidth = f24_local0.width * f0_local1
	f24_local0.screenShotOffset = f24_local0.width * f0_local3
	f24_local0.titleHeight = f24_local0.height * f0_local8
	f24_local0.titleBackgroundHeightOffset = f24_local0.height * f0_local9
	f24_local0.titleBackgroundLeftOffset = f24_local0.width * f0_local10
	f24_local0.titleBackgroundRightOffset = f24_local0.width * f0_local11
	f24_local0.leftColumnWidth = f24_local0.width * f0_local12
	f24_local0.textPaddingRatio = f24_local0.height * f0_local13
	f24_local0.rightColumnHeight = f24_local0.borderSize
	f24_local0.leftColumnHeight = f24_local0.borderSize
	f24_local0.leftColumnBottomHeight = f24_local0.borderSize
	f24_local0.textDotSize = f24_local0.height * f0_local6
	f24_local0.circleSize = f24_local0.height * f0_local7
	f24_local0.addRightScreenshot = f0_local31__j_x_f_a_x_h_r
	f24_local0.addRightSpacer = f0_local32__P_h_d_i_b_a
	f24_local0.addLeftSpacer = f0_local33__P_d_q_e_d_n
	f24_local0.addLeftTitle = f0_local34__z_f_Z_a_b_b_m
	f24_local0.addLeftText = f0_local35__p_f_s_d_v_d_i
	f24_local0.addTextDot = f0_local38__E_d_d_c_b_z_z
	f24_local0.addManualTextDot = AddManualTextDot
	f24_local0.addManualCircle = f0_local41__M_v_q_b_h_r
	f24_local0.addManualScreenshot = f0_local42__T_Z_y_a_U_z_Z
	f24_local0.addManualText = f0_local43__7_r_f_a_a_d_c
	f24_local0.addManualLine = f0_local44__7_r_f_a_a_g_u
	f24_local0.addManualBox = f0_local45__T_b_v_a_w_p_z
	f24_local0.addLeftBottomText = f0_local37__q_c_i_a_J_v_b
	f24_local0.addLeftBottomTitle = f0_local36__q_c_i_a_J_z_Z
	f24_local0.addCustomRightElement = AddCustomRightElement
	f24_local0.addActiveUnitPanel = f0_local46__Y_i_r_d_e_h_q
	f24_local0.addSquadUnitPanel = f0_local47__w_u_z_c_b_a_k
	return f24_local0
end
