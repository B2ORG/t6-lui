CoD.PipContainer = {}
CoD.PipContainer.PipWidth = 225
CoD.PipContainer.PipHeight = CoD.PipContainer.PipWidth * 0.75
CoD.PipContainer.PipOffset = 5
CoD.PipContainer.Spacing = 5
CoD.PipContainer.SignalMaterial = RegisterMaterial("hud_sp_signal_strength_anim")
CoD.PipContainer.SignalImageWidth = 24
CoD.PipContainer.SignalImageHeight = CoD.PipContainer.SignalImageWidth
CoD.PipContainer.ColorValue = {}
CoD.PipContainer.ColorValue.r = 1
CoD.PipContainer.ColorValue.b = 1
CoD.PipContainer.ColorValue.g = 1
function CoD.PipContainer.new(f1_arg0)
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, true, 0, 0)
	f1_local0.id = f1_local0.id .. ".PipContainer"
	f1_local0.controller = f1_arg0
	local f1_local1 = LUI.UIElement.new()
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, true, 0, 0)
	f1_local1.id = f1_local0.id .. ".PipImageHolder"
	f1_local0:addElement(f1_local1)
	f1_local1:registerEventHandler("transition_complete_minimize", CoD.PipContainer.CloseSlot)
	local f1_local2 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	}
	local f1_local3 = CoD.VisorImage.new("menu_vis_diamond_group", f1_local2, {
		r = 0.05,
		g = 0.05,
		b = 0.05
	})
	f1_local3.id = f1_local3.id .. ".DiamondBackground"
	f1_local1:addElement(f1_local3)
	f1_local3:setAlpha(0)
	f1_local1.diamondBackground = f1_local3
	local f1_local4 = CoD.VisorImage.new("visor_bracket_minimap", {
		leftAnchor = true,
		rightAnchor = true,
		left = -18,
		right = 25,
		topAnchor = true,
		bottomAnchor = true,
		top = -18,
		bottom = 18
	}, {
		r = 1,
		g = 1,
		b = 1
	})
	f1_local1:addElement(f1_local4)
	f1_local4:setAlpha(0)
	f1_local1.bracket = f1_local4
	local f1_local5 = 17
	local f1_local6 = -7
	local f1_local7 = LUI.UIImage.new()
	f1_local7:setLeftRight(true, false, f1_local5, CoD.PipContainer.SignalImageWidth + f1_local5)
	f1_local7:setTopBottom(false, true, -CoD.PipContainer.SignalImageHeight + f1_local6, f1_local6)
	f1_local7:setImage(CoD.PipContainer.SignalMaterial)
	f1_local7:setRGB(0.4, 0.4, 0.4)
	f1_local7:setAlpha(0)
	f1_local7.id = f1_local7.id .. ".SignalStrength"
	f1_local0.imageHolder = f1_local1
	f1_local7:registerEventHandler("show", CoD.PipContainer.ShowAnimation)
	f1_local1:addElement(f1_local7)
	f1_local1.signalImage = f1_local7
	f1_local0:registerEventHandler("maximize_pip", CoD.PipContainer.MaximizePip)
	f1_local0:registerEventHandler("minimize_pip", CoD.PipContainer.MinimizePip)
	f1_local0:registerEventHandler("fullscreen_pip", CoD.PipContainer.FullscreenPip)
	f1_local0:registerEventHandler("fullscreen_animate", CoD.PipContainer.FullscreenAnimate)
	f1_local0:registerEventHandler("minimize_fullscreen_pip", CoD.PipContainer.MinimizeFullscreenPip)
	f1_local0:registerEventHandler("dispatch_minimize", CoD.PipContainer.DispatchMinimizeToParent)
	f1_local0:registerEventHandler("remove_pip", CoD.PipContainer.RemovePip)
	f1_local0.addSlot = CoD.PipContainer.AddSlot
	f1_local0:registerEventHandler("extracam_show", CoD.PipContainer.ExtraCamShow)
	f1_local0:registerEventHandler("extracam_show_large", CoD.PipContainer.ExtraCamShow)
	f1_local0:registerEventHandler("extracam_hide", CoD.PipContainer.ExtraCamHide)
	f1_local0:registerEventHandler("cinematic_start", CoD.PipContainer.BinkStart)
	f1_local0:registerEventHandler("cinematic_stop", CoD.PipContainer.BinkStop)
	return f1_local0
end
function CoD.PipContainer.MaximizeAnimation(f2_arg0, f2_arg1, f2_arg2)
	if not f2_arg1 then
		f2_arg1 = 0
	end
	if not f2_arg2 then
		f2_arg2 = 1
	end
	f2_arg0:completeAnimation()
	f2_arg0:beginAnimation("maximize", f2_arg1)
	f2_arg0:setLeftRight(true, false, 0, CoD.PipContainer.PipWidth * f2_arg2)
	f2_arg0:setTopBottom(true, false, 0, CoD.PipContainer.PipHeight * f2_arg2)
end
function CoD.PipContainer.MinimizeAnimation(f3_arg0, f3_arg1)
	if not f3_arg1 then
		f3_arg1 = 0
	end
	f3_arg0:beginAnimation("minimize", f3_arg1)
	f3_arg0:setLeftRight(true, true, 0, 0)
	f3_arg0:setTopBottom(true, true, 0, 0)
end
function CoD.PipContainer.AddSlot(f4_arg0, f4_arg1, f4_arg2)
	local f4_local0
	local f4_local1 = CoD.GetDefaultAnimationState()
	if f4_arg2 ~= nil then
		f4_local0 = CoD.VisorImage.new("visor_bink", f4_local1, CoD.PipContainer.ColorValue)
	else
		f4_local0 = CoD.VisorImage.new(f4_arg1, f4_local1, CoD.PipContainer.ColorValue)
	end
	f4_local0.id = f4_local0.id .. ".PipImage"
	if f4_arg1 ~= nil then
		f4_local0.id = f4_local0.id .. "." .. f4_arg1
	elseif f4_arg2 ~= nil then
		f4_local0.id = f4_local0.id .. "." .. f4_arg2
	end
	f4_arg0.imageHolder:addElement(f4_local0)
	f4_arg0.imageHolder.controller = f4_arg0.controller
	f4_arg0.imageHolder.image = f4_local0
	f4_arg0.imageHolder.materialName = f4_arg1
	f4_arg0.imageHolder.binkName = f4_arg2
	f4_arg0.imageHolder.inUse = true
end
function CoD.PipContainer.ShowAnimation(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.duration or 0
	f5_arg0:beginAnimation("show", f5_local0)
	f5_arg0:setAlpha(1)
end
function CoD.PipContainer.MaximizePip(f6_arg0, f6_arg1)
	CoD.PipContainer.MaximizeAnimation(f6_arg0.imageHolder, f6_arg1.duration, f6_arg1.scale)
	if f6_arg0.imageHolder.binkName ~= nil then
		f6_arg0.imageHolder.diamondBackground:beginAnimation("show", f6_arg1.duration)
		f6_arg0.imageHolder.diamondBackground:setAlpha(1)
		f6_arg0.imageHolder.bracket:beginAnimation("show")
		f6_arg0.imageHolder.bracket:setAlpha(1)
		f6_arg0:addElement(LUI.UITimer.new(f6_arg1.duration - 100, "show", true, f6_arg0.imageHolder.signalImage))
	end
end
function CoD.PipContainer.MinimizePip(f7_arg0, f7_arg1)
	CoD.PipContainer.MinimizeAnimation(f7_arg0.imageHolder, f7_arg1.duration)
	f7_arg0:dispatchEventToParent({
		name = "default_anim",
		duration = f7_arg1.duration
	})
	if f7_arg0.imageHolder.binkName ~= nil then
		f7_arg0.imageHolder.diamondBackground:beginAnimation("hide", f7_arg1.duration)
		f7_arg0.imageHolder.diamondBackground:setAlpha(0)
		f7_arg0.imageHolder.bracket:beginAnimation("hide")
		f7_arg0.imageHolder.bracket:setAlpha(0)
		f7_arg0.imageHolder.signalImage:beginAnimation("hide", 100)
		f7_arg0.imageHolder.signalImage:setAlpha(0)
	end
end
function CoD.PipContainer.FullscreenPip(f8_arg0, f8_arg1)
	if not f8_arg0.imageHolder.inUse then
		return
	end
	if f8_arg1 ~= nil then
		local f8_local0 = f8_arg1.data[1] or 1000
		f8_arg0:dispatchEventToParent({
			name = "resize_pip_fullscreen",
			duration = f8_local0
		})
	end
end
function CoD.PipContainer.FullscreenAnimate(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.duration or 1000
	f9_arg0.imageHolder:beginAnimation("fullscreen", f9_local0)
	f9_arg0.imageHolder:setLeftRight(true, true, 0, 0)
	f9_arg0.imageHolder:setTopBottom(true, true, 0, 0)
end
function CoD.PipContainer.MinimizeFullscreenPip(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg1.data[1] or 1000
	CoD.PipContainer.MaximizeAnimation(f10_arg0.imageHolder, f10_local0)
	f10_arg0:dispatchEventToParent({
		name = "default_anim",
		duration = f10_local0
	})
	if f10_arg0.imageHolder.binkName ~= nil then
		f10_arg0.imageHolder.diamondBackground:beginAnimation("show", f10_local0)
		f10_arg0.imageHolder.diamondBackground:setAlpha(1)
		f10_arg0.imageHolder.bracket:beginAnimation("show")
		f10_arg0.imageHolder.bracket:setAlpha(1)
		local f10_local1 = f10_local0 - 100
		if f10_local1 < 0 then
			f10_local1 = 0
		end
		f10_arg0:addElement(LUI.UITimer.new(f10_local1, "show", true, f10_arg0.imageHolder.signalImage))
	end
end
function CoD.PipContainer.DispatchMinimizeToParent(f11_arg0, f11_arg1)
	f11_arg0:dispatchEventToParent({
		name = "default_anim",
		duration = f11_arg1.duration
	})
end
function CoD.PipContainer.CloseSlot(f12_arg0, f12_arg1)
	if f12_arg0.binkName ~= nil and f12_arg0.image.cinematicId ~= nil then
		Engine.Stop3DCinematic(f12_arg0.image.cinematicId)
		Engine.SendMenuResponse(f12_arg0.controller, "cinematic", f12_arg0.image.cinematicId)
	end
	f12_arg0:dispatchEventToParent({
		name = "remove_pip"
	})
	f12_arg0:dispatchEventToParent({
		name = "show_block_container",
		duration = 500
	})
end
function CoD.PipContainer.RemovePip(f13_arg0, f13_arg1)
	if f13_arg0.imageHolder.image ~= nil then
		f13_arg0.imageHolder.image:close()
		f13_arg0.imageHolder.inUse = nil
	end
end
function CoD.PipContainer.ExtraCamShow(f14_arg0, f14_arg1)
	if f14_arg0.imageHolder.inUse then
		return
	end
	if f14_arg1.data ~= nil and f14_arg1.data[1] ~= nil then
		local f14_local0 = Engine.GetIString(f14_arg1.data[1], "CS_LOCALIZED_STRINGS")
		f14_arg0:addSlot(f14_local0)
		if f14_arg1.data[2] == 1 then
			f14_arg0:processEvent({
				name = "fullscreen_pip",
				data = {
					0
				}
			})
		else
			local f14_local1 = 1
			if f14_arg1.name == "extracam_show_large" then
				f14_local1 = 2
			end
			f14_arg0:processEvent({
				name = "maximize_pip",
				duration = 500,
				scale = f14_local1
			})
		end
		f14_arg0:dispatchEventToParent({
			name = "hide_block_container",
			duration = 500
		})
	end
end
function CoD.PipContainer.ExtraCamHide(f15_arg0, f15_arg1)
	if f15_arg1.data ~= nil and f15_arg1.data[1] ~= nil then
		local f15_local0 = Engine.GetIString(f15_arg1.data[1], "CS_LOCALIZED_STRINGS")
		f15_arg0:processEvent({
			name = "minimize_pip",
			duration = 500
		})
	end
end
function CoD.PipContainer.BinkStart(f16_arg0, f16_arg1)
	if f16_arg0.imageHolder.inUse then
		return
	end
	if f16_arg1.data and f16_arg1.data[1] and f16_arg1.data[2] then
		local f16_local0 = Engine.GetIString(f16_arg1.data[1], "CS_LOCALIZED_STRINGS")
		local f16_local1 = Engine.GetIString(f16_arg1.data[2], "CS_LOCALIZED_STRINGS")
		local f16_local2 = false
		local f16_local3 = false
		local f16_local4 = false
		local f16_local5 = false
		if f16_arg1.data[6] then
			f16_local5 = f16_arg1.data[6] ~= 0 and true or false
		end
		if f16_arg1.data[5] then
			f16_local4 = f16_arg1.data[5] ~= 0 and true or false
		end
		if f16_arg1.data[4] then
			f16_local3 = f16_arg1.data[4] ~= 0 and true or false
		end
		if f16_arg1.data[3] then
			f16_local2 = f16_arg1.data[3] ~= 0 and true or false
		end
		if f16_local1 then
			f16_arg0:addSlot(f16_local0, f16_local1)
			if f16_arg1.data[7] then
				local f16_local6 = f16_arg1.data[7]
				if f16_local6 == 1 then
					f16_arg0:processEvent({
						name = "maximize_pip",
						duration = 500,
						scale = 2
					})
				elseif f16_local6 == 2 then
					f16_arg0:processEvent({
						name = "fullscreen_pip",
						data = {
							0
						}
					})
				else
					f16_arg0:processEvent({
						name = "maximize_pip",
						duration = 500,
						scale = 1
					})
				end
			end
			f16_arg0.imageHolder.image.cinematicId = Engine.Start3DCinematic(f16_local1, f16_local2, f16_local3, f16_local4, f16_local5)
			Engine.SendMenuResponse(f16_arg0.controller, "cinematic", f16_arg0.imageHolder.image.cinematicId)
			if f16_local2 == false then
				f16_arg0.imageHolder.cinematicPreloadingTimer = LUI.UITimer.new(500, "preload_timer", false)
				f16_arg0.imageHolder:addElement(f16_arg0.imageHolder.cinematicPreloadingTimer)
				f16_arg0.imageHolder:registerEventHandler("preload_timer", CoD.PipContainer.GetTimeRemaining)
			end
			f16_arg0:dispatchEventToParent({
				name = "hide_block_container",
				duration = 500
			})
		end
	end
end
function CoD.PipContainer.GetTimeRemaining(f17_arg0, f17_arg1)
	if Engine.IsCinematicPreloading(f17_arg0.image.cinematicId) == false then
		local f17_local0 = Engine.GetCinematicTimeRemaining(f17_arg0.image.cinematicId)
		if f17_local0 > 1 then
			f17_local0 = f17_local0 - 0.5
		end
		f17_arg0.image:addElement(LUI.UITimer.new(f17_local0 * 1000, "cinematic_timer", true, f17_arg0))
		f17_arg0.image:registerEventHandler("cinematic_timer", CoD.PipContainer.AutoBinkStop)
		f17_arg0.cinematicPreloadingTimer:close()
	end
end
function CoD.PipContainer.BinkStop(f18_arg0, f18_arg1)
	f18_arg0:processEvent({
		name = "minimize_pip",
		duration = 500
	})
	if f18_arg0.imageHolder.cinematicPreloadingTimer ~= nil then
		f18_arg0.imageHolder.cinematicPreloadingTimer:close()
	end
end
function CoD.PipContainer.AutoBinkStop(f19_arg0, f19_arg1)
	f19_arg0:dispatchEventToParent({
		name = "cinematic_stop",
		cinematicId = f19_arg0.image.cinematicId
	})
end
