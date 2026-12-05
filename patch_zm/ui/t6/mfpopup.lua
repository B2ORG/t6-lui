require("T6.MFSlidePanelManager")
CoD.MFPopup = {}
CoD.MFPopup.FadeInTime = 250
CoD.MFPopup.FadeOutTime = 150
CoD.MFPopup.Width = 840
CoD.MFPopup.Height = 600
local function f0_local0_J_x_u_a_K_x_d(f1_arg0, f1_arg1, f1_arg2)
	if f1_arg2 == nil then
		f1_arg2 = CoD.MFPopup.FadeInTime
	end
	f1_arg0.title:setText(f1_arg1)
	f1_arg0.title:animateToState("fade_in_popup_title", f1_arg2, false, false)
end
local function f0_local1_X_j_c_a_p_i_a(f2_arg0, f2_arg1)
	if f2_arg1 == nil then
		f2_arg1 = CoD.MFPopup.FadeOutTime
	end
	f2_arg0.title:animateToState("fade_out_popup_title", f2_arg1, false, false)
end
local function f0_local2_p_a_o_a_T_a_S(f3_arg0, f3_arg1, f3_arg2)
	if f3_arg2 == nil then
		f3_arg2 = CoD.MFPopup.FadeInTime
	end
	f3_arg0.topTitle:setText(f3_arg1)
	f3_arg0.topTitle:animateToState("fade_in_popup_top_title", f3_arg2, false, false)
end
local function f0_local3_Y_h_u_e_u_d_q(f4_arg0, f4_arg1)
	if f4_arg1 == nil then
		f4_arg1 = CoD.MFPopup.FadeOutTime
	end
	f4_arg0.topTitle:animateToState("fade_out_popup_top_title", f4_arg1, false, false)
end
local function f0_local4_A_u_u_f_q_b_k(f5_arg0, f5_arg1)
	if f5_arg1 == nil and f5_arg0.frame.slideContainer ~= nil then
		return f5_arg0.frame.slideContainer.currentSlide
	else
		return f5_arg1
	end
end
local function f0_local5_k_h_v_d_j_l_k(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = f0_local4_A_u_u_f_q_b_k(f6_arg0, f6_arg1)
	if f6_local0 ~= nil then
		f6_local0.m_inputDisabled = f6_arg2
	end
	if f6_arg1 == nil and f6_local0 ~= nil then
		f6_local0.frame.buttonPrompts.m_inputDisabled = f6_arg2
	end
	return f6_local0
end
local function f0_local6_z_n_u_a_Q_e_i(f7_arg0, f7_arg1, f7_arg2, f7_arg3)
	local f7_local0 = f0_local5_k_h_v_d_j_l_k(f7_arg0, f7_arg3, true)
	if f7_arg1 == nil then
		f7_arg1 = CoD.MFPopup.FadeInTime
	end
	if f7_arg0.popupTitle ~= nil then
		f7_arg0:fadeInTitle(f7_arg0.popupTitle)
	end
	if f7_arg0.popupTopTitle ~= nil then
		f7_arg0:fadeInTopTitle(f7_arg0.popupTopTitle)
	end
	if UIExpression.IsInGame() == 1 then
		f7_arg0.darkenElement = LUI.UIImage.new({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0.8
		})
		f7_local0:addElement(f7_arg0.darkenElement)
	else
		f7_arg0:setBlur(true)
	end
	if f7_arg2 == true then
		f7_arg0.slideIn = true
		f7_arg0:animateToState("show", 0)
		f7_arg0:animateToState("slide_in", f7_arg1, true, true)
	else
		f7_arg0:animateToState("slide_in", 0)
		f7_arg0:animateToState("show", f7_arg1, true, true)
	end
	f7_arg0.frame:addElement(f7_arg0)
end
local function f0_local7_P_Z_d_a_a_g_g(f8_arg0)
	f8_arg0:close()
	if f8_arg0.noInputToParent == nil then
		f0_local5_k_h_v_d_j_l_k(f8_arg0, f8_arg0.parentPopup, nil)
	end
end
local function f0_local8_1_y_z_b_s_s_f(f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4)
	if f9_arg1 == nil then
		f9_arg1 = CoD.MFPopup.FadeInTime
	end
	f9_arg0.noInputToParent = f9_arg4
	f9_arg0.parentPopup = f9_arg3
	f9_arg0:addElement(LUI.UITimer.new(f9_arg1, "destroy_popup", true))
	if f9_arg2 == true then
		f9_arg0:animateToState("default", f9_arg1, true, true)
	else
		f9_arg0:animateToState("hide", f9_arg1, true, true)
	end
	f9_arg0:fadeOutTitle(f9_arg1)
	f9_arg0:fadeOutTopTitle(f9_arg1)
	if UIExpression.IsInGame() == 0 then
		if f9_arg3 == nil then
			f9_arg0:setBlur(false)
		else
			f9_arg3:setBlur(true)
		end
	end
	if f9_arg0.darkenElement ~= nil then
		f9_arg0.darkenElement:close()
	end
	f9_arg0:processEvent({
		name = "lose_focus"
	})
	Engine.PlaySound("uin_navigation_backout")
end
local function f0_local9_o_w_d_z_t_i_(f10_arg0)
	f10_arg0.selectButton = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_SELECT_CAPS"), f10_arg0)
	f10_arg0.body.leftBottomButtonBar:addElement(f10_arg0.selectButton)
end
local function f0_local10__a_G_k_b_z_b_v(f11_arg0)
	f11_arg0.backButton = CoD.ButtonPrompt.new("secondary", Engine.Localize("MENU_BACK_CAPS"), f11_arg0, "button_prompt_back")
	f11_arg0.body.rightBottomButtonBar:addElement(f11_arg0.backButton)
end
function CoD_MFPopup_ButtonPromptBack(f12_arg0, f12_arg1)
	f12_arg0:closePopup(nil, f12_arg0.slideIn)
end
function CoD_MFPopup_SlideChanged(f13_arg0, f13_arg1)
	f13_arg0:closePopup(nil, nil, nil, true)
end
function CoD.MFPopup.new(f14_arg0, f14_arg1, f14_arg2, f14_arg3, f14_arg4, f14_arg5, f14_arg6)
	if f14_arg1 == nil then
		f14_arg1 = CoD.MFPopup.Width
	end
	if f14_arg2 == nil then
		f14_arg2 = CoD.MFPopup.Height
	end
	local f14_local0 = LUI.UIElement.new({
		left = -f14_arg1 / 2,
		top = -f14_arg2 - 100,
		right = f14_arg1 / 2,
		bottom = -100,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false
	})
	f14_local0.id = "MFPopup"
	f14_local0:registerAnimationState("slide_in", {
		left = -f14_arg1 / 2,
		top = -f14_arg2 / 2,
		right = f14_arg1 / 2,
		bottom = f14_arg2 / 2,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false
	})
	f14_local0:registerAnimationState("hide", {
		alpha = 0
	})
	f14_local0:registerAnimationState("show", {
		alpha = 1
	})
	f14_local0.slide = f14_arg0
	f14_local0.frame = f14_arg0.frame
	if f14_arg3 ~= nil then
		f14_local0.popupTitle = f14_arg3
		f14_local0.id = "MFPopup." .. f14_arg3
	end
	if f14_arg6 ~= nil then
		f14_local0.popupTopTitle = f14_arg6
	end
	local f14_local1 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = -CoD.ButtonPrompt.Height,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f14_local1.id = f14_local0.id .. ".body"
	f14_local0:addElement(f14_local1)
	f14_local0.body = f14_local1
	f14_local1:setUseStencil(true)
	local f14_local2 = CoD.MFSlidePanelManager.new()
	f14_local2:setSlide(f14_arg0)
	f14_local0.body:addElement(f14_local2)
	f14_local0.panelManager = f14_local2
	if f14_arg5 == nil then
		f14_arg5 = "menu_mp_tab_frame_inner"
	end
	local f14_local3 = 0
	if f14_arg4 == true then
		f14_local3 = CoD.textSize.Default
	end
	f14_local1.background = LUI.UIImage.new({
		left = 0,
		top = f14_local3,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial(f14_arg5)
	})
	f14_local1:addElement(f14_local1.background)
	local f14_local4 = 0
	f14_local0.titleContainer = LUI.UIElement.new({
		left = -CoD.textSize.Morris,
		top = f14_local4,
		right = 0,
		bottom = CoD.textSize.Morris + f14_local4,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		zRot = 90
	})
	f14_local0:addElement(f14_local0.titleContainer)
	f14_local0.title = LUI.UIText.new({
		left = -CoD.textSize.Morris,
		top = -CoD.textSize.Morris,
		bottom = 0,
		right = 0,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		font = CoD.fonts.Morris,
		alpha = 0
	})
	f14_local0.title:registerAnimationState("fade_in_popup_title", {
		alpha = CoD.textAlpha
	})
	f14_local0.title:registerAnimationState("fade_out_popup_title", {
		alpha = 0
	})
	f14_local0.titleContainer:addElement(f14_local0.title)
	f14_local4 = -30
	f14_local0.topTitleContainer = LUI.UIElement.new({
		left = CoD.textSize.Default,
		top = f14_local4,
		right = 0,
		bottom = CoD.textSize.Default + f14_local4,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false
	})
	f14_local0:addElement(f14_local0.topTitleContainer)
	f14_local0.topTitle = LUI.UIText.new({
		left = -24,
		top = -CoD.textSize.Default,
		bottom = 0,
		right = 500,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		font = CoD.fonts.Default,
		alpha = 0,
		alignment = LUI.Alignment.Left
	})
	f14_local0.topTitle:registerAnimationState("fade_in_popup_top_title", {
		alpha = CoD.textAlpha
	})
	f14_local0.topTitle:registerAnimationState("fade_out_popup_top_title", {
		alpha = 0
	})
	f14_local0.topTitleContainer:addElement(f14_local0.topTitle)
	local f14_local5 = 0
	f14_local1.rightBottomButtonBar = LUI.UIHorizontalList.new({
		left = 0,
		top = -f14_local5 - CoD.ButtonPrompt.Height,
		right = 0,
		bottom = -f14_local5,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		spacing = 10,
		alignment = LUI.Alignment.Right
	})
	f14_local0:addElement(f14_local0.body.rightBottomButtonBar)
	f14_local1.leftBottomButtonBar = LUI.UIHorizontalList.new({
		left = 0,
		top = -f14_local5 - CoD.ButtonPrompt.Height,
		right = 0,
		bottom = -f14_local5,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		spacing = 10,
		alignment = LUI.Alignment.Left
	})
	f14_local0:addElement(f14_local0.body.leftBottomButtonBar)
	f14_local0.fadeInTitle = f0_local0_J_x_u_a_K_x_d
	f14_local0.fadeOutTitle = f0_local1_X_j_c_a_p_i_a
	f14_local0.fadeInTopTitle = f0_local2_p_a_o_a_T_a_S
	f14_local0.fadeOutTopTitle = f0_local3_Y_h_u_e_u_d_q
	f14_local0.openPopup = f0_local6_z_n_u_a_Q_e_i
	f14_local0.closePopup = f0_local8_1_y_z_b_s_s_f
	f14_local0.destroyPopup = f0_local7_P_Z_d_a_a_g_g
	f14_local0.addBackButton = f0_local10__a_G_k_b_z_b_v
	f14_local0.addSelectButton = f0_local9_o_w_d_z_t_i_
	f14_local0:registerEventHandler("button_prompt_back", CoD_MFPopup_ButtonPromptBack)
	f14_local0:registerEventHandler("destroy_popup", f0_local7_P_Z_d_a_a_g_g)
	f14_local0:registerEventHandler("slide_changed", CoD_MFPopup_SlideChanged)
	return f14_local0
end
