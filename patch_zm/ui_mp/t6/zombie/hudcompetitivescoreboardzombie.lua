CoD.CompetitiveScoreboard = {}
CoD.CompetitiveScoreboard.RowWidth = 150
CoD.CompetitiveScoreboard.RowHeight = 30
CoD.CompetitiveScoreboard.FloatingLosePointsColor = {
	r = 0.21,
	g = 0,
	b = 0
}
CoD.CompetitiveScoreboard.IsDLC2Map = CoD.Zombie.IsDLCMap(CoD.Zombie.DLC2Maps)
CoD.CompetitiveScoreboard.IsDLC3Map = CoD.Zombie.IsDLCMap(CoD.Zombie.DLC3Maps)
CoD.CompetitiveScoreboard.IsDLC4Map = CoD.Zombie.IsDLCMap(CoD.Zombie.DLC4Maps)
CoD.CompetitiveScoreboard.LeftOffset = 0
if CoD.CompetitiveScoreboard.IsDLC2Map == true then
	CoD.CompetitiveScoreboard.Bottom = -145
elseif CoD.CompetitiveScoreboard.IsDLC3Map == true then
	CoD.CompetitiveScoreboard.Bottom = -145
	CoD.CompetitiveScoreboard.FloatingLosePointsColor = CoD.red
elseif CoD.CompetitiveScoreboard.IsDLC4Map == true then
	CoD.CompetitiveScoreboard.Bottom = -105
	CoD.CompetitiveScoreboard.LeftOffset = CoD.CompetitiveScoreboard.RowHeight
else
	CoD.CompetitiveScoreboard.Bottom = -90
end
if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZGRIEF then
	CoD.CompetitiveScoreboard.TeamPlayerCount = 8
else
	CoD.CompetitiveScoreboard.TeamPlayerCount = 4
end
CoD.CompetitiveScoreboard.CHARACTER_NAME_ONSCREEN_DURATION = 15000
CoD.CompetitiveScoreboard.CHARACTER_NAME_FADE_OUT_DURATION = 1000
CoD.CompetitiveScoreboard.ClientFieldMaxValue = 20
CoD.CompetitiveScoreboard.ClientFieldCount = 7
CoD.CompetitiveScoreboard.ClientFields = {}
CoD.CompetitiveScoreboard.ClientFields.score_cf_damage = {
	min = 0,
	max = 7,
	scoreScale = 10
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_death_normal = {
	min = 0,
	max = 3,
	scoreScale = 50
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_death_torso = {
	min = 0,
	max = 3,
	scoreScale = 60
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_death_neck = {
	min = 0,
	max = 3,
	scoreScale = 70
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_death_head = {
	min = 0,
	max = 3,
	scoreScale = 100
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_death_melee = {
	min = 0,
	max = 3,
	scoreScale = 130
}
CoD.CompetitiveScoreboard.ClientFields.score_cf_double_points_active = {
	min = 0,
	max = 1,
	scoreScale = 2
}
CoD.CompetitiveScoreboard.DoublePointsActive_ClientFieldName = "score_cf_double_points_active"
CoD.CompetitiveScoreboard.FlyingDurationMin = 800
CoD.CompetitiveScoreboard.FlyingDurationMax = 1000
CoD.CompetitiveScoreboard.FlyingLeftOffSetMin = 100
CoD.CompetitiveScoreboard.FlyingLeftOffSetMax = 120
CoD.CompetitiveScoreboard.FlyingTopOffSetMin = 0
CoD.CompetitiveScoreboard.FlyingTopOffSetMax = 100
CoD.CompetitiveScoreboard.NavCard_ClientFieldName = "navcard_held"
CoD.CompetitiveScoreboard.NavCardsCount = 3
CoD.CompetitiveScoreboard.NavCards = {}
CoD.CompetitiveScoreboard.NavCards[1] = RegisterMaterial("zm_hud_icon_sq_keycard")
CoD.CompetitiveScoreboard.NavCards[2] = RegisterMaterial("zm_hud_icon_sq_keycard_2")
CoD.CompetitiveScoreboard.NavCards[3] = RegisterMaterial("zm_hud_icon_sq_keycard_buried")
CoD.CompetitiveScoreboard.NEED_SHOVEL = 0
CoD.CompetitiveScoreboard.HAVE_SHOVEL = 1
CoD.CompetitiveScoreboard.HAVE_UG_SHOVEL = 2
CoD.CompetitiveScoreboard.NEED_HELMET = 0
CoD.CompetitiveScoreboard.HAVE_HELMET = 1
if CoD.CompetitiveScoreboard.IsDLC2Map == true then
	CoD.CompetitiveScoreboard.CharacterNames = {}
	CoD.CompetitiveScoreboard.CharacterNames[1] = {
		name = "Finn",
		modelName = "c_zom_player_oleary_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[2] = {
		name = "Sal",
		modelName = "c_zom_player_deluca_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[3] = {
		name = "Billy",
		modelName = "c_zom_player_handsome_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[4] = {
		name = "Weasel",
		modelName = "c_zom_player_arlington_fb"
	}
elseif CoD.CompetitiveScoreboard.IsDLC3Map == true then
	CoD.CompetitiveScoreboard.CharacterNames = {}
	CoD.CompetitiveScoreboard.CharacterNames[1] = {
		name = "Misty",
		modelName = "c_zom_player_farmgirl_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[2] = {
		name = "Marlton",
		modelName = "c_zom_player_engineer_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[3] = {
		name = "Stuhlinger",
		modelName = "c_zom_player_reporter_dam_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[4] = {
		name = "Russman",
		modelName = "c_zom_player_oldman_fb"
	}
elseif CoD.CompetitiveScoreboard.IsDLC4Map == true then
	CoD.CompetitiveScoreboard.CharacterNames = {}
	CoD.CompetitiveScoreboard.CharacterNames[1] = {
		name = "Richtofen",
		modelName = "c_zom_tomb_richtofen_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[2] = {
		name = "Takeo",
		modelName = "c_zom_tomb_takeo_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[3] = {
		name = "Nikolai",
		modelName = "c_zom_tomb_nikolai_fb"
	}
	CoD.CompetitiveScoreboard.CharacterNames[4] = {
		name = "Dempsey",
		modelName = "c_zom_tomb_dempsey_fb"
	}
end
LUI.createMenu.CompetitiveScoreboard = function (f1_arg0)
	local f1_local0 = CoD.Menu.NewSafeAreaFromState("CompetitiveScoreboard", f1_arg0)
	f1_local0:setOwner(f1_arg0)
	f1_local0.scaleContainer = CoD.SplitscreenScaler.new(nil, CoD.Zombie.SplitscreenMultiplier)
	f1_local0.scaleContainer:setLeftRight(false, true, 0, 0)
	f1_local0.scaleContainer:setTopBottom(false, true, 0, 0)
	f1_local0:addElement(f1_local0.scaleContainer)
	if CoD.CompetitiveScoreboard.BackGroundMaterial == nil then
		CoD.CompetitiveScoreboard.BackGroundMaterial = RegisterMaterial("scorebar_zom_1")
	end
	local f1_local1 = "Default"
	local f1_local2 = CoD.textSize[f1_local1]
	f1_local0.Scores = {}
	for f1_local6 = 1, CoD.CompetitiveScoreboard.TeamPlayerCount do
		local f1_local7 = CoD.CompetitiveScoreboard.Bottom - CoD.CompetitiveScoreboard.RowHeight * f1_local6
		local f1_local8 = LUI.UIElement.new()
		f1_local8:setLeftRight(false, true, -CoD.CompetitiveScoreboard.RowWidth, 0)
		f1_local8:setTopBottom(false, true, f1_local7 - CoD.CompetitiveScoreboard.RowHeight, f1_local7)
		f1_local8:setAlpha(0)
		f1_local8.scoreBg = LUI.UIImage.new()
		f1_local8.scoreBg:setLeftRight(true, true, 0, 0)
		f1_local8.scoreBg:setTopBottom(true, true, 0, 0)
		f1_local8.scoreBg:setRGB(0.21, 0, 0)
		f1_local8.scoreBg:setImage(CoD.CompetitiveScoreboard.BackGroundMaterial)
		f1_local8:addElement(f1_local8.scoreBg)
		if CoD.Zombie.IsCharacterNameDisplayMap() == true then
			f1_local8.characterName = LUI.UIText.new()
			f1_local8.characterName:setLeftRight(false, true, -CoD.CompetitiveScoreboard.RowWidth * 2, -CoD.CompetitiveScoreboard.RowWidth - 10)
			f1_local8.characterName:setTopBottom(false, false, -f1_local2 / 2, f1_local2 / 2)
			f1_local8.characterName:setFont(CoD.fonts[f1_local1])
			f1_local8.characterName:setAlignment(LUI.Alignment.Right)
			if CoD.CompetitiveScoreboard.IsDLC3Map == true then
				f1_local8.characterName:registerEventHandler("character_name_fade_out", CoD.CompetitiveScoreboard.FadeoutCharacterName)
			end
			f1_local8:addElement(f1_local8.characterName)
		end
		f1_local8.scoreText = LUI.UIText.new()
		f1_local8.scoreText:setLeftRight(true, false, 10, CoD.CompetitiveScoreboard.RowWidth)
		f1_local8.scoreText:setTopBottom(true, true, 0, 0)
		f1_local8:addElement(f1_local8.scoreText)
		f1_local8.floatingScoreTexts = {}
		for f1_local12 = 1, CoD.CompetitiveScoreboard.ClientFieldMaxValue do
			local f1_local13 = LUI.UIText.new()
			f1_local13:setLeftRight(true, false, -30, -30 + CoD.CompetitiveScoreboard.RowWidth)
			f1_local13:setTopBottom(true, false, 0, CoD.CompetitiveScoreboard.RowHeight)
			f1_local13:setAlpha(0)
			f1_local13.isUsed = false
			f1_local13:registerEventHandler("transition_complete_flying_out", CoD.CompetitiveScoreboard.FloatingTextFlyingFinish)
			f1_local8:addElement(f1_local13)
			f1_local8.floatingScoreTexts[f1_local12] = f1_local13
		end
		if CoD.CompetitiveScoreboard.IsDLC4Map == true then
			CoD.CompetitiveScoreboard.ShovelStates = {
				0,
				0,
				0,
				0
			}
			CoD.CompetitiveScoreboard.HelmetStates = {
				0,
				0,
				0,
				0
			}
			local f1_local9 = CoD.CompetitiveScoreboard.RowHeight
			f1_local8.shovelIcon = LUI.UIImage.new()
			f1_local8.shovelIcon:setLeftRight(false, true, -f1_local9, 0)
			f1_local8.shovelIcon:setTopBottom(false, false, -CoD.CompetitiveScoreboard.RowHeight * 0.5, CoD.CompetitiveScoreboard.RowHeight * 0.5)
			f1_local8.shovelIcon:setAlpha(0)
			f1_local8:addElement(f1_local8.shovelIcon)
			f1_local8.shovelIcon.itemState = CoD.CompetitiveScoreboard.NEED_SHOVEL
			f1_local8.helmetIcon = LUI.UIImage.new()
			f1_local8.helmetIcon:setLeftRight(false, true, 0, f1_local9)
			f1_local8.helmetIcon:setTopBottom(false, false, -CoD.CompetitiveScoreboard.RowHeight * 0.5, CoD.CompetitiveScoreboard.RowHeight * 0.5)
			f1_local8.helmetIcon:setAlpha(0)
			f1_local8:addElement(f1_local8.helmetIcon)
			f1_local8.helmetIcon.itemState = CoD.CompetitiveScoreboard.NEED_HELMET
		end
		f1_local8.navCardIcons = {}
		for f1_local12 = 1, CoD.CompetitiveScoreboard.NavCardsCount do
			local f1_local13 = LUI.UIImage.new()
			f1_local13:setLeftRight(false, true, -CoD.CompetitiveScoreboard.RowHeight, 0)
			f1_local13:setTopBottom(false, false, -CoD.CompetitiveScoreboard.RowHeight * 0.5, CoD.CompetitiveScoreboard.RowHeight * 0.5)
			f1_local13:setAlpha(0)
			f1_local8:addElement(f1_local13)
			f1_local8.navCardIcons[f1_local12] = f1_local13
		end
		f1_local8.preScore = 0
		f1_local8.currentScore = 0
		f1_local8.doublePointsActive = 1
		f1_local8.currentClientFieldScore = 0
		f1_local8.currentUsedFloatingScoreTextNum = 0
		f1_local0.Scores[f1_local6] = f1_local8
		f1_local0.scaleContainer:addElement(f1_local8)
	end
	for f1_local6, f1_local7 in pairs(CoD.CompetitiveScoreboard.ClientFields) do
		f1_local0:registerEventHandler(f1_local6, CoD.CompetitiveScoreboard.Update_ClientFields_FlyingScore)
	end
	if CoD.CompetitiveScoreboard.IsDLC4Map == true then
		CoD.CompetitiveScoreboard.ShovelMaterial = RegisterMaterial("zom_hud_craftable_tank_shovel")
		CoD.CompetitiveScoreboard.ShovelGoldMaterial = RegisterMaterial("zom_hud_shovel_gold")
		CoD.CompetitiveScoreboard.HardHatMaterial = RegisterMaterial("zom_hud_helmet_gold")
		for f1_local6 = 1, 4 do
			f1_local0:registerEventHandler("shovel_player" .. f1_local6, CoD.CompetitiveScoreboard.Update_ClientField_Shovel)
			f1_local0:registerEventHandler("helmet_player" .. f1_local6, CoD.CompetitiveScoreboard.Update_ClientField_Helmet)
		end
	else
		f1_local0:registerEventHandler(CoD.CompetitiveScoreboard.NavCard_ClientFieldName, CoD.CompetitiveScoreboard.Update_ClientField_NavCards)
	end
	f1_local0:registerEventHandler("hud_update_competitive_scoreboard", CoD.CompetitiveScoreboard.Update)
	f1_local0:registerEventHandler("hud_update_refresh", CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_HUD_VISIBLE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_PLAYER_IN_AFTERLIFE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_EMP_ACTIVE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_CAMERA_MODE_MOVIECAM, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_ALL_GAME_HUD_HIDDEN, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_VEHICLE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_GUIDED_MISSILE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_REMOTE_KILLSTREAK_STATIC, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_AMMO_COUNTER_HIDE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_FLASH_BANGED, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_SPECTATING_CLIENT, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_SCOREBOARD_OPEN, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_PLAYER_DEAD, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_SCOPED, CoD.CompetitiveScoreboard.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_team_change", CoD.CompetitiveScoreboard.UpdateTeamChange)
	f1_local0.visible = true
	return f1_local0
end
function CoD.CompetitiveScoreboard.CompetitiveScoreShow(f2_arg0, f2_arg1, f2_arg2)
	if not f2_arg2 then
		f2_arg2 = 0
	end
	local f2_local0 = CoD.CompetitiveScoreboard.Bottom - CoD.CompetitiveScoreboard.RowHeight * f2_arg1
	local f2_local1 = CoD.CompetitiveScoreboard.LeftOffset
	f2_arg0:beginAnimation("show", f2_arg2)
	f2_arg0:setLeftRight(false, true, -CoD.CompetitiveScoreboard.RowWidth - f2_local1, -f2_local1)
	f2_arg0:setTopBottom(false, true, f2_local0 - CoD.CompetitiveScoreboard.RowHeight + 3, f2_local0 - 3)
	f2_arg0:setAlpha(1)
end
function CoD.CompetitiveScoreboard.CompetitiveScoreShowSelf(f3_arg0, f3_arg1, f3_arg2)
	if not f3_arg2 then
		f3_arg2 = 0
	end
	local f3_local0 = CoD.CompetitiveScoreboard.Bottom - CoD.CompetitiveScoreboard.RowHeight * f3_arg1
	local f3_local1 = CoD.CompetitiveScoreboard.LeftOffset
	f3_arg0:beginAnimation("showself", f3_arg2)
	f3_arg0:setLeftRight(false, true, -CoD.CompetitiveScoreboard.RowWidth - f3_local1 - 8, -f3_local1)
	f3_arg0:setTopBottom(false, true, f3_local0 - CoD.CompetitiveScoreboard.RowHeight - 5, f3_local0 + 5)
	f3_arg0:setAlpha(1)
end
function CoD.CompetitiveScoreboard.CompetitiveScoreHide(f4_arg0, f4_arg1)
	if not f4_arg1 then
		f4_arg1 = 0
	end
	f4_arg0:beginAnimation("hide", f4_arg1)
	f4_arg0:setAlpha(0)
end
function CoD.CompetitiveScoreboard.CompetitiveScoreTextShowPlayerColor(f5_arg0, f5_arg1, f5_arg2)
	if not f5_arg2 then
		f5_arg2 = 0
	end
	f5_arg0:beginAnimation("showplayercolor", f5_arg2)
	f5_arg0:setRGB(CoD.Zombie.PlayerColors[f5_arg1].r, CoD.Zombie.PlayerColors[f5_arg1].g, CoD.Zombie.PlayerColors[f5_arg1].b)
end
function CoD.CompetitiveScoreboard.UpdateVisibility(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.controller
	if UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_HUD_VISIBLE) == 1 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IS_PLAYER_IN_AFTERLIFE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_EMP_ACTIVE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_DEMO_CAMERA_MODE_MOVIECAM) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_DEMO_ALL_GAME_HUD_HIDDEN) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IN_VEHICLE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IN_GUIDED_MISSILE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IN_REMOTE_KILLSTREAK_STATIC) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_AMMO_COUNTER_HIDE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IS_FLASH_BANGED) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_UI_ACTIVE) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_SCOREBOARD_OPEN) == 0 and UIExpression.IsVisibilityBitSet(f6_local0, CoD.BIT_IS_SCOPED) == 0 and (not CoD.IsShoutcaster(f6_local0) or CoD.IsShoutcasterProfileVariableTrue(f6_local0, "shoutcaster_scorestreaks") and Engine.IsSpectatingActiveClient(f6_local0)) and CoD.FSM_VISIBILITY(f6_local0) == 0 then
		if f6_arg0.visible ~= true then
			f6_arg0:setAlpha(1)
			f6_arg0.m_inputDisabled = nil
			f6_arg0.visible = true
		end
	elseif f6_arg0.visible == true then
		f6_arg0:setAlpha(0)
		f6_arg0.m_inputDisabled = true
		f6_arg0.visible = nil
	end
	f6_arg0:dispatchEventToChildren(f6_arg1)
end
function CoD.CompetitiveScoreboard.UpdateTeamChange(f7_arg0, f7_arg1)
	if Dvar.ui_gametype:get() == CoD.Zombie.GAMETYPE_ZCLEANSED then
		if f7_arg1.team == CoD.TEAM_AXIS then
			if f7_arg0.visible == true then
				f7_arg0:setAlpha(0)
				f7_arg0.m_inputDisabled = true
				f7_arg0.visible = false
			end
		elseif f7_arg0.visible ~= true then
			f7_arg0:setAlpha(1)
			f7_arg0.m_inputDisabled = nil
			f7_arg0.visible = true
		end
	end
end
function CoD.CompetitiveScoreboard.CopyPreNavCardAndShow(f8_arg0, f8_arg1, f8_arg2)
	local f8_local0
	local f8_local1 = false
	for f8_local5 = 1, CoD.CompetitiveScoreboard.TeamPlayerCount do
		f8_local0 = f8_arg0.Scores[f8_local5]
		if f8_local0.clientNum == f8_arg2 then
			f8_local1 = true
			for f8_local9 = 1, CoD.CompetitiveScoreboard.NavCardsCount do
				if f8_local0.navCardIcons[f8_local9].material ~= nil then
					f8_arg1.navCardIcons[f8_local9].material = f8_local0.navCardIcons[f8_local9].material
					f8_arg1.navCardIcons[f8_local9]:setImage(f8_local0.navCardIcons[f8_local9].material)
					f8_arg1.navCardIcons[f8_local9]:setAlpha(1)
				else
					f8_arg1.navCardIcons[f8_local9]:setAlpha(0)
				end
			end
		end
	end
end
function CoD.CompetitiveScoreboard.UpdateItemDisplay(f9_arg0, f9_arg1, f9_arg2)
	if f9_arg1.clientNum then
		local f9_local0 = f9_arg1.clientNum + 1
		local f9_local1 = CoD.CompetitiveScoreboard.ShovelStates[f9_local0]
		local f9_local2 = CoD.CompetitiveScoreboard.HelmetStates[f9_local0]
		if f9_arg1.shovelIcon then
			if f9_local1 == CoD.CompetitiveScoreboard.HAVE_SHOVEL then
				f9_arg1.shovelIcon:setImage(CoD.CompetitiveScoreboard.ShovelMaterial)
				f9_arg1.shovelIcon:setAlpha(1)
				f9_arg1.shovelIcon.material = CoD.CompetitiveScoreboard.ShovelMaterial
			elseif f9_local1 == CoD.CompetitiveScoreboard.HAVE_UG_SHOVEL then
				f9_arg1.shovelIcon:setImage(CoD.CompetitiveScoreboard.ShovelGoldMaterial)
				f9_arg1.shovelIcon:setAlpha(1)
				f9_arg1.shovelIcon.material = CoD.CompetitiveScoreboard.ShovelGoldMaterial
			else
				f9_arg1.shovelIcon:setAlpha(0)
				f9_arg1.shovelIcon.material = nil
			end
		end
		if f9_arg1.helmetIcon then
			if f9_local2 == CoD.CompetitiveScoreboard.HAVE_HELMET then
				f9_arg1.helmetIcon:setImage(CoD.CompetitiveScoreboard.HardHatMaterial)
				f9_arg1.helmetIcon:setAlpha(1)
				f9_arg1.helmetIcon.material = CoD.CompetitiveScoreboard.HardHatMaterial
			else
				f9_arg1.helmetIcon:setAlpha(0)
				f9_arg1.helmetIcon.material = nil
			end
		end
	end
end
function CoD.CompetitiveScoreboard.Update(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg1.competitivescores
	local f10_local1 = #f10_local0
	local f10_local2 = 1
	local f10_local3
	if f10_local1 <= #f10_arg0.Scores then
		for f10_local7, f10_local8 in pairs(f10_local0) do
			f10_local2 = f10_local1 - f10_local7 + 1
			f10_local3 = f10_arg0.Scores[f10_local2]
			f10_local3.scoreText:setText(f10_local8.score)
			if CoD.CompetitiveScoreboard.IsDLC4Map ~= true then
				CoD.CompetitiveScoreboard.CopyPreNavCardAndShow(f10_arg0, f10_local3, f10_local8.clientNum)
			end
			local f10_local9 = f10_local3.clientNum ~= f10_local8.clientNum
			f10_local3.preScore = f10_arg0.Scores[f10_local2].currentScore
			f10_local3.currentScore = f10_local8.score
			f10_local3.clientNum = f10_local8.clientNum
			local f10_local10 = f10_local3.currentScore - f10_local3.preScore - f10_local3.currentClientFieldScore
			if f10_local10 ~= 0 and f10_arg1.bWasDemoJump == false and f10_local9 == false then
				CoD.CompetitiveScoreboard.FloatingScoreStart(f10_local3, f10_local10)
			end
			f10_local3.currentClientFieldScore = 0
			if CoD.CompetitiveScoreboard.IsDLC4Map == true then
				CoD.CompetitiveScoreboard.UpdateItemDisplay(f10_arg0, f10_arg0.Scores[f10_local2], f10_local7)
			end
			if f10_local7 == f10_arg1.selfindex then
				CoD.CompetitiveScoreboard.CompetitiveScoreShowSelf(f10_arg0.Scores[f10_local2], f10_local2, 0)
				f10_arg0.Scores[f10_local2].scoreBg:setAlpha(1)
				if CoD.Zombie.IsCharacterNameDisplayMap() == true then
					CoD.CompetitiveScoreboard.UpdateCharacterName(f10_arg0, f10_arg1.modelName, f10_arg0.Scores[f10_local2], f10_local7)
					CoD.CompetitiveScoreboard.CompetitiveScoreTextShowPlayerColor(f10_arg0.Scores[f10_local2].characterName, f10_local7, 0)
				end
			else
				CoD.CompetitiveScoreboard.CompetitiveScoreShow(f10_arg0.Scores[f10_local2], f10_local2, 0)
				f10_arg0.Scores[f10_local2].scoreBg:setAlpha(0)
				if CoD.Zombie.IsCharacterNameDisplayMap() == true then
					CoD.CompetitiveScoreboard.ClearCharacterName(f10_arg0.Scores[f10_local2])
				end
			end
			CoD.CompetitiveScoreboard.CompetitiveScoreTextShowPlayerColor(f10_arg0.Scores[f10_local2].scoreText, f10_local7, 0)
		end
		if f10_arg0.currentCompetitiveScoreNum ~= nil and f10_local1 < f10_arg0.currentCompetitiveScoreNum then
			for f10_local7 = f10_local1 + 1, f10_arg0.currentCompetitiveScoreNum do
				CoD.CompetitiveScoreboard.CompetitiveScoreHide(f10_arg0.Scores[f10_local7], 0)
				f10_arg0.Scores[f10_local7].preScore = 0
				f10_arg0.Scores[f10_local7].currentScore = 0
				f10_arg0.Scores[f10_local7].clientNum = nil
				for f10_local11 = 1, CoD.CompetitiveScoreboard.NavCardsCount do
					f10_arg0.Scores[f10_local7].navCardIcons[f10_local11].material = nil
					f10_arg0.Scores[f10_local7].navCardIcons[f10_local11]:setAlpha(0)
				end
				if f10_arg0.Scores[f10_local7].shovelIcon then
					f10_arg0.Scores[f10_local7].shovelIcon.material = nil
					f10_arg0.Scores[f10_local7].shovelIcon:setAlpha(0)
					f10_arg0.Scores[f10_local7].shovelIcon.itemState = CoD.CompetitiveScoreboard.NEED_SHOVEL
				end
				if f10_arg0.Scores[f10_local7].helmetIcon then
					f10_arg0.Scores[f10_local7].helmetIcon.material = nil
					f10_arg0.Scores[f10_local7].helmetIcon:setAlpha(0)
					f10_arg0.Scores[f10_local7].helmetIcon.itemState = CoD.CompetitiveScoreboard.NEED_HELMET
				end
			end
		end
		f10_arg0.currentCompetitiveScoreNum = f10_local1
	else
	end
end
function CoD.CompetitiveScoreboard.Update_ClientFields_FlyingScore(f11_arg0, f11_arg1)
	local f11_local0
	for f11_local4 = 1, CoD.CompetitiveScoreboard.TeamPlayerCount do
		if f11_arg0.Scores[f11_local4].clientNum == f11_arg1.entNum then
			f11_local0 = f11_arg0.Scores[f11_local4]
			break
		end
	end
	if not f11_local0 then
		return
	end
	if f11_arg1.name == CoD.CompetitiveScoreboard.DoublePointsActive_ClientFieldName then
		f11_local0.doublePointsActive = f11_arg1.newValue + 1
	else
		if f11_arg1.initialSnap == true or f11_arg1.newEnt == true or f11_arg1.wasDemoJump == true then
			return
		end
		local f11_local1
		if f11_arg1.newValue > f11_arg1.oldValue then
			f11_local1 = f11_arg1.newValue - f11_arg1.oldValue
		else
			f11_local1 = f11_arg1.newValue - f11_arg1.oldValue + CoD.CompetitiveScoreboard.ClientFields[f11_arg1.name].max + 1
		end
		local f11_local2 = CoD.CompetitiveScoreboard.GetScore(f11_arg0, f11_arg1.entNum)
		if f11_local2 ~= nil then
			local f11_local3 = CoD.CompetitiveScoreboard.ClientFields[f11_arg1.name].scoreScale * f11_local2.doublePointsActive
			for f11_local7 = 1, f11_local1 do
				CoD.CompetitiveScoreboard.FloatingScoreStart(f11_local2, f11_local3)
			end
			f11_local2.currentClientFieldScore = f11_local2.currentClientFieldScore + f11_local3 * f11_local1
		end
	end
end
function CoD.CompetitiveScoreboard.FloatingScoreStart(f12_arg0, f12_arg1)
	local f12_local0 = CoD.CompetitiveScoreboard.GetFloatingScoreText(f12_arg0)
	if f12_local0 ~= nil then
		f12_local0:setAlpha(1)
		local f12_local1
		if f12_arg1 > 0 then
			f12_local1 = "+" .. f12_arg1
			f12_local0:setRGB(0.9, 0.9, 0)
		else
			f12_local1 = f12_arg1
			f12_local0:setRGB(CoD.CompetitiveScoreboard.FloatingLosePointsColor.r, CoD.CompetitiveScoreboard.FloatingLosePointsColor.g, CoD.CompetitiveScoreboard.FloatingLosePointsColor.b)
		end
		f12_local0:setText(f12_local1)
		f12_local0.isUsed = true
		local f12_local2 = math.random(CoD.CompetitiveScoreboard.FlyingLeftOffSetMin, CoD.CompetitiveScoreboard.FlyingLeftOffSetMax)
		local f12_local3 = (CoD.CompetitiveScoreboard.FlyingTopOffSetMin + CoD.CompetitiveScoreboard.FlyingTopOffSetMax) * 0.5
		local f12_local4 = math.random(CoD.CompetitiveScoreboard.FlyingTopOffSetMin, CoD.CompetitiveScoreboard.FlyingTopOffSetMax) - f12_local3
		local f12_local5 = math.random(CoD.CompetitiveScoreboard.FlyingDurationMin, CoD.CompetitiveScoreboard.FlyingDurationMax)
		f12_local0:beginAnimation("flying_out", f12_local5)
		f12_local0:setAlpha(0)
		f12_local0:setLeftRight(true, false, -f12_local2, -f12_local2 + CoD.CompetitiveScoreboard.RowWidth)
		f12_local0:setTopBottom(true, false, f12_local4, f12_local4 + CoD.CompetitiveScoreboard.RowHeight)
	end
end
function CoD.CompetitiveScoreboard.GetScore(f13_arg0, f13_arg1)
	for f13_local3 = 1, CoD.CompetitiveScoreboard.TeamPlayerCount do
		if f13_arg0.Scores[f13_local3].clientNum == f13_arg1 then
			return f13_arg0.Scores[f13_local3]
		end
	end
	return nil
end
function CoD.CompetitiveScoreboard.GetFloatingScoreText(f14_arg0)
	for f14_local3 = 1, CoD.CompetitiveScoreboard.ClientFieldMaxValue do
		if f14_arg0.floatingScoreTexts[f14_local3].isUsed == false then
			return f14_arg0.floatingScoreTexts[f14_local3]
		end
	end
	return nil
end
function CoD.CompetitiveScoreboard.FloatingTextFlyingFinish(f15_arg0, f15_arg1)
	if f15_arg1.interrupted ~= true then
		f15_arg0.isUsed = false
		f15_arg0:setLeftRight(true, false, -30, -30 + CoD.CompetitiveScoreboard.RowWidth)
		f15_arg0:setTopBottom(true, false, 0, CoD.CompetitiveScoreboard.RowHeight)
	end
end
function CoD.CompetitiveScoreboard.Update_ClientField_NavCards(f16_arg0, f16_arg1)
	local f16_local0 = false
	local f16_local1
	local f16_local2 = CoD.CompetitiveScoreboard.GetScore(f16_arg0, f16_arg1.entNum)
	for f16_local6 = 1, CoD.CompetitiveScoreboard.NavCardsCount do
		f16_local1 = CoD.CompetitiveScoreboard.Bit(f16_local6)
		f16_local0 = CoD.CompetitiveScoreboard.HasBit(f16_arg1.newValue, f16_local1)
		if f16_local0 == true then
			if f16_local2 ~= nil then
				f16_local2.navCardIcons[f16_local6]:setImage(CoD.CompetitiveScoreboard.NavCards[f16_local6])
				f16_local2.navCardIcons[f16_local6]:setAlpha(1)
				f16_local2.navCardIcons[f16_local6].material = CoD.CompetitiveScoreboard.NavCards[f16_local6]
			end
		elseif f16_local2 ~= nil then
			f16_local2.navCardIcons[f16_local6]:setAlpha(0)
			f16_local2.navCardIcons[f16_local6].material = nil
		end
	end
end
function CoD.CompetitiveScoreboard.Update_ClientField_Shovel(f17_arg0, f17_arg1)
	local f17_local0 = f17_arg1.newValue
	local f17_local1 = string.len(f17_arg1.name)
	local f17_local2 = tonumber(string.sub(f17_arg1.name, f17_local1)) - 1
	local f17_local3 = CoD.CompetitiveScoreboard.GetScore(f17_arg0, f17_local2)
	CoD.CompetitiveScoreboard.ShovelStates[f17_local2 + 1] = f17_local0
	if not f17_local3 then
		return
	end
	if f17_local3.shovelIcon then
		if f17_local0 == CoD.CompetitiveScoreboard.HAVE_SHOVEL then
			f17_local3.shovelIcon:setImage(CoD.CompetitiveScoreboard.ShovelMaterial)
			f17_local3.shovelIcon:setAlpha(1)
			f17_local3.shovelIcon.material = CoD.CompetitiveScoreboard.ShovelMaterial
			f17_local3.shovelIcon.itemState = CoD.CompetitiveScoreboard.HAVE_SHOVEL
		elseif f17_local0 == CoD.CompetitiveScoreboard.HAVE_UG_SHOVEL then
			f17_local3.shovelIcon:setImage(CoD.CompetitiveScoreboard.ShovelGoldMaterial)
			f17_local3.shovelIcon:setAlpha(1)
			f17_local3.shovelIcon.material = CoD.CompetitiveScoreboard.ShovelGoldMaterial
			f17_local3.shovelIcon.itemState = CoD.CompetitiveScoreboard.HAVE_UG_SHOVEL
		else
			f17_local3.shovelIcon.material = nil
			f17_local3.shovelIcon:setAlpha(0)
			f17_local3.shovelIcon.itemState = CoD.CompetitiveScoreboard.NEED_SHOVEL
		end
	end
end
function CoD.CompetitiveScoreboard.Update_ClientField_Helmet(f18_arg0, f18_arg1)
	local f18_local0 = f18_arg1.newValue
	local f18_local1 = string.len(f18_arg1.name)
	local f18_local2 = tonumber(string.sub(f18_arg1.name, f18_local1)) - 1
	local f18_local3 = CoD.CompetitiveScoreboard.GetScore(f18_arg0, f18_local2)
	CoD.CompetitiveScoreboard.HelmetStates[f18_local2 + 1] = f18_local0
	if not f18_local3 then
		return
	end
	if f18_local3.helmetIcon then
		if f18_local0 == CoD.CompetitiveScoreboard.HAVE_HELMET then
			f18_local3.helmetIcon:setImage(CoD.CompetitiveScoreboard.HardHatMaterial)
			f18_local3.helmetIcon:setAlpha(1)
			f18_local3.helmetIcon.material = CoD.CompetitiveScoreboard.HardHatMaterial
			f18_local3.helmetIcon.itemState = CoD.CompetitiveScoreboard.HAVE_HELMET
		else
			f18_local3.helmetIcon.material = nil
			f18_local3.helmetIcon:setAlpha(0)
			f18_local3.helmetIcon.itemState = CoD.CompetitiveScoreboard.NEED_HELMET
		end
	end
end
function CoD.CompetitiveScoreboard.Bit(f19_arg0)
	return 2 ^ (f19_arg0 - 1)
end
function CoD.CompetitiveScoreboard.HasBit(f20_arg0, f20_arg1)
	return f20_arg1 <= f20_arg0 % (f20_arg1 + f20_arg1)
end
function CoD.CompetitiveScoreboard.UpdateCharacterName(f21_arg0, f21_arg1, f21_arg2, f21_arg3)
	if not f21_arg1 and f21_arg2.characterName then
		f21_arg2.characterName:setText("")
		return
	end
	if UIExpression.IsVisibilityBitSet(controller, CoD.BIT_SPECTATING_CLIENT) == 1 then
		return
	end
	if f21_arg2.playerModelName ~= f21_arg1 then
		local f21_local0 = 0
		for f21_local4 = 1, #CoD.CompetitiveScoreboard.CharacterNames do
			if f21_arg1 == CoD.CompetitiveScoreboard.CharacterNames[f21_local4].modelName then
				f21_local0 = f21_local4
				break
			end
		end
		if f21_local0 > 0 and f21_arg2.characterName then
			f21_arg2.characterName:setText(CoD.CompetitiveScoreboard.CharacterNames[f21_local0].name)
			f21_arg2.playerModelName = f21_arg1
			if CoD.CompetitiveScoreboard.IsDLC3Map == true then
				f21_arg2.characterName.fadeOutTimer = LUI.UITimer.new(CoD.CompetitiveScoreboard.CHARACTER_NAME_ONSCREEN_DURATION, "character_name_fade_out", true, f21_arg0)
				f21_arg2.characterName:addElement(f21_arg2.characterName.fadeOutTimer)
			end
		end
	end
end
function CoD.CompetitiveScoreboard.FadeoutCharacterName(f22_arg0, f22_arg1)
	f22_arg0:beginAnimation("fade_out", CoD.CompetitiveScoreboard.CHARACTER_NAME_FADE_OUT_DURATION)
	f22_arg0:setAlpha(0)
end
function CoD.CompetitiveScoreboard.ClearCharacterName(f23_arg0)
	if f23_arg0.playerModelName then
		f23_arg0.playerModelName = nil
		f23_arg0.characterName:setText("")
	end
end
