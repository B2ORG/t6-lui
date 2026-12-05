LUI.UIScrollable = {}
local function f0_local0__W_p_a_a_q_Z_p(f1_arg0, f1_arg1)
	f1_arg0.container:addElement(f1_arg1)
end
local function f0_local1__j_t_f_a_b_b_x(f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4)
	f2_arg0.container:registerAnimationState("scroll_target", {
		left = f2_arg1,
		right = f2_arg1 + f2_arg0.containerWidth,
		leftAnchor = true
	})
	f2_arg0.container:animateToState("scroll_target", f2_arg2, f2_arg3, f2_arg4)
end
local function f0_local2__j_t_f_a_b_b_y(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4)
	local f3_local0 = f3_arg0:getHeight()
	if f3_arg1 > 0 then
		f3_arg1 = 0
	elseif f3_arg1 < -f3_arg0.containerHeight + f3_local0 then
		f3_arg1 = -f3_arg0.containerHeight + f3_local0
	end
	f3_arg0.container:registerAnimationState("scroll_target", {
		top = f3_arg1,
		bottom = f3_arg1 + f3_arg0.containerHeight,
		topAnchor = true,
		bottomAnchor = false
	})
	f3_arg0.container:animateToState("scroll_target", f3_arg2, f3_arg3, f3_arg4)
end
function LUI.UIScrollable.new(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
	if f4_arg1 == nil or f4_arg2 == nil then
		error("Cannot create scrollable component without valid dimensions!")
		return
	end
	local f4_local0 = LUI.UIElement.new(f4_arg0)
	f4_local0.id = "LUIScrollable"
	f4_local0:setHandleMouse(true)
	if f4_arg3 == true then
		f4_local0.container = LUI.UIElement.new({
			left = -f4_arg1 / 2,
			top = -f4_arg2 / 2,
			right = f4_arg1 / 2,
			bottom = f4_arg2 / 2,
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			zoom = 0
		})
	else
		f4_local0.container = LUI.UIElement.new({
			left = 0,
			top = 0,
			right = f4_arg1,
			bottom = f4_arg2,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false,
			zoom = 0
		})
	end
	f4_local0.container.id = "LUIScrollable_Container"
	f4_local0:setUseStencil(true)
	f4_local0.containerWidth = f4_arg1
	f4_local0.containerHeight = f4_arg2
	f4_local0:addElement(f4_local0.container)
	f4_local0.addElement = f0_local0__W_p_a_a_q_Z_p
	f4_local0.scrollX = f0_local1__j_t_f_a_b_b_x
	f4_local0.scrollY = f0_local2__j_t_f_a_b_b_y
	return f4_local0
end
