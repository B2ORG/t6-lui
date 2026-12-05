require("T6.CoDBase")
CoD.DataGloveMenu = {}
function CoD.DataGloveMenu.OpenGame(f1_arg0, f1_arg1)
	local f1_local0 = f1_arg1.button.m_ownerController
	Engine.Exec(f1_local0, "vcs_start vcs/" .. f1_arg1.button.gamename .. ".bin")
	f1_arg0:openMenu("VcsMenu", f1_local0)
	f1_arg0:close()
end
function CoD.DataGloveMenu.ButtonPromptBack(f2_arg0, f2_arg1)
	Engine.SendMenuResponse(f2_arg1.controller, "vcs_action", "shutdown")
	f2_arg0:close()
end
function CoD.DataGloveMenu.ButtonPromptNextTrack(f3_arg0, f3_arg1)
	Engine.SendMenuResponse(f3_arg1.controller, "music_action", "next_track")
end
function CoD.DataGloveMenu.ButtonPromptPrevTrack(f4_arg0, f4_arg1)
	Engine.SendMenuResponse(f4_arg1.controller, "music_action", "prev_track")
end
function CoD.DataGloveMenu.CarouselScroll(f5_arg0, f5_arg1)
	if f5_arg0.carousel.m_currentItem == 1 then
		if f5_arg0.nextTrackButton == nil then
			f5_arg0:removeSelectButton()
			f5_arg0.nextTrackButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_NEXT_TRACK"), f5_arg0, "button_prompt_nexttrack", false, nil, false, nil, "N")
			f5_arg0:addRightButtonPrompt(f5_arg0.nextTrackButton)
			f5_arg0.prevTrackButton = CoD.ButtonPrompt.new("alt2", Engine.Localize("MENU_PREV_TRACK"), f5_arg0, "button_prompt_prevtrack", false, nil, false, nil, "P")
			f5_arg0:addRightButtonPrompt(f5_arg0.prevTrackButton)
		end
	elseif f5_arg0.nextTrackButton ~= nil then
		f5_arg0.nextTrackButton:close()
		f5_arg0.nextTrackButton = nil
		f5_arg0.prevTrackButton:close()
		f5_arg0.prevTrackButton = nil
		f5_arg0:removeBackButton()
		if f5_arg0.selectButton == nil then
			f5_arg0:addSelectButton()
		end
		f5_arg0:addBackButton()
	end
end
function CoD.DataGloveMenu.CarouselScrollComplete(f6_arg0, f6_arg1)
	f6_arg0:dispatchEventToParent({
		name = "scroll_changed"
	})
end
LUI.createMenu.DataGloveMenu = function ()
	local f7_local0 = CoD.Menu.New("DataGloveMenu")
	f7_local0:registerEventHandler("button_prompt_back", CoD.DataGloveMenu.ButtonPromptBack)
	f7_local0:registerEventHandler("button_prompt_nexttrack", CoD.DataGloveMenu.ButtonPromptNextTrack)
	f7_local0:registerEventHandler("button_prompt_prevtrack", CoD.DataGloveMenu.ButtonPromptPrevTrack)
	f7_local0:registerEventHandler("scroll_changed", CoD.DataGloveMenu.CarouselScroll)
	f7_local0:addSelectButton()
	f7_local0:addBackButton()
	local f7_local1 = 1280
	local f7_local2 = 720
	f7_local0.carousel = CoD.HorizontalCarousel.new({
		left = -f7_local1 / 2,
		right = f7_local1 / 2,
		leftAnchor = false,
		rightAnchor = false,
		top = -(f7_local2 / 2),
		bottom = f7_local2 / 2,
		topAnchor = false,
		bottomAnchor = false
	}, 170, 170, 40, 3, CoD.DataGloveMenu.CarouselScrollTime)
	f7_local0.carousel:setUI3DWindow(1)
	f7_local0:addElement(f7_local0.carousel)
	local f7_local3 = CoD.ImageNavButton.new(nil, "audiocontrols_icon")
	f7_local3:setupCarouselMode()
	f7_local3:registerEventHandler("carousel_scroll_complete", CoD.DataGloveMenu.CarouselScrollComplete)
	f7_local0.carousel:addItem(f7_local3)
	local f7_local4 = {}
	for f7_local8 = 1, #f7_local4 do
		f7_local0:registerEventHandler("open_" .. f7_local4[f7_local8], CoD.DataGloveMenu.OpenGame, f7_local4[f7_local8])
		f7_local3 = CoD.ImageNavButton.new(nil, "vcs_icon_" .. f7_local4[f7_local8], "open_" .. f7_local4[f7_local8])
		f7_local3.gamename = f7_local4[f7_local8]
		f7_local3:setupCarouselMode()
		f7_local3:registerEventHandler("carousel_scroll_complete", CoD.DataGloveMenu.CarouselScrollComplete)
		f7_local0.carousel:addItem(f7_local3)
	end
	f7_local0.carousel:setStartItem(1)
	CoD.DataGloveMenu.CarouselScroll(f7_local0, nil)
	return f7_local0
end
