CoD.RTSFriendlyAI = {}
CoD.RTSFriendlyAI.ReticleTargetSpeed = 500
CoD.RTSFriendlyAI.MinFrequency = 1.5
CoD.RTSFriendlyAI.MaxFrequency = 5.5
CoD.RTSFriendlyAI.MinHumanFrequency = 1.5
CoD.RTSFriendlyAI.MaxHumanFrequency = 5.5
CoD.RTSFriendlyAI.buttonLeftOffset = 4
CoD.RTSFriendlyAI.buttonTopOffset = 2
function CoD.RTSFriendlyAI.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4)
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, true, 0, 0)
	f1_local0:setAlpha(1)
	f1_local0:registerEventHandler("transition_complete_die", f1_local0.close)
	f1_local0.entityNum = f1_arg0
	f1_local0.squadID = f1_arg2
	if f1_arg1 then
		f1_local0.minFrequency = CoD.RTSFriendlyAI.MinHumanFrequency
		f1_local0.maxFrequency = CoD.RTSFriendlyAI.MaxHumanFrequency
	else
		f1_local0.minFrequency = CoD.RTSFriendlyAI.MinFrequency
		f1_local0.maxFrequency = CoD.RTSFriendlyAI.MaxFrequency
	end
	if not f1_arg3 then
		f1_arg3 = 0
	end
	f1_local0.centerContainer = LUI.UIElement.new()
	f1_local0.centerContainer:setLeftRight(false, false, -1, 1)
	f1_local0.centerContainer:setTopBottom(false, false, -1, 1)
	f1_local0.centerContainer:setupEntityContainer(f1_arg0, 0, 0, f1_arg3)
	f1_local0:addElement(f1_local0.centerContainer)
	f1_local0.topContainer = LUI.UIElement.new()
	f1_local0.topContainer:setLeftRight(false, false, -1, 1)
	f1_local0.topContainer:setTopBottom(false, false, -1, 1)
	f1_local0.topContainer:setupEntityContainer(f1_arg0, 0, 0, f1_arg3 * 2)
	f1_local0:addElement(f1_local0.topContainer)
	local f1_local1 = 32
	local f1_local2 = 20
	local f1_local3 = -32
	local f1_local4 = LUI.UIElement.new()
	f1_local4:setLeftRight(false, false, -f1_local1 / 2, f1_local1 / 2)
	f1_local4:setTopBottom(false, false, f1_local3 - f1_local2 / 2, f1_local3 + f1_local2 / 2)
	f1_local0.topContainer:addElement(f1_local4)
	local f1_local5 = LUI.UIImage.new()
	f1_local5:setLeftRight(true, true, 0, 0)
	f1_local5:setTopBottom(true, true, 0, 0)
	f1_local5:setRGB(0, 0, 0)
	f1_local5:setAlpha(0.3)
	f1_local4:addElement(f1_local5)
	local f1_local6 = 5
	local f1_local7 = 5
	for f1_local11 = 0, f1_local6 - 1 do
		local f1_local12 = f1_local2 / (f1_local6 - 1) * f1_local11
		local f1_local13 = LUI.UIImage.new()
		f1_local13:setLeftRight(true, true, 0, 0)
		f1_local13:setTopBottom(true, false, f1_local12, f1_local12 + 1)
		f1_local13:setAlpha(0.05)
		f1_local4:addElement(f1_local13)
	end
	for f1_local11 = 0, f1_local7 - 1 do
		local f1_local12 = f1_local1 / (f1_local7 - 1) * f1_local11
		local f1_local13 = LUI.UIImage.new()
		f1_local13:setLeftRight(true, false, f1_local12, f1_local12 + 1)
		f1_local13:setTopBottom(true, true, 0, 0)
		f1_local13:setAlpha(0.05)
		f1_local4:addElement(f1_local13)
	end
	local f1_local8 = math.random()
	local f1_local9 = math.random()
	local f1_local10
	if f1_arg1 then
		f1_local10 = "hud_ekg"
	else
		f1_local10 = "hud_sin_wave"
	end
	f1_local0.healthBarImage = LUI.UIImage.new()
	f1_local0.healthBarImage:setLeftRight(true, true, 0, 0)
	f1_local0.healthBarImage:setTopBottom(true, true, 2, -2)
	f1_local0.healthBarImage:setImage(RegisterMaterial(f1_local10))
	f1_local0.healthBarImage:setRGB(0, 1, 0)
	f1_local0.healthBarImage:setShaderVector(0, f1_local8, f1_local9, f1_local0.minFrequency, 1)
	f1_local4:addElement(f1_local0.healthBarImage)
	f1_local0.timeOffset = f1_local8
	f1_local0.waveOffset = f1_local9
	f1_local0.tacOrderButton = UIExpression.TableLookup(nil, CoD.RTS.DataTable, CoD.RTS.DataTableIndexColumn, f1_arg4, CoD.RTS.DataTableOrderButtonColumn)
	local f1_local11 = 0
	if f1_local0.tacOrderButton == "DPAD_RIGHT" then
		f1_local11 = 90
	elseif f1_local0.tacOrderButton == "DPAD_LEFT" then
		f1_local11 = -90
	elseif f1_local0.tacOrderButton == "DPAD_UP" then
		f1_local11 = 180
	end
	f1_local0.tacOrderButtonImage = LUI.UIElement.new()
	f1_local0.tacOrderButtonImage:setLeftRight(false, false, -CoD.RTSDockedSquad.BottomDockWidth / 2 - CoD.RTSDockedSquad.HorizontalSpacing / 2, CoD.RTSDockedSquad.BottomDockWidth / 2 + CoD.RTSDockedSquad.HorizontalSpacing / 2)
	f1_local0.tacOrderButtonImage:setTopBottom(true, false, 0, CoD.RTSDockedSquad.Height)
	f1_local0.tacOrderButtonImage.gamepadImage = LUI.UIImage.new()
	f1_local0.tacOrderButtonImage.gamepadImage.defaultImage = RegisterMaterial("hud_rts_dpad_arrow")
	f1_local0.tacOrderButtonImage.gamepadImage.highlightImage = RegisterMaterial("hud_rts_dpad_arrow_lit")
	f1_local0.tacOrderButtonImage.gamepadImage:setLeftRight(true, false, 0, CoD.RTSDockedSquad.ButtonImageHeight)
	f1_local0.tacOrderButtonImage.gamepadImage:setTopBottom(true, false, CoD.RTSFriendlyAI.buttonTopOffset, CoD.RTSDockedSquad.ButtonImageHeight + CoD.RTSFriendlyAI.buttonTopOffset)
	f1_local0.tacOrderButtonImage.gamepadImage:setImage(f1_local0.tacOrderButtonImage.gamepadImage.defaultImage)
	f1_local0.tacOrderButtonImage.gamepadImage:setZRot(f1_local11)
	f1_local0.tacOrderButtonImage:addElement(f1_local0.tacOrderButtonImage.gamepadImage)
	if CoD.isPC then
		f1_local0.tacOrderButtonImage.keyboardPrompt = LUI.UIText.new()
		f1_local0.tacOrderButtonImage.keyboardPrompt:setLeftRight(true, false, 0, CoD.RTSDockedSquad.ButtonImageHeight)
		f1_local0.tacOrderButtonImage.keyboardPrompt:setTopBottom(true, false, CoD.RTSFriendlyAI.buttonTopOffset, CoD.RTSDockedSquad.ButtonImageHeight + CoD.RTSFriendlyAI.buttonTopOffset)
		f1_local0.tacOrderButtonImage.keyboardPrompt:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
		f1_local0.tacOrderButtonImage.keyboardPrompt:setFont(CoD.fonts.Condensed)
		f1_local0.tacOrderButtonImage:addElement(f1_local0.tacOrderButtonImage.keyboardPrompt)
	end
	f1_local4:addElement(f1_local0.tacOrderButtonImage)
	f1_local0:registerEventHandler("rts_deselect", CoD.RTSFriendlyAI.Deselect)
	f1_local0:registerEventHandler("rts_highlight", CoD.RTSFriendlyAI.Highlight)
	f1_local0:registerEventHandler("rts_highlight_squad", CoD.RTSFriendlyAI.HighlightSquad)
	f1_local0:registerEventHandler("rts_remove_ai", CoD.RTSFriendlyAI.Remove)
	f1_local0:registerEventHandler("rts_target", CoD.RTSFriendlyAI.Target)
	f1_local0:registerEventHandler("rts_update_health", CoD.RTSFriendlyAI.UpdateHealth)
	if CoD.isPC then
		f1_local0:registerEventHandler("input_source_changed", CoD.RTSFriendlyAI.InputSourceChanged)
		if CoD.useController and Engine.LastInput_Gamepad() then
			CoD.RTSFriendlyAI.InputSourceChanged(f1_local0, {
				source = 0
			})
		else
			CoD.RTSFriendlyAI.InputSourceChanged(f1_local0, {
				source = 1
			})
		end
	end
	return f1_local0
end
function CoD.RTSFriendlyAI.SetGamepadPrompt(f2_arg0, f2_arg1)
	if f2_arg0.tacOrderButtonImage ~= nil then
		f2_arg0.tacOrderButtonImage.gamepadImage:setLeftRight(true, false, 0, CoD.RTSDockedSquad.ButtonImageHeight)
		f2_arg0.tacOrderButtonImage.gamepadImage:setTopBottom(true, false, CoD.RTSFriendlyAI.buttonTopOffset, CoD.RTSDockedSquad.ButtonImageHeight + CoD.RTSFriendlyAI.buttonTopOffset)
		f2_arg0.tacOrderButtonImage.keyboardPrompt:setTopBottom(true, false, 0, 0)
		f2_arg0.tacOrderButtonImage.keyboardPrompt:setLeftRight(true, false, 0, 0)
	end
end
function CoD.RTSFriendlyAI.SetKeyboardPrompt(f3_arg0, f3_arg1)
	if f3_arg0.tacOrderButtonImage ~= nil then
		f3_arg0.tacOrderButtonImage.gamepadImage:setTopBottom(true, false, 0, 0)
		f3_arg0.tacOrderButtonImage.gamepadImage:setLeftRight(true, false, 0, 0)
		f3_arg0.tacOrderButtonImage.keyboardPrompt:setTopBottom(true, false, CoD.RTSFriendlyAI.buttonTopOffset, CoD.RTSDockedSquad.ButtonImageHeight + CoD.RTSFriendlyAI.buttonTopOffset)
		f3_arg0.tacOrderButtonImage.keyboardPrompt:setLeftRight(true, false, 0, CoD.RTSDockedSquad.ButtonImageHeight)
	end
end
function CoD.RTSFriendlyAI.SetKeyBind(f4_arg0, f4_arg1)
	local f4_local0
	local f4_local1
	if f4_arg0.tacOrderButtonImage ~= nil and f4_arg0.tacOrderButton ~= nil then
		if f4_arg0.tacOrderButton == "DPAD_RIGHT" then
			f4_local1 = "+actionslot 4"
		elseif f4_arg0.tacOrderButton == "DPAD_LEFT" then
			f4_local1 = "+actionslot 3"
		elseif f4_arg0.tacOrderButton == "DPAD_UP" then
			f4_local1 = "+actionslot 1"
		else
			f4_local1 = "+actionslot 2"
		end
		f4_local0 = Engine.GetKeyBindingLocalizedString(0, f4_local1, 0)
		f4_arg0.tacOrderButtonImage.keyboardPrompt:setText(f4_local0)
	end
end
function CoD.RTSFriendlyAI.InputSourceChanged(f5_arg0, f5_arg1)
	if CoD.isPC and f5_arg0.tacOrderButtonImage ~= nil then
		if CoD.useController and f5_arg1.source == 0 then
			CoD.RTSFriendlyAI.SetGamepadPrompt(f5_arg0, f5_arg1)
		else
			CoD.RTSFriendlyAI.SetKeyBind(f5_arg0, f5_arg1)
			CoD.RTSFriendlyAI.SetKeyboardPrompt(f5_arg0, f5_arg1)
		end
	end
end
function CoD.RTSFriendlyAI.AddReticle(f6_arg0)
	if f6_arg0.reticle then
		return
	end
	f6_arg0:dispatchEventToParent({
		name = "rts_update_overlord_help",
		text = Engine.Localize("SO_RTS_TACTICAL_INSTRUCTION_FRIENDLY")
	})
	f6_arg0.reticle = CoD.RTS.NewReticle("hud_rts_target")
	f6_arg0.centerContainer:addElement(f6_arg0.reticle)
end
function CoD.RTSFriendlyAI.Deselect(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.data[1]
	if f7_arg0.entityNum ~= f7_local0 then
		return
	end
	if f7_arg0.reticle then
		f7_arg0:dispatchEventToParent({
			name = "rts_update_overlord_help"
		})
		f7_arg0.reticle:close()
		f7_arg0.reticle = nil
	end
end
function CoD.RTSFriendlyAI.ForceHighlightSquad(f8_arg0)
	f8_arg0.tacOrderButtonImage.gamepadImage:setImage(f8_arg0.tacOrderButtonImage.gamepadImage.highlightImage)
end
function CoD.RTSFriendlyAI.Highlight(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.data[1]
	if f9_arg0.entityNum ~= f9_local0 then
		return
	end
	CoD.RTSFriendlyAI.AddReticle(f9_arg0)
	f9_arg0.reticle:animateToState("default", CoD.RTSFriendlyAI.ReticleTargetSpeed)
end
function CoD.RTSFriendlyAI.HighlightSquad(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg1.data[1]
	if f10_local0 == -1 then
		f10_arg0.tacOrderButtonImage.gamepadImage:setImage(f10_arg0.tacOrderButtonImage.gamepadImage.defaultImage)
		if f10_arg0.tacOrderButtonImage.keyboardPrompt then
			f10_arg0.tacOrderButtonImage.keyboardPrompt:setRGB(CoD.visorBlue.r, CoD.visorBlue.g, CoD.visorBlue.b)
		end
	elseif f10_local0 == 99 then
		f10_arg0.tacOrderButtonImage.gamepadImage:setImage(f10_arg0.tacOrderButtonImage.gamepadImage.highlightImage)
		if f10_arg0.tacOrderButtonImage.keyboardPrompt then
			f10_arg0.tacOrderButtonImage.keyboardPrompt:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		end
	elseif f10_arg0.squadID == f10_local0 then
		f10_arg0.tacOrderButtonImage.gamepadImage:setImage(f10_arg0.tacOrderButtonImage.gamepadImage.highlightImage)
		if f10_arg0.tacOrderButtonImage.keyboardPrompt then
			f10_arg0.tacOrderButtonImage.keyboardPrompt:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
		end
	else
		f10_arg0.tacOrderButtonImage.gamepadImage:setImage(f10_arg0.tacOrderButtonImage.gamepadImage.defaultImage)
		if f10_arg0.tacOrderButtonImage.keyboardPrompt then
			f10_arg0.tacOrderButtonImage.keyboardPrompt:setRGB(CoD.visorBlue.r, CoD.visorBlue.g, CoD.visorBlue.b)
		end
	end
end
function CoD.RTSFriendlyAI.Remove(f11_arg0, f11_arg1)
	local f11_local0 = f11_arg1.data[1]
	if f11_arg0.entityNum ~= f11_local0 then
		return
	end
	CoD.RTSFriendlyAI.SetHealth(f11_arg0, 0, 100)
	f11_arg0:beginAnimation("die", 2000)
	f11_arg0:setAlpha(0)
end
function CoD.RTSFriendlyAI.Target(f12_arg0, f12_arg1)
	local f12_local0 = f12_arg1.data[1]
	if f12_arg0.entityNum ~= f12_local0 then
		return
	end
	CoD.RTSFriendlyAI.AddReticle(f12_arg0)
	f12_arg0.reticle:animateToState("target")
end
function CoD.RTSFriendlyAI.UpdateHealth(f13_arg0, f13_arg1)
	local f13_local0 = f13_arg1.data[1]
	if f13_arg0.entityNum ~= f13_local0 then
		return
	end
	CoD.RTSFriendlyAI.SetHealth(f13_arg0, f13_arg1.data[2], f13_arg1.data[3])
end
function CoD.RTSFriendlyAI.SetHealth(f14_arg0, f14_arg1, f14_arg2)
	local f14_local0 = f14_arg1 / f14_arg2
	local f14_local1 = f14_local0
	local f14_local2 = f14_arg0.minFrequency + (f14_arg0.maxFrequency - f14_arg0.minFrequency) * (1 - f14_local0)
	local f14_local3 = 1
	local f14_local4 = 1
	if f14_local0 > 0.5 then
		f14_local0 = (f14_local0 - 0.5) / 0.5
		f14_local3 = 1 - f14_local0
	else
		f14_local3 = 1
		f14_local4 = f14_local0 / 0.5
	end
	f14_arg0.healthBarImage:beginAnimation("color_change", 250)
	f14_arg0.healthBarImage:setRGB(f14_local3, f14_local4, 0)
	f14_arg0.healthBarImage:setShaderVector(0, f14_arg0.timeOffset, f14_arg0.waveOffset, f14_local2, f14_local1)
end
