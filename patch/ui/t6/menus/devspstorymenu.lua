CoD.DevSPStoryMenu = {}
function CoD.DevSPStoryMenu.SelectionChanged(f1_arg0, f1_arg1)
	Engine.Exec(f1_arg0.controller, "setStoryStatDDL " .. f1_arg0.storyText .. " " .. f1_arg0.value)
end
function CoD.DevSPStoryMenu.AddChoice(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = CoD.DevSPStoryMenu.SelectionChanged
	f2_arg1:addChoice(Engine.Localize("MENU_OFF_CAPS"), f2_local0, {
		controller = f2_arg0,
		storyText = f2_arg2,
		value = 0
	})
	f2_arg1:addChoice(Engine.Localize("MENU_ON_CAPS"), f2_local0, {
		controller = f2_arg0,
		storyText = f2_arg2,
		value = 1
	})
end
function CoD.DevSPStoryMenu.CreateStoryOption(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.buttonList:addLeftRightSelector(f3_arg1, UIExpression.GetDStat(f3_arg0.controller, "PlayerCareerStats", "storypoints", f3_arg1), 400)
	CoD.DevSPStoryMenu.AddChoice(f3_arg0.controller, f3_local0, f3_arg1)
	table.insert(f3_arg0.buttonListTable, f3_local0)
end
LUI.createMenu.DevSPStoryMenu = function (f4_arg0)
	local f4_local0 = CoD.Menu.New("DevSPStoryMenu")
	f4_local0:addTitle("DEV STORY ELEMENTS", LUI.Alignment.Center)
	f4_local0:setPreviousMenu("MissionSelectMenu")
	f4_local0:addBackButton()
	local f4_local1 = LUI.UIElement.new()
	f4_local1:setLeftRight(true, true, 0, 0)
	f4_local1:setTopBottom(true, true, CoD.Menu.TitleHeight, -CoD.ButtonPrompt.Height)
	f4_local0:addElement(f4_local1)
	local f4_local2 = CoD.Menu.TitleHeight + 15
	local f4_local3 = CoD.MFTabManager.new(f4_local1, {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f4_local2,
		bottom = f4_local2 + CoD.MFTabManager.TabHeight
	}, nil, CoD.trueOrange)
	f4_local3:setTabAlignment(LUI.Alignment.Center)
	f4_local3:setTabSpacing(80)
	f4_local0:addElement(f4_local3)
	f4_local3:addTab(f4_arg0, "CAMPAIGN PT 1 LEVELS", CoD.DevSPStoryMenu.CreateCampaignPT1LevelsTab)
	f4_local3:addTab(f4_arg0, "CAMPAIGN PT 2 LEVELS", CoD.DevSPStoryMenu.CreateCampaignPT2LevelsTab)
	f4_local3:addTab(f4_arg0, "RTS/WAR LEVELS", CoD.DevSPStoryMenu.CreateRTSWARLevelsTab)
	f4_local3:refreshTab(f4_arg0)
	return f4_local0
end
function CoD.DevSPStoryMenu.CreateCampaignPT1LevelsTab(f5_arg0, f5_arg1)
	local f5_local0 = LUI.UIElement.new()
	f5_local0:setLeftRight(true, true, 0, 0)
	f5_local0:setTopBottom(true, true, 0, 0)
	local f5_local1 = 500
	local f5_local2 = 500
	f5_local0.buttonList = CoD.ButtonList.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f5_local1 / 2,
		right = f5_local1 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = 90,
		bottom = f5_local2 + 90
	})
	f5_local0:addElement(f5_local0.buttonList)
	f5_local0.buttonListTable = {}
	f5_local0.controller = f5_arg1
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "HARPER_SCARRED")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "KARMA_DEAD_IN_KARMA")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "KARMA_CAPTURED")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "DEFALCO_DEAD_IN_KARMA")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "FOUND_NICARAGUA_EASTEREGG")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "ALL_PAKISTAN_RECORDINGS")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "KRAVCHENKO_INTERROGATED")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "MASON_SR_DEAD")
	CoD.DevSPStoryMenu.CreateStoryOption(f5_local0, "CHINA_IS_ALLY")
	f5_local0.buttonListTable[1]:processEvent({
		name = "gain_focus"
	})
	return f5_local0
end
function CoD.DevSPStoryMenu.CreateCampaignPT2LevelsTab(f6_arg0, f6_arg1)
	local f6_local0 = LUI.UIElement.new()
	f6_local0:setLeftRight(true, true, 0, 0)
	f6_local0:setTopBottom(true, true, 0, 0)
	f6_local0:setUseStencil(true)
	local f6_local1 = 500
	local f6_local2 = 500
	f6_local0.buttonList = CoD.ButtonList.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f6_local1 / 2,
		right = f6_local1 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = 90,
		bottom = f6_local2 + 90
	})
	f6_local0:addElement(f6_local0.buttonList)
	f6_local0.buttonListTable = {}
	f6_local0.controller = f6_arg1
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "HARPER_DEAD_IN_YEMEN")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "FARID_DEAD_IN_YEMEN")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "BRIGGS_DEAD")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "FARID_DEAD_IN_COMMAND_CENTER")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "KARMA_DEAD_IN_COMMAND_CENTER")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "DEFALCO_DEAD_IN_COMMAND_CENTER")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "G20_LEADERS_SAVED")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "DEFALCO_DEAD_IN_HAITI")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "MASONJR_DEAD_IN_HAITI")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "MENENDEZ_DEAD_IN_HAITI")
	CoD.DevSPStoryMenu.CreateStoryOption(f6_local0, "MENENDEZ_CAPTURED")
	f6_local0.buttonListTable[1]:processEvent({
		name = "gain_focus"
	})
	return f6_local0
end
function CoD.DevSPStoryMenu.CreateRTSWARLevelsTab(f7_arg0, f7_arg1)
	local f7_local0 = LUI.UIElement.new()
	f7_local0:setLeftRight(true, true, 0, 0)
	f7_local0:setTopBottom(true, true, 0, 0)
	local f7_local1 = 500
	local f7_local2 = 500
	f7_local0.buttonList = CoD.ButtonList.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f7_local1 / 2,
		right = f7_local1 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = 90,
		bottom = f7_local2 + 90
	})
	f7_local0:addElement(f7_local0.buttonList)
	f7_local0.buttonListTable = {}
	f7_local0.controller = f7_arg1
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_SINGAPORE_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_SINGAPORE_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_CARRIER_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_CARRIER_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_AFGHANISTAN_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_AFGHANISTAN_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_DRONE_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_DRONE_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_SOCOTRA_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_SOCOTRA_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_PAKISTAN_SUCCESS")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_HUB_ONE_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_HUB_TWO_INTRO")
	CoD.DevSPStoryMenu.CreateStoryOption(f7_local0, "SO_WAR_HUB_THREE_INTRO")
	f7_local0.buttonListTable[1]:processEvent({
		name = "gain_focus"
	})
	return f7_local0
end
