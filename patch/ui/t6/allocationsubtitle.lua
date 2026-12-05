CoD.AllocationSubtitle = {}
CoD.AllocationSubtitle.ArrowMaterial = RegisterMaterial("ui_arrow_right")
CoD.AllocationSubtitle.ChangeFadeTime = 500
CoD.AllocationSubtitle.MaxAllocation = CoD.MaxAllocation
CoD.AllocationSubtitle.NumBars = 10
CoD.AllocationSubtitle.BarSpacing = 3
CoD.AllocationSubtitle.Height = 50
function CoD.AllocationSubtitle.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg1)
	f1_local0.width = f1_arg0
	local f1_local1 = LUI.UIText.new({
		left = 0,
		top = -CoD.textSize.Default,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		red = 0,
		green = 0,
		blue = 0
	})
	f1_local1:setText(Engine.Localize("MENU_COMBAT_LOAD_CAPS"))
	if CoD.isSinglePlayer == false then
		f1_local0:addElement(f1_local1)
	end
	if CoD.isSinglePlayer == false then
		CoD.AllocationSubtitle.AddBars(f1_local0)
	end
	local f1_local2 = LUI.UIText.new({
		left = 0,
		top = -CoD.textSize.Default,
		right = 0,
		bottom = 0,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		red = 0,
		green = 0,
		blue = 0
	})
	f1_local0.remainingAllocationLabel = f1_local2
	if CoD.isSinglePlayer == false then
		f1_local0:addElement(f1_local2)
	end
	local f1_local3 = -250
	local f1_local4 = -500
	local f1_local5 = f1_local3 + CoD.textSize.Default
	f1_local0.xpBonusLabel = LUI.UIText.new({
		left = f1_local4,
		top = f1_local3,
		right = 0,
		bottom = f1_local5,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		font = CoD.fonts.Default
	})
	f1_local0.xpBonusLabel:registerAnimationState("hide", {
		alpha = 0
	})
	f1_local0.xpBonusLabel:registerAnimationState("show", {
		alpha = 1
	})
	f1_local0:addElement(f1_local0.xpBonusLabel)
	local f1_local6 = f1_local5
	local f1_local7 = f1_local6 + CoD.textSize.Big
	f1_local0.xpBonusText = LUI.UIText.new({
		left = f1_local4,
		top = f1_local6,
		right = 0,
		bottom = f1_local7,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		font = CoD.fonts.Big
	})
	f1_local0.xpBonusText:registerAnimationState("hide", {
		alpha = 0
	})
	f1_local0.xpBonusText:registerAnimationState("show", {
		alpha = 1
	})
	f1_local0:addElement(f1_local0.xpBonusText)
	f1_local0.setRemainingAllocation = CoD.AllocationSubtitle.SetRemainingAllocation
	f1_local0.setAllocationChange = CoD.AllocationSubtitle.SetAllocationChange
	f1_local0.commitChange = CoD.AllocationSubtitle.CommitChange
	f1_local0.canAfford = CoD.AllocationSubtitle.CanAfford
	if CoD.isSinglePlayer == false then
		f1_local0:setRemainingAllocation(CoD.AllocationSubtitle.MaxAllocation)
	end
	return f1_local0
end
function CoD.AllocationSubtitle.SetRemainingAllocation(f2_arg0, f2_arg1, f2_arg2)
	if f2_arg0.remainingAllocation == nil then
		f2_arg0.remainingAllocation = f2_arg1
	end
	f2_arg0:processEvent({
		name = "allocation_change",
		before = CoD.AllocationSubtitle.MaxAllocation - f2_arg0.remainingAllocation,
		after = CoD.AllocationSubtitle.MaxAllocation - f2_arg1,
		duration = f2_arg2
	})
	f2_arg0.remainingAllocation = f2_arg1
	f2_arg0.remainingAllocationLabel:setText(CoD.AllocationSubtitle.MaxAllocation - f2_arg0.remainingAllocation .. "/" .. CoD.AllocationSubtitle.MaxAllocation)
	local f2_local0 = math.floor(f2_arg0.remainingAllocation / CoD.AllocationSubtitle.MaxAllocation * CoD.MaxAllocationBonus * 100)
	f2_arg0.xpBonusLabel:setText("Unallocated combat load XP bonus: ")
	f2_arg0.xpBonusText:setText("+" .. f2_local0 .. "%")
	if CoD.isSinglePlayer == true then
		f2_arg0.xpBonusLabel:close()
		f2_arg0.xpBonusText:close()
	end
end
function CoD.AllocationSubtitle.SetAllocationChange(f3_arg0, f3_arg1, f3_arg2)
	if f3_arg1 == nil then
		f3_arg0.allocationWithChange = nil
	else
		local f3_local0 = f3_arg0.remainingAllocation
		if f3_local0 < -f3_arg1 then
			f3_arg1 = -f3_local0
		end
		f3_arg0.allocationWithChange = f3_local0 + f3_arg1
	end
	return f3_arg1
end
function CoD.AllocationSubtitle.CommitChange(f4_arg0)
	local f4_local0 = f4_arg0.allocationWithChange
	if f4_local0 ~= nil then
		local f4_local1 = f4_arg0.remainingAllocation
		f4_arg0:setRemainingAllocation(f4_local0, CoD.AllocationSubtitle.ChangeFadeTime)
		f4_arg0:setAllocationChange(nil, CoD.AllocationSubtitle.ChangeFadeTime)
	end
end
function CoD.AllocationSubtitle.CanAfford(f5_arg0, f5_arg1)
	if f5_arg0.remainingAllocation < f5_arg1 then
		return false
	end
	return true
end
function CoD.AllocationSubtitle.AddBars(f6_arg0)
	local f6_local0 = f6_arg0.width
	local f6_local1 = CoD.AllocationSubtitle.NumBars
	local f6_local2 = CoD.AllocationSubtitle.BarSpacing
	local f6_local3 = (f6_local0 - (f6_local1 - 1) * f6_local2) / f6_local1
	local f6_local4 = CoD.AllocationSubtitle.MaxAllocation / f6_local1
	local f6_local5 = f6_local1 - 1
	for f6_local9 = 0, f6_local5 do
		local f6_local10 = f6_local9 * (f6_local3 + f6_local2)
		local f6_local11 = f6_local4 * f6_local9
		local f6_local12 = f6_local11 + f6_local4
		local f6_local13 = CoD.AllocationSubtitle.NewBar(f6_local3, f6_local11, f6_local12, {
			left = f6_local10,
			top = 0,
			right = f6_local10 + f6_local3,
			bottom = 0,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = true
		})
		f6_arg0:addElement(f6_local13)
	end
end
function CoD.AllocationSubtitle.NewBar(f7_arg0, f7_arg1, f7_arg2, f7_arg3)
	local f7_local0 = LUI.UIElement.new(f7_arg3)
	f7_local0.width = f7_arg0
	local f7_local1 = 0.6
	f7_local0:addElement(LUI.UIImage.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = f7_local1
	}))
	f7_local0.fill = LUI.UIImage.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 0
	})
	f7_local0:addElement(f7_local0.fill)
	f7_local0.minAllocation = f7_arg1
	f7_local0.maxAllocation = f7_arg2
	f7_local0.allocationRange = f7_local0.maxAllocation - f7_local0.minAllocation
	f7_local0.calculateFillPercent = CoD.AllocationSubtitle.Bar_CalculateFillPercent
	f7_local0:registerEventHandler("allocation_change", CoD.AllocationSubtitle.Bar_AllocationChange)
	f7_local0:registerEventHandler("delayed_allocation_change", CoD.AllocationSubtitle.Bar_DelayedAllocationChange)
	return f7_local0
end
function CoD.AllocationSubtitle.Bar_CalculateFillPercent(f8_arg0, f8_arg1)
	local f8_local0 = (f8_arg1 - f8_arg0.minAllocation) / f8_arg0.allocationRange
	if f8_local0 < 0 then
		f8_local0 = 0
	elseif f8_local0 > 1 then
		f8_local0 = 1
	end
	return f8_local0
end
function CoD.AllocationSubtitle.Bar_AllocationChange(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg0:calculateFillPercent(f9_arg1.after)
	local f9_local1 = f9_arg0.width * f9_local0
	f9_arg0.fill:registerAnimationState("allocation_change", {
		left = 0,
		top = 0,
		right = f9_local1,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true
	})
	f9_arg0.fill:animateToState("allocation_change")
end
