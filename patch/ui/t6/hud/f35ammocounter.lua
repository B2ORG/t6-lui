require("T6.HUD.AmmoCounter")
require("T6.HUD.OffhandIcons")
CoD.F35AmmoCounter = {}
CoD.F35AmmoCounter.BracketWidth = CoD.AmmoCounter.BracketWidth
CoD.F35AmmoCounter.BracketHeight = CoD.AmmoCounter.BracketHeight
CoD.F35AmmoCounter.BracketMaterialName = CoD.AmmoCounter.BracketMaterialName
CoD.F35AmmoCounter.BracketLeftMaterialName = CoD.AmmoCounter.BracketLeftMaterialName
CoD.F35AmmoCounter.AmmoHexMaterial = CoD.AmmoCounter.AmmoHexMaterial
CoD.F35AmmoCounter.FullWidth = CoD.AmmoCounter.FullWidth
CoD.F35AmmoCounter.BracketAlpha = CoD.AmmoCounter.BracketAlpha
CoD.F35AmmoCounter.BracketColorValue = CoD.AmmoCounter.BracketColorValue
CoD.F35AmmoCounter.BracketOffset = CoD.AmmoCounter.BracketOffset
CoD.F35AmmoCounter.TextAlpha = CoD.AmmoCounter.TextAlpha
function CoD.F35AmmoCounter.new()
	local f1_local0 = -63
	local f1_local1 = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = true,
		left = f1_local0 - CoD.F35AmmoCounter.FullWidth,
		right = f1_local0,
		topAnchor = false,
		bottomAnchor = true,
		top = -CoD.F35AmmoCounter.BracketHeight - CoD.OffhandIcons.Size,
		bottom = 0
	})
	f1_local1.id = f1_local1.id .. ".F35AmmoCounter"
	local f1_local2 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = CoD.F35AmmoCounter.BracketHeight
	})
	f1_local1:addElement(f1_local2)
	f1_local1.ammoArea = f1_local2
	f1_local2.hexBg = LUI.UIImage.new()
	f1_local2.hexBg:setLeftRight(true, true, 0, 0)
	f1_local2.hexBg:setTopBottom(true, true, 0, 0)
	f1_local2.hexBg:setImage(RegisterMaterial(CoD.F35AmmoCounter.AmmoHexMaterial))
	f1_local2.hexBg:setRGB(0, 0, 0)
	f1_local2.hexBg.id = f1_local2.hexBg.id .. ".HexBg"
	f1_local2:addElement(f1_local2.hexBg)
	f1_local2.bracketContainer = LUI.UIElement.new()
	f1_local2.bracketContainer:setLeftRight(true, true, 0, 0)
	f1_local2.bracketContainer:setTopBottom(true, true, 0, 0)
	f1_local2:addElement(f1_local2.bracketContainer)
	f1_local2.leftBracket = LUI.UIImage.new()
	f1_local2.leftBracket:setLeftRight(true, false, -CoD.F35AmmoCounter.BracketOffset, -CoD.F35AmmoCounter.BracketOffset + CoD.F35AmmoCounter.BracketWidth)
	f1_local2.leftBracket:setTopBottom(false, false, -CoD.F35AmmoCounter.BracketHeight / 2, CoD.F35AmmoCounter.BracketHeight / 2)
	f1_local2.leftBracket:setImage(RegisterMaterial(CoD.F35AmmoCounter.BracketLeftMaterialName))
	f1_local2.leftBracket:setRGB(CoD.F35AmmoCounter.BracketColorValue, CoD.F35AmmoCounter.BracketColorValue, CoD.F35AmmoCounter.BracketColorValue)
	f1_local2.leftBracket:setAlpha(CoD.F35AmmoCounter.BracketAlpha)
	f1_local2.leftBracket.id = f1_local2.leftBracket.id .. ".LeftBracket"
	f1_local2.bracketContainer:addElement(f1_local2.leftBracket)
	f1_local2.rightBracket = LUI.UIImage.new()
	f1_local2.rightBracket:setLeftRight(false, true, CoD.F35AmmoCounter.BracketOffset - CoD.F35AmmoCounter.BracketWidth, CoD.F35AmmoCounter.BracketOffset)
	f1_local2.rightBracket:setTopBottom(false, false, -CoD.F35AmmoCounter.BracketHeight / 2, CoD.F35AmmoCounter.BracketHeight / 2)
	f1_local2.rightBracket:setImage(RegisterMaterial(CoD.F35AmmoCounter.BracketMaterialName))
	f1_local2.rightBracket:setRGB(CoD.F35AmmoCounter.BracketColorValue, CoD.F35AmmoCounter.BracketColorValue, CoD.F35AmmoCounter.BracketColorValue)
	f1_local2.rightBracket:setAlpha(CoD.F35AmmoCounter.BracketAlpha)
	f1_local2.rightBracket.id = f1_local2.rightBracket.id .. ".RightBracket"
	f1_local2.bracketContainer:addElement(f1_local2.rightBracket)
	local f1_local3 = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = -CoD.OffhandIcons.BracketOffset,
		right = -CoD.OffhandIcons.BracketOffset,
		topAnchor = false,
		bottomAnchor = true,
		top = -CoD.OffhandIcons.BracketHeight,
		bottom = 0
	})
	f1_local1:addElement(f1_local3)
	f1_local3.leftBracket = LUI.UIImage.new({
		leftAnchor = true,
		rightAnchor = false,
		left = -CoD.OffhandIcons.BracketOffset,
		right = -CoD.OffhandIcons.BracketOffset + CoD.OffhandIcons.Size,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.OffhandIcons.Size / 2,
		bottom = CoD.OffhandIcons.Size / 2,
		material = RegisterMaterial(CoD.OffhandIcons.BracketMaterialName),
		zRot = 180,
		red = CoD.OffhandIcons.BracketColorValue,
		green = CoD.OffhandIcons.BracketColorValue,
		blue = CoD.OffhandIcons.BracketColorValue,
		alpha = CoD.AmmoCounter.BracketAlpha
	})
	f1_local3:addElement(f1_local3.leftBracket)
	f1_local3.rightBracket = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = true,
		left = CoD.OffhandIcons.BracketOffset - CoD.OffhandIcons.Size,
		right = CoD.OffhandIcons.BracketOffset,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.OffhandIcons.Size / 2,
		bottom = CoD.OffhandIcons.Size / 2,
		material = RegisterMaterial(CoD.OffhandIcons.BracketMaterialName),
		red = CoD.OffhandIcons.BracketColorValue,
		green = CoD.OffhandIcons.BracketColorValue,
		blue = CoD.OffhandIcons.BracketColorValue,
		alpha = CoD.AmmoCounter.BracketAlpha
	})
	f1_local3:addElement(f1_local3.rightBracket)
	f1_local3.f35Text = LUI.UIText.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = -CoD.textSize.Default / 2,
		bottom = CoD.textSize.Default / 2,
		red = CoD.F35Hud.Blue.r,
		green = CoD.F35Hud.Blue.g,
		blue = CoD.F35Hud.Blue.b,
		alpha = 0
	})
	f1_local3:addElement(f1_local3.f35Text)
	f1_local3.f35Text:registerAnimationState("hide", {
		alpha = 0
	})
	f1_local3.f35Text:registerAnimationState("show", {
		alpha = CoD.F35Hud.Blue.a
	})
	f1_local3.f35Text:setText("RCKT")
	f1_local3.f35Text:animateToState("show", 500)
	f1_local2:registerEventHandler("hud_f35_death_blossom", CoD.F35AmmoCounter.DeathBlossom)
	f1_local2:registerEventHandler("hud_weapon_heat", CoD.F35AmmoCounter.HUDWeaponHeat)
	f1_local3:registerEventHandler("hud_missile_fire", CoD.F35AmmoCounter.HUDMissileFire)
	return f1_local1
end
function CoD.F35AmmoCounter.DeathBlossom(f2_arg0, f2_arg1)
	if not f2_arg0.deathBlossomText then
		f2_arg0.deathBlossomText = LUI.UIText.new({
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = false,
			top = -CoD.textSize.Default * 2,
			bottom = -CoD.textSize.Default,
			red = CoD.F35Hud.Blue.r,
			green = CoD.F35Hud.Blue.g,
			blue = CoD.F35Hud.Blue.b,
			alpha = CoD.F35Hud.Blue.a,
			alignment = LUI.Alignment.Center
		})
		f2_arg0:addElement(f2_arg0.deathBlossomText)
		f2_arg0.deathBlossomText:registerAnimationState("highlight1", {
			alpha = 1
		})
		f2_arg0.deathBlossomText:registerAnimationState("highlight2", {
			alpha = 0.5
		})
		f2_arg0.deathBlossomText:registerEventHandler("transition_complete_highlight1", function (f3_arg0, f3_arg1)
			if not f3_arg0.interrupted then
				f3_arg0:animateToState("highlight2", 500)
			end
		end)
		f2_arg0.deathBlossomText:registerEventHandler("transition_complete_highlight2", function (f4_arg0, f4_arg1)
			if not f4_arg0.interrupted then
				f4_arg0:animateToState("highlight1", 500)
			end
		end)
		f2_arg0.deathBlossomText:setText(Engine.Localize("LA_2_SKY_BUSTERS_ONLINE"))
		f2_arg0.deathBlossomText:animateToState("highlight1")
	end
end
function CoD.F35AmmoCounter.HUDWeaponHeat(f5_arg0, f5_arg1)
	local f5_local0 = 6
	local f5_local1 = 3
	if not f5_arg0.f35AmmoBoxes then
		f5_arg0.f35AmmoBoxes = {}
		local f5_local2 = 32
		local f5_local3 = 16
		local f5_local4 = 8
		local f5_local5 = -16
		local f5_local6 = -14
		local f5_local7 = RegisterMaterial("hud_f35_ammo")
		for f5_local11 = -(f5_local1 - 1) / 2, (f5_local1 - 1) / 2 do
			for f5_local15 = -(f5_local0 - 1) / 2, (f5_local0 - 1) / 2 do
				local f5_local16 = LUI.UIImage.new({
					leftAnchor = false,
					rightAnchor = false,
					left = f5_local5 + f5_local15 * f5_local3,
					right = f5_local5 + f5_local15 * f5_local3 + f5_local2,
					topAnchor = false,
					bottomAnchor = false,
					top = f5_local6 + f5_local11 * f5_local4,
					bottom = f5_local6 + f5_local11 * f5_local4 + f5_local2,
					alpha = 1,
					material = f5_local7
				})
				f5_arg0:addElement(f5_local16)
				f5_local16:registerAnimationState("hide", {
					alpha = 0
				})
				table.insert(f5_arg0.f35AmmoBoxes, f5_local16)
			end
		end
	end
	local f5_local2 = 0
	if f5_arg1.data then
		f5_local2 = f5_arg1.data[1]
	end
	local f5_local3 = math.floor(f5_local0 * f5_local1 * f5_local2 / 100) + 1
	for f5_local7, f5_local8 in ipairs(f5_arg0.f35AmmoBoxes) do
		if f5_local7 < f5_local3 then
			if f5_local8.hidden then
				f5_local8.hidden = nil
				f5_local8:animateToState("default")
			end
		elseif not f5_local8.hidden then
			f5_local8.hidden = true
			f5_local8:animateToState("hide")
		end
	end
end
function CoD.F35AmmoCounter.HUDMissileFire(f6_arg0, f6_arg1)
	if f6_arg0.f35Text then
		f6_arg0.f35Text:animateToState("hide")
		f6_arg0.f35Text:animateToState("show", 1000)
	end
end
