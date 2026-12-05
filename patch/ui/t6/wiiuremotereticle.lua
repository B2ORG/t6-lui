require("T6.ProfileDiscreteLeftRightSlider")
CoD.WiiURemoteReticle = {}
CoD.WiiURemoteReticle.PreviewPositionX = 638
CoD.WiiURemoteReticle.PreviewPositionY = 468
CoD.WiiURemoteReticle.ProfileVarInfo = {
	style = {
		name = "wiiu_reticleStyle",
		default = 0,
		min = 0,
		max = 6,
		label = Engine.Localize("PLATFORM_RETICLE_STYLE_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_STYLE_DESC")
	},
	sizeInner = {
		name = "wiiu_reticleCenterScale",
		default = 1.6,
		min = 0.4,
		max = 2.4,
		label = Engine.Localize("PLATFORM_RETICLE_SIZE_INNER_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_SIZE_INNER_DESC")
	},
	sizeOuter = {
		name = "wiiu_reticleOuterScale",
		default = 1.2,
		min = 0.4,
		max = 2.4,
		label = Engine.Localize("PLATFORM_RETICLE_SIZE_OUTER_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_SIZE_OUTER_DESC")
	},
	innerColor = {
		name = "wiiu_reticleInnerColorSelect",
		default = 1,
		min = 0,
		max = 9,
		label = Engine.Localize("PLATFORM_RETICLE_INNER_COLOR_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_INNER_COLOR_DESC"),
		choices = {
			Engine.Localize("PLATFORM_CYAN_CAPS"),
			Engine.Localize("PLATFORM_ORANGE_CAPS"),
			Engine.Localize("PLATFORM_WHITE_CAPS"),
			Engine.Localize("PLATFORM_AMBER_CAPS"),
			Engine.Localize("PLATFORM_VIOLET_CAPS"),
			Engine.Localize("PLATFORM_BLUE_CAPS"),
			Engine.Localize("PLATFORM_MAGENTA_CAPS"),
			Engine.Localize("PLATFORM_LIME_CAPS"),
			Engine.Localize("PLATFORM_GRAY_CAPS"),
			Engine.Localize("PLATFORM_RED_CAPS")
		}
	},
	outerColor = {
		name = "wiiu_reticleOuterColorSelect",
		default = 0,
		min = 0,
		max = 9,
		label = Engine.Localize("PLATFORM_RETICLE_OUTER_COLOR_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_OUTER_COLOR_DESC"),
		choices = {
			Engine.Localize("PLATFORM_WHITE_CAPS"),
			Engine.Localize("PLATFORM_AMBER_CAPS"),
			Engine.Localize("PLATFORM_ORANGE_CAPS"),
			Engine.Localize("PLATFORM_CYAN_CAPS"),
			Engine.Localize("PLATFORM_VIOLET_CAPS"),
			Engine.Localize("PLATFORM_BLUE_CAPS"),
			Engine.Localize("PLATFORM_RED_CAPS"),
			Engine.Localize("PLATFORM_GREEN_CAPS"),
			Engine.Localize("PLATFORM_GRAY_CAPS"),
			Engine.Localize("PLATFORM_BLACK_CAPS")
		}
	},
	bold = {
		name = "wiiu_reticleBold",
		default = 1,
		label = Engine.Localize("PLATFORM_RETICLE_BOLD_CAPS"),
		hint = Engine.Localize("PLATFORM_RETICLE_BOLD_DESC")
	}
}
local function f0_local0_P_m_u_k_g_l_g(f1_arg0, f1_arg1)
	local f1_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f1_arg1]
	local f1_local1 = f1_arg0.buttonList:addProfileLeftRightSelector(f1_arg0.controller, f1_local0.label, f1_local0.name, f1_local0.hint)
	for f1_local5 = f1_local0.min, f1_local0.max do
		local f1_local6 = tostring(f1_local5 + 1)
		if f1_local0.choices ~= nil then
			f1_local6 = f1_local0.choices[f1_local5 + 1]
		end
		f1_local1:addChoice(f1_local6, f1_local5)
	end
	return f1_local1
end
local function f0_local1_r_b_l_a_j_b_j(f2_arg0, f2_arg1)
	local f2_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f2_arg1]
	return f2_arg0.buttonList:addProfileDiscreteLeftRightSlider(f2_arg0.controller, f2_local0.label, f2_local0.name, f2_local0.min, f2_local0.max, f2_local0.hint)
end
local function f0_local2_Q_b_l_a_k_a_P(f3_arg0, f3_arg1)
	local f3_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f3_arg1]
	local f3_local1 = f3_arg0.buttonList:addProfileLeftRightSelector(f3_arg0.controller, f3_local0.label, f3_local0.name, f3_local0.hint)
	CoD.Options.Button_AddChoices_EnabledOrDisabled(f3_local1)
	return f3_local1
end
local function f0_local3_e_x_s_a_5_l_q(f4_arg0, f4_arg1)
	local f4_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f4_arg1]
	local f4_local1 = math.random(f4_local0.min, f4_local0.max)
	Engine.SetProfileVar(f4_arg0.controller, f4_local0.name, f4_local1)
end
local function f0_local4_m_d_Z_b_f_i_e(f5_arg0, f5_arg1)
	local f5_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f5_arg1]
	local f5_local1 = f5_local0.min + math.random() * (f5_local0.max - f5_local0.min)
	f5_local1 = LUI.clamp(f5_local1, f5_local0.min, f5_local0.max)
	Engine.SetProfileVar(f5_arg0.controller, f5_local0.name, f5_local1)
end
local function f0_local5_X_b_s_l_b_s_(f6_arg0, f6_arg1)
	local f6_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f6_arg1]
	local f6_local1 = math.random(0, 1)
	Engine.SetProfileVar(f6_arg0.controller, f6_local0.name, f6_local1)
end
local function f0_local6_V_p_q_d_q_r_b(f7_arg0, f7_arg1)
	local f7_local0 = CoD.WiiURemoteReticle.ProfileVarInfo[f7_arg1]
	Engine.SetProfileVar(f7_arg0.controller, f7_local0.name, f7_local0.default)
end
local function f0_local7_S_d_y_d_j_t_g(f8_arg0)
	f8_arg0.styleButton:refreshChoice()
	f8_arg0.sizeInnerButton:refreshValue()
	f8_arg0.sizeOuterButton:refreshValue()
	f8_arg0.innerColorButton:refreshChoice()
	f8_arg0.outerColorButton:refreshChoice()
	f8_arg0.boldButton:refreshChoice()
end
local function f0_local8_A_W_u_a_N_k_m(f9_arg0, f9_arg1)
	if f9_arg0.controller == f9_arg1.controller then
		local f9_local0 = UIExpression.GetControllerType(f9_arg1.controller)
		if f9_local0 ~= "remote" then
			f9_arg0:setPreviousMenu("OptionsMenu")
			f9_arg0:goBack(f9_arg1.controller)
		end
	end
end
local function f0_local9_w_e_a_a_y_r_y(f10_arg0, f10_arg1)
	f10_arg0:dispatchEventToParent({
		name = "randomize",
		controller = f10_arg1.controller
	})
end
local function f0_local10__0_v_i_d_d_t_k(f11_arg0, f11_arg1)
	f0_local3_e_x_s_a_5_l_q(f11_arg0, "style")
	f0_local4_m_d_Z_b_f_i_e(f11_arg0, "sizeInner")
	f0_local4_m_d_Z_b_f_i_e(f11_arg0, "sizeOuter")
	f0_local3_e_x_s_a_5_l_q(f11_arg0, "innerColor")
	f0_local3_e_x_s_a_5_l_q(f11_arg0, "outerColor")
	f0_local5_X_b_s_l_b_s_(f11_arg0, "bold")
	f0_local7_S_d_y_d_j_t_g(f11_arg0)
end
local function f0_local11__S_r_v_h_r_d_d(f12_arg0, f12_arg1)
	f12_arg0:dispatchEventToParent({
		name = "restore_defaults",
		controller = f12_arg1.controller
	})
end
local function f0_local12__a_B_Z_c_s_y_k(f13_arg0, f13_arg1)
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "style")
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "sizeInner")
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "sizeOuter")
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "innerColor")
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "outerColor")
	f0_local6_V_p_q_d_q_r_b(f13_arg0, "bold")
	f0_local7_S_d_y_d_j_t_g(f13_arg0)
end
LUI.createMenu.WiiURemoteReticle = function (f14_arg0)
	local f14_local0 = CoD.Wiiu.CreateOptionMenu(f14_arg0, "WiiURemoteReticle", "PLATFORM_RETICLE_OPTIONS_CAPS")
	f14_local0:addSelectButton()
	f14_local0:addBackButton()
	f14_local0.styleButton = f0_local0_P_m_u_k_g_l_g(f14_local0, "style")
	f14_local0.sizeInnerButton = f0_local1_r_b_l_a_j_b_j(f14_local0, "sizeInner")
	f14_local0.sizeOuterButton = f0_local1_r_b_l_a_j_b_j(f14_local0, "sizeOuter")
	f14_local0.innerColorButton = f0_local0_P_m_u_k_g_l_g(f14_local0, "innerColor")
	f14_local0.outerColorButton = f0_local0_P_m_u_k_g_l_g(f14_local0, "outerColor")
	f14_local0.boldButton = f0_local2_Q_b_l_a_k_a_P(f14_local0, "bold")
	f14_local0.randomizeButton = f14_local0.buttonList:addButton(Engine.Localize("PLATFORM_RETICLE_RANDOMIZE_CAPS"), Engine.Localize("PLATFORM_RETICLE_RANDOMIZE_DESC"))
	f14_local0.randomizeButton:registerEventHandler("button_action", f0_local9_w_e_a_a_y_r_y)
	f14_local0.restoreDefaultsButton = f14_local0.buttonList:addButton(Engine.Localize("PLATFORM_RESTORE_DEFAULTS_CAPS"), Engine.Localize("PLATFORM_RETICLE_RESTORE_DEFAULTS_DESC"))
	f14_local0.restoreDefaultsButton:registerEventHandler("button_action", f0_local11__S_r_v_h_r_d_d)
	f14_local0.preview = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = false,
		left = CoD.WiiURemoteReticle.PreviewPositionX,
		right = CoD.WiiURemoteReticle.PreviewPositionX,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.WiiURemoteReticle.PreviewPositionY,
		bottom = CoD.WiiURemoteReticle.PreviewPositionY
	})
	f14_local0.preview:setupWiiUReticlePreview()
	f14_local0:addElement(f14_local0.preview)
	f14_local0:registerEventHandler("randomize", f0_local10__0_v_i_d_d_t_k)
	f14_local0:registerEventHandler("restore_defaults", f0_local12__a_B_Z_c_s_y_k)
	f14_local0:registerEventHandler("controller_changed", f0_local8_A_W_u_a_N_k_m)
	f14_local0.styleButton:processEvent({
		name = "gain_focus"
	})
	return f14_local0
end
