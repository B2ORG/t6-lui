if CoD == nil then
	CoD = {}
end
CoD.HintText = {}
CoD.HintText.Height = CoD.textSize.Default
CoD.HintText.ArrowMaterialName = "ui_arrow_right"
function CoD.HintText.UpdateText(f1_arg0, f1_arg1)
	if f1_arg1 == nil then
		f1_arg0:removeText()
		return
	end
	if f1_arg0.hint:getParent() == nil then
		f1_arg0:addElement(f1_arg0.hintArrow)
		f1_arg0:addElement(f1_arg0.hint)
	end
	f1_arg0.hint:setText(f1_arg1)
end
function CoD.HintText.UpdateImage(f2_arg0, f2_arg1)
	if f2_arg1 == nil then
		f2_arg1 = "ui_arrow_right"
	end
	f2_arg0.hintArrow:beginAnimation("change_material")
	f2_arg0.hintArrow:setImage(RegisterMaterial(f2_arg1))
end
function CoD.HintText.RemoveText(f3_arg0)
	f3_arg0.hintArrow:close()
	f3_arg0.hint:close()
end
function CoD.HintText.new(f4_arg0)
	local f4_local0 = CoD.HintText.Height - 8
	local f4_local1 = -5
	local f4_local2 = LUI.UIElement.new(f4_arg0)
	f4_local2.hintArrow = LUI.UIImage.new()
	f4_local2.hintArrow:setLeftRight(true, false, f4_local1, f4_local1 + f4_local0)
	f4_local2.hintArrow:setTopBottom(false, false, -f4_local0 / 2, f4_local0 / 2)
	f4_local2.hintArrow:setImage(RegisterMaterial(CoD.HintText.ArrowMaterialName))
	f4_local1 = f4_local1 + f4_local0
	f4_local2.hint = LUI.UIText.new()
	f4_local2.hint:setLeftRight(true, true, f4_local1, 0)
	f4_local2.hint:setTopBottom(true, false, 0, CoD.HintText.Height)
	f4_local2.hint:setAlignment(LUI.Alignment.Left)
	f4_local2.setColor = CoD.HintText.SetColor
	f4_local2.updateText = CoD.HintText.UpdateText
	f4_local2.removeText = CoD.HintText.RemoveText
	f4_local2.updateImage = CoD.HintText.UpdateImage
	if CoD.isSinglePlayer then
		f4_local2:setColor(CoD.visorBlue2.r, CoD.visorBlue2.g, CoD.visorBlue2.b, 1)
		f4_local2.hintArrow:setRGB(0.75, 0.75, 0.75)
	else
		f4_local2:setColor(CoD.DefaultTextColor.r, CoD.DefaultTextColor.g, CoD.DefaultTextColor.b, 0.75)
	end
	return f4_local2
end
function CoD.HintText.SetColor(f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4)
	f5_arg0.hintArrow:beginAnimation("color")
	f5_arg0.hintArrow:setRGB(f5_arg1, f5_arg2, f5_arg3)
	f5_arg0.hintArrow:setAlpha(f5_arg4)
	f5_arg0.hint:beginAnimation("color")
	f5_arg0.hint:setRGB(f5_arg1, f5_arg2, f5_arg3)
	f5_arg0.hint:setAlpha(f5_arg4)
end
