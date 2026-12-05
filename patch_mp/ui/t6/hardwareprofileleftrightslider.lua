require("T6.LeftRightSlider")
CoD.HardwareProfileLeftRightSlider = {}
CoD.HardwareProfileLeftRightSlider.AdjustSFX = "cac_safearea"
local function f0_local0__H_u_k_q_l_l(f1_arg0, f1_arg1)
	Engine.SetHardwareProfileValue(f1_arg0.m_profileVarName, f1_arg1)
end
function CoD.HardwareProfileLeftRightSlider.new(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5)
	local f2_local0 = tonumber(Engine.GetHardwareProfileValueAsString(f2_arg1))
	local f2_local1 = CoD.LeftRightSlider.new(f2_arg0, f2_arg4, nil, f2_local0, f2_arg2, f2_arg3, f2_arg5, CoD.HardwareProfileLeftRightSlider.AdjustSFX)
	f2_local1.m_profileVarName = f2_arg1
	f2_local1:setSliderCallback(f0_local0__H_u_k_q_l_l)
	return f2_local1
end
