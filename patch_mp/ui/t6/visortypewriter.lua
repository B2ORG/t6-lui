CoD.VisorTypewriter = {}
CoD.VisorTypewriter.FontName = "ExtraSmall"
CoD.VisorTypewriter.MaxNumberOfLines = 3
CoD.VisorTypewriter.Blue = CoD.visorBlue
CoD.VisorTypewriter.Orange = CoD.trueOrange
CoD.VisorTypewriter.RemoveDuration = 500
function CoD.VisorTypewriter.new()
	CoD.VisorTypewriter.ContainerWidth = 300
	CoD.VisorTypewriter.ContainerHeight = 65
	CoD.VisorTypewriter.Font = CoD.fonts[CoD.VisorTypewriter.FontName]
	CoD.VisorTypewriter.FontSize = CoD.textSize[CoD.VisorTypewriter.FontName]
	local f1_local0 = 15
	local f1_local1 = 8
	local f1_local2 = LUI.UIElement.new()
	f1_local2:setLeftRight(false, true, -CoD.VisorTypewriter.ContainerWidth - f1_local0, -f1_local0)
	f1_local2:setTopBottom(false, false, -CoD.VisorTypewriter.ContainerHeight / 2 - f1_local1, CoD.VisorTypewriter.ContainerHeight / 2 - f1_local1)
	f1_local2.id = f1_local2.id .. ".VisorTextContainer"
	f1_local2:registerEventHandler("hud_add_visor_text", CoD.VisorTypewriter.AddVisorText)
	f1_local2:registerEventHandler("hud_remove_visor_text", CoD.VisorTypewriter.RemoveVisorText)
	f1_local2:registerEventHandler("process_visor_text", CoD.VisorTypewriter.ProcessVisorText)
	f1_local2:registerEventHandler("update_list_layout", CoD.VisorTypewriter.UpdateListLayout)
	f1_local2.typewriterElements = {}
	f1_local2.curNumLines = 0
	f1_local2.totalNumLinesAdded = 0
	return f1_local2
end
function CoD.VisorTypewriter.AddVisorText(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg1.data[1]
	local f2_local1 = Engine.Localize(Engine.GetIString(f2_local0, "CS_LOCALIZED_STRINGS"))
	local f2_local2
	local f2_local3 = f2_arg1.data[2] * 1000
	if f2_arg1.data[3] == 1 then
		f2_local2 = CoD.VisorTypewriter.Blue
	elseif f2_arg1.data[3] == 2 then
		f2_local2 = CoD.VisorTypewriter.Orange
	end
	local f2_local4 = f2_arg1.data[4] * 0.01
	local f2_local5 = f2_arg1.data[5]
	local f2_local6 = f2_arg1.data[6]
	local f2_local7 = f2_arg1.data[7]
	local f2_local8 = CoD.VisorTypewriter.FontSize
	local f2_local9 = CoD.VisorTypewriter.Font
	local f2_local10 = Engine.GetNumTextLines(f2_local1, f2_local9, f2_local8, CoD.VisorTypewriter.ContainerWidth)
	local f2_local11, f2_local12, f2_local13, f2_local14 = GetTextDimensions(f2_local1, f2_local9, f2_local8)
	local f2_local15 = f2_local13 + f2_local11
	local f2_local16 = f2_local15 * 8
	local f2_local17 = f2_local10 * f2_local8
	local f2_local18 = f2_arg0.totalNumLinesAdded * f2_local8
	f2_arg0.totalNumLinesAdded = f2_arg0.totalNumLinesAdded + f2_local10
	local f2_local19 = LUI.UIElement.new()
	f2_local19:setLeftRight(true, true, 0, 0)
	f2_local19:setTopBottom(true, false, f2_local18, f2_local17 + f2_local18)
	f2_local19:setAlpha(0)
	f2_local19.id = f2_local19.id .. ".TextContainer"
	f2_arg0:addElement(f2_local19)
	f2_local19:registerEventHandler("remove", CoD.VisorTypewriter.TypeContainer_RemoveAnim)
	f2_local19:registerEventHandler("display_new_text", CoD.VisorTypewriter.DisplayNewText)
	f2_local19:registerEventHandler("update_parent_list", CoD.VisorTypewriter.UpdateParentList)
	if f2_local5 == 1 then
		f2_local19:flicker(0, f2_local4, nil, f2_local4, f2_local6, f2_local7)
	end
	f2_local19.textContainerTopOffset = f2_local18
	f2_local19.textContainerHeight = f2_local17
	f2_local19.textString = f2_local1
	f2_local19.textAnimationLength = f2_local16
	f2_local19.textLifetimeDuration = f2_local3
	f2_local19.textAlpha = f2_local4
	f2_local19.textFlash = f2_local5
	f2_local19.flickerLowTime = f2_local6
	f2_local19.flickerHighTime = f2_local7
	f2_local19.numLines = f2_local10
	f2_local19.stringID = f2_local0
	local f2_local20 = CoD.TypewriterText.new()
	f2_local20:setLeftRight(true, true, 0, 0)
	f2_local20:setTopBottom(true, false, 0, f2_local8)
	f2_local20:setRGB(f2_local2.r, f2_local2.g, f2_local2.b)
	f2_local20:setFont(f2_local9)
	f2_local20:setAlignment(LUI.Alignment.Right)
	f2_local19:addElement(f2_local20)
	f2_local19.visorTyperwriterText = f2_local20
	table.insert(f2_arg0.typewriterElements, f2_local19)
	f2_arg0:processEvent({
		name = "process_visor_text"
	})
end
function CoD.VisorTypewriter.ProcessVisorText(f3_arg0, f3_arg1)
	if #f3_arg0.typewriterElements == 0 then
		return
	end
	for f3_local3 = 1, #f3_arg0.typewriterElements do
		local f3_local4 = f3_arg0.typewriterElements[f3_local3]
		if not f3_local4.beingProcessed then
			if f3_arg0.curNumLines + f3_local4.numLines <= CoD.VisorTypewriter.MaxNumberOfLines then
				f3_local4:setAlpha(f3_local4.textAlpha)
				if f3_local4.textFlash == 1 then
					f3_local4:flicker(0, f3_local4.textAlpha, nil, f3_local4.textAlpha, f3_local4.flickerLowTime, f3_local4.flickerHighTime)
				end
				f3_arg0.curNumLines = f3_arg0.curNumLines + f3_local4.numLines
				f3_local4.beingProcessed = true
				f3_local4:processEvent({
					name = "display_new_text"
				})
			end
			break
		end
	end
end
function CoD.VisorTypewriter.DisplayNewText(f4_arg0, f4_arg1)
	f4_arg0:addElement(LUI.UITimer.new(50, {
		name = "typewrite",
		text = f4_arg0.textString,
		duration = f4_arg0.textAnimationLength
	}, true, f4_arg0))
	local f4_local0 = f4_arg0.textAnimationLength + f4_arg0.textLifetimeDuration
	f4_arg0:addElement(LUI.UITimer.new(f4_local0, {
		name = "update_parent_list",
		textContainer = f4_arg0
	}, true, f4_arg0))
end
function CoD.VisorTypewriter.UpdateParentList(f5_arg0, f5_arg1)
	f5_arg0:dispatchEventToParent({
		name = "update_list_layout",
		textContainer = f5_arg1.textContainer
	})
end
function CoD.VisorTypewriter.UpdateLayout(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = CoD.VisorTypewriter.FontSize
	local f6_local1 = f6_arg2 * f6_local0
	for f6_local5 = f6_arg1, #f6_arg0.typewriterElements do
		local f6_local6 = f6_arg0.typewriterElements[f6_local5]
		local f6_local7 = f6_local6.textContainerTopOffset - f6_local1
		f6_local6:beginAnimation("update_position", CoD.VisorTypewriter.RemoveDuration)
		f6_local6:setTopBottom(true, false, f6_local7, f6_local7 + f6_local6.textContainerHeight)
		if f6_local6.textFlash == 1 then
			f6_local6:flicker(0, f6_local6.textAlpha, nil, f6_local6.textAlpha, f6_local6.flickerLowTime, f6_local6.flickerHighTime)
		end
	end
end
function CoD.VisorTypewriter.UpdateListLayout(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.textContainer
	if f7_local0.textLifetimeDuration > 0 then
		local f7_local1 = f7_local0.numLines
		f7_arg0.curNumLines = f7_arg0.curNumLines - f7_local1
		f7_arg0.totalNumLinesAdded = f7_arg0.totalNumLinesAdded - f7_local1
		f7_local0.visorTyperwriterText:setAlpha(0)
		f7_local0:beginAnimation("remove", CoD.VisorTypewriter.RemoveDuration)
		f7_local0:setLeftRight(true, false, 0, 0)
		f7_local0:setTopBottom(true, false, f7_local0.textContainerTopOffset, 0)
		local f7_local2 = 0
		for f7_local6 = 1, #f7_arg0.typewriterElements do
			if f7_arg0.typewriterElements[f7_local6].stringID == f7_local0.stringID then
				f7_local2 = f7_local6
				break
			end
		end
		if f7_local2 ~= 0 then
			f7_arg0.typewriterElements[f7_local2]:close()
			table.remove(f7_arg0.typewriterElements, f7_local2)
		end
		local f7_local3 = CoD.VisorTypewriter.FontSize
		local f7_local4 = f7_local1 * f7_local3
		for f7_local8 = f7_local2, #f7_arg0.typewriterElements do
			local f7_local9 = f7_arg0.typewriterElements[f7_local8]
			local f7_local10 = f7_local9.textContainerTopOffset - f7_local4
			f7_local9:beginAnimation("update_position", CoD.VisorTypewriter.RemoveDuration)
			f7_local9:setTopBottom(true, false, f7_local10, f7_local10 + f7_local9.textContainerHeight)
			if f7_local9.textFlash == 1 then
				f7_local9:flicker(0, f7_local9.textAlpha, nil, f7_local9.textAlpha, f7_local9.flickerLowTime, f7_local9.flickerHighTime)
			end
			f7_local9.textContainerTopOffset = f7_local10
		end
	end
	f7_arg0:processEvent({
		name = "process_visor_text"
	})
end
function CoD.VisorTypewriter.RemoveVisorText(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg1.data[1]
	local f8_local1 = 0
	for f8_local5 = 1, #f8_arg0.typewriterElements do
		if f8_arg0.typewriterElements[f8_local5].stringID == f8_local0 then
			f8_local1 = f8_local5
			break
		end
	end
	if f8_local1 == 0 then
		DebugPrint("VisorTypewriter: Could not find the string to be removed.")
		return
	end
	local f8_local2 = f8_arg0.typewriterElements[f8_local1]
	f8_local2.textLifetimeDuration = 1
	f8_arg0:processEvent({
		name = "update_list_layout",
		textContainer = f8_local2
	})
end
