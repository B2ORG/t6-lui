CoD.MouseControlBar = {}
function CoD.MouseControlBar.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4)
	local f1_local0 = LUI.UIElement.new()
	f1_local0.id = "MouseControlBar." .. f1_arg0
	f1_local0:setHandleMouse(true)
	f1_local0.m_name = f1_arg0
	f1_local0.m_minValue = f1_arg2
	f1_local0.m_maxValue = f1_arg3
	f1_local0.m_value = f1_arg1
	f1_local0.m_barWidth = f1_arg4
	f1_local0.m_arrowSize = 6
	f1_local0.m_pointerWidth = 2
	local f1_local1 = LUI.UIImage.new()
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, true, 0, 0)
	f1_local1:setRGB(0.5, 0.5, 0.5)
	f1_local0.background = f1_local1
	f1_local0:addElement(f1_local1)
	local f1_local2 = 1
	local f1_local3 = CoD.Border.new(f1_local2, 0, 0, 0)
	f1_local0.border = f1_local3
	f1_local0:addElement(f1_local3)
	local f1_local4 = LUI.UIImage.new()
	f1_local4:setLeftRight(true, false, -f1_local0.m_pointerWidth / 2, f1_local0.m_pointerWidth / 2)
	f1_local4:setTopBottom(true, true, 0, 0)
	f1_local4:setRGB(0, 0, 0)
	f1_local0.pointer = f1_local4
	f1_local0:addElement(f1_local4)
	local f1_local5 = LUI.UIImage.new()
	f1_local5:setLeftRight(true, false, -f1_local0.m_arrowSize / 2, f1_local0.m_arrowSize / 2 + 1)
	f1_local5:setTopBottom(true, false, -f1_local0.m_arrowSize, 0)
	f1_local5:setImage(RegisterMaterial("ui_scrollbar_arrow_dwn_a"))
	f1_local5:setRGB(1, 1, 1)
	f1_local0.arrow = f1_local5
	f1_local0:addElement(f1_local5)
	f1_local0.hide = CoD.MouseControlBar.Hide
	f1_local0.show = CoD.MouseControlBar.Show
	f1_local0.setValue = CoD.MouseControlBar.SetValue
	f1_local0.setColor = CoD.MouseControlBar.SetColor
	f1_local0.setBarAlpha = CoD.MouseControlBar.SetBarAlpha
	f1_local0:registerEventHandler("leftmousedown", CoD.NullFunction)
	f1_local0:registerEventHandler("leftmouseup", CoD.MouseControlBar.MouseAction)
	f1_local0:registerEventHandler("mousedrag", CoD.MouseControlBar.MouseAction)
	CoD.MouseControlBar.UpdatePointer(f1_local0)
	return f1_local0
end
function CoD.MouseControlBar.MouseAction(f2_arg0, f2_arg1)
	local f2_local0, f2_local1, f2_local2, f2_local3 = f2_arg0:getRect()
	local f2_local4 = (f2_arg1.x - f2_local0) / (f2_local2 - f2_local0)
	local f2_local5 = (f2_arg0.m_maxValue - f2_arg0.m_minValue) * f2_local4 + f2_arg0.m_minValue
	f2_arg0.m_value = LUI.clamp(f2_local5, f2_arg0.m_minValue, f2_arg0.m_maxValue)
	CoD.MouseControlBar.UpdatePointer(f2_arg0)
	f2_arg0:dispatchEventToParent({
		name = "control_bar_updated",
		controller = f2_arg1.controller,
		barName = f2_arg0.m_name,
		value = f2_arg0.m_value
	})
end
function CoD.MouseControlBar.UpdatePointer(f3_arg0)
	local f3_local0 = f3_arg0.m_value / (f3_arg0.m_maxValue - f3_arg0.m_minValue) * f3_arg0.m_barWidth
	f3_arg0.pointer:setLeftRight(true, false, f3_local0 - f3_arg0.m_pointerWidth / 2, f3_local0 + f3_arg0.m_pointerWidth / 2)
	f3_arg0.arrow:setLeftRight(true, false, f3_local0 - f3_arg0.m_arrowSize / 2, f3_local0 + f3_arg0.m_arrowSize / 2 + 1)
end
function CoD.MouseControlBar.Hide(f4_arg0)
	f4_arg0:setAlpha(0)
	f4_arg0:setMouseDisabled(true)
end
function CoD.MouseControlBar.Show(f5_arg0)
	f5_arg0:setAlpha(1)
	f5_arg0:setMouseDisabled(false)
end
function CoD.MouseControlBar.SetValue(f6_arg0, f6_arg1)
	f6_arg0.m_value = LUI.clamp(f6_arg1, f6_arg0.m_minValue, f6_arg0.m_maxValue)
	CoD.MouseControlBar.UpdatePointer(f6_arg0)
end
function CoD.MouseControlBar.SetColor(f7_arg0, f7_arg1, f7_arg2, f7_arg3)
	f7_arg0.background:setRGB(f7_arg1, f7_arg2, f7_arg3)
end
function CoD.MouseControlBar.SetBarAlpha(f8_arg0, f8_arg1)
	f8_arg0.background:setAlpha(f8_arg1)
end
