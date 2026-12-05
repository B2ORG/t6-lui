require("T6.Drc.DrcDiscreteLeftRightSlider")
CoD.DrcProfileDiscreteLeftRightSlider = {}
function CoD.DrcProfileDiscreteLeftRightSlider.SliderCallback(f1_arg0, f1_arg1)
	local f1_local0 = LUI.clamp(f1_arg1, f1_arg0.m_barMin, f1_arg0.m_barMax)
	local f1_local1 = (f1_local0 - f1_arg0.m_barMin) / (f1_arg0.m_barMax - f1_arg0.m_barMin)
	local f1_local2 = f1_arg0.m_varMin + f1_local1 * (f1_arg0.m_varMax - f1_arg0.m_varMin)
	Engine.SetProfileVar(f1_arg0.m_currentController, f1_arg0.m_profileVarName, f1_local2)
end
function CoD.DrcProfileDiscreteLeftRightSlider.RefreshValue(f2_arg0, f2_arg1)
	local f2_local0 = LUI.clamp(tonumber(UIExpression.ProfileValueAsString(f2_arg0.m_currentController, f2_arg0.m_profileVarName)), f2_arg0.m_varMin, f2_arg0.m_varMax)
	local f2_local1 = (f2_local0 - f2_arg0.m_varMin) / (f2_arg0.m_varMax - f2_arg0.m_varMin)
	local f2_local2 = f2_arg0.m_barMin + f2_local1 * (f2_arg0.m_barMax - f2_arg0.m_barMin)
	f2_arg0.m_currentValue = LUI.clamp(math.ceil(f2_local2 - 0.5), f2_arg0.m_barMin, f2_arg0.m_barMax)
	CoD.DrcDiscreteLeftRightSlider.UpdateBar(f2_arg0)
end
function CoD.DrcProfileDiscreteLeftRightSlider.new(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5, f3_arg6, f3_arg7, f3_arg8)
	if f3_arg3 == nil then
		f3_arg3 = 0
	end
	if f3_arg4 == nil then
		f3_arg4 = 1
	end
	if f3_arg5 == nil then
		f3_arg5 = 0
	end
	if f3_arg6 == nil then
		f3_arg6 = 40
	end
	local f3_local0 = LUI.clamp(tonumber(UIExpression.ProfileValueAsString(f3_arg0, f3_arg2)), f3_arg3, f3_arg4)
	local f3_local1 = (f3_local0 - f3_arg3) / (f3_arg4 - f3_arg3)
	local f3_local2 = f3_arg5 + f3_local1 * (f3_arg6 - f3_arg5)
	local f3_local3 = LUI.clamp(math.ceil(f3_local2 - 0.5), f3_arg5, f3_arg6)
	local f3_local4 = CoD.DrcDiscreteLeftRightSlider.new(f3_arg1, f3_arg7, f3_local3, f3_arg5, f3_arg6, f3_arg8)
	f3_local4.m_profileVarName = f3_arg2
	f3_local4.m_currentController = f3_arg0
	f3_local4.m_varMin = f3_arg3
	f3_local4.m_varMax = f3_arg4
	f3_local4:setSliderCallback(CoD.DrcProfileDiscreteLeftRightSlider.SliderCallback)
	f3_local4:registerEventHandler("refresh", CoD.DrcProfileDiscreteLeftRightSlider.RefreshValue)
	return f3_local4
end
