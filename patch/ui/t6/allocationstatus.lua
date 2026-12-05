CoD.AllocationStatus = {}
CoD.AllocationStatus.StatusFontName = "Condensed"
CoD.AllocationStatus.StatusFont = CoD.fonts[CoD.AllocationStatus.StatusFontName]
CoD.AllocationStatus.StatusFontHeight = CoD.textSize[CoD.AllocationStatus.StatusFontName]
CoD.AllocationStatus.Width = 100
CoD.AllocationStatus.Height = CoD.AllocationStatus.StatusFontHeight
function CoD.AllocationStatus.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg1)
	f1_local0.id = "AllocationStatus"
	f1_local0.maxAllocation = Engine.GetMaxAllocation(f1_arg0)
	f1_local0.text = LUI.UIText.new({
		leftAnchor = false,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		red = CoD.BOIIOrange.r,
		green = CoD.BOIIOrange.g,
		blue = CoD.BOIIOrange.b,
		font = CoD.AllocationStatus.StatusFont
	})
	f1_local0.text:registerAnimationState("under_budget", {
		red = CoD.orange.r,
		green = CoD.orange.g,
		blue = CoD.orange.b
	})
	f1_local0.text:registerAnimationState("over_budget", {
		red = 1,
		green = 0.5,
		blue = 0.5
	})
	f1_local0.text:registerAnimationState("over_budget_flash", {
		red = 1,
		green = 0,
		blue = 0
	})
	f1_local0.text:registerEventHandler("transition_complete_over_budget", CoD.AllocationStatus.Text_OverBudget)
	f1_local0.text:registerEventHandler("transition_complete_over_budget_flash", CoD.AllocationStatus.Text_OverBudgetFlash)
	f1_local0:addElement(f1_local0.text)
	f1_local0:registerEventHandler("update_class", CoD.AllocationStatus.Update)
	return f1_local0
end
function CoD.AllocationStatus.Update(f2_arg0, f2_arg1)
	if f2_arg1.class.allocationSpent > f2_arg0.maxAllocation then
		if not f2_arg0.overBudget then
			f2_arg0.overBudget = true
			f2_arg0.text:animateToState("over_budget_flash")
		end
		f2_arg0.text:setText("OVER BUDGET " .. f2_arg1.class.allocationSpent .. "/" .. f2_arg0.maxAllocation)
	else
		if f2_arg0.overBudget then
			f2_arg0.overBudget = nil
			f2_arg0.text:animateToState("under_budget")
		end
		f2_arg0.text:setText(f2_arg1.class.allocationSpent .. "/" .. f2_arg0.maxAllocation)
	end
end
function CoD.AllocationStatus.Text_OverBudget(f3_arg0, f3_arg1)
	if not f3_arg1.interrupted then
		f3_arg0:animateToState("over_budget_flash", 150)
	end
end
function CoD.AllocationStatus.Text_OverBudgetFlash(f4_arg0, f4_arg1)
	if not f4_arg1.interrupted then
		f4_arg0:animateToState("over_budget", 300)
	end
end
