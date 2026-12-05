require("LUI.LUIVerticalList")
CoD.FileshareVote = {}
CoD.FileshareVote.Categories = {}
function CoD.FileshareVote.ClosePopup(f1_arg0, f1_arg1)
	f1_arg0:goBack(f1_arg1.controller)
end
function CoD.FileshareVote.VoteCast(f2_arg0, f2_arg1)
	f2_arg0.m_updateTarget:processEvent({
		name = "infopanel_update_votes"
	})
	f2_arg0.title:setTopBottom(true, false, 0, CoD.textSize.Big)
	f2_arg0.title:setFont(CoD.fonts.Big)
	f2_arg0.title:setText(Engine.Localize("MENU_NOTICE"))
	local f2_local0 = CoD.textSize.Big + 20
	local f2_local1 = LUI.UIText.new()
	f2_local1:setLeftRight(true, true, 0, 0)
	f2_local1:setTopBottom(true, false, f2_local0, f2_local0 + CoD.textSize.Default)
	f2_local1:setFont(CoD.fonts.Default)
	f2_local1:setAlignment(LUI.Alignment.Left)
	f2_arg0:addElement(f2_local1)
	if f2_arg1.success == true then
		f2_local1:setText(Engine.Localize("MENU_FILESHARE_VOTE_SUCCESS"))
	else
		f2_local1:setText(Engine.Localize("MENU_FILESHARE_VOTE_FAILED"))
	end
	if f2_arg0.loader ~= nil then
		f2_arg0.loader:setAlpha(0)
	end
	f2_arg0.leftButtonPromptBar:removeAllChildren()
	local f2_local2 = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_ACCEPT"), f2_arg0, "fileshare_upload_accept", false, nil, false)
	f2_arg0:addLeftButtonPrompt(f2_local2)
end
function CoD.FileshareVote.GetVoteCategory(f3_arg0)
	if f3_arg0 == "film" then
		return 0
	elseif f3_arg0 == "clip" then
		return 1
	elseif f3_arg0 == "screenshot" then
		return 2
	elseif f3_arg0 == "customgame" then
		return 3
	elseif f3_arg0 == "emblem" then
		return 5
	end
	return -1
end
function CoD.FileshareVote.ButtonGainFocus(f4_arg0, f4_arg1)
	f4_arg0.text:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f4_arg0.imageBackground:setRGB(f4_arg0.m_highlightColor.r, f4_arg0.m_highlightColor.g, f4_arg0.m_highlightColor.b)
	f4_arg0.image:setRGB(f4_arg0.m_highlightColor.r, f4_arg0.m_highlightColor.g, f4_arg0.m_highlightColor.b)
	f4_arg0.hintArea:updateText(f4_arg0.hintText)
	f4_arg0.fileshareVote.leftButtonPromptBar:removeAllChildren()
	if f4_arg0.m_action == nil then
		f4_arg0.hintArea:updateText(Engine.Localize("MENU_FILESHARE_VOTE_WARNING"))
	else
		f4_arg0.fileshareVote:addSelectButton()
	end
	f4_arg0.fileshareVote:addBackButton()
	LUI.UIElement.gainFocus(f4_arg0, f4_arg1)
end
function CoD.FileshareVote.ButtonLoseFocus(f5_arg0, f5_arg1)
	f5_arg0.text:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f5_arg0.imageBackground:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f5_arg0.image:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	LUI.UIElement.loseFocus(f5_arg0, f5_arg1)
end
function CoD.FileshareVote.ButtonSelected(f6_arg0, f6_arg1)
	if f6_arg0:isInFocus() and f6_arg0.m_action ~= nil then
		Engine.Exec(f6_arg1.controller, f6_arg0.m_action)
		local f6_local0 = f6_arg0.fileshareVote
		f6_local0.body:close()
		f6_local0.title:setText(Engine.Localize("MENU_FILESHARE_VOTING"))
		f6_local0.loader = LUI.UIImage.new()
		f6_local0.loader:setLeftRight(false, false, -32, 32)
		f6_local0.loader:setTopBottom(false, false, -32, 32)
		f6_local0.loader:setImage(RegisterMaterial("lui_loader"))
		f6_local0.loader:setShaderVector(0, 0, 0, 0, 0)
		f6_local0.loader:setAlpha(1)
		f6_local0:addElement(f6_local0.loader)
		f6_local0.leftButtonPromptBar:removeAllChildren()
		f6_local0:addBackButton()
	end
end
function CoD.FileshareVote.ButtonPressed(f7_arg0, f7_arg1)
	f7_arg0.verticalList:dispatchEventToChildren(f7_arg1)
end
function CoD.FileshareVote.CreateButton(f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7)
	local f8_local0 = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 32,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false
	}
	local f8_local1 = LUI.UIButton.new(f8_local0, "vote_selected")
	f8_local1.fileshareVote = f8_arg0
	f8_local1.hintArea = f8_arg6
	f8_local1.hintText = f8_arg7
	local f8_local2 = LUI.UIImage.new()
	f8_local2:setLeftRight(true, false, 0, 32)
	f8_local2:setTopBottom(false, false, -16, 16)
	f8_local2:setImage(RegisterMaterial("menu_mp_lobby_views_bg"))
	f8_local1:addElement(f8_local2)
	f8_local1.imageBackground = f8_local2
	local f8_local3 = LUI.UIImage.new()
	f8_local3:setLeftRight(true, false, 0, 32)
	f8_local3:setTopBottom(false, false, -16, 16)
	f8_local3:setImage(RegisterMaterial(f8_arg1))
	if f8_arg2 ~= 0 then
		f8_local3:setTopBottom(false, false, -14, 18)
		f8_local3:setZRot(f8_arg2)
	end
	f8_local1:addElement(f8_local3)
	f8_local1.image = f8_local3
	local f8_local4 = LUI.UIText.new()
	f8_local4:setLeftRight(true, true, 32, 0)
	f8_local4:setTopBottom(false, false, -CoD.textSize.Default / 2, CoD.textSize.Default / 2)
	f8_local4:setFont(CoD.fonts.Default)
	f8_local4:setAlignment(LUI.Alignment.Left)
	f8_local4:setText(f8_arg3)
	f8_local1:addElement(f8_local4)
	f8_local1.text = f8_local4
	f8_local1:registerEventHandler("gain_focus", CoD.FileshareVote.ButtonGainFocus)
	f8_local1:registerEventHandler("lose_focus", CoD.FileshareVote.ButtonLoseFocus)
	f8_local1:registerEventHandler("vote_selected", CoD.FileshareVote.ButtonSelected)
	f8_local1.m_action = f8_arg5
	f8_local1.m_highlightColor = f8_arg4
	f8_local1.text:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f8_local1.imageBackground:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	f8_local1.image:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	return f8_local1
end
LUI.createMenu.FileshareVote = function (f9_arg0)
	local f9_local0 = CoD.Menu.NewMediumPopup("FileshareVote")
	local f9_local1 = CoD.perController[f9_arg0].voteData
	f9_local0:setOwner(f9_arg0)
	f9_local0.m_fileID = f9_local1.fileID
	f9_local0.m_updateTarget = CoD.perController[f9_arg0].voteUpdateTarget
	f9_local0.body = LUI.UIElement.new()
	f9_local0.body:setLeftRight(true, true, 0, 0)
	f9_local0.body:setTopBottom(true, true, 0, 0)
	f9_local0:addElement(f9_local0.body)
	local f9_local2 = 0
	f9_local0.title = LUI.UIText.new()
	f9_local0.title:setLeftRight(true, true, 0, 0)
	f9_local0.title:setTopBottom(true, false, f9_local2, f9_local2 + CoD.textSize.Big)
	f9_local0.title:setFont(CoD.fonts.Big)
	f9_local0.title:setAlignment(LUI.Alignment.Left)
	f9_local0.title:setText(Engine.Localize("MENU_SOCIAL"))
	f9_local0:addElement(f9_local0.title)
	local f9_local3 = f9_local2 + CoD.textSize.Big + 40
	local f9_local4 = LUI.UIVerticalList.new()
	f9_local4:setLeftRight(true, true, 0, 0)
	f9_local4:setTopBottom(true, false, f9_local3, f9_local3 + 300)
	f9_local4:makeFocusable()
	f9_local0.verticalList = f9_local4
	f9_local0.body:addElement(f9_local4)
	local f9_local5 = CoD.FileshareVote.GetVoteCategory(f9_local1.category)
	local f9_local6 = Engine.GetVote(f9_arg0, f9_local1.fileID, f9_local5)
	local f9_local7 = "vote_submitLike " .. f9_local1.fileID .. " " .. f9_local5
	local f9_local8 = "vote_submitDislike " .. f9_local1.fileID .. " " .. f9_local5
	if f9_local6 ~= nil then
		if f9_local6 == "like" then
			f9_local7 = nil
		elseif f9_local6 == "dislike" then
			f9_local8 = nil
		end
	end
	local f9_local9 = CoD.HintText.new()
	f9_local9:setLeftRight(true, false, 0, 350)
	f9_local9:setTopBottom(true, false, 200, 200 + CoD.HintText.Height)
	f9_local9:setColor(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b, 0.4)
	f9_local0.body:addElement(f9_local9)
	local f9_local10 = CoD.FileshareVote.CreateButton(f9_local0, "menu_mp_lobby_like", 0, Engine.Localize("MENU_FILESHARE_LIKE"), CoD.green, f9_local7, f9_local9, Engine.Localize("MENU_FILESHARE_VOTE_LIKEHINT"))
	f9_local4:addElement(f9_local10)
	local f9_local11 = CoD.FileshareVote.CreateButton(f9_local0, "menu_mp_lobby_like", 180, Engine.Localize("MENU_FILESHARE_DISLIKE"), CoD.brightRed, f9_local8, f9_local9, Engine.Localize("MENU_FILESHARE_VOTE_DISLIKEHINT"))
	f9_local4:addElement(f9_local11)
	f9_local3 = f9_local3 + CoD.textSize.Default * 2 + 22
	f9_local0:registerEventHandler("vote_selected", CoD.FileshareVote.ButtonPressed)
	f9_local0:registerEventHandler("vote_cast", CoD.FileshareVote.VoteCast)
	f9_local0:registerEventHandler("fileshare_upload_accept", CoD.FileshareVote.ClosePopup)
	f9_local0:addSelectButton()
	f9_local0:addBackButton()
	f9_local3 = 5
	local f9_local12 = LUI.UIElement.new()
	f9_local12:setLeftRight(false, true, -470, 0)
	f9_local12:setTopBottom(true, true, 0, 0)
	f9_local0.body:addElement(f9_local12)
	local f9_local13 = 250
	local f9_local14 = f9_local13 * 9 / 16
	local f9_local15 = LUI.UIImage.new()
	if f9_local1.category == "customgame" then
		f9_local13 = 128
		f9_local14 = f9_local13
		f9_local15:setImage(RegisterMaterial(UIExpression.TableLookup(f9_arg0, CoD.gametypesTable, 0, 0, 1, f9_local1.gameType, 4)))
	elseif f9_local1.category == "film" then
		if CoD.isZombie then
			if f9_local1.zmMapStartLoc == nil then
				f9_local1.zmMapStartLoc = Dvar.ui_zm_mapstartlocation:get()
			end
			local f9_local16 = UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f9_local1.gameType, 9)
			f9_local15:setImage(RegisterMaterial("menu_" .. CoD.Zombie.GetMapName(f9_local1.map) .. "_" .. f9_local16 .. "_" .. f9_local1.zmMapStartLoc))
		else
			f9_local15:setImage(RegisterMaterial("menu_" .. f9_local1.map .. "_map_select_final"))
		end
	elseif f9_local1.category == "emblem" then
		if f9_local1.fromLobby == nil or f9_local1.fromLobby == false then
			f9_local15:setupImageViewer(CoD.UI_SCREENSHOT_TYPE_EMBLEM, f9_local1.fileID)
			f9_local13 = 128
			f9_local14 = f9_local13
		else
			f9_local15:setupPlayerEmblemByXUID(f9_local1.selectedPlayerXuid)
			f9_local13 = 256
			f9_local14 = f9_local13
		end
	elseif f9_local1.fromLobby == nil or f9_local1.fromLobby == false then
		f9_local15:setupImageViewer(CoD.UI_SCREENSHOT_TYPE_THUMBNAIL, f9_local1.fileID)
	elseif f9_local1.map ~= nil then
		if CoD.isZombie then
			if f9_local1.zmMapStartLoc == nil then
				f9_local1.zmMapStartLoc = Dvar.ui_zm_mapstartlocation:get()
			end
			local f9_local16 = UIExpression.TableLookup(nil, CoD.gametypesTable, 0, 0, 1, f9_local1.gameType, 9)
			f9_local15:setImage(RegisterMaterial("menu_" .. CoD.Zombie.GetMapName(f9_local1.map) .. "_" .. f9_local16 .. "_" .. f9_local1.zmMapStartLoc))
		else
			f9_local15:setImage(RegisterMaterial("menu_" .. f9_local1.map .. "_map_select_final"))
		end
	end
	f9_local15:setLeftRight(true, false, 0, f9_local13)
	f9_local15:setTopBottom(true, false, f9_local3, f9_local3 + f9_local14)
	f9_local12:addElement(f9_local15)
	f9_local3 = f9_local3 + f9_local14
	if f9_local1.name ~= nil then
		local f9_local16 = LUI.UIText.new()
		f9_local16:setLeftRight(true, true, 0, 0)
		f9_local16:setTopBottom(true, false, f9_local3, f9_local3 + CoD.textSize.Condensed)
		f9_local16:setFont(CoD.fonts.Condensed)
		f9_local16:setText(f9_local1.name)
		f9_local16:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f9_local16:setAlignment(LUI.Alignment.Left)
		f9_local12:addElement(f9_local16)
		f9_local3 = f9_local3 + CoD.textSize.Condensed
	end
	if f9_local1.description ~= nil then
		local f9_local16 = LUI.UIElement.new()
		f9_local16:setLeftRight(true, true, 0, 0)
		f9_local16:setTopBottom(true, false, f9_local3, f9_local3 + CoD.textSize.Default * 3)
		f9_local16:setUseStencil(true)
		f9_local12:addElement(f9_local16)
		local f9_local17 = LUI.UIText.new()
		f9_local17:setLeftRight(true, true, 0, 0)
		f9_local17:setTopBottom(true, false, 0, CoD.textSize.Default)
		f9_local17:setFont(CoD.fonts.Default)
		f9_local17:setText(f9_local1.description)
		f9_local17:setRGB(CoD.offGray.r, CoD.offGray.g, CoD.offGray.b)
		f9_local17:setAlignment(LUI.Alignment.Left)
		f9_local16:addElement(f9_local17)
		f9_local3 = f9_local3 + CoD.textSize.Default * 3
	end
	if f9_local1.time ~= nil then
		local f9_local16 = LUI.UIText.new()
		f9_local16:setLeftRight(true, true, 0, 0)
		f9_local16:setTopBottom(true, false, f9_local3, f9_local3 + CoD.textSize.Default)
		f9_local16:setFont(CoD.fonts.Default)
		f9_local16:setText(f9_local1.time)
		f9_local16:setRGB(CoD.offGray.r, CoD.offGray.g, CoD.offGray.b)
		f9_local16:setAlignment(LUI.Alignment.Left)
		f9_local12:addElement(f9_local16)
		f9_local3 = f9_local3 + CoD.textSize.Default
	end
	if f9_local1.author ~= nil then
		local f9_local16 = LUI.UIText.new()
		f9_local16:setLeftRight(true, true, 0, 0)
		f9_local16:setTopBottom(true, false, f9_local3, f9_local3 + CoD.textSize.Default)
		f9_local16:setFont(CoD.fonts.Default)
		f9_local16:setText(Engine.Localize("MENU_FILESHARE_AUTHOR") .. " " .. f9_local1.author)
		f9_local16:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f9_local16:setAlignment(LUI.Alignment.Left)
		f9_local12:addElement(f9_local16)
		f9_local3 = f9_local3 + CoD.textSize.Default + 10
	end
	if f9_local1.views ~= nil then
		local f9_local16 = CoD.FileshareManager.StatPanel(0, f9_local3, "views")
		f9_local16:update(f9_local1.views)
		f9_local12:addElement(f9_local16)
	end
	if f9_local1.likes ~= nil then
		local f9_local16 = CoD.FileshareManager.StatPanel(145, f9_local3, "likes")
		f9_local16:update(f9_local1.likes)
		f9_local12:addElement(f9_local16)
	end
	if f9_local1.dislikes ~= nil then
		local f9_local16 = CoD.FileshareManager.StatPanel(290, f9_local3, "dislikes")
		f9_local16:update(f9_local1.dislikes)
		f9_local12:addElement(f9_local16)
	end
	f9_local4:processEvent({
		name = "gain_focus"
	})
	return f9_local0
end
