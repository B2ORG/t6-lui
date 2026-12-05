require("T6.ListBox")
require("T6.CoDBase")
require("T6.Menus.Leaderboard")
CoD.CareerLeaderboard = {}
CoD.CareerLeaderboard.LBRANK_XLEFT = 0
CoD.CareerLeaderboard.LBRANK_XRIGHT = 75
CoD.CareerLeaderboard.NAME_XLEFT = CoD.CareerLeaderboard.LBRANK_XRIGHT
CoD.CareerLeaderboard.NAME_XRIGHT = CoD.CareerLeaderboard.NAME_XLEFT + 245
CoD.CareerLeaderboard.SCOE_XLEFT = CoD.CareerLeaderboard.NAME_XRIGHT
local function f0_local0_l_p_z_m_r_k_(f1_arg0)
	f1_arg0:setAlpha(0)
end
local function f0_local1_I_q_v_a_4_x_x(f2_arg0)
	f2_arg0:setAlpha(1)
end
local function f0_local2_G_b_a_a_A_7_()
	local f3_local0 = {
		75,
		245,
		-1
	}
	local f3_local1 = {
		LUI.Alignment.Left,
		LUI.Alignment.Left,
		LUI.Alignment.Right
	}
	local f3_local2 = {
		Engine.Localize("MENU_RANK_CAPS"),
		Engine.Localize("MENU_PLAYER_CAPS"),
		Engine.Localize("MPUI_SCORE_CAPS")
	}
	local f3_local3 = CoD.fonts.Default
	local f3_local4 = CoD.textSize.Default
	if CoD.isXBOX or CoD.isPS3 then
		f3_local2[2] = Engine.Localize("XBOXLIVE_PLAYER_CAPS")
	end
	local f3_local5 = LUI.UIElement.new()
	f3_local5:setLeftRight(true, true, 0, 0)
	f3_local5:setTopBottom(true, false, 0, f3_local4)
	local f3_local6 = 0
	for f3_local10, f3_local11 in ipairs(f3_local0) do
		local f3_local12 = LUI.UIText.new()
		f3_local12:setFont(f3_local3)
		f3_local12:setRGB(CoD.visorBlue1.r, CoD.visorBlue1.g, CoD.visorBlue1.b)
		if f3_local11 >= 0 then
			f3_local12:setLeftRight(true, false, f3_local6, f3_local6 + f3_local11)
		else
			f3_local12:setLeftRight(true, true, f3_local6, 0)
		end
		f3_local12:setTopBottom(true, true, 0, 0)
		f3_local12:setAlignment(f3_local1[f3_local10])
		f3_local12:setText(f3_local2[f3_local10])
		f3_local5:addElement(f3_local12)
		f3_local6 = f3_local6 + f3_local11
	end
	return f3_local5
end
local function f0_local3_l_i_g_b_i_d_Z(f4_arg0, f4_arg1, f4_arg2)
	f4_arg2:getBodyUIElement().buttonBorder:close()
	f4_arg2:getBodyUIElement():close()
	f4_arg2:disableZooming()
	f4_arg1.listBoxButton = f4_arg2
	local f4_local0 = CoD.CoD9Button.Height
	local f4_local1 = Dvar.loc_language:get()
	if f4_local1 == CoD.LANGUAGE_FULLJAPANESE or f4_local1 == CoD.LANGUAGE_JAPANESE then
		f4_local0 = f4_local0 * 0.65
	end
	f4_arg1.lbrank = LUI.UIText.new()
	f4_arg1.lbrank:setLeftRight(true, false, CoD.Leaderboard.PADDING, CoD.CareerLeaderboard.LBRANK_XRIGHT - CoD.Leaderboard.PADDING)
	f4_arg1.lbrank:setTopBottom(false, false, -f4_local0 / 2, f4_local0 / 2)
	f4_arg1.lbrank:setFont(CoD.fonts.Default)
	f4_arg1.lbrank:setAlignment(LUI.Alignment.Left)
	f4_arg1.lbrank:setRGB(CoD.white.r, CoD.white.g, CoD.white.b)
	f4_arg1:addElement(f4_arg1.lbrank)
	f4_arg1.namebg = LUI.UIImage.new()
	f4_arg1.namebg:setLeftRight(true, false, CoD.CareerLeaderboard.NAME_XLEFT, CoD.CareerLeaderboard.NAME_XRIGHT)
	f4_arg1.namebg:setTopBottom(true, false, 0, CoD.CoD9Button.Height)
	f4_arg1.namebg:setRGB(CoD.white.r, CoD.white.g, CoD.white.b)
	f4_arg1.namebg:setAlpha(0.03)
	f4_arg1:addElement(f4_arg1.namebg)
	f4_arg1.name = LUI.UIText.new()
	f4_arg1.name:setLeftRight(true, false, CoD.CareerLeaderboard.NAME_XLEFT + CoD.Leaderboard.PADDING, CoD.CareerLeaderboard.NAME_XRIGHT - CoD.Leaderboard.PADDING)
	f4_arg1.name:setTopBottom(false, false, -f4_local0 / 2, f4_local0 / 2)
	f4_arg1.name:setFont(CoD.fonts.Default)
	f4_arg1.name:setAlignment(LUI.Alignment.Left)
	f4_arg1.name:setRGB(CoD.white.r, CoD.white.g, CoD.white.b)
	f4_arg1:addElement(f4_arg1.name)
	f4_arg1.score = LUI.UIText.new()
	f4_arg1.score:setLeftRight(true, true, CoD.CareerLeaderboard.SCOE_XLEFT + CoD.Leaderboard.PADDING, -CoD.Leaderboard.PADDING)
	f4_arg1.score:setTopBottom(false, false, -f4_local0 / 2, f4_local0 / 2)
	f4_arg1.score:setFont(CoD.fonts.Default)
	f4_arg1.score:setAlignment(LUI.Alignment.Right)
	f4_arg1.score:setRGB(CoD.white.r, CoD.white.g, CoD.white.b)
	f4_arg1:addElement(f4_arg1.score)
	local f4_local2 = 1
	f4_arg1.border = CoD.Border.new(f4_local2, 1, 1, 1, 0, -1)
	f4_arg1.border:setLeftRight(true, true, 0, 0)
	f4_arg1:addElement(f4_arg1.border)
	f4_arg1.border:registerEventHandler("gain_focus", f0_local1_I_q_v_a_4_x_x)
	f4_arg1.border:registerEventHandler("lose_focus", f0_local0_l_p_z_m_r_k_)
	f4_arg1:registerEventHandler("gain_focus", CoD.Leaderboard.ButtonGainFocus)
	f4_arg1:registerEventHandler("lose_focus", CoD.Leaderboard.ButtonLoseFocus)
	f4_arg1:registerEventHandler("click", CoD.Leaderboard.ButtonClick)
	f4_arg1:registerEventHandler("unclick", CoD.Leaderboard.ButtonUnclick)
end
function CoD.CareerLeaderboard.new(f5_arg0, f5_arg1)
	local f5_local0 = LUI.UIElement.new(f5_arg0)
	local f5_local1 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = CoD.textSize.Default,
		bottom = 0
	}
	f5_local0.listBox = CoD.ListBox.new(f5_local1, f5_arg1, 15, CoD.CoD9Button.Height + 1, f5_arg0.right, f0_local3_l_i_g_b_i_d_Z, CoD.Leaderboard.CareerButtonData, 0)
	CoD.Leaderboard.RepeaterSetup(f5_local0)
	f5_local0.id = "CareerLeaderboard"
	f5_local0.getListBox = CoD.Leaderboard.GetListBox
	f5_local0.header = f0_local2_G_b_a_a_A_7_()
	f5_local0:addElement(f5_local0.header)
	f5_local0:addElement(f5_local0.listBox)
	return f5_local0
end
