require("T6.HUD.RTSFailedMenu")
require("T6.HUD.RTSTutorialMenu")
require("T6.HUD.RTSResultPopup")
CoD.RTS = {}
CoD.RTS.Blue = {
	0.7,
	0.85,
	1
}
CoD.RTS.DataTableIndexColumn = 0
CoD.RTS.DataTableImageColumn = 10
CoD.RTS.DataTableOrderButtonColumn = 15
CoD.RTS.TopBorderWidth = 512
CoD.RTS.TopBorderHeight = 64
CoD.RTS.TopBorderMaterialName = "hud_rts_border_top"
CoD.RTS.SquadMarkerWidth = 32
CoD.RTS.SquadMarkerHeight = 64
CoD.RTS.ReticleMaterialName = "hud_rts_reticle"
CoD.RTS.DistanceFontName = "ExtraSmall"
CoD.RTS.MinimumTimerSize = 170
CoD.RTS.TimerBracketWidth = 25
CoD.RTS.TimerBackingAlpha = 1
CoD.RTS.DistanceBlueColor = {}
CoD.RTS.DistanceBlueColor.r = 0.23
CoD.RTS.DistanceBlueColor.g = 0.55
CoD.RTS.DistanceBlueColor.b = 0.44
CoD.RTS.SquadMarkerDistanceTextVisible = 1
require("T6.HUD.RTSDockedSquad")
require("T6.HUD.RTSFriendlyAI")
require("T6.HUD.RTSPOI")
require("T6.HUD.InGamePopupMenu")
require("T6.Menus.AARUtility")
CoD.RTS.DockedSquadOrder = {
	DPAD_LEFT = 1,
	DPAD_UP = 2,
	DPAD_RIGHT = 3,
	DPAD_DOWN = 4,
	COUNT = 4
}
function CoD.RTS.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new()
	f1_local0:setLeftRight(true, true, 0, 0)
	f1_local0:setTopBottom(true, true, 0, 0)
	f1_local0:setAlpha(0)
	f1_local0:beginAnimation("show", 1000)
	f1_local0:setAlpha(1)
	f1_local0.shakeableArea = CoD.HUDShaker.new()
	f1_local0:addElement(f1_local0.shakeableArea)
	f1_local0.hudOnly = CoD.HUDShaker.new()
	f1_local0:addElement(f1_local0.hudOnly)
	f1_local0.hudOnly:setAlpha(0)
	f1_local0.rtsOnly = LUI.UIElement.new()
	f1_local0.rtsOnly:setLeftRight(true, true, 0, 0)
	f1_local0.rtsOnly:setTopBottom(true, true, 0, 0)
	f1_local0.rtsOnly:setAlpha(0)
	f1_local0.rtsOnly:setPriority(100)
	f1_local0:addElement(f1_local0.rtsOnly)
	local f1_local1, f1_local2 = Engine.GetUserSafeArea()
	local f1_local3 = LUI.UIElement.new()
	f1_local3:setLeftRight(false, false, -f1_local1 / 2, f1_local1 / 2)
	f1_local3:setTopBottom(false, false, -f1_local2 / 2, f1_local2 / 2)
	f1_local0.rtsOnly:addElement(f1_local3)
	f1_local3:addElement(CoD.VisorTypewriter.new())
	local f1_local4, f1_local5 = Engine.GetUserSafeArea()
	local f1_local6 = LUI.UIElement.new()
	f1_local6:setLeftRight(false, false, -f1_local4 / 2, f1_local4 / 2)
	f1_local6:setTopBottom(false, false, -f1_local5 / 2, f1_local5 / 2)
	f1_local0.shakeableArea:addElement(f1_local6)
	f1_local0.buttonFollowPrompts = CoD.RTS.AddButtonPrompts()
	f1_local3:addElement(f1_local0.buttonFollowPrompts)
	local f1_local7 = LUI.UIImage.new()
	f1_local7:setLeftRight(true, false, CoD.RTS.TopBorderWidth, 0)
	f1_local7:setTopBottom(true, false, 0, CoD.RTS.TopBorderHeight)
	f1_local7:setImage(RegisterMaterial(CoD.RTS.TopBorderMaterialName))
	f1_local0.rtsOnly:addElement(f1_local7)
	local f1_local8 = LUI.UIImage.new()
	f1_local8:setLeftRight(false, true, -CoD.RTS.TopBorderWidth, 0)
	f1_local8:setTopBottom(true, false, 0, CoD.RTS.TopBorderHeight)
	f1_local8:setImage(RegisterMaterial(CoD.RTS.TopBorderMaterialName))
	f1_local0.rtsOnly:addElement(f1_local8)
	local f1_local9 = LUI.UIImage.new()
	f1_local9:setLeftRight(true, false, CoD.RTS.TopBorderWidth, 0)
	f1_local9:setTopBottom(false, true, 0, -CoD.RTS.TopBorderHeight)
	f1_local9:setImage(RegisterMaterial(CoD.RTS.TopBorderMaterialName))
	f1_local0.rtsOnly:addElement(f1_local9)
	local f1_local10 = LUI.UIImage.new()
	f1_local10:setLeftRight(false, true, -CoD.RTS.TopBorderWidth, 0)
	f1_local10:setTopBottom(false, true, 0, -CoD.RTS.TopBorderHeight)
	f1_local10:setImage(RegisterMaterial(CoD.RTS.TopBorderMaterialName))
	f1_local0.rtsOnly:addElement(f1_local10)
	local f1_local11 = 39
	local f1_local12 = LUI.UIElement.new()
	f1_local12:setLeftRight(true, true, 0, 0)
	f1_local12:setTopBottom(true, false, f1_local11, f1_local11 + CoD.textSize.Default)
	f1_local12:setAlpha(0)
	f1_local0.gameTimerContainer = f1_local12
	f1_local6:addElement(f1_local12)
	local f1_local13 = CoD.textSize.Default + CoD.textSize.Condensed
	local f1_local14 = LUI.UIElement.new()
	f1_local14:setLeftRight(false, false, -CoD.RTS.MinimumTimerSize / 2, CoD.RTS.MinimumTimerSize / 2)
	f1_local14:setTopBottom(true, false, -1, f1_local13 + 30)
	f1_local14:setAlpha(0.4)
	f1_local12:addElement(f1_local14)
	f1_local0.timerBackground = f1_local14
	local f1_local15 = LUI.UIImage.new()
	f1_local15:setLeftRight(true, false, 0, CoD.RTS.TimerBracketWidth)
	f1_local15:setTopBottom(true, true, 0, 0)
	f1_local15:setImage(RegisterMaterial("hud_rts_timer_back_black"))
	f1_local15:setAlpha(CoD.RTS.TimerBackingAlpha)
	f1_local0.timerBackground:addElement(f1_local15)
	local f1_local16 = LUI.UIImage.new()
	f1_local16:setLeftRight(false, true, 0, -CoD.RTS.TimerBracketWidth)
	f1_local16:setTopBottom(true, true, 0, 0)
	f1_local16:setImage(RegisterMaterial("hud_rts_timer_back_black"))
	f1_local16:setAlpha(CoD.RTS.TimerBackingAlpha)
	f1_local0.timerBackground:addElement(f1_local16)
	local f1_local17 = LUI.UIImage.new()
	f1_local17:setLeftRight(true, true, CoD.RTS.TimerBracketWidth, -CoD.RTS.TimerBracketWidth)
	f1_local17:setTopBottom(true, true, 0, 0)
	f1_local17:setImage(RegisterMaterial("hud_rts_timer_back_stretch_black"))
	f1_local17:setAlpha(CoD.RTS.TimerBackingAlpha)
	f1_local0.timerBackground:addElement(f1_local17)
	local f1_local18 = LUI.UIImage.new()
	f1_local18:setLeftRight(true, false, 0, CoD.RTS.TimerBracketWidth)
	f1_local18:setTopBottom(true, true, 0, 0)
	f1_local18:setImage(RegisterMaterial("hud_rts_timer_back"))
	f1_local0.timerBackground:addElement(f1_local18)
	local f1_local19 = LUI.UIImage.new()
	f1_local19:setLeftRight(false, true, 0, -CoD.RTS.TimerBracketWidth)
	f1_local19:setTopBottom(true, true, 0, 0)
	f1_local19:setImage(RegisterMaterial("hud_rts_timer_back"))
	f1_local0.timerBackground:addElement(f1_local19)
	local f1_local20 = LUI.UIImage.new()
	f1_local20:setLeftRight(true, true, CoD.RTS.TimerBracketWidth, -CoD.RTS.TimerBracketWidth)
	f1_local20:setTopBottom(true, true, 0, 0)
	f1_local20:setImage(RegisterMaterial("hud_rts_timer_back_stretch"))
	f1_local0.timerBackground:addElement(f1_local20)
	local f1_local21 = LUI.UIText.new()
	f1_local21:setLeftRight(true, true, 0, 0)
	f1_local21:setTopBottom(true, false, 0, CoD.textSize.Default)
	f1_local21:setFont(CoD.fonts.Default)
	f1_local21:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f1_local21:setAlpha(0.8)
	f1_local12:addElement(f1_local21)
	f1_local0.timerHeader = f1_local21
	local f1_local22 = LUI.UIText.new()
	f1_local22:setLeftRight(true, true, 0, 0)
	f1_local22:setTopBottom(true, false, CoD.textSize.Default, f1_local13)
	f1_local22:setFont(CoD.fonts.Condensed)
	f1_local22:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	CoD.CountdownTimer.Setup(f1_local22)
	f1_local12:addElement(f1_local22)
	f1_local0.timeLeft = f1_local22
	local f1_local23 = CoD.textSize.Default
	local f1_local24 = CoD.fonts.Default
	local f1_local25 = f1_local23
	local f1_local26 = f1_local11 + f1_local13 + 10
	local f1_local27 = LUI.UIElement.new()
	f1_local27:setLeftRight(true, true, 0, 0)
	f1_local27:setTopBottom(true, false, f1_local26, f1_local25 + f1_local26)
	f1_local6:addElement(f1_local27)
	local f1_local28 = LUI.UIText.new()
	f1_local28:setLeftRight(true, true, 0, 0)
	f1_local28:setTopBottom(true, false, 0, f1_local23)
	f1_local28:setFont(f1_local24)
	f1_local28:setAlignment(LUI.Alignment.Center)
	f1_local28:registerEventHandler("rts_hint_text_duration", CoD.RTS.HintTextDuration)
	f1_local27:addElement(f1_local28)
	f1_local0.rtsHintText = f1_local28
	local f1_local29 = 230
	local f1_local30 = -120
	local f1_local31 = LUI.UIText.new()
	f1_local31:setLeftRight(true, true, f1_local29, f1_local29)
	f1_local31:setTopBottom(false, true, f1_local30 - CoD.textSize.Condensed - CoD.textSize.Default, f1_local30 - CoD.textSize.Condensed)
	f1_local31:setFont(CoD.fonts.Default)
	f1_local31:setAlpha(0)
	f1_local6:addElement(f1_local31)
	f1_local31:setText(Engine.Localize("SO_RTS_AIRSTRIKE_AVAILABLE_IN"))
	f1_local0.airstrikeTimerHeader = f1_local31
	local f1_local32 = LUI.UIText.new()
	f1_local32:setLeftRight(true, true, f1_local29, f1_local29)
	f1_local32:setTopBottom(false, true, f1_local30 - CoD.textSize.Condensed, f1_local30)
	f1_local32:setFont(CoD.fonts.Condensed)
	CoD.CountdownTimer.Setup(f1_local32)
	f1_local6:addElement(f1_local32)
	f1_local0.airstrikeTimeLeft = f1_local32
	local f1_local33 = (720 - f1_local5) / 2
	local f1_local34 = LUI.UIHorizontalList.new()
	f1_local34:setLeftRight(true, true, 0, 0)
	f1_local34:setTopBottom(false, true, -f1_local33 - CoD.RTSDockedSquad.Height - CoD.textSize.Default, 0)
	f1_local34:setAlignment(LUI.Alignment.Center)
	f1_local34:setPriority(100)
	if CoD.isPC then
		f1_local34:setSpacing(30)
	end
	f1_local0.shakeableArea:addElement(f1_local34)
	f1_local0.squadDock = f1_local34
	f1_local0.squads = {}
	f1_local0.squadsByPkgIdx = {}
	f1_local0.squadsByOrder = {}
	f1_local0.numSquads = 0
	local f1_local35 = LUI.UIText.new()
	f1_local35:setLeftRight(true, true, 0, 0)
	f1_local35:setTopBottom(false, true, -f1_local33 - CoD.RTSDockedSquad.Height - CoD.textSize.Default - CoD.textSize.Default - 30, -f1_local33 - CoD.RTSDockedSquad.Height - CoD.textSize.Default - 30)
	f1_local35:setRGB(CoD.visorBlue.r, CoD.visorBlue.g, CoD.visorBlue.b)
	f1_local35:setFont(CoD.fonts.Default)
	f1_local35:setAlignment(LUI.Alignment.Center)
	f1_local35:setText("")
	f1_local35:registerEventHandler("rts_toggle_tact_instruction", CoD.RTS.ToggleTacticalInstruction)
	f1_local0.rtsOnly:addElement(f1_local35)
	f1_local0.rtsOnly.tacticalInstructions = f1_local35
	local f1_local36 = LUI.UIText.new()
	f1_local36:setLeftRight(true, true, 0, 0)
	f1_local36:setTopBottom(false, true, -f1_local33 - CoD.RTSDockedSquad.Height - CoD.textSize.Default * 2 - CoD.textSize.Big - 20, -f1_local33 - CoD.RTSDockedSquad.Height - CoD.textSize.Default * 2 - 20)
	f1_local36:setRGB(CoD.visorBlue.r, CoD.visorBlue.g, CoD.visorBlue.b)
	f1_local36:setFont(CoD.fonts.Big)
	f1_local36:setAlignment(LUI.Alignment.Center)
	f1_local36:setAlpha(0)
	f1_local6:addElement(f1_local36)
	f1_local0.timeWarning = f1_local36
	local f1_local37 = LUI.UIImage.new()
	f1_local37:setLeftRight(false, false, -64, 64)
	f1_local37:setTopBottom(false, false, -64, 64)
	f1_local37:setImage(RegisterMaterial(CoD.RTS.ReticleMaterialName))
	f1_local37:setPriority(100)
	f1_local0.reticle = f1_local37
	f1_local0.rtsOnly:addElement(f1_local37)
	f1_local0:registerEventHandler("rts_add_friendly_ai", CoD.RTS.AddFriendlyAI)
	f1_local0:registerEventHandler("rts_add_friendly_human", CoD.RTS.AddFriendlyHuman)
	f1_local0:registerEventHandler("rts_add_poi", CoD.RTS.AddPOI)
	f1_local0:registerEventHandler("rts_add_squad", CoD.RTS.AddSquad)
	f1_local0:registerEventHandler("rts_remove_squad", CoD.RTS.RemoveSquad)
	f1_local0:registerEventHandler("rts_airstrike_avail_in", CoD.RTS.AirstrikeAvailIn)
	f1_local0:registerEventHandler("rts_highlight_squad", CoD.RTS.HighlightSquad)
	f1_local0:registerEventHandler("rts_hud_visibility", CoD.RTS.HUDVisibility)
	f1_local0:registerEventHandler("rts_move_squad_marker", CoD.RTS.MoveSquadMarker)
	f1_local0:registerEventHandler("rts_squad_start_attack", CoD.RTS.SquadStartAttack)
	f1_local0:registerEventHandler("rts_squad_start_attack_poi", CoD.RTS.SquadStartAttack)
	f1_local0:registerEventHandler("rts_squad_stop_attack", CoD.RTS.SquadStopAttack)
	f1_local0:registerEventHandler("rts_target_enemy", CoD.RTS.TargetEnemy)
	f1_local0:registerEventHandler("rts_target_poi", CoD.RTS.TargetEnemy)
	f1_local0:registerEventHandler("rts_time_left", CoD.RTS.TimeLeft)
	f1_local0:registerEventHandler("rts_predator_hud", CoD.RTS.PredatorHUD)
	f1_local0:registerEventHandler("rts_update_hint_text", CoD.RTS.UpdateHintText)
	f1_local0:registerEventHandler("rts_hint_text_duration", CoD.RTS.HintTextDuration)
	f1_local0:registerEventHandler("rts_toggle_button_prompts", CoD.RTS.ToggleButtonPrompts)
	f1_local0:registerEventHandler("controller_changed", CoD.RTS.ControllerChanged)
	f1_local0:registerEventHandler("hud_update_refresh", CoD.RTS.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_HUD_VISIBLE, CoD.RTS.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.RTS.UpdateVisibility)
	f1_local0:registerEventHandler("hide_time_remaining", CoD.RTS.HideTimeRemainingWarning)
	f1_local0:registerEventHandler("time_remaining_2_min", CoD.RTS.TwoMinutesRemaining)
	f1_local0:registerEventHandler("time_remaining_1_min", CoD.RTS.OneMinuteRemaining)
	f1_local0:registerEventHandler("rts_menu_mission_failed", CoD.RTS.MissionFailedMenu)
	f1_local0:registerEventHandler("rts_restart_mission", CoD.InGamePopups.RestartLevelEvent)
	f1_local0:registerEventHandler("rts_tutorial_complete", CoD.RTS.TutorialCompleteMenu)
	f1_local0:registerEventHandler("rts_success", CoD.RTS.MissionSuccess)
	f1_local0:registerEventHandler("rts_failed", CoD.RTS.MissionFailed)
	f1_local0:registerEventHandler("rts_hide_result", CoD.RTS.HideMissionResult)
	f1_local0:registerEventHandler("rts_update_overlord_help", CoD.RTS.SetOverlordHelpText)
	CoD.RTS.DataTable = ""
	if f1_arg0 == "so_rts_mp_dockside" then
		CoD.RTS.DataTable = "sp/so_rts/mp_dockside_rts.csv"
	end
	if f1_arg0 == "so_rts_mp_socotra" then
		CoD.RTS.DataTable = "sp/so_rts/mp_socotra_rts.csv"
	end
	if f1_arg0 == "so_rts_afghanistan" then
		CoD.RTS.DataTable = "sp/so_rts/afghanistan_rts.csv"
	end
	if f1_arg0 == "so_rts_mp_overflow" then
		CoD.RTS.DataTable = "sp/so_rts/mp_overflow_rts.csv"
	end
	if f1_arg0 == "so_rts_mp_drone" then
		CoD.RTS.DataTable = "sp/so_rts/mp_drone_rts.csv"
	end
	if f1_arg0 == "so_tut_mp_drone" then
		CoD.RTS.DataTable = "sp/so_rts/mp_drone_tut.csv"
	end
	f1_local0:processEvent({
		name = "controller_changed",
		controller = f1_arg1
	})
	return f1_local0
end
function CoD.RTS.AddButtonPrompts()
	local f2_local0 = LUI.UIElement.new()
	f2_local0:setLeftRight(true, true, 0, 0)
	f2_local0:setTopBottom(true, true, 0, 0)
	local f2_local1 = 50
	local f2_local2 = 155
	local f2_local3 = CoD.fonts.ExtraSmall
	local f2_local4 = CoD.textSize.ExtraSmall
	local f2_local5 = LUI.UIText.new()
	f2_local5:setLeftRight(true, false, f2_local1, f2_local1 + 1)
	f2_local5:setTopBottom(false, false, f2_local2, f2_local2 + f2_local4)
	f2_local5:setFont(f2_local3)
	f2_local5:setText(Engine.Localize("SO_RTS_SQUAD_FOLLOW"))
	f2_local0:addElement(f2_local5)
	local f2_local6 = f2_local1 + 5
	local f2_local7 = LUI.UIText.new()
	f2_local7:setLeftRight(true, false, f2_local6, f2_local6 + 1)
	f2_local7:setTopBottom(false, false, f2_local2 + f2_local4, f2_local2 + f2_local4 * 2)
	f2_local7:setFont(f2_local3)
	f2_local7:setText(Engine.Localize("SO_RTS_ALL_FOLLOW"))
	f2_local0:addElement(f2_local7)
	local f2_local8 = f2_local6 + 5
	local f2_local9 = LUI.UIText.new()
	f2_local9:setLeftRight(true, false, f2_local8, f2_local8 + 1)
	f2_local9:setTopBottom(false, false, f2_local2 + f2_local4 * 2, f2_local2 + f2_local4 * 3)
	f2_local9:setFont(f2_local3)
	f2_local9:setText(Engine.Localize("SO_RTS_TACT_MAP"))
	f2_local0:addElement(f2_local9)
	local f2_local10 = f2_local8 + 5
	local f2_local11 = LUI.UIText.new()
	f2_local11:setLeftRight(true, false, f2_local10, f2_local10 + 1)
	f2_local11:setTopBottom(false, false, f2_local2 + f2_local4 * 3, f2_local2 + f2_local4 * 4)
	f2_local11:setFont(f2_local3)
	f2_local11:setText(Engine.Localize("SO_RTS_SWITCH_UNITS"))
	CoD.RTS.SetupDpadOrCarouselText(f2_local11, "SO_RTS_SWITCH_UNITS", "SO_RTS_SWITCH_UNITS_WIIU_CAROUSEL")
	f2_local0:addElement(f2_local11)
	return f2_local0
end
function CoD.RTS.ToggleButtonPrompts(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg1.data[1]
	if f3_arg0.buttonFollowPrompts then
		if f3_local0 == 0 then
			f3_arg0.buttonFollowPrompts:setAlpha(0)
		else
			f3_arg0.buttonFollowPrompts:setAlpha(1)
		end
	end
	if f3_arg0.shadesButtonFollowPrompts then
		if f3_local0 == 0 then
			f3_arg0.shadesButtonFollowPrompts:setAlpha(0)
		else
			f3_arg0.shadesButtonFollowPrompts:setAlpha(1)
		end
	end
	if f3_arg0.rtsOnly.tacticalInstructions then
		if f3_local0 == 0 then
			f3_arg0.rtsOnly.tacticalInstructions:setAlpha(0)
		else
			f3_arg0.rtsOnly.tacticalInstructions:setAlpha(1)
		end
	end
end
function CoD.RTS.AddFriendlyAI(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg1.data[1]
	local f4_local1 = f4_arg1.data[2]
	local f4_local2 = f4_arg1.data[3]
	local f4_local3 = f4_arg1.data[4]
	local f4_local4 = CoD.RTSFriendlyAI.new(f4_local0, false, f4_local1, f4_local2, f4_local3)
	f4_arg0:addElement(f4_local4)
	if f4_arg0.lastHighligtedSquad == f4_local1 then
		CoD.RTSFriendlyAI.ForceHighlightSquad(f4_local4)
	end
	f4_arg0:dispatchEventToChildren(f4_arg1)
end
function CoD.RTS.AddFriendlyHuman(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.data[1]
	local f5_local1 = f5_arg1.data[2]
	local f5_local2 = f5_arg1.data[3]
	local f5_local3 = f5_arg1.data[4]
	local f5_local4 = f5_arg1.data[5]
	if f5_local3 ~= 1 then
		local f5_local5 = CoD.RTSFriendlyAI.new(f5_local0, true, f5_local1, f5_local2, f5_local4)
		f5_arg0:addElement(f5_local5)
		if f5_arg0.lastHighligtedSquad == f5_local1 then
			CoD.RTSFriendlyAI.ForceHighlightSquad(f5_local5)
		end
	end
	f5_arg0:dispatchEventToChildren(f5_arg1)
end
function CoD.RTS.AddPOI(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.data[1]
	local f6_local1 = 0
	if f6_arg1.data[2] ~= nil then
		f6_local1 = f6_arg1.data[2]
	end
	local f6_local2 = CoD.RTSPOI.new(f6_local0, f6_local1, true)
	f6_local2:setPriority(50)
	f6_arg0:addElement(f6_local2)
end
function CoD.RTS.AddSquad(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.data[1]
	local f7_local1 = f7_arg1.data[2]
	local f7_local2 = f7_arg1.data[3]
	local f7_local3 = f7_arg1.data[4]
	if f7_arg0.squadsByPkgIdx[f7_local1] then
		f7_arg0.squads[f7_local0] = f7_arg0.squadsByPkgIdx[f7_local1]
		f7_arg0.squadsByPkgIdx[f7_local1].dockedSquad:processEvent(f7_arg1)
	else
		local f7_local4 = {
			pkgIdx = f7_local1,
			dockedSquad = CoD.RTSDockedSquad.new(f7_local0, f7_local1, f7_local2, f7_local3),
			squadNumber = f7_arg0.numSquads
		}
		local f7_local5 = false
		for f7_local9 = CoD.RTS.DockedSquadOrder[f7_local4.dockedSquad.orderButton] + 1, CoD.RTS.DockedSquadOrder.COUNT do
			if f7_arg0.squadsByOrder[f7_local9] then
				f7_local4.dockedSquad:addElementBefore(f7_arg0.squadsByOrder[f7_local9].dockedSquad)
				f7_local5 = true
				break
			end
		end
		if not f7_local5 then
			f7_arg0.squadDock:addElement(f7_local4.dockedSquad)
		end
		f7_arg0.squads[f7_local0] = f7_local4
		f7_arg0.squadsByPkgIdx[f7_local1] = f7_local4
		f7_arg0.squadsByOrder[CoD.RTS.DockedSquadOrder[f7_local4.dockedSquad.orderButton]] = f7_local4
		f7_arg0.numSquads = f7_arg0.numSquads + 1
	end
end
function CoD.RTS.RemoveSquad(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg1.data[1]
	if f8_local0 ~= nil and f8_arg0.squads[f8_local0] then
		local f8_local1 = f8_arg0.squads[f8_local0].pkgIdx
		if f8_arg0.squadsByPkgIdx[f8_local1] ~= nil then
			f8_arg0.squadsByPkgIdx[f8_local1].dockedSquad:processEvent(f8_arg1)
		end
		f8_arg0.squadsByPkgIdx[f8_local1] = nil
		local f8_local2 = f8_arg0.squads[f8_local0].dockedSquad.orderButton
		f8_arg0.squadsByOrder[CoD.RTS.DockedSquadOrder[f8_local2]] = nil
		f8_arg0.squads[f8_local0] = nil
	end
end
function CoD.RTS.AirstrikeAvailIn(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.data[1]
	f9_arg0.airstrikeTimeLeft:setTimeLeft(f9_local0 * 1000)
	if f9_local0 > 0 then
		f9_arg0.airstrikeTimerHeader:setAlpha(0.4)
	else
		f9_arg0.airstrikeTimerHeader:setAlpha(0)
	end
end
function CoD.RTS.HighlightSquad(f10_arg0, f10_arg1)
	f10_arg0.lastHighligtedSquad = f10_arg1.data[1]
	f10_arg0:dispatchEventToChildren(f10_arg1)
end
function CoD.RTS.HUDVisibility(f11_arg0, f11_arg1)
	if f11_arg1.data[1] == 1 then
		CoD.RTS.SquadMarkerDistanceTextVisible = 0
		f11_arg0.rtsOnly:setAlpha(1)
		f11_arg0.hudOnly:setAlpha(0)
		f11_arg0:dispatchEventToChildren({
			name = "hide_dist_text"
		})
		f11_arg0.inTacView = true
	else
		CoD.RTS.SquadMarkerDistanceTextVisible = 1
		f11_arg0.rtsOnly:setAlpha(0)
		f11_arg0.hudOnly:setAlpha(1)
		f11_arg0:dispatchEventToChildren({
			name = "show_dist_text"
		})
		f11_arg0.inTacView = false
	end
end
function CoD.RTS.MoveSquadMarker(f12_arg0, f12_arg1)
	local f12_local0 = f12_arg1.data[1]
	local f12_local1 = f12_arg1.data[2]
	local f12_local2 = f12_arg1.data[3]
	local f12_local3 = f12_arg1.data[4]
	CoD.RTS.SetSquadMarker(f12_arg0, f12_local0, -1, f12_local1, f12_local2, f12_local3)
end
function CoD.RTS.NewReticle(f13_arg0)
	local f13_local0 = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -32,
		right = 32,
		topAnchor = false,
		bottomAnchor = false,
		top = -32,
		bottom = 32,
		material = RegisterMaterial(f13_arg0),
		zRot = 0
	})
	f13_local0:registerAnimationState("target", {
		leftAnchor = false,
		rightAnchor = false,
		left = -32,
		right = 32,
		topAnchor = false,
		bottomAnchor = false,
		top = -32,
		bottom = 32,
		zRot = 0
	})
	f13_local0:registerAnimationState("target2", {
		leftAnchor = false,
		rightAnchor = false,
		left = -48,
		right = 48,
		topAnchor = false,
		bottomAnchor = false,
		top = -48,
		bottom = 48,
		zRot = -180
	})
	f13_local0:registerAnimationState("target3", {
		leftAnchor = false,
		rightAnchor = false,
		left = -32,
		right = 32,
		topAnchor = false,
		bottomAnchor = false,
		top = -32,
		bottom = 32,
		zRot = -360
	})
	f13_local0:registerEventHandler("transition_complete_target", function (f14_arg0, f14_arg1)
		if not f14_arg1.interrupted then
			f14_arg0:animateToState("target2", CoD.RTSFriendlyAI.ReticleTargetSpeed)
		end
	end)
	f13_local0:registerEventHandler("transition_complete_target2", function (f15_arg0, f15_arg1)
		if not f15_arg1.interrupted then
			f15_arg0:animateToState("target3", CoD.RTSFriendlyAI.ReticleTargetSpeed)
		end
	end)
	f13_local0:registerEventHandler("transition_complete_target3", function (f16_arg0, f16_arg1)
		if not f16_arg1.interrupted then
			f16_arg0:animateToState("target")
		end
	end)
	return f13_local0
end
function CoD.RTS.SetSquadMarker(f17_arg0, f17_arg1, f17_arg2, f17_arg3, f17_arg4, f17_arg5, f17_arg6)
	local f17_local0 = f17_arg0.squads[f17_arg1]
	if f17_local0 then
		if f17_arg3 or f17_arg2 and f17_arg2 >= 0 then
			if not f17_local0.squadMaterialName then
				f17_local0.squadMaterialName = UIExpression.TableLookup(nil, CoD.RTS.DataTable, CoD.RTS.DataTableIndexColumn, f17_local0.pkgIdx, CoD.RTS.DataTableImageColumn)
			end
			if not f17_local0.squadMarker then
				f17_local0.squadMarker = LUI.UIElement.new({
					leftAnchor = false,
					rightAnchor = false,
					left = -CoD.RTS.SquadMarkerWidth / 2,
					right = CoD.RTS.SquadMarkerWidth / 2,
					topAnchor = false,
					bottomAnchor = false,
					top = -CoD.RTS.SquadMarkerHeight,
					bottom = 0
				})
				f17_arg0:addElement(f17_local0.squadMarker)
				f17_local0.squadMarker:registerAnimationState("above_poi", {
					topAnchor = false,
					bottomAnchor = false,
					top = -CoD.RTS.SquadMarkerHeight - 50,
					bottom = -50
				})
				f17_local0.squadMarkerImage = LUI.UIImage.new({
					leftAnchor = false,
					rightAnchor = false,
					left = 0,
					right = 0,
					topAnchor = false,
					bottomAnchor = false,
					top = 0,
					bottom = 0
				})
				f17_local0.squadMarkerImage:registerAnimationState("grow", {
					leftAnchor = true,
					rightAnchor = true,
					left = 0,
					right = 0,
					topAnchor = true,
					bottomAnchor = true,
					top = 0,
					bottom = 0
				})
				f17_local0.squadMarker:addElement(f17_local0.squadMarkerImage)
				local f17_local1 = 15
				f17_local0.squadMarkerDistanceText = LUI.UIText.new()
				f17_local0.squadMarkerDistanceText:setLeftRight(true, true, 0, 0)
				f17_local0.squadMarkerDistanceText:setTopBottom(true, false, -f17_local1, CoD.textSize[CoD.RTS.DistanceFontName] - f17_local1)
				f17_local0.squadMarkerDistanceText:setFont(CoD.fonts[CoD.RTS.DistanceFontName])
				f17_local0.squadMarkerDistanceText:setRGB(CoD.RTS.DistanceBlueColor.r, CoD.RTS.DistanceBlueColor.g, CoD.RTS.DistanceBlueColor.b)
				f17_local0.squadMarkerDistanceText.id = f17_local0.squadMarkerDistanceText.id .. ".SquadMarkerDistanceText"
				f17_local0.squadMarkerDistanceText:registerEventHandler("hide_dist_text", function (f18_arg0, f18_arg1)
					f18_arg0:setAlpha(0)
				end)
				f17_local0.squadMarkerDistanceText:registerEventHandler("show_dist_text", function (f19_arg0, f19_arg1)
					f19_arg0:setAlpha(1)
				end)
				if CoD.RTS.SquadMarkerDistanceTextVisible == 1 then
					f17_local0.squadMarkerDistanceText:setAlpha(1)
				else
					f17_local0.squadMarkerDistanceText:setAlpha(0)
				end
				f17_local0.squadMarker:addElement(f17_local0.squadMarkerDistanceText)
			end
			f17_local0.squadMarker:setupEntityContainer(f17_arg2, f17_arg3, f17_arg4, f17_arg5)
			f17_local0.squadMarker:setEntityContainerScale(true)
			f17_local0.squadMarker:setEntityContainerScaleClamp(true)
			f17_local0.squadMarkerDistanceText:setupDistanceIndicator()
			if f17_arg6 then
				f17_local0.squadMarker:animateToState("above_poi")
			else
				f17_local0.squadMarker:animateToState("default")
			end
			if f17_arg2 >= 0 then
				local f17_local1 = f17_arg0
				f17_local0.squadMarker:registerEventHandler("rts_remove_ai", function (f20_arg0, f20_arg1)
					if f20_arg1.data[1] == f17_arg2 then
						f17_local1:processEvent({
							name = "rts_squad_stop_attack",
							data = {
								f17_arg1
							}
						})
					end
				end)
				f17_local0.squadMarkerImage:setImage(RegisterMaterial(f17_local0.squadMaterialName .. "_world_move"))
			else
				f17_local0.squadMarker:registerEventHandler("rts_remove_ai", nil)
				f17_local0.squadMarkerImage:setImage(RegisterMaterial(f17_local0.squadMaterialName .. "_world"))
			end
			f17_local0.squadMarkerImage:animateToState("default")
			f17_local0.squadMarkerImage:animateToState("grow", 250, true, true)
			local f17_local1 = f17_local0.markerEntityNum
			f17_local0.markerEntityNum = f17_arg2
			f17_local0.markerPosX = f17_arg3
			f17_local0.markerPosY = f17_arg4
			f17_local0.markerPosZ = f17_arg5
			if f17_local1 then
				CoD.RTS.UpdateSquadMarkers(f17_arg0, f17_local1)
			end
			if f17_local1 ~= f17_arg2 then
				CoD.RTS.UpdateSquadMarkers(f17_arg0, f17_arg2)
			end
		elseif f17_local0.squadMarker then
			f17_local0.squadMarker:close()
			f17_local0.squadMarker = nil
			f17_local0.squadMarkerImage = nil
			f17_local0.squadMarkerDistanceText = nil
			local f17_local1 = f17_local0.markerEntityNum
			f17_local0.markerEntityNum = nil
			if f17_local1 >= 0 then
				CoD.RTS.UpdateSquadMarkers(f17_arg0, f17_local1)
			end
		end
	end
end
function CoD.RTS.OffsetSquadMarkers(f21_arg0)
	table.sort(f21_arg0, function (f22_arg0, f22_arg1)
		return f22_arg0.squadNumber < f22_arg1.squadNumber
	end)
	local f21_local0 = #f21_arg0
	for f21_local4, f21_local5 in ipairs(f21_arg0) do
		local f21_local6 = CoD.RTS.SquadMarkerWidth * (f21_local4 - 1 - (f21_local0 - 1) / 2)
		f21_local5.squadMarker:registerAnimationState("offset", {
			leftAnchor = false,
			rightAnchor = false,
			left = f21_local6 - CoD.RTS.SquadMarkerWidth / 2,
			right = f21_local6 + CoD.RTS.SquadMarkerWidth / 2
		})
		f21_local5.squadMarker:animateToState("offset")
	end
end
function CoD.RTS.UpdateSquadMarkers(f23_arg0, f23_arg1)
	if f23_arg1 >= 0 then
		local f23_local0 = {}
		for f23_local4, f23_local5 in pairs(f23_arg0.squads) do
			if f23_local5.markerEntityNum == f23_arg1 then
				table.insert(f23_local0, f23_local5)
			end
		end
		CoD.RTS.OffsetSquadMarkers(f23_local0)
	else
		local f23_local0 = {}
		for f23_local4, f23_local5 in pairs(f23_arg0.squads) do
			if not f23_local0[f23_local4] and f23_local5.markerEntityNum == f23_arg1 then
				local f23_local6 = {}
				f23_local0[f23_local4] = true
				table.insert(f23_local6, f23_local5)
				for f23_local10, f23_local11 in pairs(f23_arg0.squads) do
					if not f23_local0[f23_local10] and f23_local11.markerEntityNum == f23_arg1 and f23_local5.markerPosX == f23_local11.markerPosX and f23_local5.markerPosY == f23_local11.markerPosY and f23_local5.markerPosZ == f23_local11.markerPosZ then
						f23_local0[f23_local10] = true
						table.insert(f23_local6, f23_local11)
					end
				end
				CoD.RTS.OffsetSquadMarkers(f23_local6)
			end
		end
	end
end
function CoD.RTS.SquadStartAttack(f24_arg0, f24_arg1)
	local f24_local0 = f24_arg1.data[1]
	local f24_local1 = f24_arg1.data[2]
	local f24_local2 = f24_arg1.data[3]
	if f24_local2 then
		CoD.RTS.SetSquadMarker(f24_arg0, f24_local0, f24_local1, 0, 0, f24_local2, f24_arg1.name == "rts_squad_start_attack_poi")
	else
		CoD.RTS.SetSquadMarker(f24_arg0, f24_local0, f24_local1, nil, nil, nil, f24_arg1.name == "rts_squad_start_attack_poi")
	end
end
function CoD.RTS.SquadStopAttack(f25_arg0, f25_arg1)
	local f25_local0 = f25_arg1.data[1]
	CoD.RTS.SetSquadMarker(f25_arg0, f25_local0)
end
function CoD.RTS.AI_Remove(f26_arg0, f26_arg1)
	local f26_local0 = f26_arg1.data[1]
	if f26_arg0.entityNum ~= f26_local0 then
		return
	end
	f26_arg0:dispatchEventToParent({
		name = "rts_update_overlord_help"
	})
	f26_arg0:close()
end
function CoD.RTS.TargetEnemy(f27_arg0, f27_arg1)
	local f27_local0 = f27_arg1.data[1]
	local f27_local1 = LUI.UIElement.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -1,
		right = 1,
		topAnchor = false,
		bottomAnchor = false,
		top = -1,
		bottom = 1
	})
	f27_local1:setupEntityContainer(f27_local0)
	f27_local1.entityNum = f27_local0
	f27_local1:registerEventHandler("rts_deselect_enemy", CoD.RTS.AI_Remove)
	f27_local1:registerEventHandler("rts_deselect_poi", CoD.RTS.AI_Remove)
	f27_local1:registerEventHandler("rts_remove_ai", CoD.RTS.AI_Remove)
	f27_local1:registerEventHandler("rts_target_enemy", function (f28_arg0, f28_arg1)
		local f28_local0 = f28_arg1.data[1]
		if f28_arg0.entityNum == f28_local0 then
			return
		end
		f28_arg0:close()
	end)
	f27_local1:registerEventHandler("rts_target_poi", f27_local1.m_eventHandlers.rts_target_enemy)
	f27_arg0:addElement(f27_local1)
	if f27_arg1.name == "rts_target_enemy" then
		f27_local1:dispatchEventToParent({
			name = "rts_update_overlord_help",
			text = Engine.Localize("SO_RTS_TACTICAL_INSTRUCTION_ENEMY")
		})
	elseif f27_arg1.name == "rts_target_poi" then
		f27_local1:dispatchEventToParent({
			name = "rts_update_overlord_help",
			text = Engine.Localize("SO_RTS_TACTICAL_INSTRUCTION_POI")
		})
	else
		f27_local1:dispatchEventToParent({
			name = "rts_update_overlord_help"
		})
	end
	local f27_local2 = CoD.RTS.NewReticle("hud_rts_target_enemy")
	f27_local1:addElement(f27_local2)
	f27_local2:animateToState("target")
	f27_arg0:dispatchEventToChildren(f27_arg1)
end
local function f0_local0_m_m_l_a_l_c_k(f29_arg0, f29_arg1)
	f29_arg0:beginAnimation("turn_red", f29_arg1)
	f29_arg0:setRGB(1, 0, 0)
end
local function f0_local1_u_q_r_i_i_m_c(f30_arg0, f30_arg1)
	f30_arg0:beginAnimation("turn_text_default", f30_arg1)
	f30_arg0:setRGB(CoD.DefaultTextColor.r, CoD.DefaultTextColor.g, CoD.DefaultTextColor.b)
end
function CoD.RTS.TimeLeft(f31_arg0, f31_arg1)
	local f31_local0 = 0
	if f31_arg1.data then
		f31_local0 = f31_arg1.data[1]
		f31_arg0.timeLeft:setTimeLeft(f31_local0)
		local f31_local1 = "SO_RTS_MISSION_TIME_REMAINING_CAPS"
		if f31_arg1.data[2] ~= nil and f31_arg1.data[2] ~= -1 then
			f31_local1 = Engine.GetIString(f31_arg1.data[2], "CS_LOCALIZED_STRINGS")
		end
		if f31_arg1.data[3] ~= nil then
			f31_arg0.timeLeft:addTimedParentEvent(120000, "time_remaining_2_min")
			f31_arg0.timeLeft:addTimedParentEvent(60000, "time_remaining_1_min")
		end
		local f31_local2 = Engine.Localize(f31_local1)
		if f31_arg0.timerHeader then
			f31_arg0.timerHeader:setText(f31_local2)
			local f31_local3, f31_local4, f31_local5, f31_local6 = GetTextDimensions(f31_local2, CoD.fonts.Condensed, CoD.textSize.Condensed)
			local f31_local7 = math.max(f31_local5 - f31_local3 + CoD.RTS.TimerBracketWidth * 2 + 5, CoD.RTS.MinimumTimerSize)
			f31_arg0.timerBackground:setLeftRight(false, false, -f31_local7 / 2, f31_local7 / 2)
		else
			f31_arg0.timerBackground:setLeftRight(false, false, -CoD.RTS.MinimumTimerSize / 2, CoD.RTS.MinimumTimerSize / 2)
		end
		if f31_local0 > 0 then
			f31_arg0.gameTimerContainer:setAlpha(1)
			f31_arg0.timeLeft:alternateStates(5000, f0_local0_m_m_l_a_l_c_k, f0_local1_u_q_r_i_i_m_c, 500, 500)
		else
			f31_arg0.gameTimerContainer:setAlpha(0)
		end
	else
		f31_arg0.timerHeader:setAlpha(0)
		f31_arg0.timeLeft:setAlpha(0)
		f31_arg0.timerBackground:setAlpha(0)
	end
end
function CoD.RTS.PredatorHUD(f32_arg0, f32_arg1)
	local f32_local0 = f32_arg1.data[1]
	if f32_local0 == 1 then
		f32_arg0:dispatchEventToParent({
			name = "hud_update_vehicle",
			vehicleType = "drone_claw_rts"
		})
	else
		f32_arg0:dispatchEventToParent({
			name = "hud_update_vehicle"
		})
	end
end
function CoD.RTS.UpdateHintText(f33_arg0, f33_arg1)
	if not f33_arg1 then
		f33_arg0.rtsHintText:setText("")
		return
	end
	if f33_arg1.data == nil then
		f33_arg0.rtsHintText:setText("")
		return
	end
	local f33_local0 = f33_arg1.data[1]
	local f33_local1 = Engine.Localize(Engine.GetIString(f33_local0, "CS_LOCALIZED_STRINGS"))
	f33_arg0.rtsHintText:setText(f33_local1)
	local f33_local2 = f33_arg1.data[2]
	if f33_local2 then
		f33_arg0:addElement(LUI.UITimer.new(f33_local2 * 1000, {
			name = "rts_hint_text_duration"
		}, true, f33_arg0.rtsHintText))
	end
end
function CoD.RTS.HintTextDuration(f34_arg0, f34_arg1)
	f34_arg0:setText("")
end
function CoD.RTS.ControllerChanged(f35_arg0, f35_arg1)
	if CoD.isWIIU then
		local f35_local0 = UIExpression.GetControllerType(f35_arg1.controller)
		if f35_local0 == "remote" then
			f35_arg0.reticle:setAlpha(0)
		else
			f35_arg0.reticle:setAlpha(1)
		end
	end
	f35_arg0:dispatchEventToChildren(f35_arg1)
end
function CoD.RTS.UpdateVisibility(f36_arg0, f36_arg1)
	local f36_local0 = f36_arg1.controller
	if UIExpression.IsVisibilityBitSet(f36_local0, CoD.BIT_HUD_VISIBLE) == 1 and UIExpression.IsVisibilityBitSet(f36_local0, CoD.BIT_UI_ACTIVE) == 0 then
		if f36_arg0.visible ~= true then
			f36_arg0:setAlpha(1)
			f36_arg0.visible = true
			if f36_arg0.inTacView then
				f36_arg0:dispatchEventToRoot({
					name = "hud_hide_shadesHud"
				})
			end
		end
	elseif f36_arg0.visible == true then
		f36_arg0:setAlpha(0)
		f36_arg0.visible = nil
	end
	f36_arg0:dispatchEventToChildren(f36_arg1)
end
local function f0_local2_M_o_l_a_0_a_P(f37_arg0, f37_arg1)
	Engine.SetUIActive(f37_arg1.controller, false)
	Engine.PauseGame(f37_arg1.controller, false)
	Engine.ClearUIMenuState(f37_arg1.controller)
	return true
end
local function f0_local3_Z_z_w_a_P_f_f(f38_arg0)
	if f38_arg0 ~= nil then
		if f38_arg0.rts ~= nil then
			local f38_local0 = f38_arg0.rts:getParent()
			if f38_local0 ~= nil then
				f38_local0:registerEventHandler("open_ingame_menu", CoD.HUD.OpenInGameMenu)
			end
		end
		CoD.Menu.close(f38_arg0)
	end
end
function CoD.RTS.MissionFailedMenu(f39_arg0, f39_arg1)
	f39_arg0.rtsOnly:setAlpha(0)
	f39_arg0.hudOnly:setAlpha(0)
	f39_arg0.shakeableArea:setAlpha(0)
	CoD.RTS.SquadMarkerDistanceTextVisible = 0
	local f39_local0 = false
	if f39_arg1.data ~= nil and f39_arg1.data[1] ~= nil then
		f39_local0 = f39_arg1.data[1] == 1
	end
	local f39_local1 = LUI.createMenu.RTSFailedMenu(f39_arg1.controller, f39_local0)
	f39_local1.rts = f39_arg0
	f39_arg0:addElement(f39_local1)
	f39_arg0:getParent():registerEventHandler("open_ingame_menu", f0_local2_M_o_l_a_0_a_P)
	f39_local1.close = f0_local3_Z_z_w_a_P_f_f
	f39_arg0.visible = nil
end
function CoD.RTS.TutorialCompleteMenu(f40_arg0, f40_arg1)
	f40_arg0.rtsOnly:setAlpha(0)
	f40_arg0.hudOnly:setAlpha(0)
	f40_arg0.shakeableArea:setAlpha(0)
	CoD.RTS.SquadMarkerDistanceTextVisible = 0
	local f40_local0 = LUI.createMenu.RTSTutorialMenu(f40_arg1.controller)
	f40_local0.rts = f40_arg0
	f40_arg0:addElement(f40_local0)
	f40_arg0:getParent():registerEventHandler("open_ingame_menu", f0_local2_M_o_l_a_0_a_P)
	f40_local0.close = f0_local3_Z_z_w_a_P_f_f
	f40_arg0.visible = nil
end
function CoD.RTS.HideMissionResult(f41_arg0, f41_arg1)
	local f41_local0 = f41_arg0:getParent()
	if f41_local0 ~= nil and f41_local0.missionResult ~= nil then
		f41_local0.missionResult:close()
	end
end
function CoD.RTS.MissionSuccess(f42_arg0, f42_arg1)
	local f42_local0 = CoD.RTSResultPopup.new(true)
	local f42_local1 = f42_arg0:getParent()
	if f42_local1 ~= nil then
		CoD.RTS.HideMissionResult(f42_arg0)
		f42_local1.missionResult = f42_local0
		f42_local1:addElement(f42_local0)
	end
end
function CoD.RTS.MissionFailed(f43_arg0, f43_arg1)
	local f43_local0 = CoD.RTSResultPopup.new(false)
	local f43_local1 = f43_arg0:getParent()
	if f43_local1 ~= nil then
		CoD.RTS.HideMissionResult(f43_arg0)
		f43_local1.missionResult = f43_local0
		f43_local1:addElement(f43_local0)
	end
end
function CoD.RTS.TwoMinutesRemaining(f44_arg0, f44_arg1)
end
function CoD.RTS.OneMinuteRemaining(f45_arg0, f45_arg1)
end
function CoD.RTS.TimeRemainingWarning(f46_arg0, f46_arg1)
	if not f46_arg0.timeWarning then
		return
	end
	f46_arg0.timeWarning:setText(f46_arg1)
	f46_arg0.timeWarning:beginAnimation("fade_in", 1000)
	f46_arg0.timeWarning:setAlpha(1)
	f46_arg0:addElement(LUI.UITimer.new(7500, "hide_time_remaining", true, f46_arg0))
end
function CoD.RTS.HideTimeRemainingWarning(f47_arg0, f47_arg1)
	if not f47_arg0.timeWarning then
		return
	end
	f47_arg0.timeWarning:beginAnimation("fade_out", 1000)
	f47_arg0.timeWarning:setAlpha(0)
end
function CoD.RTS.SetOverlordHelpText(f48_arg0, f48_arg1)
	if not f48_arg0.rtsOnly or not f48_arg0.rtsOnly.tacticalInstructions then
		return
	end
	if f48_arg1.text then
		f48_arg0.rtsOnly.tacticalInstructions:setText(f48_arg1.text)
	else
		f48_arg0.rtsOnly.tacticalInstructions:setText("")
	end
end
local function f0_local4_4_q_o_x_a_c_(f49_arg0, f49_arg1)
	local f49_local0 = UIExpression.GetControllerType(f49_arg1.controller)
	if f49_local0 == "remote" or f49_local0 == "classic" then
		f49_arg0:setText(f49_arg0.carouselText)
	else
		f49_arg0:setText(f49_arg0.dpadText)
	end
	f49_arg0:dispatchEventToChildren(f49_arg1)
end
function CoD.RTS.SetupDpadOrCarouselText(f50_arg0, f50_arg1, f50_arg2)
	if CoD.isWIIU then
		f50_arg0.dpadText = Engine.Localize(f50_arg1)
		f50_arg0.carouselText = Engine.Localize(f50_arg2)
		f50_arg0:registerEventHandler("controller_changed", f0_local4_4_q_o_x_a_c_)
		f50_arg0:processEvent({
			name = "controller_changed",
			controller = 0
		})
	end
end
