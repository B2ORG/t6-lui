require("T6.RTSLoader")
require("T6.RTSTutorial")
CoD.Briefing = {}
CoD.Briefing.showSkipButton = true
local function f0_local0__E_h_f_c_n_n(f1_arg0, f1_arg1)
	if f1_arg0.rtsLoader then
		f1_arg0.rtsLoader:close()
		f1_arg0.rtsLoader = nil
	end
	if f1_arg0.tutorial then
		f1_arg0.tutorial:close()
		f1_arg0.tutorial = nil
	end
	f1_arg0:removeAllChildren()
	f1_arg0:close()
	Engine.SetDvar("r_loadingScreen", 0)
end
local function f0_local1__Y_t_p_f_s_j_j(f2_arg0, f2_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_RTS) and not CoD.RTSTutorial.SeenTutorial() and not CoD.RTSTutorial.Active then
		f2_arg0.tutorial = CoD.RTSTutorial.new()
		if f2_arg0.tutorial ~= nil then
			f2_arg0.rtsContainer:addElement(f2_arg0.tutorial)
			f2_arg0.tutorial:fadeOutBackground()
			CoD.RTSTutorial.AddChangePagesButton(f2_arg0.rtsContainer)
			CoD.RTSTutorial.AddSelectButton(f2_arg0.tutorial)
			return
		end
	end
	Engine.SetDvar("ui_luiLoadingScreen", 0)
	f0_local0__E_h_f_c_n_n(f2_arg0, f2_arg1)
	Engine.Exec(nil, "playerstart")
end
local function f0_local2__0_3_y_f_g_x_g(f3_arg0)
	if Dvar.ui_singlemission:get() == 1 then
		return false
	end
	if f3_arg0 == "nicaragua" then
		Engine.StartLoadingCinematic("nicaragua_frontend", false)
	elseif f3_arg0 == "panama_3" then
		Engine.StartLoadingCinematic("panama_frontend", false)
	elseif f3_arg0 == "blackout" then
		if UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "CHINA_IS_ALLY") == 1 and UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "BRIGGS_DEAD") == 0 then
			Engine.StartLoadingCinematic("blackout_frontenda", false)
		else
			Engine.StartLoadingCinematic("blackout_frontendb", false)
		end
	elseif f3_arg0 == "angola_2" or f3_arg0 == "pakistan_3" or f3_arg0 == "karma_2" or f3_arg0 == "yemen" then
		Engine.StartLoadingCinematic("vtol_outro_1_frontend", false)
	elseif f3_arg0 == "haiti" then
		local f3_local0 = UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "MENENDEZ_DEAD_IN_HAITI") == 0
		local f3_local1 = UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "MASON_SR_DEAD") == 0
		local f3_local2 = UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "KARMA_DEAD_IN_KARMA") == 0 and UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "KARMA_DEAD_IN_COMMAND_CENTER") == 0 and (UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "KARMA_CAPTURED") == 0 or UIExpression.GetDStat(controller, "PlayerCareerStats", "storypoints", "SO_WAR_SOCOTRA_SUCCESS") == 1)
		if not f3_local0 then
			if not f3_local1 then
				Engine.StartLoadingCinematic("b3_revolution", false)
			else
				Engine.StartLoadingCinematic("evd;a2_vault_jr_dead;b3_revolution;evd", false)
			end
		elseif not f3_local1 then
			if f3_local2 then
				Engine.StartLoadingCinematic("b1_karma_alive2", false)
			else
				Engine.StartLoadingCinematic("b2_karma_dead2;c1_karma_dead;evn", false)
			end
		elseif f3_local2 then
			Engine.StartLoadingCinematic("evd;a2_vault_jr_dead;b1_karma_alive2;evd", false)
		else
			Engine.StartLoadingCinematic("evd;a2_vault_jr_dead;b2_karma_dead2;c1_karma_dead;evn", false)
		end
	else
		return false
	end
	return true
end
local function f0_local3__I_m_e_i_u_d(f4_arg0, f4_arg1)
	CoD.Briefing.showSkipButton = true
	local f4_local0 = UIExpression.GetPrimaryController()
	if f4_arg0.image then
		f4_arg0.image:setAlpha(1)
	end
	Engine.SetDvar("ui_drawSpinnerAfterMovie", 0)
	if f4_arg1.levelName == "frontend" then
		if UIExpression.DvarBool(nil, "ui_saveandquit") == 0 then
			if UIExpression.DvarInt(nil, "com_introPlayed") == 0 then
				CoD.Briefing.showSkipButton = false
				if not CoD.isWIIU then
					Engine.StartLoadingCinematic("dolby", false)
				end
				Engine.StartLoadingCinematic("treyarch", true)
				if Engine.GetProfileVarInt(f4_local0, "com_first_time") == 1 or CoD.isPC then
					Engine.StartLoadingCinematic("intro", true)
				end
			else
				if not f0_local2__0_3_y_f_g_x_g(f4_arg1.previousLevelName) and f4_arg1.previousLevelName ~= "" then
					Engine.StartLoadingCinematic("vtol_outro_2_frontend", false)
				end
				Engine.SetDvar("ui_drawSpinnerAfterMovie", 1)
			end
		else
			if f4_arg1.previousLevelName == "monsoon" or f4_arg1.previousLevelName == "pakistan" or f4_arg1.previousLevelName == "pakistan_2" or f4_arg1.previousLevelName == "pakistan_3" or f4_arg1.previousLevelName == "la_1" or f4_arg1.previousLevelName == "la_1b" or f4_arg1.previousLevelName == "la_2" or f4_arg1.previousLevelName == "haiti" then
				Engine.StartLoadingCinematic("vtol_outro_2_frontend", false)
			else
				Engine.StartLoadingCinematic("vtol_outro_1_frontend", false)
			end
			Engine.SetDvar("ui_drawSpinnerAfterMovie", 1)
		end
	elseif Engine.GameModeIsMode(CoD.GAMEMODE_RTS) then
		if f4_arg0.image then
			f4_arg0.image:setImage(nil)
			f4_arg0.image:setAlpha(0)
		end
		f4_arg0.rtsLoader = CoD.RTSLoader.new(f4_arg1.levelName)
		f4_arg0.rtsContainer:addElement(f4_arg0.rtsLoader)
		Engine.SetDvar("ui_luiLoadingScreen", 1)
	else
		if f4_arg1.levelName == "angola_2" or f4_arg1.levelName == "karma_2" or f4_arg1.levelName == "la_1b" or f4_arg1.levelName == "la_2" or f4_arg1.levelName == "pakistan_2" or f4_arg1.levelName == "pakistan_3" or f4_arg1.levelName == "panama_2" or f4_arg1.levelName == "panama_3" or f4_arg1.previousLevelName == "haiti" then
			CoD.Briefing.showSkipButton = false
		end
		if f4_arg1.previousLevelName ~= "frontend" and f4_arg1.previousLevelName ~= "so_cmp_frontend" and f4_arg1.previousLevelName ~= "" then
			local f4_local1 = UIExpression.TableLookup(nil, "sp/levelLookup.csv", 1, f4_arg1.previousLevelName, 0)
			local f4_local2 = UIExpression.TableLookup(nil, "sp/levelLookup.csv", 1, f4_arg1.levelName, 0)
			if f4_local1 < f4_local2 then
				f0_local2__0_3_y_f_g_x_g(f4_arg1.previousLevelName)
			end
		end
		local f4_local1 = ""
		if f4_arg1.levelName == "karma" then
			if UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "HARPER_SCARRED") == 1 then
				f4_local1 = f4_local1 .. "karma_load_b;"
			else
				f4_local1 = f4_local1 .. "karma_load_a;"
			end
		elseif f4_arg1.levelName == "yemen" then
			if UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "KARMA_DEAD_IN_KARMA") == 1 or UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "KARMA_CAPTURED") == 1 and UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "SO_WAR_SOCOTRA_SUCCESS") == 0 then
				f4_local1 = f4_local1 .. "yemen_load_2b;"
			else
				f4_local1 = f4_local1 .. "yemen_load_2a;"
			end
			f4_local1 = f4_local1 .. "yemen_load_3;"
		elseif f4_arg1.levelName == "blackout" then
		else
			f4_local1 = f4_local1 .. f4_arg1.levelName .. "_load;"
		end
		if f4_arg1.levelName == "blackout" then
			if UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "CHINA_IS_ALLY") == 1 then
				f4_local1 = f4_local1 .. "blackout_load_2b;"
			else
				f4_local1 = f4_local1 .. "blackout_load_2a;"
			end
			f4_local1 = f4_local1 .. "blackout_load_3;"
		elseif f4_arg1.levelName == "la_1" then
			if UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "CHINA_IS_ALLY") == 1 then
				f4_local1 = f4_local1 .. "la_1_load_2a;"
			else
				f4_local1 = f4_local1 .. "la_1_load_2b;"
			end
			f4_local1 = f4_local1 .. "la_1_load_3;"
		elseif f4_arg1.levelName == "haiti" then
			if UIExpression.GetDStat(f4_local0, "PlayerCareerStats", "storypoints", "CHINA_IS_ALLY") == 1 then
				f4_local1 = f4_local1 .. "haiti_load_2a;"
			else
				f4_local1 = f4_local1 .. "haiti_load_2b;"
			end
			f4_local1 = f4_local1 .. "haiti_load_3;"
		end
		Engine.StartLoadingCinematic(f4_local1, false)
		Engine.SetDvar("ui_drawSpinnerAfterMovie", 1)
	end
end
local function f0_local4__z_o_d_a_m_k_n(f5_arg0, f5_arg1)
	if f5_arg1.button == "left" then
		f5_arg0:processEvent({
			name = "button_action"
		})
	end
end
local function f0_local5__C_c_o_h_g_l_r(f6_arg0, f6_arg1)
	local f6_local0, f6_local1 = Engine.GetUserSafeArea()
	local f6_local2 = Dvar.ui_errorMessage:get()
	if f6_local2 ~= "" then
		f6_arg0.errorText = LUI.UIText.new({
			left = -f6_local0 / 2,
			top = 36,
			right = f6_local0 / 2,
			bottom = 36 + CoD.textSize.Condensed,
			leftAnchor = false,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false,
			font = CoD.fonts.Condensed,
			alignment = LUI.Alignment.Left
		})
		f6_arg0:addElement(f6_arg0.errorText)
		f6_arg0.errorText:setText(f6_local2)
		Dvar.ui_errorMessage:set("")
	end
	if CoD.Briefing.showSkipButton then
		if not Engine.GameModeIsMode(CoD.GAMEMODE_RTS) then
			f6_arg0.continueButton:registerEventHandler("hide_continue_button", CoD.Briefing.HideContinueButton)
			f6_arg0.continueButton:addElement(LUI.UITimer.new(5000, "hide_continue_button", true, f6_arg0.continueButton))
		end
		f6_arg0.continueButton:beginAnimation("show", 1000)
		f6_arg0.continueButton:setAlpha(1)
	end
	LUI.UIButton.gainFocus(f6_arg0.continueButton, f6_arg1)
end
local function f0_local6__A_g_r_h_q_h_s(f7_arg0, f7_arg1)
	f7_arg0.image:setShaderVector(0, f7_arg1.xstart, f7_arg1.xend, f7_arg1.ystart, f7_arg1.yend)
end
local function f0_local7__5_a_H_w_p_t(f8_arg0, f8_arg1)
	if Engine.GameModeIsMode(CoD.GAMEMODE_RTS) then
		f8_arg0:setImage(nil)
		f8_arg0:setAlpha(0)
	elseif UIExpression.IsCinematicWebm() == 1 then
		if not f8_arg0.iswebm then
			f8_arg0:setImage(RegisterMaterial("webm_720p"))
			f8_arg0.iswebm = true
		end
	elseif f8_arg0.iswebm then
		f8_arg0:setImage(RegisterMaterial("cinematic"))
		f8_arg0.iswebm = false
	end
end
function CoD.Briefing.HideContinueButton(f9_arg0, f9_arg1)
	f9_arg0:beginAnimation("hide", 1000)
	f9_arg0:setAlpha(0)
end
LUI.createMenu.Briefing = function ()
	local f10_local0 = LUI.UIElement.new()
	f10_local0:setLeftRight(true, true, 0, 0)
	f10_local0:setTopBottom(true, true, 0, 0)
	Engine.SetDvar("r_loadingScreen", 1)
	f10_local0.image = LUI.UIImage.new()
	f10_local0.image:setLeftRight(true, true, 0, 0)
	if CoD.isPC then
		local f10_local1 = 720 * Engine.GetAspectRatio() * 0.5625
		local f10_local2 = (720 - f10_local1) / 2
		f10_local0.image:setTopBottom(true, true, f10_local2, -f10_local2)
	elseif Dvar.wideScreen:get() == true then
		f10_local0.image:setTopBottom(true, true, 0, 0)
	else
		f10_local0.image:setTopBottom(true, true, 90, -90)
	end
	f10_local0.image:setImage(RegisterMaterial("cinematic"))
	f10_local0.image.iswebm = false
	f10_local0.image:setShaderVector(0, 0, 0, 0, 0)
	f10_local0:addElement(f10_local0.image)
	local f10_local1, f10_local2 = Engine.GetUserSafeArea()
	f10_local0.safearea = LUI.UIElement.new()
	f10_local0.safearea:setLeftRight(false, false, -f10_local1 / 2, f10_local1 / 2)
	f10_local0.safearea:setTopBottom(false, false, -f10_local2 / 2, f10_local2 / 2)
	f10_local0:addElement(f10_local0.safearea)
	local f10_local3 = LUI.UIElement.new()
	f10_local3:setLeftRight(true, true, 0, 0)
	f10_local3:setTopBottom(true, true, 0, 0)
	f10_local3:setupCinematicSubtitles()
	f10_local0.safearea:addElement(f10_local3)
	local f10_local4 = LUI.UIElement.new()
	f10_local4:setLeftRight(true, true, 0, 0)
	f10_local4:setTopBottom(true, true, 0, 0)
	f10_local0.rtsContainer = f10_local4
	f10_local0:addElement(f10_local0.rtsContainer)
	local f10_local5 = {
		GetTextDimensions(Engine.Localize("PLATFORM_SKIP"), CoD.fonts.Condensed, CoD.textSize.Condensed)
	}
	local f10_local6 = 15
	local f10_local7 = 15
	f10_local0.continueButton = LUI.UIButton.new()
	f10_local0.continueButton:setLeftRight(false, false, -f10_local1, f10_local1 / 2 - f10_local6)
	f10_local0.continueButton:setTopBottom(false, false, f10_local2 / 2 - CoD.textSize.Condensed - f10_local7, f10_local2 / 2 - f10_local7)
	f10_local0.continueButton:setAlignment(LUI.Alignment.Right)
	f10_local0.continueButton:setAlpha(0)
	f10_local0.continueButton:setActionEventName("briefing_startplay")
	f10_local0:addElement(f10_local0.continueButton)
	f10_local0.continueButton:addElement(CoD.ButtonPrompt.new("start", "", f10_local0, "briefing_startplay", true))
	f10_local0.continueButton.label = LUI.UIText.new()
	f10_local0.continueButton.label:setLeftRight(true, true, 0, 0)
	f10_local0.continueButton.label:setTopBottom(true, true, 0, 0)
	f10_local0.continueButton.label:setFont(CoD.fonts.Condensed)
	f10_local0.continueButton.label:setAlignment(LUI.Alignment.Right)
	f10_local0.continueButton:addElement(f10_local0.continueButton.label)
	f10_local0.continueButton.label:setText(Engine.Localize("PLATFORM_SKIP"))
	f10_local0.continueButton:setHandleMouse(false)
	f10_local0:registerEventHandler("mouseup", f0_local4__z_o_d_a_m_k_n)
	f10_local0:registerEventHandler("briefing_hide", f0_local0__E_h_f_c_n_n)
	f10_local0:registerEventHandler("briefing_displaycontinue", f0_local5__C_c_o_h_g_l_r)
	f10_local0:registerEventHandler("briefing_startplay", f0_local1__Y_t_p_f_s_j_j)
	f10_local0:registerEventHandler("briefing_startcinematic", f0_local3__I_m_e_i_u_d)
	f10_local0:registerEventHandler("briefing_setmaturefilter", f0_local6__A_g_r_h_q_h_s)
	f10_local0.image:registerEventHandler("briefing_updateimage", f0_local7__5_a_H_w_p_t)
	f10_local0:addElement(LUI.UITimer.new(16, "briefing_updateimage", false, f10_local0.image))
	return f10_local0
end
