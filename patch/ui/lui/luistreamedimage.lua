LUI.UIStreamedImage = InheritFrom(LUI.UIElement)
local function f0_local0_6_a_W_c_a_0_j(f1_arg0, f1_arg1)
	f1_arg0.spinner:close()
end
function LUI.UIStreamedImage.new(f2_arg0, f2_arg1, f2_arg2, f2_arg3)
	local f2_local0 = LUI.UIElement.new(f2_arg0)
	if f2_arg1 == nil then
		f2_arg1 = 0
	end
	f2_local0:setClass(LUI.UIStreamedImage)
	f2_local0:setupUIStreamedImage(f2_arg1)
	if f2_arg2 then
		local f2_local1 = 64
		if f2_arg3 then
			f2_local1 = f2_arg3
		end
		f2_local0.spinner = LUI.UIImage.new()
		f2_local0.spinner:setLeftRight(false, false, -f2_local1 / 2, f2_local1 / 2)
		f2_local0.spinner:setTopBottom(false, false, -f2_local1 / 2, f2_local1 / 2)
		f2_local0.spinner:setImage(RegisterMaterial("lui_loader"))
		f2_local0:addElement(f2_local0.spinner)
		f2_local0:registerEventHandler("streamed_image_ready", f0_local0_6_a_W_c_a_0_j)
	end
	return f2_local0
end
LUI.UIStreamedImage.id = "LUIStreamedImage"
