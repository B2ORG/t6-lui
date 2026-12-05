CoD.SelectedReward = {}
function CoD.SelectedReward.New(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	local f1_local1 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		alpha = 1
	})
	f1_local0.backgroundContainer = f1_local1
	f1_local0:addElement(f1_local1)
	local f1_local2 = CoD.Border.new(1, 1, 1, 1, 0.1)
	f1_local1:addElement(f1_local2)
	local f1_local3 = LUI.UIElement.new()
	f1_local3:setLeftRight(true, true, 1, -1)
	f1_local3:setTopBottom(true, true, 1, -1)
	f1_local3:setUseStencil(true)
	f1_local0:addElement(f1_local3)
	local f1_local4 = 7
	f1_local0.itemImage = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f1_arg1 / 2,
		right = f1_arg1 / 2,
		topAnchor = false,
		bottomAnchor = false,
		top = f1_local4 + -f1_arg1 / 2,
		bottom = f1_local4 + f1_arg1 / 2,
		alpha = 0
	})
	f1_local3:addElement(f1_local0.itemImage)
	local f1_local5 = 0
	f1_local0.cost = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = true,
		top = f1_local5,
		bottom = f1_local5 + CoD.textSize.Default,
		red = CoD.offWhite.r,
		green = CoD.offWhite.g,
		blue = CoD.offWhite.b,
		font = CoD.fonts.Default
	})
	f1_local0:addElement(f1_local0.cost)
	return f1_local0
end
function CoD.SelectedReward.Update(f2_arg0, f2_arg1)
	if f2_arg1 == nil then
		f2_arg0.cost:setText("")
		f2_arg0.itemImage:animateToState("default")
	else
		f2_arg0.cost:setText(f2_arg1.momentumCost)
		local f2_local0 = UIExpression.GetItemImage(nil, f2_arg1.itemIndex)
		local f2_local1 = RegisterMaterial(f2_local0 .. "_menu")
		f2_arg0.itemImage:registerAnimationState("change_material", {
			material = f2_local1,
			alpha = 1
		})
		f2_arg0.itemImage:animateToState("change_material")
	end
end
