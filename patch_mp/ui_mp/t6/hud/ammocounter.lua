CoD.AmmoCounter = {}
CoD.AmmoCounter.TextHeight = 28
CoD.AmmoCounter.LowAmmoFadeTime = 500
CoD.AmmoCounter.PulseDuration = 500
function CoD.AmmoCounter.new(f1_arg0)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0:registerAnimationState("hide", {
		alphaMultiplier = 0
	})
	f1_local0:registerAnimationState("show", {
		alphaMultiplier = 1
	})
	f1_local0:animateToState("hide")
	local f1_local1 = 36
	local f1_local2 = 40
	local f1_local3 = LUI.UIElement.new({
		left = -90,
		top = f1_local1,
		right = 10,
		bottom = f1_local1 + f1_local2,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false
	})
	f1_local0:addElement(f1_local3)
	local f1_local4 = CoD.AmmoCounter.TextHeight
	f1_local0.ammoLabel = LUI.UIText.new({
		left = -1,
		top = -4,
		right = 0,
		bottom = 4,
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 1
	})
	f1_local0.ammoLabel:setFont(CoD.fonts.Big)
	f1_local0.ammoLabel:registerAnimationState("pulse_low", {
		alpha = 1
	})
	f1_local0.ammoLabel:registerAnimationState("pulse_high", {
		alpha = 0.5
	})
	f1_local0.ammoLabel:registerEventHandler("transition_complete_pulse_high", CoD.AmmoCounter.Ammo_PulseHigh)
	f1_local0.ammoLabel:registerEventHandler("transition_complete_pulse_low", CoD.AmmoCounter.Ammo_PulseLow)
	f1_local3:addElement(f1_local0.ammoLabel)
	f1_local0:registerEventHandler("hud_update_refresh", CoD.AmmoCounter.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_weapon", CoD.AmmoCounter.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_ammo", CoD.AmmoCounter.UpdateAmmo)
	return f1_local0
end
function CoD.AmmoCounter:UpdateAmmo(f2_arg1)
	local f2_local0 = f2_arg1.ammoInClip .. "/" .. f2_arg1.ammoStock
	if f2_arg1.ammoInDWClip then
		f2_local0 = f2_arg1.ammoInDWClip .. " | " .. f2_local0
	end
	self.ammoLabel:setText(f2_local0)
	if f2_arg1.lowClip and self.lowAmmo ~= true then
		self.lowAmmo = true
		if CoD.isZombie == true then
			self.ammoLabel:animateToState("pulse_high", CoD.AmmoCounter.LowAmmoFadeTime)
		end
	elseif f2_arg1.lowClip ~= true and self.lowAmmo == true then
		self.lowAmmo = nil
		if CoD.isZombie == true then
			self.ammoLabel:animateToState("default", CoD.AmmoCounter.LowAmmoFadeTime)
		end
	end
end
function CoD.AmmoCounter.ShouldHideAmmoCounter(f3_arg0, f3_arg1)
	if f3_arg0.weapon ~= nil then
		if Engine.IsWeaponType(f3_arg0.weapon, "melee") then
			return true
		elseif CoD.isZombie == true and (f3_arg1.inventorytype == 1 or f3_arg1.inventorytype == 2) then
			return true
		elseif CoD.isZombie == true and (Engine.IsWeaponType(f3_arg0.weapon, "gas") or Engine.IsOverheatWeapon(f3_arg0.weapon)) then
			return true
		end
	end
	return false
end
function CoD.AmmoCounter.UpdateVisibility(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg1.controller
	if f4_arg1.weapon ~= nil then
		f4_arg0.weapon = f4_arg1.weapon
	end
	if CoD.AmmoCounter.ShouldHideAmmoCounter(f4_arg0, f4_arg1) then
		if f4_arg0.visible == true then
			f4_arg0:animateToState("hide")
			f4_arg0.visible = nil
		end
		f4_arg0:dispatchEventToChildren(f4_arg1)
	elseif f4_arg0.visible ~= true then
		f4_arg0:animateToState("show")
		f4_arg0.visible = true
	end
end
function CoD.AmmoCounter.Ammo_PulseHigh(f5_arg0, f5_arg1)
	if f5_arg1.interrupted ~= true then
		f5_arg0:animateToState("pulse_low", CoD.AmmoCounter.LowAmmoFadeTime, true, false)
	end
end
function CoD.AmmoCounter.Ammo_PulseLow(f6_arg0, f6_arg1)
	if f6_arg1.interrupted ~= true then
		f6_arg0:animateToState("pulse_high", CoD.AmmoCounter.LowAmmoFadeTime, false, true)
	end
end
