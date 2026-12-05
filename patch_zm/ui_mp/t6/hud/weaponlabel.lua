CoD.WeaponLabel = {}
CoD.WeaponLabel.TextHeight = 32
CoD.WeaponLabel.FadeTime = 2000
function CoD.WeaponLabel.new(f1_arg0)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	local f1_local1 = CoD.WeaponLabel.TextHeight
	f1_local0.weaponLabel = LUI.UIText.new({
		left = -1,
		top = -f1_local1 / 2,
		right = 0,
		bottom = f1_local1 / 2,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false,
		alphaMultiplier = 1
	})
	f1_local0.weaponLabel:setFont(CoD.fonts.Big)
	f1_local0.weaponLabel:registerAnimationState("fade_out", {
		alphaMultiplier = 0
	})
	f1_local0:addElement(f1_local0.weaponLabel)
	f1_local0:registerEventHandler("hud_update_weapon_select", CoD.WeaponLabel.UpdateWeapon)
	return f1_local0
end
function CoD.WeaponLabel:UpdateWeapon(f2_arg1)
	self.weaponLabel:animateToState("default")
	if CoD.isZombie == true then
		self.weaponLabel:setText(Engine.Localize(f2_arg1.weaponDisplayName))
	else
		self.weaponLabel:setText(UIExpression.ToUpper(nil, Engine.Localize(f2_arg1.weaponDisplayName)))
	end
	self.weaponLabel:animateToState("fade_out", CoD.WeaponLabel.FadeTime)
end
