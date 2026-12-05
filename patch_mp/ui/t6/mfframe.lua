require("T6.Ticker")
local f0_local0
local f0_local1
local function f0_local2_c_p_o_c_s_a_y(f1_arg0, f1_arg1, f1_arg2)
	f1_arg0.title:setText(f1_arg1)
	f1_arg0.title:animateToState("fade_in", f1_arg2, false, false)
end
local function f0_local3_e_x_j_a_z_q_(f2_arg0, f2_arg1)
	f2_arg0.title:animateToState("fade_out", f2_arg1, false, false)
end
local function f0_local4_Z_j_f_a_S_q_n(f3_arg0, f3_arg1, f3_arg2)
	local f3_local0 = LUI.createMenu[f3_arg1](f3_arg0, f3_arg2)
	if f3_local0 == nil then
		return
	end
	f3_local0.name = f3_arg1
	f3_local0.m_ownerController = f3_arg2
	if f3_arg0.slideContainer ~= nil then
		f3_arg0.slideContainer:overlayOpened()
	end
	f3_arg0:addElement(LUI.UITimer.new(CoD.MFSlide.FadeOutTime, {
		name = "open_overlay_internal",
		overlay = f3_local0
	}, true))
	return f3_local0
end
local function f0_local5_W_d_k_a_O_y_z(f4_arg0, f4_arg1)
	f4_arg0.overlays:addElement(f4_arg1.overlay)
	f4_arg1.overlay:processEvent({
		name = "overlay_opening",
		time = f4_arg0.overlayOpenTime
	})
	f4_arg0.m_replacingOverlay = nil
end
local function f0_local6_0_F_x_c_w_t_r(f5_arg0, f5_arg1, f5_arg2)
	LUI.UIElement.close(f5_arg1)
	local f5_local0 = true
	if f5_arg0.slideContainer ~= nil and f5_arg0.slideContainer.currentSlide ~= nil then
		local f5_local1 = f5_arg0.slideContainer:overlayClosing()
		if f5_local1 == true and f5_arg0.slideContainer.nextSlide.title == f5_arg1.title then
			f5_local0 = nil
		end
		f5_arg0:addElement(LUI.UITimer.new(f5_arg0.overlayCloseTime, {
			name = "close_overlay_internal",
			overlay = f5_arg1,
			nextOverlay = f5_arg2
		}, true))
	end
	if f5_local0 == true and f5_arg1.title ~= nil then
		f5_arg0:fadeOutTitle(f5_arg0.overlayCloseTime)
	end
end
local function f0_local7_A_s_v_f_s_z_(f6_arg0, f6_arg1)
	f6_arg1.overlay:processEvent({
		name = "overlay_closed"
	})
	if f6_arg1.nextOverlay ~= nil then
		f6_arg0:processEvent({
			name = "replace_overlay_internal",
			nextOverlay = f6_arg1.nextOverlay
		})
	elseif f6_arg0.slideContainer ~= nil then
		f6_arg0.slideContainer:overlayClosed()
	end
end
local function f0_local8_X_z_f_b_u_j_d(f7_arg0, f7_arg1, f7_arg2, f7_arg3)
	if f7_arg0.m_replacingOverlay == true then
		return
	end
	local f7_local0 = {}
	f7_local0.name = f7_arg3
	f7_local0.controller = f7_arg1
	f7_arg0:closeOverlay(f7_arg2, f7_local0)
	f7_arg0.m_replacingOverlay = true
end
local function f0_local9_3_y_a_a_A_V_g(f8_arg0, f8_arg1)
	f8_arg0:openOverlay(f8_arg1.nextOverlay.name, f8_arg1.nextOverlay.controller)
end
LUI.createMenu.MFFrame = function (f9_arg0)
	local f9_local0 = LUI.UIElement.new({
		left = -f9_arg0 / 2,
		top = 60,
		right = f9_arg0 / 2,
		bottom = -60,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true
	})
	f9_local0.width = f9_arg0
	f9_local0.overlayOpenTime = CoD.MFSlide.FadeInTime
	f9_local0.overlayCloseTime = CoD.MFSlide.FadeInTime
	local f9_local1 = 0
	f9_local0.titleContainer = LUI.UIElement.new({
		left = -CoD.textSize.Morris - f9_local1,
		top = 0,
		right = -f9_local1,
		bottom = CoD.textSize.Morris,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		zRot = 90
	})
	f9_local0:addElement(f9_local0.titleContainer)
	f9_local0.title = LUI.UIText.new({
		left = -CoD.textSize.Morris,
		top = -CoD.textSize.Morris,
		bottom = 0,
		right = 0,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		font = CoD.fonts.Morris,
		alpha = 0.75
	})
	f9_local0.title:registerAnimationState("fade_in", {
		alpha = CoD.textAlpha
	})
	f9_local0.title:registerAnimationState("fade_out", {
		alpha = 0
	})
	f9_local0.titleContainer:addElement(f9_local0.title)
	f9_local0.buttonPrompts = LUI.UIElement.new({
		left = 0,
		top = -CoD.ButtonPrompt.Height,
		right = -10,
		bottom = 0,
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true
	})
	f9_local0:addElement(f9_local0.buttonPrompts)
	f9_local0.fadeInTitle = f0_local2_c_p_o_c_s_a_y
	f9_local0.fadeOutTitle = f0_local3_e_x_j_a_z_q_
	f9_local0.openOverlay = f0_local4_Z_j_f_a_S_q_n
	f9_local0.closeOverlay = f0_local6_0_F_x_c_w_t_r
	f9_local0.replaceOverlay = f0_local8_X_z_f_b_u_j_d
	f9_local0.addAllocationSubtitle = f0_local0
	f9_local0.removeAllocationSubtitle = f0_local1
	f9_local0:registerEventHandler("open_overlay_internal", f0_local5_W_d_k_a_O_y_z)
	f9_local0:registerEventHandler("close_overlay_internal", f0_local7_A_s_v_f_s_z_)
	f9_local0:registerEventHandler("replace_overlay_internal", f0_local9_3_y_a_a_A_V_g)
	return f9_local0
end
f0_local0 = function (f10_arg0)
	f10_arg0:removeAllocationSubtitle()
	local f10_local0 = CoD.AllocationSubtitle.new(f10_arg0.width, {
		left = 0,
		top = 0,
		bottom = CoD.frameSubtitleHeight,
		right = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		alphaMultiplier = 0
	})
	f10_arg0:addElement(f10_local0)
	f10_local0:registerAnimationState("fade_in", {
		alphaMultiplier = 1
	})
	f10_arg0.allocationSubtitle = f10_local0
	return f10_local0
end
f0_local1 = function (f11_arg0)
	if f11_arg0.allocationSubtitle ~= nil then
		f11_arg0.allocationSubtitle:close()
		f11_arg0.allocationSubtitle = nil
	end
end
