LUI.UISafeAreaOverlay = {}
function LUI.UISafeAreaOverlay.new()
	local f1_local0 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true
	})
	local f1_local1 = Engine.GetAspectRatio() * 720 * 0.1 / 2
	local f1_local2 = 36
	f1_local0.leftBorder = LUI.UIImage.new({
		left = 0,
		top = f1_local2,
		right = f1_local1,
		bottom = -f1_local2,
		topAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 1,
		alpha = 0.5
	})
	f1_local0:addElement(f1_local0.leftBorder)
	f1_local0.rightBorder = LUI.UIImage.new({
		left = -f1_local1,
		top = f1_local2,
		right = 0,
		bottom = -f1_local2,
		topAnchor = true,
		leftAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 1,
		alpha = 0.5
	})
	f1_local0:addElement(f1_local0.rightBorder)
	f1_local0.topBorder = LUI.UIImage.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = f1_local2,
		topAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		red = 0,
		green = 0,
		blue = 1,
		alpha = 0.5
	})
	f1_local0:addElement(f1_local0.topBorder)
	f1_local0.bottomBorder = LUI.UIImage.new({
		left = 0,
		top = -f1_local2,
		right = 0,
		bottom = 0,
		topAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 1,
		alpha = 0.5
	})
	f1_local0:addElement(f1_local0.bottomBorder)
	return f1_local0
end
