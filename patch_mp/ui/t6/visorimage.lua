CoD.VisorImage = {}
CoD.VisorImage.VisorShaderVector = {
	0.1,
	0.05,
	0,
	0
}
CoD.VisorImage.VisorReflectionShaderVector = {
	0.06,
	0,
	0,
	0
}
CoD.VisorImage.DefaultAlpha = 0.4
CoD.VisorImage.ColorValue = {}
CoD.VisorImage.ColorValue.r = 0.4
CoD.VisorImage.ColorValue.g = 0.4
CoD.VisorImage.ColorValue.b = 0.4
function CoD.VisorImage.new(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = LUI.UIElement.new(f1_arg1)
	local f1_local1
	local f1_local2
	local f1_local3
	if f1_arg2 == nil then
		f1_local1 = CoD.VisorImage.ColorValue.r
		f1_local2 = CoD.VisorImage.ColorValue.g
		f1_local3 = CoD.VisorImage.ColorValue.b
	else
		f1_local1 = f1_arg2.r
		f1_local2 = f1_arg2.g
		f1_local3 = f1_arg2.b
	end
	f1_local0.image = LUI.UIElement.new()
	f1_local0.image:setLeftRight(true, true, 0, 0)
	f1_local0.image:setTopBottom(true, true, 0, 0)
	f1_local0.image:setImage(RegisterMaterial(f1_arg0))
	f1_local0.image:setRGB(f1_local1, f1_local2, f1_local3)
	f1_local0.image:setShaderVector(1, 0.1, 0.05, 0, 0)
	f1_local0.image:setupVisorImage()
	f1_local0:addElement(f1_local0.image)
	return f1_local0
end
