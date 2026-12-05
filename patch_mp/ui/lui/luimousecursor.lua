LUI.UIMouseCursor = {}
LUI.UIMouseCursor.priority = 1000
local function f0_local0_e_r_r_a_R_k_z(f1_arg0, f1_arg1)
	local f1_local0, f1_local1 = ProjectRootCoordinate(f1_arg1.rootName, f1_arg1.x, f1_arg1.y)
	if f1_local0 ~= nil and f1_local1 ~= nil then
		local f1_local2 = f1_arg1.root
		if not f1_local2 then
			f1_local2 = LUI.roots[f1_arg1.rootName]
		end
		f1_local0, f1_local1 = f1_local2:pixelsToUnits(f1_local0, f1_local1)
		if f1_local0 ~= nil and f1_local1 ~= nil then
			local f1_local3 = f1_arg0.size / 2
			f1_arg0:beginAnimation("default")
			f1_arg0:setLeftRight(true, false, f1_local0 - f1_local3, f1_local0 + f1_local3)
			f1_arg0:setTopBottom(true, false, f1_local1 - f1_local3, f1_local1 + f1_local3)
		end
	end
	f1_arg0:dispatchEventToChildren(f1_arg1)
end
function LUI.UIMouseCursor.new(f2_arg0)
	local f2_local0 = LUI.UIImage.new(f2_arg0)
	f2_local0:setPriority(LUI.UIMouseCursor.priority)
	f2_local0:registerEventHandler("mousemove", f0_local0_e_r_r_a_R_k_z)
	if CoD.isWIIU then
		f2_local0:registerEventHandler("touchpad_move", f0_local0_e_r_r_a_R_k_z)
		f2_local0.size = 128
	else
		f2_local0.size = 64
	end
	return f2_local0
end
