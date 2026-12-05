require("T6.Menus.AARUtility")
require("T6.Menus.ConfirmChangeHistory")
CoD.MissionSelect = {}
CoD.MissionSelect.CurrentSelectedMissionIndex = 1
CoD.MissionSelect.DisplayDevLevels = false
CoD.MissionSelect.CareerRecordActionSFX = "uin_career_view"
function CoD.MissionSelect.Button_Map(f1_arg0, f1_arg1)
	f1_arg0:dispatchEventToParent({
		name = "map_selection",
		controller = f1_arg1.controller,
		button = f1_arg0
	})
end
function CoD.MissionSelect.MapSelection(f2_arg0, f2_arg1)
	Dvar.ui_aarmapname:set(f2_arg1.button.loadName)
	Dvar.ui_mapname:set(f2_arg1.button.loadName)
	Dvar.ui_display_aar:set(false)
	CoD.MissionSelect.CurrentSelectedMissionIndex = f2_arg0.carousel:getCurrentItemIndex()
	CoD.MissionSelect.isRTSMapSelected = false
	if f2_arg1.button.isRTSMap or f2_arg1.button.isTutMap then
		CoD.MissionSelect.isRTSMapSelected = true
	end
	f2_arg0:openMenu("DifficultyMenu", f2_arg1.controller)
	f2_arg0:close()
end
function CoD.MissionSelect.ToggleDevLevels(f3_arg0, f3_arg1)
	f3_arg0.displayDevLevels = not f3_arg0.displayDevLevels
	CoD.MissionSelect.DisplayDevLevels = f3_arg0.displayDevLevels
	local f3_local0 = f3_arg0.carousel:getCurrentItemIndex()
	f3_arg0.carousel:clearAllItems()
	CoD.MissionSelect.AddMapsToCarousel(f3_arg0)
	local f3_local1 = f3_arg0.carousel:getNumItems()
	if f3_local0 == nil or f3_local1 < f3_local0 then
		f3_arg0.carousel:scrollToItem(f3_local1, 0)
	else
		f3_arg0.carousel:scrollToItem(f3_local0, 0)
	end
end
function CoD.MissionSelect.OpenCombatRecord(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.carousel
	if f4_local0:getCurrentItemIndex() == nil then
		return
	end
	local f4_local1 = f4_local0:getCurrentItem()
	CoD.MissionSelect.CurrentSelectedMissionIndex = f4_local0:getCurrentItemIndex()
	Engine.PlaySound(CoD.MissionSelect.CareerRecordActionSFX)
	f4_arg0:openMenu("CareerOverviewMenu", f4_arg1.controller, {
		previousMenu = "MissionSelectMenu"
	})
	f4_arg0:close()
end
function CoD.MissionSelect.AddMapToList(f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5, f5_arg6)
	local f5_local0 = f5_arg2
	if f5_arg3 == false then
		f5_local0 = Engine.Localize(f5_arg2 .. "_CAPS")
	end
	if UIExpression.DvarBool(nil, "cg_development") == 1 or f5_arg3 == false then
		local f5_local1 = CoD.MissionButton.new(nil, f5_arg1, f5_local0, f5_arg3, "map_selection")
		f5_local1.id = "MapButton." .. f5_arg2
		f5_local1.isDevLevel = f5_arg3
		f5_local1.isRTSMap = f5_arg4
		f5_local1.isTutMap = f5_arg5
		f5_local1:registerEventHandler("carousel_scroll_complete", CoD.MissionSelect.CarouselScrollComplete)
		local f5_local2 = false
		local f5_local3 = UIExpression.TableLookup(f5_arg6, CoD.AARUtility.LevelTable, 1, f5_arg1, 0)
		local f5_local4 = UIExpression.TableLookup(f5_arg6, CoD.AARUtility.LevelTable, 1, f5_arg1, 13)
		local f5_local5 = UIExpression.GetDStat(f5_arg6, "PlayerStatsList", "HIGHESTLEVELCOMPLETED", "personalBest")
		if f5_local3 and tonumber(f5_local3) and (tonumber(f5_local3) <= f5_local5 or (f5_arg4 or f5_arg5) and tonumber(f5_local4) <= f5_local5) then
			f5_local2 = true
		end
		f5_local1.levelIndex = tonumber(f5_local3)
		table.insert(f5_arg0.devMapList, f5_local1)
		if f5_arg3 == false and f5_local2 then
			table.insert(f5_arg0.mapList, f5_local1)
		end
	end
end
function CoD.MissionSelect.AddMapsToCarousel(f6_arg0)
	if f6_arg0.displayDevLevels == true then
		for f6_local3 = 1, #f6_arg0.devMapList do
			f6_arg0.carousel:addItem(f6_arg0.devMapList[f6_local3])
		end
	else
		for f6_local3 = 1, #f6_arg0.mapList do
			f6_arg0.carousel:addItem(f6_arg0.mapList[f6_local3])
		end
	end
end
function CoD.MissionSelect.OpenDevSPStory(f7_arg0, f7_arg1)
	f7_arg0:openMenu("DevSPStoryMenu", f7_arg1.controller)
	f7_arg0:close()
end
function CoD.MissionSelect.ChangeHistory(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg0.carousel
	if f8_local0:getCurrentItemIndex() == nil then
		return
	end
	local f8_local1 = f8_local0:getCurrentItem()
	f8_arg0:openMenu("ConfirmChangeHistory", f8_arg1.controller, f8_local1.loadName)
	f8_arg0:close()
end
function CoD.MissionSelect.ButtonPromptBack(f9_arg0, f9_arg1)
	Engine.SetDvar("ui_singlemission", 0)
	Dvar.ui_aarmapname:set("")
	CoD.Menu.ButtonPromptBack(f9_arg0, f9_arg1)
end
function CoD.MissionSelect.CarouselScroll(f10_arg0, f10_arg1)
	if f10_arg0.lastCarouselItem ~= f10_arg0.carousel.m_currentItem then
		local f10_local0 = f10_arg0.carousel.list.containers[f10_arg0.carousel.m_currentItem].content
		if f10_local0.levelIndex > f10_arg0.highestLevelComplete then
			if f10_arg0.changeHistory then
				f10_arg0.changeHistory:close()
				f10_arg0.changeHistory = nil
			end
		elseif not f10_arg0.changeHistory then
			f10_arg0.changeHistory = CoD.ButtonPrompt.new("shoulderr", Engine.Localize("MENU_CHANGE_HISTORY"), f10_arg0, "button_prompt_changeHistory", false, nil, false, nil, "D")
			f10_arg0:addRightButtonPrompt(f10_arg0.changeHistory)
		end
		f10_arg0.lastCarouselItem = f10_arg0.carousel.m_currentItem
	end
end
function CoD.MissionSelect.CarouselScrollComplete(f11_arg0, f11_arg1)
	f11_arg0:dispatchEventToParent({
		name = "scroll_changed"
	})
end
LUI.createMenu.MissionSelectMenu = function (f12_arg0)
	local f12_local0 = CoD.Menu.New("MissionSelectMenu")
	f12_local0:addTitle(Engine.Localize("MENU_MISSION_SELECT_CAPS"), LUI.Alignment.Center)
	f12_local0:setPreviousMenu("CampaignMenu")
	f12_local0:registerEventHandler("button_prompt_back", CoD.MissionSelect.ButtonPromptBack)
	f12_local0:registerEventHandler("button_prompt_combat_record", CoD.MissionSelect.OpenCombatRecord)
	f12_local0:registerEventHandler("map_selection", CoD.MissionSelect.MapSelection)
	f12_local0:registerEventHandler("button_prompt_changeHistory", CoD.MissionSelect.ChangeHistory)
	f12_local0:registerEventHandler("scroll_changed", CoD.MissionSelect.CarouselScroll)
	f12_local0.highestLevelComplete = UIExpression.GetDStat(f12_arg0, "PlayerStatsList", "HIGHESTLEVELCOMPLETED", "StatValue")
	f12_local0:addSelectButton()
	f12_local0:addBackButton()
	f12_local0.combatRecordPrompt = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_CAREER_RECORD"), f12_local0, "button_prompt_combat_record", false, nil, false, nil, "R")
	f12_local0:addLeftButtonPrompt(f12_local0.combatRecordPrompt)
	local f12_local1 = 880
	local f12_local2 = 200
	local f12_local3 = 230
	local f12_local4 = 0
	local f12_local5 = 2
	local f12_local6 = 250
	local f12_local7 = CoD.HorizontalCarousel.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f12_local1 / 2,
		right = f12_local1 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.Menu.TitleHeight + CoD.Menu.TitleHeight,
		bottom = f12_local3 * f12_local5 + 30 + 50 + CoD.Menu.TitleHeight
	}, f12_local2, f12_local3, f12_local4, f12_local5, f12_local6, true)
	f12_local0.carousel = f12_local7
	f12_local0.carousel:setMouseRange(1)
	f12_local0.carousel:setHandleMouseAnim(true)
	f12_local0:addElement(f12_local7)
	f12_local0.displayDevLevels = CoD.MissionSelect.DisplayDevLevels
	f12_local0.mapList = {}
	f12_local0.devMapList = {}
	if CoD.Campaign.MissionBriefingInfo == nil then
		CoD.Campaign.UpdateMissionBriefingInfo(f12_arg0)
	end
	for f12_local11, f12_local12 in ipairs(CoD.AARUtility.MapList) do
		CoD.MissionSelect.AddMapToList(f12_local0, f12_local12.name, f12_local12.display, f12_local12.isDevLevel, f12_local12.isRTSMap, f12_local12.isTutMap, f12_arg0)
	end
	CoD.MissionSelect.AddMapsToCarousel(f12_local0)
	f12_local7:setStartItem(CoD.MissionSelect.CurrentSelectedMissionIndex)
	Engine.SetDvar("ui_singlemission", 1)
	Dvar.ui_aarmapname:set("")
	return f12_local0
end
