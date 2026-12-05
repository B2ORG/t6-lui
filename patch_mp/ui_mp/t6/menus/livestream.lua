CoD.LiveStream = {}
CoD.LiveStream.PerformBanChecks = false
function CoD.LiveStream.CanPostOnFacebook()
	local f1_local0, f1_local1 = Engine.GetSocialCapabilities()
	if Dvar.fbEnabled:get() == true and f1_local0 and f1_local1 then
		return true
	end
	return false
end
function CoD.LiveStream.CanPostOnTwitter()
	local f2_local0, f2_local1 = Engine.GetSocialCapabilities()
	if UIExpression.DvarBool(nil, "twEnabled") == 1 and f2_local0 then
		return true
	end
	return false
end
function CoD.LiveStream.TwitchEnabled()
	if UIExpression.DvarBool(nil, "webm_encTwitchEnabled") == 1 or UIExpression.GetIsSuperUser() == 1 then
		return true
	end
	return false
end
local function f0_local0_0_d_y_c_g_r_q(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg1.controller
	Dvar.webm_httpAuthMode:set("youtube")
	Dvar.webm_httpUploadUrl:set(Dvar.webm_httpUploadUrlYouTube:get())
	f4_arg0:goBack()
	if not Engine.IsYouTubeAccountChecked(f4_local0) or not Engine.IsYouTubeAccountRegistered(f4_local0) then
		CoD.perController[f4_local0].activatingLiveStream = true
		f4_arg0.occludedMenu:openPopup("YouTube_Connect", f4_local0)
		CoD.perController[f4_local0].activatingLiveStream = nil
	else
		f4_arg0.occludedMenu:openPopup("LiveStreamTOS", f4_local0)
	end
end
local function f0_local1_W_r_w_a_j_t_r(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg1.controller
	Dvar.webm_httpAuthMode:set("twitch")
	Dvar.webm_httpUploadUrl:set(Dvar.webm_httpUploadUrlTwitch:get())
	f5_arg0:goBack()
	if not Engine.IsTwitchAccountRegistered(f5_local0) then
		CoD.perController[f5_local0].activatingLiveStream = true
		f5_arg0.occludedMenu:openPopup("Twitch_Connect", f5_local0)
		CoD.perController[f5_local0].activatingLiveStream = nil
	else
		local f5_local1 = Engine.GetTwitchAccountInfo(f5_local0)
		Dvar.webm_httpAuthToken:set(f5_local1.authToken)
		f5_arg0.occludedMenu:openPopup("LiveStreamTOS", f5_local0)
	end
end
LUI.createMenu.LiveStream_ChooseMode = function (f6_arg0)
	local f6_local0 = CoD.Popup.SetupPopupChoice("LiveStream_ChooseMode", f6_arg0)
	f6_local0.title:setText(Engine.Localize("MENU_LIVESTREAM_CHOOSE_MODE"))
	f6_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_CHOOSE_MODE_DESC"))
	f6_local0:addBackButton()
	f6_local0.choiceA:setLabel(Engine.Localize("MENU_YOUTUBE"))
	f6_local0.choiceB:setLabel(Engine.Localize("MENU_TWITCH"))
	f6_local0.choiceA:setActionEventName("livestream_mode_youtube")
	f6_local0.choiceA:processEvent({
		name = "gain_focus"
	})
	f6_local0.choiceB:setActionEventName("livestream_mode_twitch")
	if not Engine.IsTwitchAccountChecked(f6_arg0) then
		f6_local0.choiceB:disable()
	end
	f6_local0:registerEventHandler("livestream_mode_youtube", f0_local0_0_d_y_c_g_r_q)
	f6_local0:registerEventHandler("livestream_mode_twitch", f0_local1_W_r_w_a_j_t_r)
	return f6_local0
end
local function f0_local2_D_e_z_a_F_f_a(f7_arg0, f7_arg1)
	if Engine.WebM_camera_IsEnabled() then
		Engine.WebM_camera_Disable()
	end
	if Dvar.webm_httpAuthMode:get() == "twitch" then
		Dvar.webm_encStreamEnabled:set(false)
	end
	local f7_local0 = Engine.LivestreamDisableAsync()
	if f7_local0 then
		f7_arg0.occludedMenu.skipUpdates = nil
		f7_arg0:goBack()
		f7_arg0.occludedMenu:processEvent({
			name = "livestream_update_state",
			controller = f7_arg0:getOwner(),
			disabled = true
		})
	end
end
LUI.createMenu.LiveStream_Disable = function (f8_arg0)
	local f8_local0 = CoD.Popup.SetupPopupBusy("LiveStream_Disable")
	f8_local0:setOwner(f8_arg0)
	f8_local0.title:setText(Engine.Localize("MENU_LIVESTREAM_DISABLING"))
	f8_local0:registerEventHandler("check_for_disable_complete", f0_local2_D_e_z_a_F_f_a)
	f8_local0.pollTimer = LUI.UITimer.new(200, {
		name = "check_for_disable_complete",
		controller = f8_arg0
	})
	f8_local0:addElement(f8_local0.pollTimer)
	return f8_local0
end
local function f0_local3_D_f_k_a_t_a_A(f9_arg0)
	return Engine.YouTube_Get(f9_arg0)
end
local function f0_local4_0_k_o_e_l_t_p(f10_arg0)
	if CoD.LiveStream.PerformBanChecks == true and Engine.IsFeatureBanned(CoD.FEATURE_BAN_LIVE_STREAMING) then
		Engine.ExecNow(f10_arg0.controller, "banCheck " .. CoD.FEATURE_BAN_LIVE_STREAMING)
		return
	end
	if f10_arg0.parentButton.active ~= true then
		return
	end
	if f10_arg0.value == 1 then
		if not Engine.IsLivestreamEnabled() then
			if Dvar.webm_httpAuthMode:get() == "youtube" then
				Engine.YouTube_Set({
					controlerIndex = f10_arg0.controller
				})
			elseif Dvar.webm_httpAuthMode:get() == "twitch" then
				local f10_local0 = Engine.GetTwitchAccountInfo(controller)
				Engine.Twitch_Set({
					user = string.lower(f10_local0.userName)
				})
				Dvar.webm_encStreamEnabled:set(true)
			end
			Engine.LivestreamEnable(f10_arg0.controller)
			Dvar.webm_encStreamEnabled:set(true)
			f10_arg0.parentMenu.errorOpen = nil
		end
	elseif Engine.IsLivestreamEnabled() then
		if Engine.WebM_camera_IsEnabled() then
			Engine.WebM_camera_Disable()
			f10_arg0.parentMenu.occludedMenu:processEvent({
				name = "update_livestream_camera"
			})
		end
		f10_arg0.parentMenu.skipUpdates = true
		f10_arg0.parentMenu:openPopup("LiveStream_Disable", f10_arg0.controller)
	end
	LiveStream_UpdateCameraStateBasedOnStreaming(f10_arg0.parentMenu, true)
	LiveStream_UpdateButtonsBasedOnStreaming(f10_arg0.parentMenu)
end
local function f0_local5_Z_a_0_Y_a_Z_(f11_arg0)
	if CoD.LiveStream.PerformBanChecks == true and Engine.IsFeatureBanned(CoD.FEATURE_BAN_LIVE_STREAMING_CAMERA) then
		Engine.ExecNow(f11_arg0.controller, "banCheck " .. CoD.FEATURE_BAN_LIVE_STREAMING_CAMERA)
		return
	end
	if f11_arg0.parentButton.active ~= true then
		return
	end
	if f11_arg0.value == 1 then
		if Engine.IsLivestreamEnabled() and Engine.WebM_camera_IsAvailable() and not Engine.WebM_camera_IsEnabled() then
			Engine.WebM_camera_Enable("livestream_cam")
			f11_arg0.parentMenu.occludedMenu:processEvent({
				name = "update_livestream_camera"
			})
		end
	elseif Engine.WebM_camera_IsEnabled() then
		Engine.WebM_camera_Disable()
		f11_arg0.parentMenu.occludedMenu:processEvent({
			name = "update_livestream_camera"
		})
	end
end
function LiveStream_UpdateCameraButtonState(f12_arg0)
	if UIExpression.DvarBool(nil, "webm_encAllowCamera") == 0 then
		return
	end
	local f12_local0 = false
	local f12_local1 = f12_arg0:getOwner()
	if UIExpression.DvarBool(nil, "webm_encIdentityVerificationRequired") == 0 then
		f12_local0 = true
	end
	if Dvar.webm_httpAuthMode:get() == "youtube" then
		local f12_local2 = f0_local3_D_f_k_a_t_a_A(f12_local1)
		if f12_local2 ~= nil and f12_local2.identityVerified == true then
			f12_local0 = true
		end
	else
		f12_local0 = true
	end
	if not Engine.WebM_camera_IsAvailable() or not Engine.IsLivestreamEnabled() or not f12_local0 then
		if f12_arg0.buttonList.visionCamera.disabled == nil then
			f12_arg0.buttonList.visionCamera:disable()
		end
	elseif f12_arg0.buttonList.visionCamera.disabled then
		f12_arg0.buttonList.visionCamera:enable()
	end
	local f12_local2 = f12_arg0.buttonList.visionCamera.hintText
	if not Engine.WebM_camera_IsAvailable() then
		f12_arg0.buttonList.visionCamera.hintText = Engine.Localize("PLATFORM_TOGGLE_CAMERA_NOT_ATTACHED")
	elseif not Engine.IsLivestreamEnabled() then
		f12_arg0.buttonList.visionCamera.hintText = Engine.Localize("PLATFORM_TOGGLE_CAMERA_LIVE_STREAM_NOT_ENABLED")
	elseif not f12_local0 then
		f12_arg0.buttonList.visionCamera.hintText = Engine.Localize("PLATFORM_TOGGLE_CAMERA_SMS_VERIFICATION_FAILED", UIExpression.DvarString(nil, "YouTube_verifyUrl"))
	else
		f12_arg0.buttonList.visionCamera.hintText = Engine.Localize("PLATFORM_TOGGLE_CAMERA_DESC")
	end
	if f12_arg0.buttonList.visionCamera:isInFocus() and f12_local2 ~= f12_arg0.buttonList.visionCamera.hintText then
		f12_arg0.buttonList:updateHintText(f12_arg0.buttonList.visionCamera)
	end
end
function LiveStream_UpdateCameraStateBasedOnStreaming(f13_arg0, f13_arg1)
	if not Engine.IsLivestreamEnabled() then
		if Engine.WebM_camera_IsEnabled() then
			Engine.WebM_camera_Disable()
			f13_arg0.updateOccludedMenu = true
		end
	elseif not Engine.WebM_camera_IsAvailable() and Engine.WebM_camera_IsEnabled() then
		Engine.WebM_camera_Disable()
		f13_arg0.updateOccludedMenu = true
	end
	if f13_arg1 then
		LiveStream_UpdateCameraButtonState(f13_arg0)
	end
end
function LiveStream_UpdateButtonsBasedOnStreaming(f14_arg0)
	local f14_local0 = f14_arg0:getOwner()
	if Engine.IsLivestreamEnabled() and Dvar.webm_encStreamEnabled:get() and CoD.LiveStream.GetLiveStreamUrl(f14_local0, true) then
		local f14_local1 = CoD.LiveStream.GetLiveStreamUrl(f14_local0, true)
		if f14_arg0.buttonList.sendToFacebook ~= nil and f14_local1 ~= nil and f14_arg0.buttonList.sendToFacebook.disabled then
			f14_arg0.buttonList.sendToFacebook:enable()
		end
		if f14_arg0.buttonList.sendToTwitter ~= nil and f14_local1 ~= nil and f14_arg0.buttonList.sendToTwitter.disabled then
			f14_arg0.buttonList.sendToTwitter:enable()
		end
	else
		if f14_arg0.buttonList.sendToFacebook ~= nil and f14_arg0.buttonList.sendToFacebook.disabled == nil then
			f14_arg0.buttonList.sendToFacebook:disable()
		end
		if f14_arg0.buttonList.sendToTwitter ~= nil and f14_arg0.buttonList.sendToTwitter.disabled == nil then
			f14_arg0.buttonList.sendToTwitter:disable()
		end
	end
end
local function f0_local6_O_Z_q_v_a_i_(f15_arg0)
	local f15_local0 = f15_arg0:getOwner()
	local f15_local1 = f15_arg0:getParent()
	if f15_arg0.skipUpdates then
		return
	end
	if Dvar.webm_httpAuthMode:get() == "twitch" then
		if Engine.IsLivestreamEnabled() and f15_local1 ~= nil then
			if Dvar.webm_encStreamEnabled:get() then
				local f15_local2 = CoD.LiveStream.GetLiveStreamUrl(f15_local0, true)
				if f15_local2 ~= nil then
					f15_arg0.liveStreamUrl:setText(Engine.Localize("MENU_LIVESTREAM_URL", f15_local2))
				else
					f15_arg0.liveStreamUrl:setText("")
				end
				f15_arg0.liveStreamUrl:setTopBottom(true, false, f15_arg0.miscStatusText.y, f15_arg0.miscStatusText.y + CoD.textSize.Default)
				f15_arg0.miscStatusText:setText("")
			elseif not f15_arg0.errorOpen then
				f15_arg0:openPopup("LiveStream_Error", f15_local0)
				f15_arg0.errorOpen = true
				if Dvar.webm_twitchLasterror:get() == 401 then
					f15_arg0.sessionExpired = true
				end
			end
		else
			f15_arg0.liveStreamUrl:setText("")
			f15_arg0.miscStatusText:setText("")
		end
	elseif Dvar.webm_httpAuthMode:get() == "youtube" then
		local f15_local2 = f0_local3_D_f_k_a_t_a_A(f15_local0)
		if Engine.IsLivestreamEnabled() and f15_local2 ~= nil and f15_local1 ~= nil then
			if f15_local2.error and f15_arg0.errorOpen == nil then
				f15_arg0:openPopup("LiveStream_Error", f15_local0)
				f15_arg0.errorOpen = true
			else
				local f15_local3
				local f15_local4, f15_local5, f15_local6, f15_local7 = CoD.LiveStream.GetStatusColor(f15_local0, f15_local2.viewers)
				if f15_local2.viewers < Dvar.YouTube_minViewersToStartStream:get() then
					f15_arg0.miscStatusText:setText(Engine.Localize("MENU_LIVESTREAM_MIN_VIEWERS_NEEDED", Dvar.YouTube_minViewersToStartStream:get()))
					f15_local3 = true
				else
					f15_arg0.miscStatusText:setText("")
					f15_local3 = false
				end
				f15_arg0.miscStatusText:setRGB(f15_local4, f15_local5, f15_local6)
				f15_arg0.miscStatusText:setAlpha(f15_local7)
				local f15_local8 = CoD.LiveStream.GetLiveStreamUrl(f15_local0, true)
				if f15_local8 ~= nil then
					f15_arg0.liveStreamUrl:setText(Engine.Localize("MENU_LIVESTREAM_URL", f15_local8))
				else
					f15_arg0.liveStreamUrl:setText("")
				end
				if f15_local3 then
					f15_arg0.liveStreamUrl:setTopBottom(true, false, f15_arg0.liveStreamUrl.y, f15_arg0.liveStreamUrl.y + CoD.textSize.Default)
				else
					f15_arg0.liveStreamUrl:setTopBottom(true, false, f15_arg0.miscStatusText.y, f15_arg0.miscStatusText.y + CoD.textSize.Default)
				end
			end
		else
			f15_arg0.liveStreamUrl:setText("")
			f15_arg0.miscStatusText:setText("")
		end
	end
end
local function f0_local7_C_o_g_d_c_b_o(f16_arg0, f16_arg1)
	local f16_local0 = f16_arg0:getOwner()
	CoD.LiveStream.UpdateViewersIcon(f16_arg0.viewersWidget.viewersCountIcon, f16_local0, CoD.LiveStream.GetViewerCount(f16_local0))
	CoD.LiveStream.UpdateViewersText(f16_arg0.viewersWidget.viewersCountText, f16_local0, CoD.LiveStream.GetViewerCount(f16_local0))
	if f16_arg0.updateOccludedMenu and f16_arg0.occludedMenu ~= nil then
		f16_arg0.occludedMenu:processEvent({
			name = "update_livestream_camera"
		})
		f16_arg0.updateOccludedMenu = nil
	end
	f0_local6_O_Z_q_v_a_i_(f16_arg0)
	LiveStream_UpdateCameraButtonState(f16_arg0)
	LiveStream_UpdateButtonsBasedOnStreaming(f16_arg0)
end
local function f0_local8_L_d_p_a_q_l_Z(f17_arg0, f17_arg1)
	local f17_local0 = f17_arg1.controller
	if f17_arg1.disabled == true then
		f17_arg0.buttonList.liveStreaming:setChoice(0)
		if UIExpression.DvarBool(nil, "webm_encAllowCamera") == 1 then
			f17_arg0.buttonList.visionCamera:setChoice(0)
		end
		if f17_arg0.sessionExpired and Dvar.webm_httpAuthMode:get() == "twitch" then
			f17_arg0.sessionExpired = nil
			f17_arg0:goBack(f17_local0)
			Engine.Exec(f17_local0, "twitchUnregister")
			f17_arg0.occludedMenu:openPopup("Twitch_Connect", f17_local0)
		end
	end
	LiveStream_UpdateCameraStateBasedOnStreaming(f17_arg0, true)
	LiveStream_UpdateButtonsBasedOnStreaming(f17_arg0)
end
local function f0_local9_k_q_v_a_h_q_e(f18_arg0, f18_arg1)
	local f18_local0 = f18_arg1.controller
	if Engine.IsFacebookLinked(f18_local0) then
		if CoD.LiveStream.GetLiveStreamUrl(f18_local0, false) then
			Engine.FacebookPost(f18_arg1.controller, "message", Engine.Localize("MENU_LIVESTREAM_FACEBOOK_MESSAGE", CoD.LiveStream.GetLiveStreamUrl(f18_local0, false)), "link", CoD.LiveStream.GetLiveStreamUrl(f18_local0, false), "picture", Dvar.YouTube_slateImageUrl:get(), "name", Engine.Localize("MENU_LIVESTREAM_FACEBOOK_LINK_TITLE"), "caption", Engine.Localize("MENU_LIVESTREAM_FACEBOOK_LINK_CAPTION"), "description", Engine.Localize("MENU_LIVESTREAM_FACEBOOK_LINK_DESC"))
			f18_arg0:openPopup("LiveStream_Facebook_Post_Success", f18_local0)
		end
	else
		f18_arg0:openPopup("LiveStream_Facebook_Link_Account", f18_local0)
	end
end
local function f0_local10__9_n_l_x_u_j(f19_arg0, f19_arg1)
	local f19_local0 = f19_arg1.controller
	if Engine.IsTwitterAccountRegistered(f19_local0) then
		if CoD.LiveStream.GetLiveStreamUrl(f19_local0, true) then
			f19_arg0:openPopup("LiveStream_Twitter_Post", f19_local0)
		end
	else
		f19_arg0:openPopup("LiveStream_Twitter_Link_Account", f19_local0)
	end
end
LUI.createMenu.LiveStream = function (f20_arg0, f20_arg1)
	CoD.LiveStream.PerformBanChecks = false
	local f20_local0 = CoD.Menu.New("LiveStream")
	f20_local0:addLargePopupBackground()
	f20_local0:setOwner(f20_arg0)
	f20_local0.errorOpen = nil
	f20_local0:addTitle(Engine.Localize("MENU_LIVESTREAMING_CAPS"))
	f20_local0:addSelectButton()
	f20_local0:addBackButton()
	f20_local0:registerEventHandler("livestream_update", f0_local7_C_o_g_d_c_b_o)
	f20_local0:registerEventHandler("livestream_update_state", f0_local8_L_d_p_a_q_l_Z)
	f20_local0:registerEventHandler("livestream_send_to_facebook", f0_local9_k_q_v_a_h_q_e)
	f20_local0:registerEventHandler("livestream_send_to_twitter", f0_local10__9_n_l_x_u_j)
	if CoD.isMultiplayer and not CoD.isZombie then
		local f20_local1 = CoD.MiniIdentity.GetMiniIdentity(f20_arg0)
		f20_local0:addElement(f20_local1)
	end
	f20_local0.buttonList = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0 + CoD.ButtonList.DefaultWidth - 20,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.Menu.TitleHeight + CoD.CoD9Button.Height,
		bottom = CoD.Menu.TitleHeight + 720
	})
	f20_local0:addElement(f20_local0.buttonList)
	if CoD.isPC then
		local f20_local1 = 380
		f20_local0.buttonList:setLeftRight(true, false, 0, f20_local1)
	end
	if (f20_arg1 ~= nil and f20_arg1.isHost or Dvar.r_stereo3DOn:get() or not Engine.CanLivestream() or not Dvar.hiDef:get()) and Engine.IsLivestreamEnabled() then
		Engine.LivestreamDisable(f20_arg0)
	end
	local f20_local1
	if Engine.IsLivestreamEnabled() then
		f20_local1 = 1
	else
		f20_local1 = 0
	end
	local f20_local2 = f20_local0.buttonList:addLeftRightSelector(Engine.Localize("MENU_LIVESTREAMING_CAPS"), f20_local1)
	f20_local2.hintText = Engine.Localize("MENU_TOGGLE_LIVESTREAM_DESC")
	f20_local2.strings = {
		Engine.Localize("MENU_OFF_CAPS"),
		Engine.Localize("MENU_ON_CAPS")
	}
	f20_local2.values = {
		0,
		1
	}
	f20_local2.active = false
	for f20_local6 = 1, #f20_local2.strings do
		f20_local2:addChoice(Engine.Localize(f20_local2.strings[f20_local6]), f0_local4_0_k_o_e_l_t_p, {
			value = f20_local2.values[f20_local6],
			controller = f20_arg0,
			parentButton = f20_local2,
			parentMenu = f20_local0
		})
	end
	f20_local2.active = true
	f20_local0.buttonList.liveStreaming = f20_local2
	if f20_arg1 ~= nil and f20_arg1.isHost then
		f20_local0.buttonList.liveStreaming:disable()
		f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("MENU_LIVESTREAMING_DISABLED_FOR_HOST")
	elseif Dvar.r_stereo3DOn:get() or Dvar.r_dualPlayEnable:get() then
		f20_local0.buttonList.liveStreaming:disable()
		f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("MENU_LIVESTREAMING_DISABLED_FOR_3D")
	elseif not Dvar.hiDef:get() then
		f20_local0.buttonList.liveStreaming:disable()
		if CoD.isPC then
			f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("PLATFORM_LIVESTREAMING_DISABLED_FOR_SD")
		else
			f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("MENU_LIVESTREAMING_DISABLED_FOR_SD")
		end
	elseif UIExpression.GetUsedControllerCount() > 1 then
		f20_local0.buttonList.liveStreaming:disable()
		f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("MENU_LIVESTREAMING_DISABLED_FOR_MORE_THAN_ONE_LOCAL_PLAYER")
	elseif not Engine.CanLivestream() then
		local f20_local3 = Dvar.webm_lq_bandwidth:get() / 1000000
		local f20_local4 = string.format("%.1f", f20_local3)
		f20_local0.buttonList.liveStreaming:disable()
		f20_local0.buttonList.liveStreaming.hintText = Engine.Localize("MENU_LIVESTREAMING_DISABLED_FOR_UPLOAD_BANDWIDTH", f20_local4)
	end
	LiveStream_UpdateCameraStateBasedOnStreaming(f20_local0, false)
	if UIExpression.DvarBool(nil, "webm_encAllowCamera") == 1 then
		local f20_local3
		if Engine.WebM_camera_IsEnabled() then
			f20_local3 = 1
		else
			f20_local3 = 0
		end
		local f20_local4 = f20_local0.buttonList:addLeftRightSelector(Engine.Localize("PLATFORM_TOGGLE_CAMERA_CAPS"), f20_local3)
		f20_local4.strings = {
			Engine.Localize("MENU_OFF_CAPS"),
			Engine.Localize("MENU_ON_CAPS")
		}
		f20_local4.values = {
			0,
			1
		}
		f20_local4.active = false
		for f20_local8 = 1, #f20_local4.strings do
			f20_local4:addChoice(Engine.Localize(f20_local4.strings[f20_local8]), f0_local5_Z_a_0_Y_a_Z_, {
				value = f20_local4.values[f20_local8],
				controller = f20_arg0,
				parentButton = f20_local4,
				parentMenu = f20_local0
			})
		end
		f20_local4.active = true
		f20_local0.buttonList.visionCamera = f20_local4
		LiveStream_UpdateCameraStateBasedOnStreaming(f20_local0, true)
	end
	f20_local0.buttonList:addSpacer(CoD.CoD9Button.Height / 2)
	if CoD.LiveStream.CanPostOnFacebook() then
		local f20_local3 = f20_local0.buttonList:addButton(Engine.Localize("MENU_LIVESTREAM_SEND_TO_FACEBOOK"))
		f20_local3.hintText = Engine.Localize("MENU_LIVESTREAM_SEND_TO_FACEBOOK_DESC")
		f20_local3:setActionEventName("livestream_send_to_facebook")
		f20_local0.buttonList.sendToFacebook = f20_local3
	end
	if CoD.LiveStream.CanPostOnTwitter() then
		local f20_local3 = f20_local0.buttonList:addButton(Engine.Localize("MENU_LIVESTREAM_SEND_TO_TWITTER"))
		f20_local3.hintText = Engine.Localize("MENU_LIVESTREAM_SEND_TO_TWITTER_DESC")
		f20_local3:setActionEventName("livestream_send_to_twitter")
		f20_local0.buttonList.sendToTwitter = f20_local3
	end
	LiveStream_UpdateButtonsBasedOnStreaming(f20_local0)
	f20_local0.buttonList:processEvent({
		name = "gain_focus"
	})
	local f20_local3 = 120
	local f20_local4 = 400
	local f20_local5 = 120
	local f20_local6 = LUI.UIElement.new()
	f20_local6:setLeftRight(false, true, -f20_local4, 0)
	f20_local6:setTopBottom(true, false, f20_local3, f20_local3 + f20_local5)
	f20_local6:setAlignment(LUI.Alignment.Left)
	f20_local0:addElement(f20_local6)
	local f20_local7 = LUI.UIElement.new()
	f20_local7:setLeftRight(true, true, 0, 0)
	f20_local7:setTopBottom(true, false, 0, f20_local5 - 20)
	f20_local6:addElement(f20_local7)
	local f20_local8 = CoD.GetInformationContainer()
	f20_local7:addElement(f20_local8)
	if Dvar.webm_httpAuthMode:get() == "youtube" then
		local f20_local9 = LUI.UIImage.new()
		f20_local9:setLeftRight(false, true, -125, -5)
		f20_local9:setTopBottom(true, false, 0, 50)
		f20_local9:setImage(RegisterMaterial("youtube_logo"))
		f20_local7:addElement(f20_local9)
	elseif Dvar.webm_httpAuthMode:get() == "twitch" then
		local f20_local9 = LUI.UIImage.new()
		f20_local9:setLeftRight(false, true, -125, -5)
		f20_local9:setTopBottom(true, false, 0, 50)
		f20_local9:setImage(RegisterMaterial("twitch_logo"))
		f20_local7:addElement(f20_local9)
	end
	local f20_local9 = 10
	local f20_local10 = 5
	local f20_local11 = CoD.LiveStream.GetStatusWidget(f20_arg0, LUI.Alignment.Left)
	f20_local11:setLeftRight(true, true, f20_local9, 0)
	f20_local11:setTopBottom(true, false, f20_local10, f20_local10 + CoD.textSize.Default)
	f20_local7:addElement(f20_local11)
	local f20_local12 = CoD.LiveStream.GetViewersWidget(RegisterMaterial("menu_livestream_icon_none"), 32, 64, LUI.Alignment.Center, CoD.fonts.Big, CoD.textSize.Big)
	f20_local7:addElement(f20_local12)
	f20_local0.viewersWidget = f20_local12
	CoD.LiveStream.UpdateViewersIcon(f20_local0.viewersWidget.viewersCountIcon, f20_arg0, CoD.LiveStream.GetViewerCount(f20_arg0))
	CoD.LiveStream.UpdateViewersText(f20_local0.viewersWidget.viewersCountText, f20_arg0, CoD.LiveStream.GetViewerCount(f20_arg0))
	local f20_local13 = LUI.UIElement.new()
	f20_local13:setLeftRight(true, true, 0, 0)
	f20_local13:setTopBottom(true, false, 98, 98 + CoD.textSize.Default + 4)
	f20_local6:addElement(f20_local13)
	local f20_local14 = CoD.GetInformationContainer()
	f20_local13:addElement(f20_local14)
	local f20_local15 = Engine.Localize("MENU_VIEWERS")
	local f20_local16 = {
		GetTextDimensions(f20_local15, CoD.fonts.Default, CoD.textSize.Default)
	}
	local f20_local17 = f20_local16[3]
	local f20_local18 = LUI.UIText.new()
	f20_local18:setLeftRight(false, false, -f20_local17 / 2, f20_local17 / 2)
	f20_local18:setTopBottom(false, false, -CoD.textSize.Default / 2, CoD.textSize.Default / 2)
	f20_local18:setFont(CoD.fonts.Default)
	f20_local18:setText(f20_local15)
	f20_local13:addElement(f20_local18)
	local f20_local19 = f20_local3 + f20_local5 + 10
	f20_local0.miscStatusText = LUI.UITightText.new()
	f20_local0.miscStatusText:setLeftRight(false, true, -f20_local4, 0)
	f20_local0.miscStatusText:setTopBottom(true, false, f20_local19, f20_local19 + CoD.textSize.Default)
	f20_local0.miscStatusText:setAlignment(LUI.Alignment.Left)
	f20_local0.miscStatusText:setFont(CoD.fonts.Default)
	f20_local0.miscStatusText.y = f20_local19
	f20_local0:addElement(f20_local0.miscStatusText)
	f20_local19 = f20_local19 + 80
	f20_local0.liveStreamUrl = LUI.UITightText.new()
	f20_local0.liveStreamUrl:setLeftRight(false, true, -f20_local4, 0)
	f20_local0.liveStreamUrl:setTopBottom(true, false, f20_local19, f20_local19 + CoD.textSize.Default)
	f20_local0.liveStreamUrl:setAlignment(LUI.Alignment.Left)
	f20_local0.liveStreamUrl:setFont(CoD.fonts.Default)
	f20_local0.liveStreamUrl.y = f20_local19
	f20_local0:addElement(f20_local0.liveStreamUrl)
	local f20_local20 = 860
	local f20_local21 = 120
	local f20_local22 = Engine.GetPlayerGroupCountInt("streaming/0") * Dvar.webm_usersWaitingToStream:get()
	local f20_local23 = Engine.GetPlayerGroupCountInt("streaming/1") * Dvar.webm_usersStreaming:get()
	local f20_local24 = Dvar.webm_highActivityThreshold:get()
	local f20_local25 = "normal"
	if f20_local24 < f20_local22 + f20_local23 then
		f20_local25 = "high"
	end
	local f20_local26
	local f20_local27
	local f20_local28
	local f20_local29
	local f20_local30
	if f20_local25 == "normal" then
		f20_local29 = Engine.Localize("MENU_LIVESTREAM_USAGE_NORMAL")
		f20_local30 = Engine.Localize("MENU_LIVESTREAM_NETWORK_STATUS_DESCRIPTION_NORMAL")
		f20_local26 = 0.21
		f20_local27 = 0.7
		f20_local28 = 0.7
	else
		f20_local29 = Engine.Localize("MENU_LIVESTREAM_USAGE_HIGH")
		f20_local30 = Engine.Localize("MENU_LIVESTREAM_NETWORK_STATUS_DESCRIPTION_HIGH")
		f20_local26 = 0.62
		f20_local27 = 0.06
		f20_local28 = 0.06
	end
	local f20_local31 = LUI.UIText.new()
	f20_local31:setLeftRight(false, false, -f20_local20 / 2, -f20_local20 / 2 + 500)
	f20_local31:setTopBottom(false, true, -f20_local21 - 80 - CoD.textSize.Default, -f20_local21 - 80)
	f20_local31:setAlignment(LUI.Alignment.Left)
	f20_local31:setFont(CoD.fonts.Default)
	f20_local31:setText(Engine.Localize("MENU_LIVESTREAM_NETWORK_STATUS"))
	f20_local0:addElement(f20_local31)
	local f20_local32 = LUI.UIElement.new()
	f20_local32:setLeftRight(false, false, -f20_local20 / 2, f20_local20 / 2)
	f20_local32:setTopBottom(false, true, -f20_local21 - 70, -70)
	f20_local32:setAlignment(LUI.Alignment.Left)
	f20_local0:addElement(f20_local32)
	local f20_local33 = LUI.UIElement.new()
	f20_local33:setLeftRight(true, false, 0, 120)
	f20_local33:setTopBottom(true, true, 0, 0)
	f20_local32:addElement(f20_local33)
	local f20_local34 = CoD.GetInformationContainer()
	f20_local33:addElement(f20_local34)
	local f20_local35 = 48
	local f20_local36 = 108
	local f20_local37 = LUI.UIImage.new()
	f20_local37:setLeftRight(false, false, -f20_local35 / 2, f20_local35 / 2)
	f20_local37:setTopBottom(false, true, -f20_local36 - 16, -16)
	f20_local37:setImage(RegisterMaterial("menu_livestream_tower"))
	f20_local33:addElement(f20_local37)
	local f20_local38 = 64
	local f20_local39 = 32
	local f20_local40 = LUI.UIImage.new()
	f20_local40:setLeftRight(false, false, -f20_local38 / 2, f20_local38 / 2)
	f20_local40:setTopBottom(true, false, 20, 20 + f20_local39)
	f20_local40:setImage(RegisterMaterial("menu_livestream_signal"))
	f20_local40:setRGB(f20_local26, f20_local27, f20_local28)
	f20_local33:addElement(f20_local40)
	local f20_local41 = LUI.UIElement.new()
	f20_local41:setLeftRight(true, true, 118, 0)
	f20_local41:setTopBottom(true, true, 0, 0)
	f20_local32:addElement(f20_local41)
	local f20_local42 = CoD.GetInformationContainer()
	f20_local41:addElement(f20_local42)
	local f20_local43 = {
		GetTextDimensions(f20_local29, CoD.fonts.Default, CoD.textSize.Default)
	}
	local f20_local44 = f20_local43[3]
	local f20_local45 = 10
	local f20_local46 = 4
	local f20_local47 = LUI.UIElement.new()
	f20_local47:setLeftRight(true, false, 15, 15 + f20_local44 + f20_local45)
	f20_local47:setTopBottom(true, false, 15, 15 + f20_local46 + CoD.textSize.Default)
	f20_local41:addElement(f20_local47)
	local f20_local48 = CoD.GetInformationContainer()
	f20_local48.infoContainerBackground:setRGB(f20_local26, f20_local27, f20_local28)
	f20_local48.border:setAlpha(0)
	f20_local47:addElement(f20_local48)
	local f20_local49 = LUI.UIText.new()
	f20_local49:setLeftRight(false, false, -f20_local44 / 2, f20_local44 / 2)
	f20_local49:setTopBottom(false, false, -CoD.textSize.Default / 2, CoD.textSize.Default / 2)
	f20_local49:setFont(CoD.fonts.Default)
	f20_local49:setText(f20_local29)
	f20_local47:addElement(f20_local49)
	local f20_local50 = LUI.UIText.new()
	f20_local50:setLeftRight(true, true, 15, -15)
	f20_local50:setTopBottom(true, false, 60, 60 + CoD.textSize.Default)
	f20_local50:setAlignment(LUI.Alignment.Left)
	f20_local50:setFont(CoD.fonts.Default)
	f20_local50:setText(f20_local30)
	f20_local41:addElement(f20_local50)
	f20_local0.pollTimer = LUI.UITimer.new(1000, {
		name = "livestream_update",
		controller = f20_arg0
	})
	f20_local0:addElement(f20_local0.pollTimer)
	f0_local7_C_o_g_d_c_b_o(f20_local0, {
		controller = f20_arg0
	})
	CoD.LiveStream.PerformBanChecks = true
	return f20_local0
end
function CoD.LiveStream.GetViewerCount(f21_arg0)
	local f21_local0 = 0
	if Engine.IsLivestreamEnabled() then
		if Dvar.webm_httpAuthMode:get() == "twitch" then
			local f21_local1 = Engine.Twitch_Get(f21_arg0)
			if f21_local1 ~= nil then
				f21_local0 = f21_local1.viewers
			end
		elseif Dvar.webm_httpAuthMode:get() == "youtube" then
			local f21_local1 = f0_local3_D_f_k_a_t_a_A(f21_arg0)
			if f21_local1 ~= nil then
				f21_local0 = f21_local1.viewers
			end
		end
	end
	return f21_local0
end
function CoD.LiveStream.GetLiveStreamLifeCycleState(f22_arg0)
	local f22_local0 = ""
	if Dvar.webm_httpAuthMode:get() == "twitch" then
		local f22_local1 = Engine.Twitch_Get(f22_arg0)
		if Engine.IsLivestreamEnabled() then
			if Dvar.webm_encStreamEnabled:get() then
				if f22_local1.connecting then
					f22_local0 = "connecting"
				elseif f22_local1.buffering then
					f22_local0 = "buffering"
				else
					f22_local0 = "live"
				end
			else
				f22_local0 = "stopped"
			end
		end
	elseif Dvar.webm_httpAuthMode:get() == "youtube" then
		local f22_local1 = f0_local3_D_f_k_a_t_a_A(f22_arg0)
		if Engine.IsLivestreamEnabled() and f22_local1 ~= nil then
			f22_local0 = f22_local1.streamLifeCycleState
		end
	end
	return f22_local0
end
function CoD.LiveStream.GetLiveStreamUrl(f23_arg0, f23_arg1)
	local f23_local0
	if Dvar.webm_httpAuthMode:get() == "twitch" then
		if Engine.IsLivestreamEnabled() then
			local f23_local1 = Engine.GetTwitchAccountInfo(f23_arg0)
			f23_local0 = "http://www.twitch.tv/" .. string.lower(f23_local1.userName)
		end
	elseif Dvar.webm_httpAuthMode:get() == "youtube" then
		local f23_local1 = f0_local3_D_f_k_a_t_a_A(f23_arg0)
		if Engine.IsLivestreamEnabled() and f23_local1 ~= nil then
			f23_local0 = f23_local1.url
			if f23_arg1 then
				f23_local0 = CoD.ModifyTextForReadability(f23_local0)
			end
		end
	end
	return f23_local0
end
function CoD.LiveStream.IsStreaming(f24_arg0)
	local f24_local0 = false
	if Dvar.webm_httpAuthMode:get() == "youtube" then
		local f24_local1 = f0_local3_D_f_k_a_t_a_A(f24_arg0)
		if Engine.IsLivestreamEnabled() and f24_local1 ~= nil then
			f24_local0 = f24_local1.streamIsRunning
		end
	elseif Dvar.webm_httpAuthMode:get() == "twitch" and Engine.IsLivestreamEnabled() then
		f24_local0 = Dvar.webm_encStreamEnabled:get()
	end
	return f24_local0
end
function CoD.LiveStream.GetStatusColor(f25_arg0, f25_arg1)
	local f25_local0 = 1
	local f25_local1 = 1
	local f25_local2 = 1
	local f25_local3 = 1
	if Engine.IsLivestreamEnabled() then
		if Dvar.webm_httpAuthMode:get() == "twitch" then
			if not Dvar.webm_encStreamEnabled:get() then
				f25_local0 = CoD.red.r
				f25_local1 = CoD.red.g
				f25_local2 = CoD.red.b
			elseif CoD.LiveStream.GetLiveStreamLifeCycleState(f25_arg0) == "buffering" then
				f25_local0 = CoD.BOIIOrange.r
				f25_local1 = CoD.BOIIOrange.g
				f25_local2 = CoD.BOIIOrange.b
			elseif CoD.LiveStream.GetLiveStreamLifeCycleState(f25_arg0) == "connecting" then
				f25_local0 = CoD.yellowGlow.r
				f25_local1 = CoD.yellowGlow.g
				f25_local2 = CoD.yellowGlow.b
			else
				f25_local0 = CoD.brightGreen.r
				f25_local1 = CoD.brightGreen.g
				f25_local2 = CoD.brightGreen.b
			end
		elseif Dvar.webm_httpAuthMode:get() == "youtube" then
			if CoD.LiveStream.IsStreaming(f25_arg0) and (f25_arg1 == nil or Dvar.YouTube_minViewersToStartStream:get() <= f25_arg1) then
				f25_local0 = CoD.brightGreen.r
				f25_local1 = CoD.brightGreen.g
				f25_local2 = CoD.brightGreen.b
			elseif not Dvar.webm_encStreamEnabled:get() then
				f25_local0 = CoD.red.r
				f25_local1 = CoD.red.g
				f25_local2 = CoD.red.b
			else
				f25_local0 = CoD.BOIIOrange.r
				f25_local1 = CoD.BOIIOrange.g
				f25_local2 = CoD.BOIIOrange.b
			end
		end
	end
	return f25_local0, f25_local1, f25_local2, f25_local3
end
function CoD.LiveStream.UpdateViewersIcon(f26_arg0, f26_arg1, f26_arg2)
	local f26_local0, f26_local1, f26_local2, f26_local3 = CoD.LiveStream.GetStatusColor(f26_arg1, f26_arg2)
	f26_arg0:setRGB(f26_local0, f26_local1, f26_local2)
	f26_arg0:setAlpha(f26_local3)
end
function CoD.LiveStream.UpdateViewersText(f27_arg0, f27_arg1, f27_arg2)
	local f27_local0 = f27_arg2
	local f27_local1 = {
		GetTextDimensions(f27_local0, f27_arg0.font, f27_arg0.fontSize)
	}
	local f27_local2 = f27_local1[3]
	local f27_local3, f27_local4, f27_local5, f27_local6 = CoD.LiveStream.GetStatusColor(f27_arg1, f27_arg2)
	f27_arg0:setRGB(f27_local3, f27_local4, f27_local5)
	f27_arg0:setAlpha(f27_local6)
	f27_arg0:setLeftRight(true, false, 10, 10 + f27_local2)
	f27_arg0:setText(f27_local0)
end
function CoD.LiveStream.GetViewersIcon(f28_arg0, f28_arg1, f28_arg2)
	local f28_local0 = LUI.UIImage.new()
	f28_local0:setLeftRight(true, false, 0, f28_arg1)
	f28_local0:setTopBottom(false, true, -f28_arg2, 0)
	if f28_arg0 ~= nil then
		f28_local0:setImage(f28_arg0)
	end
	return f28_local0
end
function CoD.LiveStream.GetViewersText(f29_arg0, f29_arg1)
	local f29_local0 = LUI.UITightText.new()
	f29_local0.font = f29_arg0
	f29_local0.fontSize = f29_arg1
	f29_local0:setTopBottom(false, false, -f29_arg1 / 2, f29_arg1 / 2)
	return f29_local0
end
function CoD.LiveStream.GetViewersWidget(f30_arg0, f30_arg1, f30_arg2, f30_arg3, f30_arg4, f30_arg5)
	local f30_local0 = LUI.UIHorizontalList.new()
	f30_local0:setLeftRight(true, true, 0, 0)
	f30_local0:setTopBottom(false, false, -f30_arg5 / 2, f30_arg5 / 2)
	f30_local0:setSpacing(5)
	f30_local0:setAlignment(f30_arg3)
	f30_local0.font = f30_arg4
	f30_local0.fontSize = f30_arg5
	local f30_local1 = CoD.LiveStream.GetViewersIcon(f30_arg0, f30_arg1, f30_arg2)
	f30_local0:addElement(f30_local1)
	f30_local0.viewersCountIcon = f30_local1
	local f30_local2 = CoD.LiveStream.GetViewersText(f30_arg4, f30_arg5)
	f30_local0:addElement(f30_local2)
	f30_local0.viewersCountText = f30_local2
	return f30_local0
end
local function f0_local11__N_q_b_j_i_m(f31_arg0, f31_arg1)
	local f31_local0 = f31_arg0.controller
	if f31_arg0.hideWhenLiveStreamDisabled and not Engine.IsLivestreamEnabled() then
		f31_arg0:setAlpha(0)
	else
		f31_arg0:setAlpha(1)
	end
	local f31_local1 = Engine.Localize("MENU_OFF_CAPS")
	local f31_local2, f31_local3, f31_local4, f31_local5 = CoD.LiveStream.GetStatusColor(f31_local0)
	local f31_local6 = RegisterMaterial("menu_livestream_hollow_circle")
	if Engine.IsLivestreamEnabled() then
		if CoD.LiveStream.IsStreaming(f31_local0) then
			if CoD.LiveStream.GetLiveStreamLifeCycleState(f31_local0) == "live" then
				f31_local1 = Engine.Localize("MENU_LIVE_CAPS")
			elseif CoD.LiveStream.GetLiveStreamLifeCycleState(f31_local0) == "buffering" then
				f31_local1 = Engine.Localize("MENU_BUFFERING_CAPS")
			elseif CoD.LiveStream.GetLiveStreamLifeCycleState(f31_local0) == "connecting" then
				f31_local1 = Engine.Localize("MENU_CONNECTING_CAPS")
			else
				f31_local1 = Engine.Localize("MENU_INITIALIZING_CAPS")
			end
		elseif not Dvar.webm_encStreamEnabled:get() then
			f31_local1 = Engine.Localize("MENU_STOPPED_CAPS")
		else
			f31_local1 = Engine.Localize("MENU_WAITING_CAPS")
		end
		f31_local6 = RegisterMaterial("menu_livestream_hollow_fill")
	end
	local f31_local7 = {
		GetTextDimensions(f31_local1, CoD.fonts.Default, CoD.textSize.Default)
	}
	local f31_local8 = f31_local7[3]
	f31_arg0.liveStatusTextElement:setText(f31_local1)
	f31_arg0.liveStatusTextElement:setLeftRight(true, false, 0, f31_local8)
	f31_arg0.liveStatusTextElement:setRGB(f31_local2, f31_local3, f31_local4)
	f31_arg0.liveStatusTextElement:setAlpha(f31_local5)
	f31_arg0.liveStatusIcon:setRGB(f31_local2, f31_local3, f31_local4)
	f31_arg0.liveStatusIcon:setAlpha(f31_local5)
	f31_arg0.liveStatusIcon:setImage(f31_local6)
	if f31_arg0.hasViewerCount then
		CoD.LiveStream.UpdateViewersIcon(f31_arg0.viewersCountIcon, f31_local0, CoD.LiveStream.GetViewerCount(f31_local0))
		CoD.LiveStream.UpdateViewersText(f31_arg0.viewersCountText, f31_local0, CoD.LiveStream.GetViewerCount(f31_local0))
	end
end
local function f0_local12__Y_p_n_a_P_y_q(f32_arg0)
	local f32_local0 = CoD.textSize.Default / 2
	local f32_local1 = LUI.UIImage.new()
	f32_local1:setLeftRight(true, false, 0, f32_local0)
	f32_local1:setTopBottom(false, false, -f32_local0 / 2, f32_local0 / 2)
	f32_arg0:addElement(f32_local1)
	f32_arg0.liveStatusIcon = f32_local1
end
local function f0_local13__I_j_l_r_j_k(f33_arg0)
	local f33_local0 = LUI.UITightText.new()
	f33_local0:setTopBottom(true, false, 0, CoD.textSize.Default)
	f33_arg0:addElement(f33_local0)
	f33_arg0.liveStatusTextElement = f33_local0
end
local function f0_local14__N_s_k_a_n_o_i(f34_arg0, f34_arg1)
	local f34_local0 = CoD.LiveStream.GetViewersIcon(RegisterMaterial("menu_livestream_icon_live"), 12, 25)
	f34_arg0:addElement(f34_local0)
	f34_arg0.viewersCountIcon = f34_local0
	CoD.LiveStream.UpdateViewersIcon(f34_local0, f34_arg1, CoD.LiveStream.GetViewerCount(f34_arg1))
end
local function f0_local15__N_s_k_a_n_q_o(f35_arg0, f35_arg1)
	local f35_local0 = CoD.LiveStream.GetViewersText(CoD.fonts.Default, CoD.textSize.Default)
	f35_arg0:addElement(f35_local0)
	f35_arg0.viewersCountText = f35_local0
	CoD.LiveStream.UpdateViewersText(f35_local0, f35_arg1, CoD.LiveStream.GetViewerCount(f35_arg1))
end
function CoD.LiveStream.GetStatusWidget(f36_arg0, f36_arg1, f36_arg2, f36_arg3)
	local f36_local0 = LUI.UIContainer.new()
	local f36_local1 = LUI.UIHorizontalList.new()
	f36_local1:setLeftRight(true, true, 0, 0)
	f36_local1:setTopBottom(true, false, 0, CoD.textSize.Default)
	f36_local1:setSpacing(5)
	f36_local1:setAlignment(f36_arg1)
	f36_local1.hasViewerCount = f36_arg2
	f36_local1.hideWhenLiveStreamDisabled = f36_arg3
	f36_local1.controller = f36_arg0
	f36_local1:registerEventHandler("livestream_statuswidget_update", f0_local11__N_q_b_j_i_m)
	f36_local0:addElement(f36_local1)
	if f36_arg1 == LUI.Alignment.Right then
		if f36_arg2 then
			f0_local15__N_s_k_a_n_q_o(f36_local1, f36_arg0)
			f0_local14__N_s_k_a_n_o_i(f36_local1, f36_arg0)
			f36_local1:addSpacer(5)
		end
		f0_local13__I_j_l_r_j_k(f36_local1)
		f0_local12__Y_p_n_a_P_y_q(f36_local1)
	else
		f0_local12__Y_p_n_a_P_y_q(f36_local1)
		f0_local13__I_j_l_r_j_k(f36_local1)
		if f36_arg2 then
			f36_local1:addSpacer(5)
			f0_local14__N_s_k_a_n_o_i(f36_local1, f36_arg0)
			f0_local15__N_s_k_a_n_q_o(f36_local1, f36_arg0)
		end
	end
	f36_local1.pollTimer = LUI.UITimer.new(200, {
		name = "livestream_statuswidget_update",
		controller = f36_arg0
	})
	f36_local1:addElement(f36_local1.pollTimer)
	if f36_arg3 then
		f36_local1:setAlpha(0)
	end
	return f36_local0
end
function CoD.LiveStream.AddInGameStatusWidget(f37_arg0, f37_arg1, f37_arg2)
	if not Engine.IsLivestreamEnabled() or UIExpression.IsDemoMovieRendering() == 1 then
		return
	end
	local f37_local0 = LUI.UIElement.new(f37_arg2)
	if Engine.WebM_camera_IsAvailable() and Engine.WebM_camera_IsEnabled() then
		local f37_local1 = LUI.UIContainer.new()
		f37_local1:setTopBottom(true, true, 0, -25)
		f37_local0:addElement(f37_local1)
		local f37_local2 = CoD.GetInformationContainer()
		f37_local1:addElement(f37_local2)
		local f37_local3 = LUI.UIImage.new()
		f37_local3:setLeftRight(true, true, 3, -3)
		f37_local3:setTopBottom(true, true, 3, -3)
		f37_local3:setRGB(1, 1, 1)
		f37_local3:setAlpha(1)
		f37_local3:setImage(RegisterMaterial("livestream_cam"))
		f37_local1:addElement(f37_local3)
		local f37_local4 = LUI.UIContainer.new()
		f37_local4:setTopBottom(false, true, -27, 0)
		f37_local0:addElement(f37_local4)
		local f37_local5 = CoD.GetInformationContainer()
		f37_local4:addElement(f37_local5)
		local f37_local6 = LUI.UIContainer.new()
		f37_local6:setLeftRight(true, true, 3, -6)
		f37_local4:addElement(f37_local6)
		local f37_local7 = CoD.LiveStream.GetStatusWidget(f37_arg1, LUI.Alignment.Right, true, true)
		f37_local6:addElement(f37_local7)
	else
		local f37_local1 = LUI.UIContainer.new()
		f37_local1:setLeftRight(true, true, 3, -6)
		f37_local0:addElement(f37_local1)
		local f37_local2 = CoD.LiveStream.GetStatusWidget(f37_arg1, LUI.Alignment.Right, true, true)
		f37_local1:addElement(f37_local2)
	end
	f37_arg0.safeArea:addElement(f37_local0)
end
local function f0_local16__v_t_t_p_u_n(f38_arg0, f38_arg1)
	f38_arg0:goBack(f38_arg1.controller)
	if Engine.WebM_camera_IsEnabled() then
		Engine.WebM_camera_Disable()
	end
	f38_arg0.occludedMenu:openPopup("LiveStream_Disable", f38_arg1.controller)
end
LUI.createMenu.LiveStream_Error = function (f39_arg0)
	local f39_local0 = CoD.Popup.SetupPopup("LiveStream_Error", f39_arg0)
	f39_local0:registerEventHandler("button_prompt_back", f0_local16__v_t_t_p_u_n)
	f39_local0.title:setText(Engine.Localize("MENU_ERROR"))
	f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_ERROR"))
	if Dvar.webm_httpAuthMode:get() == "youtube" then
		local f39_local1 = f0_local3_D_f_k_a_t_a_A(f39_arg0)
		if f39_local1 ~= nil then
			if f39_local1.errorCode == 403 then
				f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_YOUTUBE_ERROR_STRIKES"))
			elseif f39_local1.errorCode == 401 then
				f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_YOUTUBE_ACCOUNT_NOT_FULLY_SETUP"))
			elseif f39_local1.errorCode == 503 then
				f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_YOUTUBE_SERVICE_UNAVAILABLE"))
			end
		end
	elseif Dvar.webm_httpAuthMode:get() == "twitch" then
		if Dvar.webm_twitchLasterror:get() == 503 then
			f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_TWITCH_OVERLOADED"))
		elseif Dvar.webm_twitchLasterror:get() == 401 then
			f39_local0.msg:setText(Engine.Localize("MENU_LIVESTREAM_TWITCH_SESSION_EXPIRED"))
		end
	end
	f39_local0:addSelectButton(Engine.Localize("MPUI_OK"), 100, "button_prompt_back")
	local f39_local1 = CoD.ButtonPrompt.new("secondary", "", f39_local0, "button_prompt_back", true)
	f39_local0:addLeftButtonPrompt(f39_local1)
	return f39_local0
end
local function f0_local17__X_h_k_c_s_Z_j(f40_arg0, f40_arg1)
	Engine.ExecNow(controller, "fbLinkFacebook")
end
local function f0_local18__p_a_f_a_i_z_u(f41_arg0, f41_arg1)
	f41_arg0:goBack(f41_arg1.controller)
	f41_arg0.occludedMenu:processEvent({
		name = "livestream_send_to_facebook",
		controller = f41_arg1.controller
	})
end
LUI.createMenu.LiveStream_Facebook_Link_Account = function (f42_arg0)
	local f42_local0 = CoD.Popup.SetupPopupChoice("LiveStream_Facebook_Link_Account", f42_arg0)
	f42_local0.title:setText(Engine.Localize("MENU_FACEBOOK"))
	f42_local0.msg:setText(Engine.Localize("MENU_FACEBOOK_ACCOUNT_LINK_DESC"))
	f42_local0:addBackButton()
	f42_local0.choiceA:setLabel(Engine.Localize("MENU_LINK_ACCOUNT"))
	f42_local0.choiceB:setLabel(Engine.Localize("MENU_NOT_NOW"))
	f42_local0.choiceA:setActionEventName("link_facebook")
	f42_local0.choiceB:processEvent({
		name = "gain_focus"
	})
	f42_local0:registerEventHandler("link_facebook", f0_local17__X_h_k_c_s_Z_j)
	f42_local0:registerEventHandler("facebook_register_success", f0_local18__p_a_f_a_i_z_u)
	return f42_local0
end
LUI.createMenu.LiveStream_Facebook_Post_Success = function (f43_arg0)
	local f43_local0 = CoD.Popup.SetupPopup("LiveStream_Facebook_Post_Success", f43_arg0)
	local f43_local1 = Engine.Localize("MENU_LIVESTREAM_FACEBOOK_MESSAGE", CoD.LiveStream.GetLiveStreamUrl(f43_arg0, true))
	f43_local0.title:setText(Engine.Localize("MENU_LINK_SENT"))
	f43_local0.msg:setText(Engine.Localize("MENU_LINK_SENT_TO_FACEBOOK_DESC", f43_local1))
	f43_local0:addSelectButton(Engine.Localize("MPUI_OK"), 100, "button_prompt_back")
	local f43_local2 = CoD.ButtonPrompt.new("secondary", "", f43_local0, "button_prompt_back", true)
	f43_local0:addLeftButtonPrompt(f43_local2)
	return f43_local0
end
local function f0_local19__Y_d_y_a_W_n_y(f44_arg0, f44_arg1)
	CoD.perController[f44_arg1.controller].fromLiveStreamMenu = true
	f44_arg0:openMenu("Twitter_Connect", f44_arg1.controller)
	f44_arg0:close()
	CoD.perController[f44_arg1.controller].fromLiveStreamMenu = nil
end
LUI.createMenu.LiveStream_Twitter_Link_Account = function (f45_arg0)
	local f45_local0 = CoD.Popup.SetupPopupChoice("LiveStream_Twitter_Link_Account", f45_arg0)
	f45_local0.title:setText(Engine.Localize("MENU_TWITTER"))
	f45_local0.msg:setText(Engine.Localize("MENU_TWITTER_ACCOUNT_LINK_DESC"))
	f45_local0:addBackButton()
	f45_local0.choiceA:setLabel(Engine.Localize("MENU_LINK_ACCOUNT"))
	f45_local0.choiceB:setLabel(Engine.Localize("MENU_NOT_NOW"))
	f45_local0.choiceA:setActionEventName("link_twitter")
	f45_local0.choiceB:processEvent({
		name = "gain_focus"
	})
	f45_local0:registerEventHandler("link_twitter", f0_local19__Y_d_y_a_W_n_y)
	return f45_local0
end
local function f0_local20__H_q_y_b_b_b_i(f46_arg0, f46_arg1)
	local f46_local0 = Engine.Localize("MENU_LIVESTREAM_TWITTER_MESSAGE", CoD.LiveStream.GetLiveStreamUrl(f46_arg1.controller, true))
	f46_arg0.title:setText(Engine.Localize("MENU_LINK_SENT"))
	f46_arg0.msg:setText(Engine.Localize("MENU_LINK_SENT_TO_TWITTER_DESC", f46_local0))
	f46_arg0.spinner:setAlpha(0)
	f46_arg0:addSelectButton(Engine.Localize("MPUI_OK"), 100, "button_prompt_back")
	local f46_local1 = CoD.ButtonPrompt.new("secondary", "", f46_arg0, "button_prompt_back", true)
	f46_arg0:addLeftButtonPrompt(f46_local1)
end
local function f0_local21__x_y_n_Z_p_s(f47_arg0, f47_arg1)
	f47_arg0.title:setText(Engine.Localize("MENU_ERROR"))
	f47_arg0.msg:setText(f47_arg1.errorMessage)
	f47_arg0.spinner:setAlpha(0)
	f47_arg0:addSelectButton(Engine.Localize("MPUI_OK"), 100, "button_prompt_back")
	local f47_local0 = CoD.ButtonPrompt.new("secondary", "", f47_arg0, "button_prompt_back", true)
	f47_arg0:addLeftButtonPrompt(f47_local0)
end
LUI.createMenu.LiveStream_Twitter_Post = function (f48_arg0)
	local f48_local0 = CoD.Popup.SetupPopupBusy("LiveStream_Twitter_Post", f48_arg0)
	f48_local0:registerEventHandler("live_dw_twitter_post_success", f0_local20__H_q_y_b_b_b_i)
	f48_local0:registerEventHandler("live_dw_twitter_post_failure", f0_local21__x_y_n_Z_p_s)
	f48_local0.title:setText(Engine.Localize("MENU_SENDING_TO_TWITTER"))
	Engine.TwitterPost(f48_arg0, Engine.Localize("MENU_LIVESTREAM_TWITTER_MESSAGE", CoD.LiveStream.GetLiveStreamUrl(f48_arg0, false)))
	return f48_local0
end
local function f0_local22__8_c_y_a_o_b_w(f49_arg0, f49_arg1)
	f49_arg0:goBack(f49_arg1.controller)
	f49_arg0.occludedMenu:openPopup("LiveStream", f49_arg1.controller)
end
local function f0_local23__E_i_d_o_c_Z(f50_arg0, f50_arg1)
	f50_arg0:goBack()
end
local function f0_local24__t_z_s_l_t_i(f51_arg0, f51_arg1)
	if LUI.UIElement.handleGamepadButton(f51_arg0, f51_arg1) == true then
		return true
	end
	if f51_arg1.down == true then
		if f51_arg1.qualifier == nil then
			local f51_local0 = Engine.GetCustomElementScrollSpeed()
			if f51_arg1.button == "up" then
				if f51_local0 < 0 then
					Engine.SetCustomElementScrollSpeed(0)
				else
					Engine.SetCustomElementScrollSpeed(f51_local0 + 1)
				end
			elseif f51_arg1.button == "down" then
				if f51_local0 > 0 then
					Engine.SetCustomElementScrollSpeed(0)
				else
					Engine.SetCustomElementScrollSpeed(f51_local0 - 1)
				end
			end
			return
		elseif f51_arg1.qualifier == "mwheel" then
			if f51_arg1.button == "up" then
				Dvar.ui_scrollByRow:set(-1)
			elseif f51_arg1.button == "down" then
				Dvar.ui_scrollByRow:set(1)
			end
		end
	else
		Engine.SetCustomElementScrollSpeed(0)
	end
end
function LiveStreamTOS_AddButtonPrompt(f52_arg0, f52_arg1)
	f52_arg0.buttonPromptList:addElement(f52_arg1)
end
LUI.createMenu.LiveStreamTOS = function (f53_arg0)
	local f53_local0 = CoD.Menu.New("LiveStreamTOS")
	f53_local0:setOwner(f53_arg0)
	f53_local0:registerEventHandler("button_select_prompt", f0_local22__8_c_y_a_o_b_w)
	f53_local0:registerEventHandler("button_prompt_back", f0_local23__E_i_d_o_c_Z)
	f53_local0.button = LUI.UIButton.new({
		leftAnchor = false,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = 0,
		bottom = 0,
		alpha = 0
	})
	f53_local0.button.handleGamepadButton = f0_local24__t_z_s_l_t_i
	f53_local0:addElement(f53_local0.button)
	f53_local0.button:processEvent({
		name = "gain_focus"
	})
	f53_local0.buttonRepeaterUp = LUI.UIButtonRepeater.new("up", "moveup")
	f53_local0:addElement(f53_local0.buttonRepeaterUp)
	f53_local0.buttonRepeaterDown = LUI.UIButtonRepeater.new("down", "movedown")
	f53_local0:addElement(f53_local0.buttonRepeaterDown)
	f53_local0:addLargePopupBackground()
	f53_local0.msgTitle = LUI.UIText.new()
	f53_local0.msgTitle:setLeftRight(true, true, 0, 0)
	f53_local0.msgTitle:setTopBottom(true, false, 0, 0 + CoD.textSize.Condensed)
	f53_local0.msgTitle:setAlignment(LUI.Alignment.Left)
	f53_local0.msgTitle:setFont(CoD.fonts.Condensed)
	f53_local0.msgTitle:setText(Engine.Localize("MPUI_TOS_TITLE"))
	f53_local0:addElement(f53_local0.msgTitle)
	f53_local0.subTitle = LUI.UIText.new()
	f53_local0.subTitle:setLeftRight(true, true, 0, 0)
	f53_local0.subTitle:setTopBottom(true, false, 30, 30 + CoD.textSize.ExtraSmall)
	f53_local0.subTitle:setAlignment(LUI.Alignment.Left)
	f53_local0.subTitle:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f53_local0.subTitle:setFont(CoD.fonts.ExtraSmall)
	f53_local0.subTitle:setText(Engine.Localize("MENU_LIVESTREAM_TOS_AGREEMENT"))
	f53_local0:addElement(f53_local0.subTitle)
	if CoD.isPC then
		f53_local0.selectButton = CoD.ButtonPrompt.new("primary", Engine.Localize("MPUI_TOS_AGREE"), f53_local0, "button_select_prompt")
		f53_local0.selectButton:setPriority(-10)
		f53_local0:addLeftButtonPrompt(f53_local0.selectButton)
	else
		f53_local0:addSelectButton(Engine.Localize("MPUI_TOS_AGREE"), nil, "button_select_prompt")
	end
	f53_local0:addBackButton(Engine.Localize("MPUI_TOS_REFUSE"))
	f53_local0.creditsContainer = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 60,
		bottom = -90
	})
	f53_local0:addElement(f53_local0.creditsContainer)
	f53_local0.creditsContainer.border = CoD.Border.new(1, 1, 1, 1, 0.1)
	f53_local0.creditsContainer:addElement(f53_local0.creditsContainer.border)
	f53_local0.creditsContainer.credits = LUI.UIElement.new({
		left = 0,
		top = 35,
		right = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	})
	f53_local0.creditsContainer:addElement(f53_local0.creditsContainer.credits)
	f53_local0.creditsContainer.credits:setupLiveStreamLegal()
	Engine.SetDvar("ui_scrollSpeed", 0)
	f53_local0.upRepeater = LUI.UIButtonRepeater.new("up", {
		name = "gamepad_button",
		button = "up",
		down = true
	})
	f53_local0.downRepeater = LUI.UIButtonRepeater.new("down", {
		name = "gamepad_button",
		button = "down",
		down = true
	})
	f53_local0:addElement(f53_local0.upRepeater)
	f53_local0:addElement(f53_local0.downRepeater)
	f53_local0.buttonPromptList = LUI.UIVerticalList.new({
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = true,
		top = -70,
		bottom = 0,
		spacing = 5,
		alignment = LUI.Alignment.Left
	})
	f53_local0:addElement(f53_local0.buttonPromptList)
	f53_local0.addButtonPrompt = LiveStreamTOS_AddButtonPrompt
	f53_local0.moveImage = CoD.ButtonPrompt.new("emblem_move", Engine.Localize("MENU_LB_SCROLL_UP_SCROLL_DOWN"))
	f53_local0:addButtonPrompt(f53_local0.moveImage)
	return f53_local0
end
