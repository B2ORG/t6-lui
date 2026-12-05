LUI.UIRoot = {}
local function f0_local0__9_y_a_a_p_h_i(f1_arg0, f1_arg1)
	local f1_local0 = {
		left = -f1_arg1.width / 2,
		top = -f1_arg1.height / 2,
		right = f1_arg1.width / 2,
		bottom = f1_arg1.height / 2,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false
	}
	f1_arg0:registerAnimationState("default", f1_local0)
	f1_arg0:animateToState("default")
end
local function f0_local1__D_s_d_a_P_k_j(f2_arg0, f2_arg1)
	f2_arg1.root = f2_arg0
	f2_arg0:dispatchEventToChildren(f2_arg1)
end
local function f0_local2__p_o_j_h_n_Z(f3_arg0, f3_arg1)
	f3_arg0:setLayoutCached(false)
	f3_arg0:dispatchEventToChildren(f3_arg1)
end
local function f0_local3__k_o_s_c_s_z_x(f4_arg0, f4_arg1)
	local f4_local0 = LUI.createMenu[f4_arg1.menu]
	if f4_local0 then
		f4_arg0:addElement(f4_local0(f4_arg1.controller))
	else
		error("LUI Error: Tried to add nonexistent menu " .. f4_arg1.menu)
	end
end
local function f0_local4__y_v_y_a_k_m_o(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg0.m_currentAnimationState
	local f5_local1 = f5_local0.unitsToPixels
	local f5_local2 = f5_local0.left + f5_arg1.left * f5_local1
	local f5_local3 = f5_local0.top + f5_arg1.top * f5_local1
	local f5_local4 = f5_local0.left + f5_arg1.right * f5_local1
	local f5_local5 = f5_local0.top + f5_arg1.bottom * f5_local1
	return f5_local2, f5_local3, f5_local4, f5_local5
end
local function f0_local5__3_Z_l_a_q_k_a(f6_arg0, f6_arg1)
	return f6_arg1 * f6_arg0.m_currentAnimationState.unitsToPixels
end
local function f0_local6__B_g_t_a_5_c_y(f7_arg0, f7_arg1, f7_arg2)
	return f7_arg0:RootPixelsToUnits(f7_arg1, f7_arg2)
end
function LUI.UIRoot.new(f8_arg0)
	local f8_local0 = LUI.UIElement.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false
	})
	f8_local0.id = "LUIRoot"
	f8_local0.unitsToPixelsRect = f0_local4__y_v_y_a_k_m_o
	f8_local0.pixelsToUnits = f0_local6__B_g_t_a_5_c_y
	f8_local0.unitsToPixels = f0_local5__3_Z_l_a_q_k_a
	f8_local0:registerEventHandler("resize", f0_local0__9_y_a_a_p_h_i)
	f8_local0:registerEventHandler("addmenu", f0_local3__k_o_s_c_s_z_x)
	f8_local0:registerEventHandler("mousemove", f0_local1__D_s_d_a_P_k_j)
	f8_local0:registerEventHandler("mousedown", f0_local1__D_s_d_a_P_k_j)
	f8_local0:registerEventHandler("mouseup", f0_local1__D_s_d_a_P_k_j)
	f8_local0:registerEventHandler("controller_changed", f0_local2__p_o_j_h_n_Z)
	f8_local0.name = f8_arg0
	f8_local0:setRoot()
	LUI.roots[f8_arg0] = f8_local0
	return f8_local0
end
