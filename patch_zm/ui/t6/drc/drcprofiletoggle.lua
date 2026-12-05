require("T6.Drc.DrcToggle")
CoD.DrcProfileToggle = {}
local function f0_local0__5_f_w_u_n_d(f1_arg0, f1_arg1)
	if f1_arg1 > 0 then
		Engine.SetProfileVar(f1_arg0.m_currentController, f1_arg0.m_profileVarName, "1")
	else
		Engine.SetProfileVar(f1_arg0.m_currentController, f1_arg0.m_profileVarName, "0")
	end
end
function CoD.DrcProfileToggle.RefreshValue(f2_arg0)
	f2_arg0.m_currentValue = UIExpression.ProfileBool(f2_arg0.m_currentController, f2_arg0.m_profileVarName)
	CoD.DrcToggle.UpdateToggle(f2_arg0)
end
function CoD.DrcProfileToggle.new(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4)
	local f3_local0 = UIExpression.ProfileBool(f3_arg0, f3_arg2)
	local f3_local1 = CoD.DrcToggle.new(f3_arg1, f3_arg3, f3_local0, f3_arg4)
	f3_local1.m_profileVarName = f3_arg2
	f3_local1.m_currentController = f3_arg0
	f3_local1:setToggleCallback(f0_local0__5_f_w_u_n_d)
	f3_local1:registerEventHandler("refresh", CoD.DrcProfileToggle.RefreshValue)
	return f3_local1
end
