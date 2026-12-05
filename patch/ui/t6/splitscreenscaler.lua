if CoD.isWIIU then
	require("T6.Drc.DrcOutput")
end
CoD.SplitscreenScaler = InheritFrom(LUI.UIElement)
function CoD.SplitscreenScaler.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0:setClass(CoD.SplitscreenScaler)
	f1_local0.scale = 1
	if UIExpression.IsInGame() == 1 and UIExpression.SplitscreenNum() > 1 then
		f1_local0.scale = f1_arg1
		if CoD.isWIIU then
			local f1_local1 = Engine.WiiUGetDisplayConfiguration(CoD.DrcOutput.DisplayDrc)
			if f1_local1 ~= CoD.DrcOutput.ShowSecondScreen then
				f1_local0:setScale(f1_arg1)
			end
		else
			f1_local0:setScale(f1_arg1)
		end
	end
	if Dvar.r_dualPlayEnable:get() == true then
		f1_local0:setScale(1)
	end
	f1_local0:registerEventHandler("fullscreen_viewport_start", CoD.SplitscreenScaler.FullscreenViewportStart)
	f1_local0:registerEventHandler("fullscreen_viewport_stop", CoD.SplitscreenScaler.FullscreenViewportStop)
	return f1_local0
end
function CoD.SplitscreenScaler.FullscreenViewportStart(f2_arg0, f2_arg1)
	f2_arg0:setScale(1)
end
function CoD.SplitscreenScaler.FullscreenViewportStop(f3_arg0, f3_arg1)
	if f3_arg0.scale ~= nil then
		f3_arg0:setScale(f3_arg0.scale)
	else
		f3_arg0:setScale(1)
	end
	if Dvar.r_dualPlayEnable:get() == true then
		f3_arg0:setScale(1)
	end
end
CoD.SplitscreenScaler.id = "LUIImage"
