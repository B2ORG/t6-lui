CoD.SPReminderPopup = {}
CoD.SPReminderPopup.MessageTop = 80
CoD.SPReminderPopup.MessageWidth = 450
CoD.SPReminderPopup.MessageHeight = 160
CoD.SPReminderPopup.ImagePadding = 130
CoD.SPReminderPopup.MissingDLCTextHeight = 200
function CoD.SPReminderPopup.GetMissingDLCList(f1_arg0)
	local f1_local0 = Dvar.ui_totalDLCReleased:get()
	for f1_local4 = 1, f1_local0 do
		if Engine.IsContentAvailableByPakName("dlc" .. f1_local4) == false then
			table.insert(f1_arg0, "dlc" .. f1_local4)
		end
	end
end
function CoD.SPReminderPopup.GetAvailableDLC()
	local f2_local0 = Dvar.ui_totalDLCReleased:get()
	local f2_local1 = 0
	local f2_local2 = 10
	for f2_local6 = 1, f2_local0 do
		if Engine.IsContentAvailableByPakName("dlc" .. f2_local6) == true then
			f2_local1 = f2_local1 * f2_local2 + f2_local6
		end
	end
	return f2_local1
end
function CoD.SPReminderPopup.ShowMissingDLCString(f3_arg0, f3_arg1, f3_arg2)
	local f3_local0 = CoD.fonts.Default
	local f3_local1 = CoD.textSize.Default
	local f3_local2 = LUI.UIElement.new()
	f3_local2:setLeftRight(true, false, 0, CoD.SPReminderPopup.MessageWidth)
	f3_local2:setTopBottom(true, false, f3_arg2, f3_arg2 + CoD.SPReminderPopup.MissingDLCTextHeight)
	f3_arg0:addElement(f3_local2)
	local f3_local3 = {}
	CoD.SPReminderPopup.GetMissingDLCList(f3_local3)
	for f3_local7 = 1, #f3_local3 do
		local f3_local8 = (f3_local7 - 1) * f3_local1
		local f3_local9 = LUI.UIText.new(nil, true)
		f3_local9:setLeftRight(true, true, 0, 0)
		f3_local9:setTopBottom(true, false, f3_local8, f3_local8 + f3_local1)
		f3_local9:setFont(f3_local0)
		f3_local9:setText(Engine.Localize("MENU_" .. f3_local3[f3_local7] .. "_MAP_PACK_NAME_DASH"))
		f3_local9:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f3_local9:setAlignment(LUI.Alignment.Left)
		f3_local2:addElement(f3_local9)
	end
	return #f3_local3 * f3_local1
end
function CoD.SPReminderPopup.AddBodyText(f4_arg0, f4_arg1, f4_arg2)
	local f4_local0 = CoD.fonts.ExtraSmall
	local f4_local1 = CoD.textSize.ExtraSmall
	local f4_local2 = Engine.GetNumTextLines(f4_arg2, f4_local0, f4_local1, CoD.SPReminderPopup.MessageWidth)
	local f4_local3 = f4_local2 * f4_local1
	local f4_local4 = LUI.UIElement.new()
	f4_local4:setLeftRight(true, false, 0, CoD.SPReminderPopup.MessageWidth)
	f4_local4:setTopBottom(true, false, f4_arg1, f4_arg1 + f4_local3)
	f4_arg0:addElement(f4_local4)
	local f4_local5 = LUI.UIText.new(nil, true)
	f4_local5:setLeftRight(true, true, 0, 0)
	f4_local5:setTopBottom(true, false, 0, f4_local1)
	f4_local5:setFont(f4_local0)
	f4_local5:setText(f4_arg2)
	f4_local5:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f4_local5:setAlignment(LUI.Alignment.Left)
	f4_local4:addElement(f4_local5)
	return f4_local3
end
LUI.createMenu.SPReminderPopup = function (f5_arg0)
	local f5_local0 = CoD.Menu.New("SPReminderPopup")
	f5_local0:addLargePopupBackground()
	f5_local0:addTitle(Engine.Localize("MPUI_SPREMINDER_TITLE"))
	local f5_local1 = CoD.SPReminderPopup.MessageTop
	local f5_local2 = LUI.UIText.new()
	f5_local2:setLeftRight(true, false, 0, CoD.MOTD.MessageWidth)
	f5_local2:setTopBottom(true, false, f5_local1, f5_local1 + CoD.textSize.Big)
	f5_local2:setFont(CoD.fonts.Big)
	f5_local2:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f5_local2:setText(Engine.Localize("MPUI_SPREMINDER_SUBTITLE"))
	f5_local0:addElement(f5_local2)
	f5_local1 = f5_local1 + CoD.textSize.Big + 10
	local f5_local3 = CoD.SPReminderPopup.AddBodyText(f5_local0, f5_local1, Engine.Localize("MPUI_SPREMINDER_TOP_BODY"))
	f5_local1 = f5_local1 + f5_local3 + 10
	local f5_local4 = CoD.SPReminderPopup.ShowMissingDLCString(f5_local0, missingDLCTextEl, f5_local1)
	f5_local1 = f5_local1 + f5_local4 + 10
	local f5_local5 = CoD.SPReminderPopup.AddBodyText(f5_local0, f5_local1, Engine.Localize("MPUI_SPREMINDER_BOTTOM_BODY"))
	f5_local1 = f5_local1 + f5_local5 + 10
	local f5_local6 = LUI.UIImage.new()
	f5_local6:setLeftRight(true, false, CoD.SPReminderPopup.ImagePadding + CoD.SPReminderPopup.MessageWidth, CoD.SPReminderPopup.MessageWidth + CoD.SPReminderPopup.ImagePadding + 256)
	f5_local6:setTopBottom(true, false, CoD.SPReminderPopup.MessageTop + 50, CoD.SPReminderPopup.MessageTop + 50 + 256)
	f5_local6:setImage(RegisterMaterial("menu_mp_missing_motd_big"))
	f5_local6:setAlpha(1)
	f5_local0:addElement(f5_local6)
	local f5_local7 = CoD.ButtonList.new()
	f5_local7:setLeftRight(true, true, 0, 0)
	f5_local7:setTopBottom(true, false, 500, 500 + CoD.CoD9Button.Height * 3)
	f5_local0:addElement(f5_local7)
	local f5_local8 = f5_local7:addButton(Engine.Localize("MENU_DLC_DOWNLOAD_NOW"))
	f5_local8:setActionEventName("spreminder_downloadnow")
	f5_local7:addElement(f5_local8)
	f5_local8:processEvent({
		name = "gain_focus"
	})
	local f5_local9 = f5_local7:addButton(Engine.Localize("MENU_DLC_DOWNLOAD_NOT_NOW"))
	f5_local9:setActionEventName("spreminder_skipDownload")
	f5_local7:addElement(f5_local9)
	f5_local0:addSelectButton()
	f5_local0:addBackButton()
	f5_local0:registerEventHandler("spreminder_downloadnow", CoD.SPReminderPopup.DownloadNow)
	f5_local0:registerEventHandler("spreminder_skipDownload", CoD.SPReminderPopup.SkipDownload)
	f5_local0:registerEventHandler("button_prompt_back", CoD.SPReminderPopup.ButtonPromptBack)
	f5_local0:registerEventHandler("signed_out", CoD.SPReminderPopup.SignedOut)
	return f5_local0
end
function CoD.SPReminderPopup.DownloadNow(f6_arg0, f6_arg1)
	CoD.SPReminderPopup.SetSPReminderViewedTime(f6_arg1.controller, "DOWNLOAD")
	f6_arg0:goBack(f6_arg1.controller)
	Engine.SetDvar("ui_contextualMenuLocation", "spreminder")
	CoD.MainLobby.OpenStore(f6_arg0.occludedMenu, f6_arg1)
end
function CoD.SPReminderPopup.SetSPReminderViewedTime(f7_arg0, f7_arg1)
	Engine.ExecNow(f7_arg0, "setSPReminderViewed")
	Engine.ExecNow(f7_arg0, "uploadstats")
	local f7_local0 = CoD.SPReminderPopup.GetAvailableDLC()
	Engine.SendSPReminderRecordEvent(f7_arg0, f7_arg1, f7_local0)
end
function CoD.SPReminderPopup.SkipDownload(f8_arg0, f8_arg1)
	CoD.SPReminderPopup.ButtonPromptBack(f8_arg0, f8_arg1)
	f8_arg0.occludedMenu:processEvent({
		name = "spreminder_popup_closed",
		controller = f8_arg1.controller
	})
end
function CoD.SPReminderPopup.ButtonPromptBack(f9_arg0, f9_arg1)
	CoD.SPReminderPopup.SetSPReminderViewedTime(f9_arg1.controller, "SKIPDOWNLOAD")
	f9_arg0:goBack(f9_arg1.controller)
end
function CoD.SPReminderPopup.SignedOut(f10_arg0, f10_arg1)
	local f10_local0 = f10_arg0:getRoot()
	CoD.SPReminderPopup.ButtonPromptBack(f10_arg0, f10_arg1)
	f10_local0:processEvent({
		name = "open_popup",
		popupName = "signed_out",
		controller = f10_arg1.controller
	})
end
