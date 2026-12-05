CoD.SideBrackets = {}
function CoD.SideBrackets.Fade(f1_arg0, f1_arg1)
	f1_arg0:beginAnimation("fade", f1_arg1.duration)
	f1_arg0:setRGB(f1_arg1.red, f1_arg1.green, f1_arg1.blue)
	f1_arg0:setAlpha(f1_arg1.alpha)
end
function CoD.SideBrackets.new(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(true, true, 0, 0)
	f2_local0:setTopBottom(true, true, 0, 0)
	f2_local0:setAlpha(f2_arg5)
	local f2_local1 = 2
	local f2_local2 = 10
	if f2_arg0 ~= nil then
		f2_local1 = f2_arg0
	end
	if f2_arg1 ~= nil then
		f2_local2 = f2_arg1
	end
	if not f2_arg2 then
		f2_arg2 = 1
	end
	if not f2_arg3 then
		f2_arg3 = 1
	end
	if not f2_arg4 then
		f2_arg4 = 1
	end
	if not f2_arg5 then
		f2_arg5 = 1
	end
	f2_local0.leftTopHook = LUI.UIImage.new()
	f2_local0.leftTopHook:setLeftRight(true, false, 0, f2_local2)
	f2_local0.leftTopHook:setTopBottom(true, false, 0, f2_local1)
	f2_local0.leftTopHook:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.leftTopHook)
	f2_local0.leftTopHook:registerEventHandler("fade", CoD.SideBrackets.Fade)
	f2_local0.leftLine = LUI.UIImage.new()
	f2_local0.leftLine:setLeftRight(true, false, 0, f2_local1)
	f2_local0.leftLine:setTopBottom(true, true, f2_local1, -f2_local1)
	f2_local0.leftLine:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.leftLine)
	f2_local0.leftLine:registerEventHandler("fade", CoD.SideBrackets.Fade)
	f2_local0.leftBottomHook = LUI.UIImage.new()
	f2_local0.leftBottomHook:setLeftRight(true, false, 0, f2_local2)
	f2_local0.leftBottomHook:setTopBottom(false, true, -f2_local1, 0)
	f2_local0.leftBottomHook:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.leftBottomHook)
	f2_local0.leftBottomHook:registerEventHandler("fade", CoD.SideBrackets.Fade)
	f2_local0.rightTopHook = LUI.UIImage.new()
	f2_local0.rightTopHook:setLeftRight(false, true, -f2_local2, 0)
	f2_local0.rightTopHook:setTopBottom(true, false, 0, f2_local1)
	f2_local0.rightTopHook:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.rightTopHook)
	f2_local0.rightTopHook:registerEventHandler("fade", CoD.SideBrackets.Fade)
	f2_local0.rightLine = LUI.UIImage.new()
	f2_local0.rightLine:setLeftRight(false, true, -f2_local1, 0)
	f2_local0.rightLine:setTopBottom(true, true, f2_local1, -f2_local1)
	f2_local0.rightLine:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.rightLine)
	f2_local0.rightLine:registerEventHandler("fade", CoD.SideBrackets.Fade)
	f2_local0.rightBottomHook = LUI.UIImage.new()
	f2_local0.rightBottomHook:setLeftRight(false, true, -f2_local2, 0)
	f2_local0.rightBottomHook:setTopBottom(false, true, -f2_local1, 0)
	f2_local0.rightBottomHook:setRGB(f2_arg2, f2_arg3, f2_arg4)
	f2_local0:addElement(f2_local0.rightBottomHook)
	f2_local0.rightBottomHook:registerEventHandler("fade", CoD.SideBrackets.Fade)
	return f2_local0
end
