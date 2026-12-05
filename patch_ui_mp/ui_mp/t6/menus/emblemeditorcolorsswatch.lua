require("T6.Menus.EmblemEditorColorsRGB")
CoD.EmblemEditorColorsSwatch = {}
CoD.EmblemEditorColorsSwatch.TotalRows = 9
CoD.EmblemEditorColorsSwatch.TotalColumns = 13
function CoD.EmblemEditorColorsSwatch.ResetToLastSavedColor(f1_arg0, f1_arg1)
	local f1_local0 = f1_arg0.colorWindow.colorSwatch
	f1_local0.selectedRow = 0
	f1_local0.selectedColumn = 0
	f1_local0.totalRows = CoD.EmblemEditorColorsSwatch.TotalRows
	f1_local0.totalColumns = CoD.EmblemEditorColorsSwatch.TotalColumns
	Engine.ExecNow(f1_arg1.controller, "emblemRevertColorChanges")
	f1_local0:setupColorSwatch(f1_local0.selectedRow, f1_local0.selectedColumn, f1_local0.totalRows, f1_local0.totalColumns)
end
function CoD.EmblemEditorColorsSwatch.SetupGamepadButton(f2_arg0)
	f2_arg0.leftRepeater = LUI.UIButtonRepeater.new("left", {
		name = "gamepad_button",
		button = "left",
		down = true,
		qualifier = "dpad"
	})
	f2_arg0.rightRepeater = LUI.UIButtonRepeater.new("right", {
		name = "gamepad_button",
		button = "right",
		down = true,
		qualifier = "dpad"
	})
	f2_arg0:addElement(f2_arg0.leftRepeater)
	f2_arg0:addElement(f2_arg0.rightRepeater)
	f2_arg0.upRepeater = LUI.UIButtonRepeater.new("up", {
		name = "gamepad_button",
		button = "up",
		down = true,
		qualifier = "dpad"
	})
	f2_arg0.downRepeater = LUI.UIButtonRepeater.new("down", {
		name = "gamepad_button",
		button = "down",
		down = true,
		qualifier = "dpad"
	})
	f2_arg0:addElement(f2_arg0.upRepeater)
	f2_arg0:addElement(f2_arg0.downRepeater)
	f2_arg0:registerEventHandler("selection_clicked", CoD.EmblemEditorColorsSwatch.ColorSwatch_SelectionClicked)
	f2_arg0.handleGamepadButton = CoD.EmblemEditorColorsSwatch.HandleGamepadButton
end
function CoD.EmblemEditorColorsSwatch.PrepareColorSwatches(f3_arg0, f3_arg1)
	local f3_local0 = LUI.UIElement.new()
	f3_local0:setLeftRight(true, true, 0, 0)
	f3_local0:setTopBottom(true, true, 0, 0)
	f3_local0.selectedRow = 0
	f3_local0.selectedColumn = 0
	f3_local0.totalRows = CoD.EmblemEditorColorsSwatch.TotalRows
	f3_local0.totalColumns = CoD.EmblemEditorColorsSwatch.TotalColumns
	f3_local0:setupColorSwatch(f3_local0.selectedRow, f3_local0.selectedColumn, f3_local0.totalRows, f3_local0.totalColumns)
	f3_arg0.colorSwatch = f3_local0
	CoD.EmblemEditorColorsSwatch.SetupGamepadButton(f3_local0)
	CoD.EmblemEditorColorsSwatch.AddButtonPrompts(f3_arg0.emblemEditor)
	return f3_local0
end
function CoD.EmblemEditorColorsSwatch.SetSwatchRowColumn(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
	if f4_arg1.selectedColumn == 0 and f4_arg3 ~= 0 then
		return
	end
	local f4_local0 = f4_arg1.selectedRow + f4_arg3
	local f4_local1 = f4_arg1.selectedColumn + f4_arg2
	if f4_arg1.totalRows - 1 < f4_local0 then
		f4_local0 = f4_local0 % f4_arg1.totalRows
	elseif f4_local0 < 0 then
		f4_local0 = f4_local0 + f4_arg1.totalRows
	end
	if f4_arg1.totalColumns < f4_local1 then
		f4_local1 = f4_local1 % (f4_arg1.totalColumns + 1)
	elseif f4_local1 < 0 then
		f4_local1 = f4_local1 + f4_arg1.totalColumns + 1
	end
	f4_arg1.selectedRow = f4_local0
	f4_arg1.selectedColumn = f4_local1
	if f4_local1 > 0 then
		Engine.ExecNow(f4_arg0, "emblemSetLayerColorFromSwatch " .. f4_local0 .. " " .. f4_local1 - 1 .. " " .. f4_arg1.totalRows .. " " .. f4_arg1.totalColumns)
	end
end
function CoD.EmblemEditorColorsSwatch.ColorSwatch_SelectionClicked(f5_arg0, f5_arg1)
	f5_arg0.selectedRow = f5_arg1.row
	f5_arg0.selectedColumn = f5_arg1.column
	if f5_arg1.column > 0 then
		Engine.ExecNow(f5_arg1.controller, "emblemSetLayerColorFromSwatch " .. f5_arg1.row .. " " .. f5_arg1.column - 1 .. " " .. f5_arg0.totalRows .. " " .. f5_arg0.totalColumns)
	end
	f5_arg0:setupColorSwatch(f5_arg0.selectedRow, f5_arg0.selectedColumn, f5_arg0.totalRows, f5_arg0.totalColumns)
end
function CoD.EmblemEditorColorsSwatch.HandleGamepadButton(f6_arg0, f6_arg1)
	if LUI.UIElement.handleGamepadButton(f6_arg0, f6_arg1) == true then
		return true
	end
	if f6_arg1.qualifier == "mwheel" then
		return true
	end
	local f6_local0 = 0
	local f6_local1 = 0
	if f6_arg1.down == true then
		if f6_arg1.button == "right" then
			f6_local0 = 1
		elseif f6_arg1.button == "left" then
			f6_local0 = -1
		elseif f6_arg1.button == "up" then
			f6_local1 = -1
		elseif f6_arg1.button == "down" then
			f6_local1 = 1
		end
		Engine.PlaySound("cac_grid_nav")
	end
	CoD.EmblemEditorColorsSwatch.SetSwatchRowColumn(f6_arg1.controller, f6_arg0, f6_local0, f6_local1)
	f6_arg0:setupColorSwatch(f6_arg0.selectedRow, f6_arg0.selectedColumn, f6_arg0.totalRows, f6_arg0.totalColumns)
end
function CoD.EmblemEditorColorsSwatch.SwitchToColorMixer(f7_arg0, f7_arg1)
	f7_arg0.colorWindow.swatch:close()
	if f7_arg0.colorWindow.colormixer then
		f7_arg0.colorWindow.colormixer:close()
	end
	f7_arg0.colorWindow.colormixer = CoD.EmblemEditorColorsRGB.PrepareRGBWindow(f7_arg0.colorWindow, f7_arg1.controller)
	f7_arg0.colorWindow:addElement(f7_arg0.colorWindow.colormixer)
end
function CoD.EmblemEditorColorsSwatch.CreateButtonPrompts(f8_arg0)
	f8_arg0.chooseSwatch = CoD.ButtonPrompt.new("emblem_move", Engine.Localize("MENU_EMBLEM_CHANGE_COLOR"))
	f8_arg0.colormixer = CoD.ButtonPrompt.new("start", Engine.Localize("MENU_EMBLEM_TOGGLE_TO_COLOR_MIXER"), f8_arg0, "button_prompt_colormixer", false, nil, false, nil, "E")
	f8_arg0:registerEventHandler("button_prompt_colormixer", CoD.EmblemEditorColorsSwatch.SwitchToColorMixer)
end
function CoD.EmblemEditorColorsSwatch.AddButtonPrompts(f9_arg0)
	f9_arg0.buttonPromptList:removeAllChildren()
	if Engine.LastInput_Gamepad() then
		f9_arg0:addButtonPrompt(f9_arg0.chooseSwatch)
		CoD.EmblemEditor.AddOpacityButtonPrompts(f9_arg0)
	end
	f9_arg0:addButtonPrompt(f9_arg0.colormixer)
	if CoD.isPC then
		CoD.EmblemEditor.RefreshPromptInputSource(f9_arg0)
	end
end
