CoD.MiniIdentity = {}
function CoD.MiniIdentity.New(f1_arg0, f1_arg1, f1_arg2, f1_arg3)
	local f1_local0 = LUI.UIElement.new(f1_arg1)
	f1_local0:setFont(CoD.fonts.Default)
	f1_local0:setupMiniIdentity(f1_arg2, f1_arg3)
	f1_local0:setFont(CoD.fonts.ExtraSmall)
	return f1_local0
end
function CoD.MiniIdentity.GetMiniIdentity(f2_arg0, f2_arg1)
	local f2_local0 = LUI.UIElement.new()
	if CoD.isMultiplayer and not CoD.isZombie then
		local f2_local1 = 0.25
		local f2_local2 = 250
		local f2_local3 = f2_local2 * f2_local1
		f2_local0:setLeftRight(false, true, -f2_local2, 0)
		f2_local0:setTopBottom(true, false, 0, 0 + f2_local3)
		f2_local0:setAlignment(LUI.Alignment.Left)
		local f2_local4
		if f2_arg1 then
			f2_local4 = f2_arg1
		else
			f2_local4 = UIExpression.GetXUID(f2_arg0)
		end
		if f2_local4 ~= nil and f2_local4 ~= "0" then
			f2_local0:setupMiniIdentity(f2_local4, false)
			f2_local0:setFont(CoD.fonts.ExtraSmall)
		end
	end
	return f2_local0
end
