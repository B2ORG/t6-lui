LUI.UITimer = {}
LUI.UITimer.priority = 10000
function LUI.UITimer.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3)
	local f1_local0 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 1,
		bottom = 1,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false
	})
	f1_local0.id = "LUITimer"
	f1_local0:setPriority(LUI.UITimer.priority)
	f1_local0.reset = LUI.UITimer.Reset
	f1_local0.interval = math.max(1, f1_arg0)
	f1_local0.disposable = f1_arg2
	if type(f1_arg1) == "string" then
		f1_local0.timerEvent = {
			name = f1_arg1,
			timer = f1_local0
		}
	else
		f1_arg1.timer = f1_local0
		f1_local0.timerEvent = f1_arg1
	end
	f1_local0.timerEventTarget = f1_arg3
	f1_local0:reset()
	return f1_local0
end
function LUI.UITimer.Reset(f2_arg0)
	f2_arg0:registerEventHandler("transition_complete_default", nil)
	f2_arg0:animateToState("default", f2_arg0.interval)
	f2_arg0:registerEventHandler("transition_complete_default", LUI.UITimer.Tick)
end
function LUI.UITimer.Tick(f3_arg0, f3_arg1)
	if f3_arg1.interrupted then
		return
	end
	local f3_local0
	if f3_arg0.timerEventTarget ~= nil then
		f3_local0 = f3_arg0.timerEventTarget
	else
		f3_local0 = f3_arg0:getParent()
	end
	local f3_local1 = f3_arg0.timerEvent
	f3_local1.timeElapsed = f3_arg0.interval + f3_arg1.lateness
	f3_local0:processEvent(f3_local1)
	if f3_arg0.disposable then
		f3_arg0:close()
	else
		f3_arg0:reset()
	end
end
