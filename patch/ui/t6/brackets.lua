CoD.Brackets = {}
function CoD.Brackets.Fade(f1_arg0, f1_arg1)
	f1_arg0:beginAnimation("fade", f1_arg1.duration)
	f1_arg0:setRGB(f1_arg1.red, f1_arg1.green, f1_arg1.blue)
	f1_arg0:setAlpha(f1_arg1.alpha)
end
function CoD.Brackets.new(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5)
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(true, true, 0, 0)
	f2_local0:setTopBottom(true, true, 0, 0)
	f2_local0:setAlpha(f2_arg4)
	local f2_local1
	if f2_arg5 then
		f2_local1 = f2_arg5
	else
		f2_local1 = RegisterMaterial("lui_bracket")
	end
	if not f2_arg1 then
		f2_arg1 = 1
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
	f2_local0.topLeft = LUI.UIImage.new()
	f2_local0.topLeft:setLeftRight(true, false, 0, f2_arg0)
	f2_local0.topLeft:setTopBottom(true, false, 0, f2_arg0)
	f2_local0.topLeft:setImage(f2_local1)
	f2_local0.topLeft:setRGB(f2_arg1, f2_arg2, f2_arg3)
	f2_local0.topLeft:setZRot(180)
	f2_local0:addElement(f2_local0.topLeft)
	f2_local0.topLeft:registerEventHandler("fade", CoD.Brackets.Fade)
	f2_local0.topRight = LUI.UIImage.new()
	f2_local0.topRight:setLeftRight(false, true, -f2_arg0, 0)
	f2_local0.topRight:setTopBottom(true, false, 0, f2_arg0)
	f2_local0.topRight:setImage(f2_local1)
	f2_local0.topRight:setRGB(f2_arg1, f2_arg2, f2_arg3)
	f2_local0.topRight:setZRot(90)
	f2_local0:addElement(f2_local0.topRight)
	f2_local0.topRight:registerEventHandler("fade", CoD.Brackets.Fade)
	f2_local0.bottomLeft = LUI.UIImage.new()
	f2_local0.bottomLeft:setLeftRight(true, false, 0, f2_arg0)
	f2_local0.bottomLeft:setTopBottom(false, true, -f2_arg0, 0)
	f2_local0.bottomLeft:setImage(f2_local1)
	f2_local0.bottomLeft:setRGB(f2_arg1, f2_arg2, f2_arg3)
	f2_local0.bottomLeft:setZRot(-90)
	f2_local0:addElement(f2_local0.bottomLeft)
	f2_local0.bottomLeft:registerEventHandler("fade", CoD.Brackets.Fade)
	f2_local0.bottomRight = LUI.UIImage.new()
	f2_local0.bottomRight:setLeftRight(false, true, -f2_arg0, 0)
	f2_local0.bottomRight:setTopBottom(false, true, -f2_arg0, 0)
	f2_local0.bottomRight:setImage(f2_local1)
	f2_local0.bottomRight:setRGB(f2_arg1, f2_arg2, f2_arg3)
	f2_local0:addElement(f2_local0.bottomRight)
	f2_local0.bottomRight:registerEventHandler("fade", CoD.Brackets.Fade)
	return f2_local0
end
