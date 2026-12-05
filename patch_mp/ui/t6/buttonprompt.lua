require("T6.CoD9Button")
if CoD == nil then
	CoD = {}
end
CoD.ButtonPrompt = {}
CoD.ButtonPrompt.FontName = "ExtraSmall"
CoD.ButtonPrompt.Height = 25
CoD.ButtonPrompt.TextHeight = CoD.textSize[CoD.ButtonPrompt.FontName]
CoD.ButtonPrompt.ButtonToTextSpacing = 3
local function f0_local0__f_p_f_b_s_l_l(f1_arg0, f1_arg1)
	f1_arg0.disabled = nil
	f1_arg0:animateToState("enabled")
	f1_arg0:dispatchEventToChildren(f1_arg1)
end
local function f0_local1__f_p_f_b_n_k_s(f2_arg0, f2_arg1)
	f2_arg0.disabled = true
	f2_arg0:animateToState("disabled")
	f2_arg0:dispatchEventToChildren(f2_arg1)
end
function CoD.ButtonPrompt.Enable(f3_arg0)
	f3_arg0:processEvent({
		name = "enable"
	})
end
function CoD.ButtonPrompt.Disable(f4_arg0)
	f4_arg0:processEvent({
		name = "disable"
	})
end
function CoD.ButtonPrompt.SetupElement(f5_arg0)
	f5_arg0:registerEventHandler("enable", f0_local0__f_p_f_b_s_l_l)
	f5_arg0:registerEventHandler("disable", f0_local1__f_p_f_b_n_k_s)
end
function CoD.ButtonPrompt.new(f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6, f6_arg7, f6_arg8, f6_arg9)
	local f6_local0 = CoD.ButtonPrompt.Height
	local f6_local1 = CoD.ButtonPrompt.TextHeight
	local f6_local2 = CoD.fonts[CoD.ButtonPrompt.FontName]
	local f6_local3 = LUI.UIElement.new()
	f6_local3:setTopBottom(false, false, -f6_local0 / 2, f6_local0 / 2)
	f6_local3.button = f6_arg0
	f6_local3.enable = CoD.ButtonPrompt.Enable
	f6_local3.disable = CoD.ButtonPrompt.Disable
	f6_local3.setNew = CoD.ButtonPrompt.SetNew
	f6_local3.setText = CoD.ButtonPrompt.SetText
	CoD.ButtonPrompt.SetupElement(f6_local3)
	f6_local3:registerAnimationState("enabled", {
		alpha = 1
	})
	f6_local3:registerAnimationState("disabled", {
		alpha = 1
	})
	if f6_arg8 then
		f6_local3.m_shortcut = true
	end
	if f6_arg2 ~= nil and f6_arg3 ~= nil then
		local f6_local4 = function (f8_arg0, f8_arg1)
			if not f8_arg0.disabled and f8_arg1.down == true then
				if f8_arg1.button == f6_arg0 and (f6_arg5 == nil or f8_arg1.qualifier == f6_arg5) then
					if not f8_arg0.m_shortcut or Engine.LastInput_Gamepad() then
						f6_arg2:processEvent({
							name = f6_arg3,
							controller = f8_arg1.controller
						})
						return true
					end
				elseif CoD.isPC and f8_arg1.button == "key_shortcut" and (f8_arg1.key == f6_arg8 or f8_arg1.bind1 == f6_arg9) then
					f6_arg2:processEvent({
						name = f6_arg3,
						controller = f8_arg1.controller
					})
					return true
				end
			end
		end
		f6_local3:registerEventHandler("gamepad_button", f6_local4)
	end
	local f6_local4 = LUI.UIText.new()
	f6_local4:setTopBottom(false, false, -f6_local1 / 2, f6_local1 / 2)
	f6_local4:setFont(f6_local2)
	f6_local4:setAlpha(1)
	f6_local4:registerAnimationState("enabled", {
		alpha = 1
	})
	f6_local4:registerAnimationState("disabled", {
		alpha = 0.5
	})
	CoD.ButtonPrompt.SetupElement(f6_local4)
	f6_local3:addElement(f6_local4)
	f6_local4:setText(f6_arg1)
	f6_local3.label = f6_local4
	f6_local3.labelText = f6_arg1
	local f6_local5
	if not f6_arg4 then
		f6_local5 = LUI.UIText.new()
		f6_local5:setTopBottom(false, false, -f6_local0 / 2, f6_local0 / 2)
		f6_local5:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
		f6_local5:setFont(f6_local2)
		f6_local5:setAlpha(1)
		if f6_local5 ~= nil then
			if CoD.isPC then
				if f6_arg8 ~= nil then
					f6_local5.shortcutKey = f6_arg8
				end
				if f6_arg7 ~= nil then
					f6_local5.buttonStringShortCut = f6_arg7
				else
					f6_local5.buttonStringShortCut = f6_arg0
				end
			end
			local f6_local6
			if CoD.useController and Engine.LastInput_Gamepad() then
				f6_local6 = CoD.buttonStrings[f6_arg0]
			elseif CoD.isPC then
				if f6_arg8 then
					f6_local6 = f6_arg8
				elseif string.sub(CoD.buttonStringsShortCut[f6_local5.buttonStringShortCut], 1, 1) == "+" then
					f6_local6 = Engine.GetKeyBindingLocalizedString(0, CoD.buttonStringsShortCut[f6_local5.buttonStringShortCut], 0)
				elseif string.sub(CoD.buttonStringsShortCut[f6_local5.buttonStringShortCut], 1, 1) == "@" then
					local f6_local7 = string.sub(CoD.buttonStringsShortCut[f6_local5.buttonStringShortCut], 2)
					f6_local6 = Engine.Localize(f6_local7)
				else
					f6_local6 = CoD.buttonStringsShortCut[f6_local5.buttonStringShortCut]
				end
			end
			f6_local5:setText(f6_local6)
			f6_local3.prompt = f6_local6
			f6_local5:registerAnimationState("enabled", {
				alpha = 1
			})
			f6_local5:registerAnimationState("disabled", {
				alpha = 0.25
			})
			CoD.ButtonPrompt.SetupElement(f6_local5)
			f6_local3.buttonImage = f6_local5
			f6_local3:addElement(f6_local5)
		end
	end
	if CoD.useMouse and (f6_local5 ~= nil or f6_arg1 ~= "") then
		local f6_local6 = LUI.UIButton.new({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true
		})
		if f6_local5 ~= nil and isDualButton then
			f6_local5:addElement(f6_local6)
		else
			f6_local3:addElement(f6_local6)
		end
		if f6_arg2 ~= nil and f6_arg3 ~= nil then
			local f6_local7 = function (f10_arg0, f10_arg1)
				f6_arg2:processEvent({
					name = f6_arg3,
					controller = f10_arg1.controller
				})
				return true
			end
			f6_local6:registerEventHandler("button_action", f6_local7)
		end
		f6_local6:setHandleMouseMove(false)
		f6_local3:setHandleMouseMove(true)
		f6_local3:registerEventHandler("mouseenter", CoD.ButtonPrompt.MouseEnter)
		f6_local3:registerEventHandler("mouseleave", CoD.ButtonPrompt.MouseLeave)
		f6_local3:registerEventHandler("input_source_changed", CoD.ButtonPrompt.InputSourceChanged)
	end
	CoD.ButtonPrompt.ResizeButtonPrompt(f6_local3)
	return f6_local3
end
function CoD.ButtonPrompt.ResizeButtonPrompt(f11_arg0)
	local f11_local0 = CoD.ButtonPrompt.ButtonToTextSpacing
	local f11_local1 = CoD.ButtonPrompt.Height
	local f11_local2 = CoD.ButtonPrompt.TextHeight
	local f11_local3 = CoD.fonts[CoD.ButtonPrompt.FontName]
	local f11_local4 = {
		GetTextDimensions(f11_arg0.labelText, f11_local3, f11_local2)
	}
	local f11_local5 = f11_local4[3] - f11_local4[1]
	f11_arg0.label:setLeftRight(false, true, -f11_local5, 0)
	f11_local0 = f11_local0 + f11_local5
	if f11_arg0.prompt ~= nil then
		local f11_local6
		if string.sub(f11_arg0.prompt, 1, 2) == "^B" and not f11_arg0.forceMeasureButtonWidth then
			f11_local6 = CoD.ButtonPrompt.Height
		else
			local f11_local7 = {
				GetTextDimensions(f11_arg0.prompt, f11_local3, f11_local1)
			}
			f11_local6 = f11_local7[3] - f11_local7[1]
		end
		f11_arg0.buttonImage:setLeftRight(true, false, 0, f11_local6)
		f11_local0 = f11_local0 + f11_local6
	end
	if f11_arg0.newIcon then
		local f11_local6 = 5
		f11_local0 = f11_local0 + f11_local6
		f11_arg0.newIcon:setLeftRight(true, false, f11_local0, f11_local0 + CoD.CACUtility.ButtonGridNewImageWidth)
		f11_arg0.label:setLeftRight(false, true, -f11_local5 - CoD.CACUtility.ButtonGridNewImageRightAlignWidth - f11_local6, -CoD.CACUtility.ButtonGridNewImageRightAlignWidth - f11_local6)
		f11_local0 = f11_local0 + CoD.CACUtility.ButtonGridNewImageRightAlignWidth
	end
	f11_arg0:setLeftRight(true, false, 0, f11_local0)
end
function CoD.ButtonPrompt.InputSourceChanged(f12_arg0, f12_arg1)
	if f12_arg0.buttonImage == nil then
		return
	end
	if CoD.useMouse then
		if CoD.useController and f12_arg1.source == 0 then
			f12_arg0.prompt = CoD.buttonStrings[f12_arg0.button]
			f12_arg0.buttonImage:setText(f12_arg0.prompt)
		else
			if f12_arg0.buttonImage.shortcutKey then
				f12_arg0.prompt = f12_arg0.buttonImage.shortcutKey
			elseif string.sub(CoD.buttonStringsShortCut[f12_arg0.buttonImage.buttonStringShortCut], 1, 1) == "+" then
				f12_arg0.prompt = Engine.GetKeyBindingLocalizedString(0, CoD.buttonStringsShortCut[f12_arg0.buttonImage.buttonStringShortCut], 0)
			elseif string.sub(CoD.buttonStringsShortCut[f12_arg0.buttonImage.buttonStringShortCut], 1, 1) == "@" then
				local f12_local0 = string.sub(CoD.buttonStringsShortCut[f12_arg0.buttonImage.buttonStringShortCut], 2)
				f12_arg0.prompt = Engine.Localize(f12_local0)
			else
				f12_arg0.prompt = CoD.buttonStringsShortCut[f12_arg0.buttonImage.buttonStringShortCut]
			end
			f12_arg0.buttonImage:setText(f12_arg0.prompt)
		end
		CoD.ButtonPrompt.ResizeButtonPrompt(f12_arg0)
	end
end
function CoD.ButtonPrompt.SetNew(f13_arg0, f13_arg1)
	if f13_arg1 then
		if not f13_arg0.newIcon then
			local f13_local0 = LUI.UIImage.new()
			f13_local0:setLeftRight(true, false, 0, CoD.CACUtility.ButtonGridNewImageWidth)
			f13_local0:setTopBottom(false, false, -CoD.CACUtility.ButtonGridNewImageHeight / 2, CoD.CACUtility.ButtonGridNewImageHeight / 2)
			f13_local0:setImage(RegisterMaterial(CoD.CACUtility.NewImageMaterial))
			f13_arg0:addElement(f13_local0)
			f13_arg0.newIcon = f13_local0
		end
	elseif f13_arg0.newIcon then
		f13_arg0.newIcon:close()
		f13_arg0.newIcon = nil
	end
	CoD.ButtonPrompt.ResizeButtonPrompt(f13_arg0)
end
function CoD.ButtonPrompt.SetText(f14_arg0, f14_arg1)
	f14_arg0.label:setText(f14_arg1)
	f14_arg0.labelText = f14_arg1
	CoD.ButtonPrompt.ResizeButtonPrompt(f14_arg0)
end
function CoD.ButtonPrompt.MouseEnter(f15_arg0, f15_arg1)
	if f15_arg0.buttonImage == nil then
		return
	end
	f15_arg0.buttonImage:beginAnimation("pop", 50)
	f15_arg0.buttonImage:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
end
function CoD.ButtonPrompt.MouseLeave(f16_arg0, f16_arg1)
	if f16_arg0.buttonImage == nil then
		return
	end
	local f16_local0 = CoD.ButtonPrompt.TextHeight
	f16_arg0.buttonImage:beginAnimation("default", 50)
	f16_arg0.buttonImage:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
end
