require("LUI.LUIVerticalList")
require("T6.Menus.FileshareManager")
require("T6.Menus.FileshareSummary")
require("T6.Menus.FilesharePopup")
CoD.FileshareSave = {}
CoD.FileshareSave.Buttons = {}
CoD.FileshareSave.Upload = {}
function CoD.FileshareSave.BtnGainFocus(f1_arg0, f1_arg1)
	LUI.UIElement.gainFocus(f1_arg0, f1_arg1)
	f1_arg0.border:setAlpha(1)
	f1_arg0.text:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
end
function CoD.FileshareSave.BtnLoseFocus(f2_arg0, f2_arg1)
	LUI.UIElement.loseFocus(f2_arg0, f2_arg1)
	f2_arg0.border:setAlpha(0)
	f2_arg0.text:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
end
function CoD.FileshareSave.MoveUp(f3_arg0, f3_arg1)
	local f3_local0 = 0
	for f3_local4 = 1, #CoD.FileshareSave.Buttons do
		if CoD.FileshareSave.Buttons[f3_local4]:isInFocus() then
			f3_local0 = f3_local4
		end
	end
	local f3_local1 = f3_local0 - 1
	if f3_local1 < 1 then
		f3_local1 = #CoD.FileshareSave.Buttons
	end
	CoD.FileshareSave.Buttons[f3_local0]:processEvent({
		name = "lose_focus"
	})
	CoD.FileshareSave.Buttons[f3_local1]:processEvent({
		name = "gain_focus"
	})
end
function CoD.FileshareSave.MoveDown(f4_arg0, f4_arg1)
	local f4_local0 = 0
	for f4_local4 = 1, #CoD.FileshareSave.Buttons do
		if CoD.FileshareSave.Buttons[f4_local4]:isInFocus() then
			f4_local0 = f4_local4
		end
	end
	local f4_local1 = f4_local0 + 1
	if #CoD.FileshareSave.Buttons < f4_local1 then
		f4_local1 = 1
	end
	CoD.FileshareSave.Buttons[f4_local0]:processEvent({
		name = "lose_focus"
	})
	CoD.FileshareSave.Buttons[f4_local1]:processEvent({
		name = "gain_focus"
	})
end
function CoD.FileshareSave.Click(f5_arg0, f5_arg1)
	for f5_local3 = 1, #CoD.FileshareSave.Buttons do
		local f5_local4 = CoD.FileshareSave.Buttons[f5_local3]
		if f5_local4:isInFocus() and f5_local4.m_callback ~= nil and not f5_local4.m_disabled then
			f5_local4:m_callback(f5_arg0, f5_arg1)
		end
	end
end
function CoD.FileshareSave.ButtonPress(f6_arg0, f6_arg1)
	if f6_arg0.m_inputDisabled then
		return nil
	end
	if CoD.FileshareSave.Buttons and #CoD.FileshareSave.Buttons == 0 then
		return nil
	end
	if f6_arg1.down == true then
		if f6_arg1.button == "up" then
			CoD.FileshareSave.MoveUp(f6_arg0, f6_arg1)
			return true
		elseif f6_arg1.button == "down" then
			CoD.FileshareSave.MoveDown(f6_arg0, f6_arg1)
			return true
		elseif f6_arg1.button == "primary" then
			CoD.FileshareSave.Click(f6_arg0, f6_arg1)
			return true
		end
	end
	f6_arg0:dispatchEventToChildren(f6_arg1)
	return nil
end
function CoD.FileshareSave.UpdateButtonText(f7_arg0, f7_arg1)
	if f7_arg0:isInFocus() then
		f7_arg0:setText(f7_arg1.text)
	end
end
function CoD.FileshareSave.BtnTitleClick(f8_arg0, f8_arg1)
	Engine.ExecNow(f8_arg1.m_controller, "demo_keyboard " .. f8_arg1.m_category .. "Name")
end
function CoD.FileshareSave.BtnDescriptionClick(f9_arg0, f9_arg1, f9_arg2)
	Engine.ExecNow(f9_arg1.m_controller, "demo_keyboard " .. f9_arg1.m_category .. "Desc")
end
function CoD.FileshareSave.BtnSaveClick(f10_arg0, f10_arg1, f10_arg2)
	local f10_local0
	if f10_arg1.m_saveSlot ~= nil then
		if f10_arg1.m_isCopy == false then
			if UIExpression.IsDemoPlaying(f10_arg2.controller) == 1 then
				local f10_local1 = Engine.GetDemoStreamedDownloadProgress()
				if f10_local1 < 100 then
					local f10_local2 = Engine.Localize("MENU_NOTICE")
					local f10_local3 = Engine.Localize("MPUI_DEMO_DOWNLOAD_IN_PROGRESS", math.floor(f10_local1))
					CoD.Menu.OpenDemoErrorPopup(f10_arg1, {
						controller = f10_arg2.controller,
						titleText = f10_local2,
						messageText = f10_local3
					})
					return
				end
			end
			if f10_arg1.m_category == "clip" then
				f10_local0 = "demo_saveanduploadclip " .. f10_arg1.m_saveSlot
			elseif f10_arg1.m_category == "screenshot" then
				f10_local0 = "demo_savescreenshot 0 " .. f10_arg1.m_saveSlot
			elseif f10_arg1.m_category == "customgame" then
				f10_local0 = "gamesettings_upload " .. f10_arg1.m_saveSlot
			elseif f10_arg1.m_category == "render" then
				Engine.Exec(f10_arg2.controller, "demo_play film.demo RenderMovie " .. f10_arg1.m_matchID .. " " .. f10_arg1.m_saveSlot)
				return
			end
		else
			local f10_local1 = 0
			if f10_arg1.m_isPooled == true then
				f10_local1 = 1
			end
			f10_local0 = "fileshareCopy " .. f10_arg1.m_fileID .. " " .. f10_local1 .. " " .. f10_arg1.m_saveSlot
		end
	end
	if f10_local0 ~= nil then
		local f10_local1 = Engine.Localize(UIExpression.TableLookup(nil, "mp/filesharecategories.csv", 0, f10_arg1.m_category, 3) .. "_SMALL")
		local f10_local2 = {}
		f10_local2.title = UIExpression.ToUpper(nil, Engine.Localize("MENU_FILESHARE_SAVE"))
		f10_local2.message = Engine.Localize("MENU_FILESHARE_SAVE_WAIT", f10_local1)
		f10_local2.successNotice = Engine.Localize("MENU_FILESHARE_SAVE_SUCCESS", f10_local1)
		f10_local2.failureNotice = Engine.Localize("MENU_FILESHARE_SAVE_ERROR", f10_local1)
		f10_local2.actionCommand = f10_local0
		f10_local2.completionEvent = "fileshare_upload_complete"
		f10_local2.completionNotification = "fileshare_operation_complete"
		f10_local2.inPlace = true
		f10_arg1:openPopup("Fileshare_BusyPopup", f10_arg1.m_ownerController, f10_local2)
	end
end
function CoD.FileshareSave.BtnFileshareManagerClick(f11_arg0, f11_arg1, f11_arg2)
	CoD.FileshareSave.OpenFileManager(f11_arg1, f11_arg2)
end
function CoD.FileshareSave.BtnLeftMouseUp(f12_arg0, f12_arg1)
	f12_arg0:dispatchEventToParent({
		name = "fileshare_mouse_click",
		controller = f12_arg1.controller
	})
end
function CoD.FileshareSave.MouseClick(f13_arg0, f13_arg1)
	if not f13_arg0.m_inputDisabled then
		CoD.FileshareSave.Click(f13_arg0, f13_arg1)
	end
end
function CoD.FileshareSave.ButtonSetText(f14_arg0, f14_arg1)
	f14_arg0.text:setText(f14_arg1)
end
function CoD.FileshareSave.ButtonDisable(f15_arg0, f15_arg1)
	f15_arg0.text:setRGB(CoD.offGray.r, CoD.offGray.g, CoD.offGray.b)
	f15_arg0.m_disabled = true
end
function CoD.FileshareSave.ButtonEnable(f16_arg0, f16_arg1)
	f16_arg0.text:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f16_arg0.m_disabled = false
end
function CoD.FileshareSave.NewButton(f17_arg0, f17_arg1, f17_arg2, f17_arg3, f17_arg4, f17_arg5, f17_arg6, f17_arg7)
	local f17_local0 = LUI.UIElement.new()
	if f17_arg7 == nil then
		f17_arg7 = false
	end
	f17_local0.id = "FileshareSaveButton"
	f17_local0.m_callback = f17_arg4
	f17_local0.m_isTextField = f17_arg6
	f17_local0.m_disabled = false
	f17_local0:setLeftRight(true, false, f17_arg0, f17_arg0 + f17_arg2)
	f17_local0:setTopBottom(true, false, f17_arg1, f17_arg1 + f17_arg3)
	f17_local0:makeFocusable()
	local f17_local1 = LUI.UIImage.new()
	f17_local1:setLeftRight(true, true, 0, 0)
	f17_local1:setTopBottom(true, true, 0, 0)
	f17_local1:setRGB(0.2, 0.2, 0.2)
	f17_local1:setAlpha(0.6)
	f17_local0:addElement(f17_local1)
	if f17_arg5 == nil then
		f17_arg5 = ""
	end
	local f17_local2 = LUI.UIElement.new()
	f17_local2:setLeftRight(true, true, 5, -5)
	f17_local2:setTopBottom(true, false, 0, CoD.textSize.Default * 2)
	f17_local2:setUseStencil(true)
	f17_local0:addElement(f17_local2)
	local f17_local3 = LUI.UIText.new()
	f17_local3:setLeftRight(true, true, 0, 0)
	f17_local3:setTopBottom(true, false, 0, CoD.textSize.Default)
	f17_local3:setText(f17_arg5)
	if f17_arg7 == false then
		f17_local3:setRGB(CoD.offGray.r, CoD.offGray.g, CoD.offGray.b)
	else
		f17_local3:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	end
	if f17_arg6 == true then
		f17_local3:setAlignment(LUI.Alignment.Left)
	else
		f17_local3:setAlignment(LUI.Alignment.Center)
	end
	f17_local2:addElement(f17_local3)
	f17_local0.text = f17_local3
	local f17_local4 = CoD.Border.new(1, CoD.trueOrange.r, CoD.trueOrange.g, CoD.trueOrange.b, 0, -5)
	f17_local0.border = f17_local4
	f17_local0.border:setAlpha(0)
	f17_local0:addElement(f17_local4)
	if f17_arg6 == true then
		local f17_local5 = LUI.UIImage.new()
		f17_local5:setLeftRight(true, true, 0, 0)
		f17_local5:setTopBottom(false, true, -1, 0)
		f17_local5:setRGB(0, 0, 0)
		f17_local0:addElement(f17_local5)
		local f17_local6 = LUI.UIImage.new()
		f17_local6:setLeftRight(true, true, 0, 0)
		f17_local6:setTopBottom(false, true, -1, 0)
		f17_local6:setRGB(0, 0, 0)
		f17_local0:addElement(f17_local6)
		local f17_local7 = LUI.UIImage.new()
		f17_local7:setLeftRight(true, true, 0, 0)
		f17_local7:setTopBottom(false, true, -1, 0)
		f17_local7:setRGB(0.3, 0.3, 0.3)
		f17_local0:addElement(f17_local7)
		local f17_local8 = LUI.UIImage.new()
		f17_local8:setLeftRight(false, true, -1, 0)
		f17_local8:setTopBottom(true, true, 0, 0)
		f17_local8:setRGB(0.3, 0.3, 0.3)
		f17_local0:addElement(f17_local8)
	end
	f17_local0.setText = CoD.FileshareSave.ButtonSetText
	f17_local0.disable = CoD.FileshareSave.ButtonDisable
	f17_local0.enable = CoD.FileshareSave.ButtonEnable
	f17_local0:registerEventHandler("gain_focus", CoD.FileshareSave.BtnGainFocus)
	f17_local0:registerEventHandler("lose_focus", CoD.FileshareSave.BtnLoseFocus)
	f17_local0:registerEventHandler("demo_keyboard_complete", CoD.FileshareSave.UpdateButtonText)
	if CoD.useMouse and (f17_arg7 or not f17_arg6) then
		f17_local0:setHandleMouse(true)
		f17_local0:registerEventHandler("leftmouseup", CoD.FileshareSave.BtnLeftMouseUp)
		f17_local0:registerEventHandler("leftmousedown", CoD.NullFunction)
	end
	return f17_local0
end
function CoD.FileshareSave.PopulateDetails(f18_arg0, f18_arg1)
	local f18_local0 = LUI.UIElement.new()
	f18_local0:setLeftRight(true, false, 0, 400)
	f18_local0:setTopBottom(true, false, 80, 600)
	local f18_local1 = 350
	local f18_local2 = 200
	local f18_local3 = 0
	local f18_local4 = LUI.UIElement.new()
	f18_local4:setLeftRight(true, false, 0, f18_local1)
	f18_local4:setTopBottom(true, false, 0, f18_local2)
	f18_local0:addElement(f18_local4)
	local f18_local5 = LUI.UIImage.new()
	f18_local5:setLeftRight(false, false, -f18_local1 / 2, f18_local1 / 2)
	f18_local5:setTopBottom(false, false, -f18_local2 / 2, f18_local2 / 2)
	f18_local4:addElement(f18_local5)
	f18_local3 = f18_local3 + f18_local2 + 10
	if not Engine.IsInGame() then
		if f18_arg0.m_skipThumbnail == false and (f18_arg0.m_category == "clip" or f18_arg0.m_category == "screenshot") then
			f18_local5:setupImageViewer(CoD.UI_SCREENSHOT_TYPE_THUMBNAIL, tostring(f18_arg0.m_fileID))
		elseif f18_arg0.m_category == "customgame" then
			f18_local5:setLeftRight(false, false, -100, 100)
			f18_local5:setImage(RegisterMaterial(UIExpression.TableLookup(controller, CoD.gametypesTable, 0, 0, 1, Dvar.ui_gameType:get(), 4)))
		elseif f18_arg0.m_map ~= nil then
			if CoD.isZombie then
				if f18_arg0.m_gameType == nil then
					f18_arg0.m_gameType = Dvar.ui_gameType:get()
				end
				if f18_arg0.m_startLocation == nil then
					f18_arg0.m_startLocation = Dvar.ui_zm_mapstartlocation:get()
				end
				local f18_local6 = UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f18_arg0.m_gameType, 9)
				if f18_arg0.m_map ~= nil and f18_local6 ~= nil and f18_arg0.m_startLocation ~= nil then
					f18_local5:setImage(RegisterMaterial("menu_" .. CoD.Zombie.GetMapName(f18_arg0.m_map) .. "_" .. f18_local6 .. "_" .. f18_arg0.m_startLocation))
				end
			elseif f18_arg0.m_map ~= nil then
				f18_local5:setImage(RegisterMaterial("menu_" .. f18_arg0.m_map .. "_map_select_final"))
			end
		else
			f18_local5:setAlpha(0)
		end
	elseif UIExpression.IsDemoPlaying(f18_arg0.m_ownerController) ~= 0 and f18_arg0.m_category ~= nil then
		Engine.ExecNow(f18_arg0.m_ownerController, "setupThumbnailForFileshareSave " .. f18_arg0.m_category)
		f18_local5:setupImageViewer(CoD.UI_SCREENSHOT_TYPE_THUMBNAIL, 1)
	else
		f18_local5:setAlpha(0)
	end
	local f18_local6 = LUI.UIText.new()
	f18_local6:setLeftRight(true, true, 0, 0)
	f18_local6:setTopBottom(true, false, f18_local3, f18_local3 + CoD.textSize.Default)
	f18_local6:setText(Engine.Localize("MPUI_TITLE"))
	f18_local6:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f18_local6:setAlignment(LUI.Alignment.Left)
	f18_local6:setFont(CoD.fonts.Default)
	f18_local0:addElement(f18_local6)
	f18_local3 = f18_local3 + CoD.textSize.Default + 8
	f18_arg0.btnTitle = CoD.FileshareSave.NewButton(0, f18_local3, f18_local1, CoD.textSize.Default + 5, CoD.FileshareSave.BtnTitleClick, f18_arg0.m_defaultName, true, f18_arg0.m_canEdit)
	f18_local0:addElement(f18_arg0.btnTitle)
	f18_local3 = f18_local3 + CoD.textSize.Default + 12
	local f18_local7 = LUI.UIText.new()
	f18_local7:setLeftRight(true, true, 0, 0)
	f18_local7:setTopBottom(true, false, f18_local3, f18_local3 + CoD.textSize.Default)
	f18_local7:setText(Engine.Localize("MENU_FILESHARE_DESCRIPTION"))
	f18_local7:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f18_local7:setAlignment(LUI.Alignment.Left)
	f18_local7:setFont(CoD.fonts.Default)
	f18_local0:addElement(f18_local7)
	f18_local3 = f18_local3 + CoD.textSize.Default + 8
	f18_arg0.btnDescription = CoD.FileshareSave.NewButton(0, f18_local3, f18_local1, (CoD.textSize.Default + 5) * 2, CoD.FileshareSave.BtnDescriptionClick, f18_arg0.m_defaultDescription, true, f18_arg0.m_canEdit)
	f18_local0:addElement(f18_arg0.btnDescription)
	f18_local3 = f18_local3 + CoD.textSize.Default * 2 + 25
	if f18_arg1 <= 0 then
		f18_arg0.saveButton = CoD.FileshareSave.NewButton(0, f18_local3, f18_local1, CoD.textSize.Default + 5, CoD.FileshareSave.BtnFileshareManagerClick, Engine.Localize("MENU_FILEMANAGER"), false, false)
	else
		f18_arg0.saveButton = CoD.FileshareSave.NewButton(0, f18_local3, f18_local1, CoD.textSize.Default + 5, CoD.FileshareSave.BtnSaveClick, UIExpression.ToUpper(nil, Engine.Localize("MENU_FILESHARE_SAVE")), false, false)
	end
	f18_local0:addElement(f18_arg0.saveButton)
	f18_local3 = f18_local3 + CoD.textSize.Default + 25
	local f18_local8 = LUI.UIImage.new()
	f18_local8:setLeftRight(true, false, 0, 32)
	f18_local8:setTopBottom(true, false, f18_local3, f18_local3 + 32)
	f18_local8:setImage(RegisterMaterial("cac_restricted"))
	f18_arg0.restrictedIcon = f18_local8
	f18_local0:addElement(f18_local8)
	local f18_local9 = LUI.UIText.new()
	f18_local9:setLeftRight(true, true, 40, 400)
	f18_local9:setTopBottom(true, false, f18_local3, f18_local3 + CoD.textSize.Default)
	if CoD.FileshareManager.ShouldShowMtx(f18_arg0.m_ownerController) then
		f18_local9:setText(Engine.Localize("MENU_FILESHARE_SLOTSFULL_MTX"))
	else
		f18_local9:setText(Engine.Localize("MENU_FILESHARE_SLOTSFULL"))
	end
	f18_local9:setRGB(CoD.brightRed.r, CoD.brightRed.g, CoD.brightRed.b)
	f18_local9:setAlignment(LUI.Alignment.Left)
	f18_local9:setFont(CoD.fonts.Default)
	f18_arg0.txtFullWarning = f18_local9
	f18_local0:addElement(f18_local9)
	if f18_arg1 <= 0 then
		f18_arg0.restrictedIcon:setAlpha(1)
		f18_arg0.txtFullWarning:setAlpha(1)
	else
		f18_arg0.restrictedIcon:setAlpha(0)
		f18_arg0.txtFullWarning:setAlpha(0)
	end
	for f18_local13 = 1, #CoD.FileshareSave.Buttons do
		table.remove(CoD.FileshareSave.Buttons)
	end
	if f18_arg0.m_canEdit == true then
		table.insert(CoD.FileshareSave.Buttons, f18_arg0.btnTitle)
		table.insert(CoD.FileshareSave.Buttons, f18_arg0.btnDescription)
	end
	table.insert(CoD.FileshareSave.Buttons, f18_arg0.saveButton)
	f18_arg0.saveButton:processEvent({
		name = "gain_focus"
	})
	return f18_local0
end
function CoD.FileshareSave.SlotsAvailable(f19_arg0, f19_arg1)
	f19_arg0.spinner:setAlpha(0)
	if f19_arg1.valid == false then
		f19_arg0.occludedMenu:openPopup("FileshareManager_Error", f19_arg1.controller)
		f19_arg0:close()
		return
	end
	local f19_local0 = Engine.GetFileshareCategories(f19_arg1.controller)
	if f19_arg0.groupSummary == nil then
		f19_arg0.groupSummary = CoD.FileshareSummary.new(80, 400, 341, f19_local0, f19_arg0.m_groupName, true)
		f19_arg0:addElement(f19_arg0.groupSummary)
	end
	f19_arg0.m_slotsRemaining = 0
	for f19_local4 = 1, #f19_local0 do
		if f19_arg0.m_groupName == f19_local0[f19_local4].name then
			f19_arg0.m_slotsRemaining = f19_local0[f19_local4].remaining
			break
		end
	end
	if f19_arg0.details == nil then
		f19_arg0.details = CoD.FileshareSave.PopulateDetails(f19_arg0, f19_arg0.m_slotsRemaining)
		f19_arg0:addElement(f19_arg0.details)
	end
	f19_arg0.m_saveSlot = Engine.GetFileshareNextSlot(f19_arg0.m_ownerController, f19_arg0.m_categoryID)
end
function CoD.FileshareSave.UpdateSaveButtonState(f20_arg0, f20_arg1)
	if f20_arg0.m_slotsRemaining == nil or f20_arg0.m_slotsRemaining <= 0 then
		return
	end
	if f20_arg0.saveButton == nil then
		return
	end
	local f20_local0 = Engine.PartyGetPlayerCount()
	if f20_local0 <= 1 then
		if f20_arg0.saveButton.m_disabled then
			f20_arg0.saveButton:enable()
			f20_arg0.restrictedIcon:setAlpha(0)
			f20_arg0.txtFullWarning:setAlpha(0)
		end
	elseif not f20_arg0.saveButton.m_disabled then
		f20_arg0.saveButton:disable()
		f20_arg0.restrictedIcon:setAlpha(1)
		f20_arg0.txtFullWarning:setText(Engine.Localize("MENU_RENDER_TOO_MANY_PLAYERS"))
		f20_arg0.txtFullWarning:setAlpha(1)
	end
end
function CoD.FileshareSave.OpenFileManager(f21_arg0, f21_arg1)
	local f21_local0 = {}
	f21_local0.category = f21_arg0.m_category
	f21_local0.groupName = f21_arg0.m_groupName
	local f21_local1 = f21_arg0:openMenu("FileshareManager", f21_arg1.controller, f21_local0)
	f21_local1:setPreviousMenu("FileshareSave")
	f21_arg0:close()
end
function CoD.FileshareSave.Back(f22_arg0, f22_arg1)
	f22_arg0:goBack(f22_arg1.controller)
	if Engine.IsInGame() then
		Engine.Exec(f22_arg1.controller, "resetThumbnailViewer")
	end
end
LUI.createMenu.FileshareSave = function (f23_arg0)
	local f23_local0 = CoD.Menu.New("FileshareSave")
	f23_local0.m_category = CoD.perController[f23_arg0].fileshareSaveCategory
	f23_local0.m_isCopy = CoD.perController[f23_arg0].fileshareSaveIsCopy
	f23_local0.m_fileID = CoD.perController[f23_arg0].fileshareSaveFileID
	f23_local0.m_isPooled = CoD.perController[f23_arg0].fileshareSaveIsPooled
	f23_local0.m_map = CoD.perController[f23_arg0].fileshareSaveMap
	f23_local0.m_startLocation = CoD.perController[f23_arg0].fileshareZmMapStartLocation
	f23_local0.m_startLocationName = CoD.perController[f23_arg0].fileshareZmMapStartLocationName
	f23_local0.m_gameType = CoD.perController[f23_arg0].fileshareGameType
	f23_local0.m_matchID = CoD.perController[f23_arg0].fileshareSaveMatchID
	f23_local0.m_skipThumbnail = CoD.perController[f23_arg0].fileshareSaveSkipThumbnail
	if f23_local0.m_skipThumbnail == nil then
		f23_local0.m_skipThumbnail = false
	end
	if f23_local0.m_category ~= "render" and (f23_local0.m_isPooled == true or f23_local0.m_isCopy == false) then
		f23_local0.m_canEdit = true
	else
		f23_local0.m_canEdit = false
	end
	if f23_local0.m_isCopy == true or f23_local0.m_category == "customgame" then
		f23_local0.m_defaultName = CoD.perController[f23_arg0].fileshareSaveName
		f23_local0.m_defaultDescription = CoD.perController[f23_arg0].fileshareSaveDescription
		Engine.ExecNow(f23_arg0, "fileshareClearCopyParams")
	elseif f23_local0.m_category == "render" then
		f23_local0.m_defaultName = CoD.perController[f23_arg0].fileshareSaveName
		f23_local0.m_defaultDescription = CoD.perController[f23_arg0].fileshareSaveDescription
	else
		f23_local0.m_defaultName = UIExpression.GetDemoSaveScreenName(f23_local0.m_ownerController, f23_local0.m_category)
		f23_local0.m_defaultDescription = UIExpression.GetDemoSaveScreenDescription(f23_local0.m_ownerController, f23_local0.m_category)
	end
	f23_local0.m_categoryID = UIExpression.TableLookup(nil, "mp/filesharecategories.csv", 0, f23_local0.m_category, 2)
	f23_local0.m_groupName = UIExpression.TableLookup(nil, "mp/filesharecategories.csv", 0, f23_local0.m_category, 1)
	local f23_local1 = UIExpression.TableLookup(nil, "mp/filesharecategories.csv", 0, f23_local0.m_category, 3)
	if not Engine.IsInGame() then
		f23_local0:addLargePopupBackground()
	end
	f23_local0:setOwner(f23_arg0)
	f23_local0:addTitle(UIExpression.ToUpper(nil, Engine.Localize("MENU_FILESHARE_SAVE")) .. " " .. UIExpression.ToUpper(nil, Engine.Localize(f23_local1)), LUI.Alignment.Left)
	local f23_local2 = LUI.UIImage.new({
		shaderVector0 = {
			0,
			0,
			0,
			0
		}
	})
	f23_local2:setImage(RegisterMaterial("lui_loader"))
	f23_local2:setTopBottom(false, false, -32, 32)
	f23_local2:setLeftRight(false, false, -32, 32)
	f23_local0.spinner = f23_local2
	f23_local0:addElement(f23_local2)
	local f23_local3 = CoD.ButtonPrompt.new("select", Engine.Localize("MENU_FILEMANAGER"), f23_local0, "fileshare_open_manager", false, nil, false, nil, "TAB")
	f23_local0:addSelectButton()
	f23_local0:addBackButton()
	f23_local0:addLeftButtonPrompt(f23_local3)
	f23_local0:registerEventHandler("fileshare_open_manager", CoD.FileshareSave.OpenFileManager)
	f23_local0:registerEventHandler("fileshare_slots_available", CoD.FileshareSave.SlotsAvailable)
	f23_local0:registerEventHandler("gamepad_button", CoD.FileshareSave.ButtonPress)
	f23_local0:registerEventHandler("button_prompt_back", CoD.FileshareSave.Back)
	f23_local0:registerEventHandler("fileshare_operation_complete", CoD.FileshareSave.Back)
	if CoD.useMouse then
		f23_local0:registerEventHandler("fileshare_mouse_click", CoD.FileshareSave.MouseClick)
	end
	if f23_local0.m_category == "render" then
		f23_local0:registerEventHandler("theaterlobby_update", CoD.FileshareSave.UpdateSaveButtonState)
		f23_local0:registerEventHandler("gamelobby_update", CoD.FileshareSave.UpdateSaveButtonState)
	end
	Engine.Exec(f23_arg0, "fileshareGetSlots")
	return f23_local0
end
