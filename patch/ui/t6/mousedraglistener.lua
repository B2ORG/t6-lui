CoD.MouseDragListener = {}
CoD.MouseDragListener.DefaultDragDistance = 10
function CoD.MouseDragListener.new(f1_arg0)
	local f1_local0 = LUI.UIElement.new()
	f1_local0.id = "MouseDragListener"
	if f1_arg0 then
		f1_local0.m_dragDistance = f1_arg0
	else
		f1_local0.m_dragDistance = CoD.MouseDragListener.DefaultDragDistance
	end
	f1_local0:makeNotFocusable()
	f1_local0:setHandleMouse(true)
	f1_local0:setHandleMouseAnim(true)
	f1_local0:registerEventHandler("leftmousedown", CoD.MouseDragListener.LeftMouseDown)
	f1_local0:registerEventHandler("leftmouseup", CoD.MouseDragListener.LeftMouseUp)
	f1_local0:registerEventHandler("mousedrag", CoD.MouseDragListener.MouseDrag)
	return f1_local0
end
function CoD.MouseDragListener.LeftMouseDown(f2_arg0, f2_arg1)
	f2_arg0.m_curX = f2_arg1.x
	f2_arg0.m_curY = f2_arg1.y
end
function CoD.MouseDragListener.LeftMouseUp(f3_arg0, f3_arg1)
	f3_arg0.m_curX = nil
	f3_arg0.m_curY = nil
	if f3_arg0.m_mouseDrag then
		f3_arg0.m_mouseDrag = nil
	end
end
function CoD.MouseDragListener.MouseDrag(f4_arg0, f4_arg1)
	if f4_arg0.m_curX == nil and f4_arg0.m_curY == nil then
		return
	end
	local f4_local0
	if math.abs(f4_arg0.m_curX - f4_arg1.x) > f4_arg0.m_dragDistance then
		if f4_arg0.m_curX < f4_arg1.x then
			f4_local0 = "right"
		else
			f4_local0 = "left"
		end
		f4_arg0.m_curX = f4_arg1.x
		f4_arg0.m_mouseDrag = true
		f4_arg0:dispatchEventToParent({
			name = "listener_mouse_drag",
			controller = f4_arg1.controller,
			direction = f4_local0
		})
	end
	if math.abs(f4_arg0.m_curY - f4_arg1.y) > f4_arg0.m_dragDistance then
		if f4_arg0.m_curY < f4_arg1.y then
			f4_local0 = "down"
		else
			f4_local0 = "up"
		end
		f4_arg0.m_curY = f4_arg1.y
		f4_arg0.m_mouseDrag = true
		f4_arg0:dispatchEventToParent({
			name = "listener_mouse_drag",
			controller,
			f4_arg1.controller,
			direction = f4_local0
		})
	end
end
