CoD.AllocationBar = {}
CoD.AllocationBar.NumBars = 10
CoD.AllocationBar.BarSpacing = 5
CoD.AllocationBar.Height = 20
CoD.AllocationBar.BarHeight = 4
CoD.AllocationBar.HighlightTime = 400
function CoD.AllocationBar.New(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = LUI.UIElement.new(f1_arg2)
	f1_local0.width = f1_arg1
	f1_local0.maxAllocation = Engine.GetMaxAllocation(f1_arg0)
	CoD.AllocationBar.AddBars(f1_local0)
	return f1_local0
end
function CoD.AllocationSubtitle.CanAfford(f2_arg0, f2_arg1)
	if f2_arg0.remainingAllocation < f2_arg1 then
		return false
	end
	return true
end
function CoD.AllocationBar.AddBars(f3_arg0)
	local f3_local0 = f3_arg0.width
	local f3_local1 = f3_arg0.maxAllocation
	local f3_local2 = CoD.AllocationBar.BarSpacing
	local f3_local3 = f3_arg0.maxAllocation / f3_local1
	local f3_local4 = f3_local1 - 1
	local f3_local5 = CoD.AllocationBar.BarHeight
	local f3_local6 = (f3_local0 - (f3_local1 - 1) * f3_local2) / f3_local1
	for f3_local10 = 0, f3_local4 do
		local f3_local11 = f3_local10 * (f3_local6 + f3_local2)
		local f3_local12 = f3_local3 * f3_local10
		local f3_local13 = f3_local12 + f3_local3
		local f3_local14 = CoD.AllocationBar.NewBar(f3_local6, f3_local12, f3_local13)
		f3_local14:setLeftRight(true, false, f3_local11, f3_local11 + f3_local6)
		f3_local14:setTopBottom(false, false, -f3_local5, f3_local5)
		f3_arg0:addElement(f3_local14)
	end
end
function CoD.AllocationBar.NewBar(f4_arg0, f4_arg1, f4_arg2)
	local f4_local0 = LUI.UIElement.new()
	f4_local0.width = f4_arg0
	local f4_local1 = 0.35
	f4_local0.background = LUI.UIImage.new()
	f4_local0.background:setLeftRight(true, true, 0, 0)
	f4_local0.background:setTopBottom(true, true, 0, 0)
	f4_local0.background:setAlpha(f4_local1)
	f4_local0.background:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f4_local0:addElement(f4_local0.background)
	f4_local0.fill = LUI.UIImage.new()
	f4_local0.fill:setLeftRight(true, true, 0, 0)
	f4_local0.fill:setTopBottom(true, true, 0, 0)
	f4_local0.fill:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f4_local0:addElement(f4_local0.fill)
	f4_local0.highlight = LUI.UIImage.new()
	f4_local0.highlight:setLeftRight(true, true, 1, -1)
	f4_local0.highlight:setTopBottom(true, true, 1, -6)
	f4_local0.highlight:setRGB(1, 1, 1)
	f4_local0.highlight:setAlpha(0.5)
	f4_local0:addElement(f4_local0.highlight)
	f4_local0.minAllocation = f4_arg1
	f4_local0.maxAllocation = f4_arg2
	f4_local0.allocationRange = f4_local0.maxAllocation - f4_local0.minAllocation
	f4_local0.calculateFillPercent = CoD.AllocationBar.CalculateFillPercent
	f4_local0:registerEventHandler("update_class", CoD.AllocationBar.AllocationChange)
	return f4_local0
end
function CoD.AllocationBar.CalculateFillPercent(f5_arg0, f5_arg1)
	local f5_local0 = (f5_arg1 - f5_arg0.minAllocation) / f5_arg0.allocationRange
	if f5_local0 < 0 then
		f5_local0 = 0
	elseif f5_local0 > 1 then
		f5_local0 = 1
	end
	return f5_local0
end
function CoD.AllocationBar.AllocationChange(f6_arg0, f6_arg1)
	local f6_local0 = 0
	if f6_arg1 and f6_arg1.class then
		f6_local0 = f6_arg1.class.allocationSpent
	end
	local f6_local1 = f6_arg0:calculateFillPercent(f6_local0)
	local f6_local2 = f6_arg0.width * f6_local1
	local f6_local3 = f6_local1
	if CoD.previousAllocationAmount then
		f6_local3 = f6_arg0:calculateFillPercent(CoD.previousAllocationAmount)
	end
	f6_arg0.fill:registerAnimationState("hide", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f6_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		alpha = 0
	})
	f6_arg0.highlight:registerAnimationState("hide", {
		leftAnchor = true,
		rightAnchor = false,
		left = 1,
		right = f6_local2 - 1,
		topAnchor = true,
		bottomAnchor = true,
		top = 1,
		bottom = -6,
		alpha = 0
	})
	f6_arg0.fill:registerAnimationState("allocation_change", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f6_local2,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		alpha = 1
	})
	f6_arg0.highlight:registerAnimationState("allocation_change", {
		leftAnchor = true,
		rightAnchor = false,
		left = 1,
		right = f6_local2 - 1,
		topAnchor = true,
		bottomAnchor = true,
		top = 1,
		bottom = -5,
		alpha = 0.5
	})
	if f6_local3 ~= nil and f6_local3 < f6_local1 then
		f6_arg0.fill:animateToState("hide")
		f6_arg0.highlight:animateToState("hide")
		f6_arg0.fill:animateToState("allocation_change", CoD.AllocationBar.HighlightTime)
		f6_arg0.highlight:animateToState("allocation_change", CoD.AllocationBar.HighlightTime)
	else
		f6_arg0.fill:animateToState("allocation_change")
		f6_arg0.highlight:animateToState("allocation_change")
	end
end
