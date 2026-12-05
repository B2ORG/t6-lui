require("T6.CarouselCategoryListener")
CoD.CategoryCarousel = {}
CoD.CategoryCarousel.BumperControls = true
CoD.CategoryCarousel.BumperAspectRatio = 1
CoD.CategoryCarousel.BumperHeight = 30
CoD.CategoryCarousel.BumperWidth = CoD.CategoryCarousel.BumperHeight * CoD.CategoryCarousel.BumperAspectRatio
CoD.CategoryCarousel.BumperOffset = 15
CoD.CategoryCarousel.BumperFontName = "ExtraSmall"
CoD.CategoryCarousel.IndicatorSize = 30
CoD.CategoryCarousel.IndicatorAlpha = 0.5
function CoD.CategoryCarousel.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4)
	local f1_local0 = CoD.HorizontalCarousel.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3, 1, f1_arg4)
	f1_local0.id = "CategoryCarousel"
	f1_local0:registerEventHandler("carousel_category_changed", CoD.CategoryCarousel.CarouselCategoryChanged)
	f1_local0:registerEventHandler("input_source_changed", CoD.CategoryCarousel.InputSourceChanged)
	f1_local0:registerEventHandler("indicator_scroll", CoD.CategoryCarousel.IndicatorScroll)
	f1_local0:registerEventHandler("reset_controls", function (f2_arg0, f2_arg1)
		f2_arg0.resetControls = nil
	end)
	f1_local0.addCategory = CoD.CategoryCarousel.AddCategory
	f1_local0.addLeftIndicator = CoD.CategoryCarousel.AddLeftIndicator
	f1_local0.addRightIndicator = CoD.CategoryCarousel.AddRightIndicator
	if CoD.CategoryCarousel.BumperControls then
		f1_local0.handleGamepadButton = CoD.CategoryCarousel.BumperControlsOverride
		local f1_local1 = LUI.UIText.new()
		f1_local1:setLeftRight(true, false, 0, CoD.CategoryCarousel.BumperWidth)
		f1_local1:setTopBottom(true, false, 0, CoD.CategoryCarousel.BumperHeight)
		f1_local1:setFont(CoD.fonts[CoD.CategoryCarousel.BumperFontName])
		f1_local1:setAlpha(0)
		f1_local1:setText(CoD.buttonStrings.shoulderl)
		f1_local0:addElement(f1_local1)
		f1_local0.leftBumper = f1_local1
		local f1_local2 = LUI.UIText.new()
		f1_local2:setLeftRight(false, true, -CoD.CategoryCarousel.BumperWidth, 0)
		f1_local2:setTopBottom(true, false, 0, CoD.CategoryCarousel.BumperHeight)
		f1_local2:setFont(CoD.fonts[CoD.CategoryCarousel.BumperFontName])
		f1_local2:setAlpha(0)
		f1_local2:setText(CoD.buttonStrings.shoulderr)
		f1_local0:addElement(f1_local2)
		f1_local0.rightBumper = f1_local2
		f1_local0.gamepadInput = Engine.LastInput_Gamepad()
	end
	return f1_local0
end
function CoD.CategoryCarousel.CarouselCategoryChanged(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.leftBumper
	local f3_local1 = f3_arg0.rightBumper
	if f3_local0 and f3_local1 then
		local f3_local2 = -f3_arg1.textLength / 2 - CoD.CategoryCarousel.BumperOffset
		f3_local0:beginAnimation("adjust_position")
		f3_local0:setLeftRight(false, false, f3_local2 - CoD.CategoryCarousel.BumperWidth, f3_local2)
		local f3_local3 = f3_arg1.textLength / 2 + CoD.CategoryCarousel.BumperOffset
		f3_local1:beginAnimation("adjust_position")
		f3_local1:setLeftRight(false, false, f3_local3, f3_local3 + CoD.CategoryCarousel.BumperWidth)
		if f3_arg0.gamepadInput then
			f3_local0:setAlpha(1)
			f3_local1:setAlpha(1)
		else
			f3_local0:setAlpha(0)
			f3_local1:setAlpha(0)
		end
	end
	if f3_arg0.m_mouseRange then
		local f3_local2 = f3_arg0:getCurrentItemIndex()
		local f3_local3 = f3_arg0:getNumItems()
		if f3_local3 - f3_local2 > f3_arg0.m_mouseRange then
			f3_arg0:addRightIndicator()
		elseif f3_arg0.rightIndicator then
			f3_arg0.rightIndicator:close()
		end
		if f3_local2 - 1 > f3_arg0.m_mouseRange then
			f3_arg0:addLeftIndicator()
		elseif f3_arg0.leftIndicator then
			f3_arg0.leftIndicator:close()
		end
	end
	f3_arg0:dispatchEventToParent(f3_arg1)
end
function CoD.CategoryCarousel.InputSourceChanged(f4_arg0, f4_arg1)
	if f4_arg1.source == 0 then
		f4_arg0.leftBumper:setAlpha(1)
		f4_arg0.rightBumper:setAlpha(1)
		f4_arg0.gamepadInput = true
	else
		f4_arg0.leftBumper:setAlpha(0)
		f4_arg0.rightBumper:setAlpha(0)
		f4_arg0.gamepadInput = false
	end
end
function CoD.CategoryCarousel.BumperControlsOverride(f5_arg0, f5_arg1)
	if LUI.UIElement.handleGamepadButton(f5_arg0, f5_arg1) == true then
		return
	end
	if f5_arg0.resetControls ~= nil then
		return
	end
	f5_arg0.resetControls = true
	f5_arg0:addElement(LUI.UITimer.new(100, "reset_controls", true, f5_arg0))
	local f5_local0
	if f5_arg1.down == true then
		if f5_arg1.button == "shoulderr" then
			f5_local0 = 1
		elseif f5_arg1.button == "shoulderl" then
			f5_local0 = -1
		end
	end
	if f5_local0 ~= nil and f5_arg0.m_currentItem ~= nil and f5_arg0:scrollToItem(f5_arg0.m_currentItem + f5_local0, f5_arg0.m_scrollTime) then
		f5_arg0:dispatchEventToParent({
			name = "fade_out_carousel",
			duration = f5_arg0.m_scrollTime
		})
		if f5_arg0.leftBumper and f5_arg0.rightBumper then
			f5_arg0.leftBumper:beginAnimation("hide")
			f5_arg0.leftBumper:setAlpha(0)
			f5_arg0.rightBumper:beginAnimation("hide")
			f5_arg0.rightBumper:setAlpha(0)
		end
	end
end
function CoD.CategoryCarousel.IndicatorScroll(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.scrollDirection
	f6_arg0:scrollToItem(f6_arg0.m_currentItem + f6_local0, f6_arg0.m_scrollTime)
end
function CoD.CategoryCarousel.Indicator_MouseEnter(f7_arg0, f7_arg1)
	f7_arg0:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f7_arg0:setAlpha(1)
end
function CoD.CategoryCarousel.Indicator_MouseLeave(f8_arg0, f8_arg1)
	f8_arg0:setRGB(1, 1, 1)
	f8_arg0:setAlpha(CoD.CategoryCarousel.IndicatorAlpha)
end
function CoD.CategoryCarousel.Indicator_LeftMouseDown(f9_arg0, f9_arg1)
	local f9_local0 = 0
	if f9_arg0.id == "LeftIndicator" then
		f9_local0 = -1
	elseif f9_arg0.id == "RightIndicator" then
		f9_local0 = 1
	end
	f9_arg0:dispatchEventToParent({
		name = "indicator_scroll",
		scrollDirection = f9_local0
	})
end
function CoD.CategoryCarousel.AddCategory(f10_arg0, f10_arg1, f10_arg2)
	local f10_local0 = CoD.CarouselCategoryListener.new(f10_arg1, f10_arg2)
	f10_arg0:addItem(f10_local0)
	return f10_local0
end
function CoD.CategoryCarousel.AddLeftIndicator(f11_arg0)
	if f11_arg0.leftIndicator == nil then
		local f11_local0 = LUI.UIImage.new()
		f11_local0.id = "LeftIndicator"
		f11_local0:setLeftRight(true, false, 0, CoD.CategoryCarousel.IndicatorSize)
		f11_local0:setTopBottom(true, false, 0, CoD.CategoryCarousel.IndicatorSize)
		f11_local0:setImage(RegisterMaterial("ui_arrow_left"))
		f11_local0:setRGB(1, 1, 1)
		f11_local0:setAlpha(CoD.CategoryCarousel.IndicatorAlpha)
		f11_local0:setHandleMouse(true)
		f11_local0:registerEventHandler("mouseenter", CoD.CategoryCarousel.Indicator_MouseEnter)
		f11_local0:registerEventHandler("mouseleave", CoD.CategoryCarousel.Indicator_MouseLeave)
		f11_local0:registerEventHandler("leftmousedown", CoD.CategoryCarousel.Indicator_LeftMouseDown)
		f11_arg0.leftIndicator = f11_local0
	end
	f11_arg0:addElement(f11_arg0.leftIndicator)
end
function CoD.CategoryCarousel.AddRightIndicator(f12_arg0)
	if f12_arg0.rightIndicator == nil then
		local f12_local0 = LUI.UIImage.new()
		f12_local0.id = "RightIndicator"
		f12_local0:setLeftRight(false, true, -CoD.CategoryCarousel.IndicatorSize, 0)
		f12_local0:setTopBottom(true, false, 0, CoD.CategoryCarousel.IndicatorSize)
		f12_local0:setImage(RegisterMaterial("ui_arrow_right"))
		f12_local0:setRGB(1, 1, 1)
		f12_local0:setAlpha(CoD.CategoryCarousel.IndicatorAlpha)
		f12_local0:setHandleMouse(true)
		f12_local0:registerEventHandler("mouseenter", CoD.CategoryCarousel.Indicator_MouseEnter)
		f12_local0:registerEventHandler("mouseleave", CoD.CategoryCarousel.Indicator_MouseLeave)
		f12_local0:registerEventHandler("leftmousedown", CoD.CategoryCarousel.Indicator_LeftMouseDown)
		f12_arg0.rightIndicator = f12_local0
	end
	f12_arg0:addElement(f12_arg0.rightIndicator)
end
