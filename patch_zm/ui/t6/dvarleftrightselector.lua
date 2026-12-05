require("T6.LeftRightSelector")
CoD.DvarLeftRightSelector = {}
local function f0_local0_x_o_e_a_e_m_k(f1_arg0)
	Engine.SetDvar(f1_arg0.parentSelectorButton.m_dvarName, f1_arg0.value)
end
function CoD.DvarLeftRightSelector.AddChoice(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5)
	local f2_local0
	if f2_arg5 ~= nil then
		f2_local0 = f2_arg5
	else
		f2_local0 = f0_local0_x_o_e_a_e_m_k
	end
	CoD.LeftRightSelector.AddChoice(f2_arg0, f2_arg2, f2_local0, {
		parentSelectorButton = f2_arg0,
		value = f2_arg3,
		extraParams = f2_arg4
	})
end
function CoD.DvarLeftRightSelector.getCurrentValue(f3_arg0)
	return UIExpression.DvarString(nil, f3_arg0.m_dvarName)
end
function CoD.DvarLeftRightSelector.new(f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4)
	local f4_local0 = UIExpression.DvarString(nil, f4_arg2)
	local f4_local1 = CoD.LeftRightSelector.new(f4_arg1, f4_local0, f4_arg3, f4_arg4, "cac_grid_nav")
	f4_local1.m_dvarName = f4_arg2
	f4_local1.m_currentController = f4_arg0
	f4_local1.addChoice = CoD.DvarLeftRightSelector.AddChoice
	f4_local1.getCurrentValue = CoD.DvarLeftRightSelector.getCurrentValue
	return f4_local1
end
