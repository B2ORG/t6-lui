CoD.BombTimer = {}
CoD.BombTimer.Width = 48
CoD.BombTimer.Height = 48
CoD.BombTimer.LabelLeft = 0
CoD.BombTimer.LabelTop = -8
CoD.BombTimer.LabelSize = CoD.textSize.ExtraSmall
function CoD.BombTimer.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	local f1_local1 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f1_local0:addElement(f1_local1)
	f1_local0.body = f1_local1
	f1_local1:registerAnimationState("show", {
		alpha = 1
	})
	f1_local1:registerAnimationState("hide", {
		alpha = 0
	})
	f1_local1:animateToState("hide")
	local f1_local2 = LUI.UIImage.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial("hud_icon_bomb_" .. f1_arg1)
	})
	f1_local0.letterForeground = f1_local2
	f1_local0.body:addElement(f1_local2)
	local f1_local3 = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = true,
		left = CoD.BombTimer.LabelLeft,
		right = CoD.BombTimer.LabelLeft,
		topAnchor = false,
		bottomAnchor = false,
		top = CoD.BombTimer.LabelTop - CoD.BombTimer.LabelSize / 2,
		bottom = CoD.BombTimer.LabelTop + CoD.BombTimer.LabelSize / 2,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		font = CoD.fonts.ExtraSmall
	})
	if f1_local3.setupBombTimer then
		if f1_arg1 == "B" then
			f1_local3:setupBombTimer(1)
		else
			f1_local3:setupBombTimer(0)
		end
	else
		CoD.CountdownTimer.Setup(f1_local3, 0, false)
	end
	f1_local1:addElement(f1_local3)
	f1_local0.timerLabel = f1_local3
	f1_local0.letter = f1_arg1
	local f1_local4 = "BIT_BOMB_TIMER"
	if f1_arg1 ~= nil then
		f1_local4 = f1_local4 .. "_" .. f1_arg1
	end
	local f1_local5 = CoD[f1_local4]
	f1_local0.visibilityBit = f1_local5
	local f1_local6 = function (f2_arg0, f2_arg1)
		local f2_local0 = f2_arg1.controller
		if UIExpression.IsVisibilityBitSet(f2_local0, f2_arg0.visibilityBit) == 1 then
			if f2_arg0.visible ~= true then
				f2_arg0.body:animateToState("show")
				f2_arg0.visible = true
			end
		elseif f2_arg0.visible == true then
			f2_arg0.body:animateToState("hide")
			f2_arg0.visible = nil
		end
		f2_arg0:dispatchEventToChildren(f2_arg1)
	end
	f1_local0:registerEventHandler("pulse_icon", CoD.BombTimer.PulseIcon)
	f1_local0:registerEventHandler("hud_update_refresh", f1_local6)
	f1_local0:registerEventHandler("hud_update_bit_" .. f1_local5, f1_local6)
	return f1_local0
end
