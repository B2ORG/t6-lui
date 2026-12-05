if CoD.isZombie == false then
	CoD.CACImportValidate = {}
	function CoD.CACImportValidate.validate(f1_arg0, f1_arg1)
		local f1_local0 = true
		local f1_local1 = f1_arg1.controller
		local f1_local2 = Engine.GetCustomClassCount(f1_local1)
		if f1_local2 == nil then
			f1_local2 = 5
		end
		for f1_local6 = 0, f1_local2 - 1 do
			if CoD.CACImportValidate.checkDualWieldPistolWithAttachments(f1_local1, f1_local6) == true then
				f1_local0 = false
				break
			end
		end
		return f1_local0
	end
end
function CoD.CACImportValidate.checkDualWieldPistolWithAttachments(f2_arg0, f2_arg1)
	local f2_local0 = CoD.CACUtility.GetClassData(f2_arg0, f2_arg1)
	local f2_local1 = false
	if f2_local0.secondaryWeapon == nil then
		return false
	end
	if #f2_local0.secondaryAttachments < 2 then
		return false
	end
	local f2_local2 = CoD.GetClassItem(f2_arg0, f2_arg1, CoD.CACUtility.loadoutSlotNames.secondaryWeapon)
	local f2_local3 = UIExpression.GetItemGroup(nil, f2_local2)
	if f2_local3 ~= "weapon_pistol" then
		return false
	end
	for f2_local7, f2_local8 in ipairs(f2_local0.secondaryAttachments) do
		if f2_local8.name == "MPUI_DW" then
			f2_local1 = true
		end
	end
	return f2_local1
end
