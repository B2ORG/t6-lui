require("T6.LeftRightSelector")
CoD.HardwareProfileLeftRightSelector = {}
CoD.HardwareProfileLeftRightSelector.ChangeSFX = "cac_grid_nav"
function CoD.HardwareProfileLeftRightSelector.SelectionChanged(f1_arg0)
	Engine.SetHardwareProfileValue(f1_arg0.parentSelectorButton.m_profileVarName, f1_arg0.value)
end
function CoD.HardwareProfileLeftRightSelector.AddChoice(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4)
	local f2_local0
	if f2_arg4 ~= nil then
		f2_local0 = f2_arg4
	else
		f2_local0 = CoD.HardwareProfileLeftRightSelector.SelectionChanged
	end
	CoD.LeftRightSelector.AddChoice(f2_arg0, f2_arg1, f2_local0, {
		parentSelectorButton = f2_arg0,
		value = f2_arg2,
		extraParams = f2_arg3
	})
end
function CoD.HardwareProfileLeftRightSelector.GetCurrentValue(f3_arg0)
	return Engine.GetHardwareProfileValueAsString(f3_arg0.m_profileVarName)
end
function CoD.HardwareProfileLeftRightSelector.EnableSelector(f4_arg0, f4_arg1)
	f4_arg0:enableCycling()
	if f4_arg0.leftArrow ~= nil then
		f4_arg0.leftArrow:animateToState("default", 0)
	end
	if f4_arg0.rightArrow ~= nil then
		f4_arg0.rightArrow:animateToState("default", 0)
	end
	f4_arg0:enable()
end
function CoD.HardwareProfileLeftRightSelector.DisableSelector(f5_arg0, f5_arg1)
	f5_arg0:disableCycling()
	if f5_arg0.leftArrow ~= nil then
		f5_arg0.leftArrow:animateToState("disabled", 0)
	end
	if f5_arg0.rightArrow ~= nil then
		f5_arg0.rightArrow:animateToState("disabled", 0)
	end
	f5_arg0:disable()
end
function CoD.HardwareProfileLeftRightSelector.new(f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4)
	if not f6_arg4 then
		f6_arg4 = CoD.HardwareProfileLeftRightSelector.ChangeSFX
	end
	local f6_local0 = Engine.GetHardwareProfileValueAsString(f6_arg1)
	local f6_local1 = CoD.LeftRightSelector.new(f6_arg0, f6_local0, f6_arg2, f6_arg3, f6_arg4)
	f6_local1.m_profileVarName = f6_arg1
	f6_local1.addChoice = CoD.HardwareProfileLeftRightSelector.AddChoice
	f6_local1.getCurrentValue = CoD.HardwareProfileLeftRightSelector.GetCurrentValue
	f6_local1.enableSelector = CoD.HardwareProfileLeftRightSelector.EnableSelector
	f6_local1.disableSelector = CoD.HardwareProfileLeftRightSelector.DisableSelector
	f6_local1:registerEventHandler("refresh_choice", CoD.LeftRightSelector.RefreshChoice)
	return f6_local1
end
