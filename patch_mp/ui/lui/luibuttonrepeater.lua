require("LUI.LUITimer")
LUI.UIButtonRepeater = {}
LUI.UIButtonRepeater.FirstDelay = 420
LUI.UIButtonRepeater.Delay = 210
LUI.UIButtonRepeater.DelayReduction = 25
LUI.UIButtonRepeater.AccelInterval = 100
LUI.UIButtonRepeater.MinDelay = 33
function LUI.UIButtonRepeater.new(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = LUI.UIElement.new()
	f1_local0.id = "LUIButtonRepeater"
	f1_local0:setPriority(-1000)
	f1_local0.buttonName = f1_arg0
	if type(f1_arg1) == "string" then
		f1_local0.event = {
			name = f1_arg1,
			buttonRepeat = true
		}
	else
		f1_arg1.buttonRepeat = true
		f1_local0.event = f1_arg1
	end
	f1_local0.eventTarget = f1_arg2
	f1_local0.firstDelay = LUI.UIButtonRepeater.FirstDelay
	f1_local0.delay = LUI.UIButtonRepeater.Delay
	f1_local0.delayReduction = LUI.UIButtonRepeater.DelayReduction
	f1_local0.accelInterval = LUI.UIButtonRepeater.AccelInterval
	f1_local0.minDelay = LUI.UIButtonRepeater.MinDelay
	f1_local0.handleGamepadButton = LUI.UIButtonRepeater.HandleGamepadButton
	f1_local0.cancelRepetition = LUI.UIButtonRepeater.CancelRepetition
	f1_local0.sendButtonRepeat = LUI.UIButtonRepeater.SendButtonRepeat
	f1_local0:registerEventHandler("repeat", LUI.UIButtonRepeater.Repeat)
	f1_local0:registerEventHandler("accelerate", LUI.UIButtonRepeater.Accelerate)
	f1_local0:registerEventHandler("menu_occluded", LUI.UIButtonRepeater.CancelRepetition)
	f1_local0:registerEventHandler("controller_backed_out", LUI.UIButtonRepeater.CancelRepetition)
	if LUI.startswith(f1_arg0, "mouse") or LUI.startswith(f1_arg0, "touchpad") then
		f1_local0:setHandleMouseButton(true)
		f1_local0:registerEventHandler("leftmousedown", LUI.UIButtonRepeater.LeftMouseDown)
		f1_local0:registerEventHandler("leftmouseup", LUI.UIButtonRepeater.LeftMouseUp)
	end
	return f1_local0
end
function LUI.UIButtonRepeater.HandleGamepadButton(f2_arg0, f2_arg1)
	if LUI.UIElement.handleGamepadButton(f2_arg0, f2_arg1) then
		return true
	end
	if f2_arg1.button == f2_arg0.buttonName and not f2_arg1.buttonRepeat then
		f2_arg0:cancelRepetition()
		if f2_arg1.down == true then
			f2_arg0.controller = f2_arg1.controller
			local f2_local0 = LUI.UITimer.new(f2_arg0.firstDelay, {
				name = "repeat",
				numRepeats = 1
			})
			f2_arg0:addElement(f2_local0)
			f2_arg0.repeatTimer = f2_local0
			if f2_arg1.name ~= f2_arg0.event.name then
				f2_arg0:sendButtonRepeat()
			end
		end
	end
end
function LUI.UIButtonRepeater.LeftMouseDown(f3_arg0, f3_arg1)
	if not f3_arg1.buttonRepeat then
		f3_arg0:cancelRepetition()
		f3_arg0.controller = f3_arg1.controller
		local f3_local0 = LUI.UITimer.new(f3_arg0.firstDelay, {
			name = "repeat",
			numRepeats = 1
		})
		f3_arg0:addElement(f3_local0)
		f3_arg0.repeatTimer = f3_local0
		if f3_arg1.name ~= f3_arg0.event.name then
			f3_arg0:sendButtonRepeat()
		end
	end
end
function LUI.UIButtonRepeater.LeftMouseUp(f4_arg0, f4_arg1)
	if not f4_arg1.buttonRepeat then
		f4_arg0:cancelRepetition()
	end
end
function LUI.UIButtonRepeater.CancelRepetition(f5_arg0)
	local f5_local0 = f5_arg0.repeatTimer
	if f5_local0 ~= nil then
		f5_local0:close()
		f5_arg0.repeatTimer = nil
	end
	local f5_local1 = f5_arg0.accelTimer
	if f5_local1 ~= nil then
		f5_local1:close()
		f5_arg0.accelTimer = nil
	end
	f5_arg0.currentDelay = nil
end
function LUI.UIButtonRepeater.SendButtonRepeat(f6_arg0)
	local f6_local0 = f6_arg0.eventTarget
	if f6_local0 == nil then
		f6_local0 = f6_arg0:getParent()
	end
	local f6_local1 = f6_arg0.event
	f6_local1.controller = f6_arg0.controller
	return f6_local0:processEvent(f6_local1)
end
function LUI.UIButtonRepeater.Repeat(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg0.repeatTimer
	local f7_local1 = f7_arg1.numRepeats
	if f7_arg0.currentDelay == nil then
		f7_local0.interval = f7_arg0.delay
		if f7_arg0.accelTimer == nil then
			local f7_local2 = LUI.UITimer.new(f7_arg0.accelInterval, "accelerate")
			f7_arg0:addElement(f7_local2)
			f7_arg0.accelTimer = f7_local2
		end
	else
		f7_local0.interval = f7_arg0.currentDelay
	end
	if f7_arg0:isInputDisabledOnChain() then
		f7_arg0:cancelRepetition()
	else
		f7_arg0:sendButtonRepeat()
		f7_arg1.numRepeats = f7_local1 + 1
	end
end
function LUI.UIButtonRepeater.Accelerate(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg0.currentDelay
	if f8_local0 == nil then
		f8_local0 = f8_arg0.delay
	else
		f8_local0 = f8_local0 - f8_arg0.delayReduction
		if f8_local0 < f8_arg0.minDelay then
			f8_local0 = f8_arg0.minDelay
		end
	end
	f8_arg0.currentDelay = f8_local0
end
