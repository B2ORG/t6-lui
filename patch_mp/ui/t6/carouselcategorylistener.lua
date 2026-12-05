CoD.CarouselCategoryListener = {}
CoD.CarouselCategoryListener.CategoryFontName = "Condensed"
CoD.CarouselCategoryListener.NewImageMaterial = "menu_mp_lobby_new"
CoD.CarouselCategoryListener.NewImageWidth = 40
CoD.CarouselCategoryListener.NewImageHeight = 20
CoD.CarouselCategoryListener.MouseHighlightAnimTime = 100
function CoD.CarouselCategoryListener.new(f1_arg0, f1_arg1)
	local f1_local0 = CoD.fonts[CoD.CarouselCategoryListener.CategoryFontName]
	local f1_local1 = CoD.textSize[CoD.CarouselCategoryListener.CategoryFontName]
	local f1_local2 = f1_local1 + CoD.CarouselCategoryListener.NewImageHeight
	local f1_local3 = LUI.UIElement.new()
	f1_local3:setLeftRight(true, true, 0, 0)
	f1_local3:setTopBottom(false, false, -f1_local2 / 2, f1_local2 / 2)
	f1_local3.category = f1_arg0
	local f1_local4 = LUI.UIText.new()
	f1_local4:setLeftRight(true, true, 0, 0)
	f1_local4:setTopBottom(true, false, 0, f1_local1)
	f1_local4:setFont(f1_local0)
	f1_local4:setAlignment(LUI.Alignment.Center)
	f1_local4:setAlpha(CoD.DisabledAlpha)
	f1_local4:setText(f1_arg1)
	f1_local3.labelText = f1_local4
	f1_local3:addElement(f1_local4)
	local f1_local5, f1_local6, f1_local7, f1_local8 = GetTextDimensions(f1_arg1, f1_local0, f1_local1)
	f1_local3.textLength = f1_local7 - f1_local5
	f1_local3:registerEventHandler("carousel_scroll_complete", CoD.CarouselCategoryListener.CarouselScrollComplete)
	f1_local3:registerEventHandler("carousel_mouse_enter", CoD.CarouselCategoryListener.CarouselMouseEnter)
	f1_local3:registerEventHandler("carousel_mouse_leave", CoD.CarouselCategoryListener.CarouselMouseLeave)
	f1_local3:registerEventHandler("gain_focus", CoD.CarouselCategoryListener.GainFocus)
	f1_local3:registerEventHandler("lose_focus", CoD.CarouselCategoryListener.LoseFocus)
	f1_local3.addNewImage = CoD.CarouselCategoryListener.AddNewImage
	f1_local3.removeNewImage = CoD.CarouselCategoryListener.RemoveNewImage
	return f1_local3
end
function CoD.CarouselCategoryListener.CarouselScrollComplete(f2_arg0, f2_arg1)
	f2_arg0:dispatchEventToParent({
		name = "carousel_category_changed",
		category = f2_arg0.category,
		textLength = f2_arg0.textLength
	})
end
function CoD.CarouselCategoryListener.CarouselMouseEnter(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.labelText
	if not f3_arg0.m_inFocus then
		f3_local0:setRGB(CoD.yellowGlow.r, CoD.yellowGlow.g, CoD.yellowGlow.b)
	end
end
function CoD.CarouselCategoryListener.CarouselMouseLeave(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.labelText
	if not f4_arg0.m_inFocus then
		f4_local0:setRGB(CoD.ButtonTextColor.r, CoD.ButtonTextColor.g, CoD.ButtonTextColor.b)
	end
end
function CoD.CarouselCategoryListener.GainFocus(f5_arg0, f5_arg1)
	local f5_local0 = f5_arg0.labelText
	f5_local0:beginAnimation("gain_focus")
	f5_local0:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f5_local0:setAlpha(1)
	f5_arg0.m_inFocus = true
end
function CoD.CarouselCategoryListener.LoseFocus(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg0.labelText
	f6_local0:beginAnimation("lose_focus")
	f6_local0:setRGB(CoD.ButtonTextColor.r, CoD.ButtonTextColor.g, CoD.ButtonTextColor.b)
	f6_local0:setAlpha(CoD.DisabledAlpha)
	f6_arg0.m_inFocus = nil
end
function CoD.CarouselCategoryListener.AddNewImage(f7_arg0)
	local f7_local0 = CoD.textSize[CoD.CarouselCategoryListener.CategoryFontName]
	local f7_local1 = LUI.UIImage.new()
	f7_local1:setLeftRight(false, false, -CoD.CarouselCategoryListener.NewImageWidth / 2, CoD.CarouselCategoryListener.NewImageWidth / 2)
	f7_local1:setTopBottom(true, false, f7_local0, f7_local0 + CoD.CarouselCategoryListener.NewImageHeight)
	f7_local1:setImage(RegisterMaterial(CoD.CarouselCategoryListener.NewImageMaterial))
	f7_arg0.newImage = f7_local1
	f7_arg0:addElement(f7_local1)
end
function CoD.CarouselCategoryListener.RemoveNewImage(f8_arg0)
	if f8_arg0.newImage ~= nil then
		f8_arg0.newImage:close()
		f8_arg0.newImage = nil
	end
end
