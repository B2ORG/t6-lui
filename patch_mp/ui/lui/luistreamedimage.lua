LUI.UIStreamedImage = InheritFrom(LUI.UIElement)
function LUI.UIStreamedImage.ImageReady(f1_arg0, f1_arg1)
	f1_arg1.image = f1_arg0
	f1_arg0:dispatchEventToChildren(f1_arg1)
	f1_arg0:dispatchEventToParent(f1_arg1)
end
local function f0_local0_6_a_W_c_a_0_j(f2_arg0, f2_arg1)
	f2_arg0.spinner:close()
	LUI.UIStreamedImage.ImageReady(f2_arg0, f2_arg1)
end
function LUI.UIStreamedImage.new(f3_arg0, f3_arg1, f3_arg2, f3_arg3)
	local f3_local0 = LUI.UIElement.new(f3_arg0)
	if f3_arg1 == nil then
		f3_arg1 = 0
	end
	f3_local0:setClass(LUI.UIStreamedImage)
	f3_local0:setupUIStreamedImage(f3_arg1)
	if f3_arg2 then
		local f3_local1 = 64
		if f3_arg3 then
			f3_local1 = f3_arg3
		end
		f3_local0.spinner = LUI.UIImage.new()
		f3_local0.spinner:setLeftRight(false, false, -f3_local1 / 2, f3_local1 / 2)
		f3_local0.spinner:setTopBottom(false, false, -f3_local1 / 2, f3_local1 / 2)
		f3_local0.spinner:setImage(RegisterMaterial("lui_loader"))
		f3_local0:addElement(f3_local0.spinner)
		f3_local0:registerEventHandler("streamed_image_ready", f0_local0_6_a_W_c_a_0_j)
	else
		f3_local0:registerEventHandler("streamed_image_ready", LUI.UIStreamedImage.ImageReady)
	end
	return f3_local0
end
LUI.UIStreamedImage.id = "LUIStreamedImage"
