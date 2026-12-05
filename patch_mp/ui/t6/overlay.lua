CoD.Overlay = {}
function CoD.Overlay.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg1)
	f1_local0.frame = f1_arg0
	f1_local0.leftButtonBar = LUI.UIHorizontalList.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = CoD.ButtonPrompt.Height,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		spacing = 10
	})
	f1_local0.rightButtonBar = LUI.UIHorizontalList.new({
		left = 0,
		top = 0,
		right = 0,
		bottom = CoD.ButtonPrompt.Height,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		spacing = 10,
		alignment = LUI.Alignment.Right
	})
	f1_local0.frame.buttonPrompts:addElement(f1_local0.leftButtonBar)
	f1_local0.frame.buttonPrompts:addElement(f1_local0.rightButtonBar)
	f1_local0.close = CoD.Overlay.Close
	f1_local0.addBackButton = CoD.Overlay.AddBackButton
	f1_local0:registerEventHandler("overlay_opening", CoD.Overlay.Opening)
	f1_local0:registerEventHandler("overlay_closed", CoD.Overlay.Closed)
	f1_local0:registerEventHandler("button_prompt_back", CoD.Overlay.Close)
	f1_local0:addBackButton()
	return f1_local0
end
function CoD.Overlay.Opening(f2_arg0, f2_arg1)
	f2_arg0:addElement(LUI.UITimer.new(f2_arg1.time, "overlay_opened", true))
	if f2_arg0.title ~= nil then
		f2_arg0.frame:fadeInTitle(f2_arg0.title, f2_arg1.time)
	end
end
function CoD.Overlay.Closed(f3_arg0, f3_arg1)
	f3_arg0.leftButtonBar:close()
	f3_arg0.rightButtonBar:close()
end
function CoD.Overlay.Close(f4_arg0)
	f4_arg0.frame:closeOverlay(f4_arg0)
end
function CoD.Overlay.AddBackButton(f5_arg0)
	f5_arg0.backButton = CoD.ButtonPrompt.new("secondary", "Back", f5_arg0, "button_prompt_back")
	f5_arg0.leftButtonBar:addElement(f5_arg0.backButton)
end
