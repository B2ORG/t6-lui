require("T6.CarouselCommon")
CoD.VerticalCarousel = {}
CoD.VerticalCarousel.ExpansionScale = 1.5
CoD.VerticalCarousel.ItemWidth = 100
CoD.VerticalCarousel.ItemHeight = 100
CoD.VerticalCarousel.Spacing = 10
CoD.VerticalCarousel.ScrollTime = 100
CoD.VerticalCarousel.EdgeBounceOffset = 10
CoD.VerticalCarousel.MiniCarouselSize = 10
if CoD.isSinglePlayer then
	CoD.VerticalCarousel.ScrollUpSFX = "uin_main_nav"
	CoD.VerticalCarousel.ScrollDownSFX = "uin_main_nav"
else
	CoD.VerticalCarousel.ScrollUpSFX = "uin_slide_nav_up"
	CoD.VerticalCarousel.ScrollDownSFX = "uin_slide_nav_down"
end
function CoD.VerticalCarousel.new(f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4, f1_arg5, f1_arg6)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0.id = "VerticalCarousel"
	f1_local0:setUseStencil(true)
	if CoD.VerticalCarousel.PipMaterial == nil then
		CoD.VerticalCarousel.PipMaterial = RegisterMaterial("menu_vis_carousel_pip")
	end
	if CoD.VerticalCarousel.PipFillMaterial == nil then
		CoD.VerticalCarousel.PipFillMaterial = RegisterMaterial("menu_vis_carousel_pip_fill")
	end
	f1_local0.m_itemWidth = CoD.VerticalCarousel.ItemWidth
	if f1_arg1 ~= nil then
		f1_local0.m_itemWidth = f1_arg1
	end
	f1_local0.m_itemHeight = CoD.VerticalCarousel.ItemHeight
	if f1_arg2 ~= nil then
		f1_local0.m_itemHeight = f1_arg2
	end
	f1_local0.m_spacing = CoD.VerticalCarousel.Spacing
	if f1_arg3 ~= nil then
		f1_local0.m_spacing = f1_arg3
	end
	f1_local0.m_expansionScale = CoD.VerticalCarousel.ExpansionScale
	if f1_arg4 ~= nil then
		f1_local0.m_expansionScale = f1_arg4
	end
	f1_local0.m_scrollTime = CoD.VerticalCarousel.ScrollTime
	if f1_arg5 ~= nil then
		f1_local0.m_scrollTime = f1_arg5
	end
	if CoD.useMouse then
		local f1_local1 = f1_local0.m_itemWidth * f1_local0.m_expansionScale / 2
		f1_local0.mouseDragListener = CoD.MouseDragListener.new(CoD.CarouselCommon.MouseDragDistance)
		f1_local0.mouseDragListener:setLeftRight(false, false, -f1_local1, f1_local1)
		f1_local0.mouseDragListener:setTopBottom(true, true, 0, 0)
		f1_local0:addElement(f1_local0.mouseDragListener)
	end
	f1_local0.list = LUI.UIVerticalList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = 0,
		bottom = 0,
		spacing = f1_local0.m_spacing,
		alignment = LUI.Alignment.Center
	})
	f1_local0.list.containers = {}
	f1_local0:addElement(f1_local0.list)
	f1_local0.miniList = LUI.UIVerticalList.new({
		leftAnchor = false,
		rightAnchor = true,
		left = -CoD.VerticalCarousel.MiniCarouselSize,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		spacing = 2,
		alignment = LUI.Alignment.Middle
	})
	f1_local0.miniList.miniContainers = {}
	if f1_arg6 == true then
		f1_local0:addElement(f1_local0.miniList)
	end
	f1_local0.m_itemWidth = f1_arg1
	f1_local0.m_itemHeight = f1_arg2
	f1_local0.m_scrollSFX = CoD.VerticalCarousel.ScrollDownSFX
	CoD.CarouselCommon.SetupCarousel(f1_local0)
	f1_local0.handleGamepadButton = CoD.VerticalCarousel.HandleGamepadButton
	f1_local0.addItem = CoD.VerticalCarousel.AddItem
	f1_local0.scrollToItem = CoD.VerticalCarousel.ScrollToItem
	if CoD.useMouse then
		f1_local0:registerEventHandler("listener_mouse_drag", CoD.VerticalCarousel.MouseDrag)
	end
	f1_local0.upButtonRepeater = LUI.UIButtonRepeater.new("up", {
		name = "gamepad_button",
		button = "up",
		down = true
	})
	f1_local0:addElement(f1_local0.upButtonRepeater)
	f1_local0.downButtonRepeater = LUI.UIButtonRepeater.new("down", {
		name = "gamepad_button",
		button = "down",
		down = true
	})
	f1_local0:addElement(f1_local0.downButtonRepeater)
	return f1_local0
end
function CoD.VerticalCarousel.MouseDrag(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg0.list:getNumChildren()
	if f2_local0 <= 0 then
		return
	end
	local f2_local1
	if f2_arg1.direction == "down" and f2_arg0.m_currentItem > 1 then
		f2_local1 = -1
	elseif f2_arg1.direction == "up" and f2_arg0.m_currentItem < f2_local0 then
		f2_local1 = 1
	end
	if f2_arg0.m_currentItem and f2_local1 then
		f2_arg0:scrollToItem(f2_arg0.m_currentItem + f2_local1, f2_arg0.m_scrollTime)
	end
	f2_arg0.m_mouseDrag = true
end
function CoD.VerticalCarousel.HandleGamepadButton(f3_arg0, f3_arg1)
	if LUI.UIElement.handleGamepadButton(f3_arg0, f3_arg1) == true then
		return true
	end
	local f3_local0 = f3_arg0.list:getNumChildren()
	if f3_local0 > 1 then
		local f3_local1
		if f3_arg1.down == true then
			if f3_arg1.button == "down" then
				f3_local1 = 1
				f3_arg0.m_scrollSFX = CoD.VerticalCarousel.ScrollDownSFX
			elseif f3_arg1.button == "up" then
				f3_local1 = -1
				f3_arg0.m_scrollSFX = CoD.VerticalCarousel.ScrollUpSFX
			end
		end
		if f3_local1 ~= nil and f3_arg0.m_currentItem ~= nil then
			f3_arg0:scrollToItem(f3_arg0.m_currentItem + f3_local1, f3_arg0.m_scrollTime)
		end
	end
end
function CoD.VerticalCarousel.ScrollToItem(f4_arg0, f4_arg1, f4_arg2)
	local f4_local0 = f4_arg0.list:getNumChildren()
	if f4_local0 == 0 or f4_arg0.list.m_scrolling == true then
		return
	end
	local f4_local1 = f4_arg2 ~= 0
	if f4_arg2 == nil then
		f4_arg2 = f4_arg0.m_scrollTime
		f4_local1 = false
	end
	local f4_local2
	if f4_arg1 < 1 then
		f4_arg0.list:beginAnimation("edge_bounce", f4_arg2 / 4, false, false)
		f4_arg0.list:setTopBottom(false, false, -(f4_arg0.m_itemHeight * f4_arg0.m_expansionScale) / 2 + CoD.VerticalCarousel.EdgeBounceOffset, 0)
		f4_arg0.upButtonRepeater:cancelRepetition()
	elseif f4_local0 < f4_arg1 then
		local f4_local3 = (f4_arg0.m_itemHeight + f4_arg0.m_spacing) * (f4_local0 - 1) + f4_arg0.m_itemHeight * f4_arg0.m_expansionScale / 2
		f4_arg0.list:beginAnimation("edge_bounce", f4_arg2 / 4, false, false)
		f4_arg0.list:setTopBottom(false, false, -f4_local3 - CoD.VerticalCarousel.EdgeBounceOffset, 0)
		f4_arg0.downButtonRepeater:cancelRepetition()
	else
		f4_local2 = f4_arg0.list.containers[f4_arg0.m_currentItem]
		if f4_arg1 ~= f4_arg0.m_currentItem and f4_local2 ~= nil then
			CoD.VerticalCarousel.ElemContainer_DefaultAnim(f4_local2, f4_arg0, f4_arg2)
			f4_local2:processEvent({
				name = "lose_focus"
			})
			f4_local2.miniContainer.background:beginAnimation("default", f4_arg2)
			f4_local2.miniContainer.background:setImage(CoD.VerticalCarousel.PipMaterial)
		end
		f4_arg0.m_currentItem = f4_arg1
		f4_local2 = f4_arg0.list.containers[f4_arg0.m_currentItem]
		f4_local2:processEvent({
			name = "gain_focus"
		})
		CoD.VerticalCarousel.ElemContainer_ExpandAnim(f4_local2, f4_arg0, f4_arg2)
		f4_local2.miniContainer.background:beginAnimation("selected", f4_arg2)
		f4_local2.miniContainer.background:setImage(CoD.VerticalCarousel.PipFillMaterial)
		local f4_local3 = (f4_arg0.m_itemHeight + f4_arg0.m_spacing) * (f4_arg0.m_currentItem - 1)
		f4_arg0.list:beginAnimation("carousel_scroll", f4_arg2, false, false)
		f4_arg0.list:setTopBottom(false, false, -(f4_arg0.m_itemHeight * f4_arg0.m_expansionScale) / 2 - f4_local3, 0)
		if f4_local1 == true then
			Engine.PlaySound(f4_arg0.m_scrollSFX)
		end
		f4_arg0.list.m_scrolling = true
	end
	return f4_local2
end
function CoD.VerticalCarousel.AddItem(f5_arg0, f5_arg1)
	local f5_local0 = LUI.UIElement.new()
	f5_local0.id = "VerticalCarouselContainer"
	CoD.VerticalCarousel.ElemContainer_DefaultAnim(f5_local0, f5_arg0, 0)
	f5_arg0.list:addElement(f5_local0)
	table.insert(f5_arg0.list.containers, f5_local0)
	f5_local0.index = #f5_arg0.list.containers
	local f5_local1 = LUI.UIElement.new()
	f5_local1:setLeftRight(true, true, 0, 0)
	f5_local1:setTopBottom(true, false, 0, CoD.VerticalCarousel.MiniCarouselSize)
	f5_local1.background = LUI.UIImage.new()
	f5_local1.background:setLeftRight(true, true, 0, 0)
	f5_local1.background:setTopBottom(true, true, 0, 0)
	f5_local1.background:setImage(CoD.VerticalCarousel.PipMaterial)
	f5_local1:addElement(f5_local1.background)
	f5_arg0.miniList:addElement(f5_local1)
	table.insert(f5_arg0.miniList.miniContainers, f5_local1)
	f5_local1.index = #f5_arg0.miniList.miniContainers
	f5_local0.miniContainer = f5_local1
	f5_arg1:setHandleMouse(false)
	f5_local0.content = f5_arg1
	f5_local0:addElement(f5_arg1)
	if CoD.useMouse then
		f5_local0:setHandleMouse(true)
		f5_local0:registerEventHandler("leftmousedown", CoD.NullFunction)
		f5_local0:registerEventHandler("leftmouseup", CoD.CarouselCommon.Container_LeftMouseUp)
		f5_local0:registerEventHandler("mouseenter", CoD.CarouselCommon.Container_MouseEnter)
		f5_local0:registerEventHandler("mouseleave", CoD.CarouselCommon.Container_MouseLeave)
		f5_local1:setHandleMouse(true)
		f5_local1:registerEventHandler("leftmousedown", CoD.NullFunction)
		f5_local1:registerEventHandler("leftmouseup", CoD.CarouselCommon.MiniContainer_LeftMouseUp)
		f5_local1:registerEventHandler("mouseenter", CoD.CarouselCommon.MiniContainer_MouseEnter)
		f5_local1:registerEventHandler("mouseleave", CoD.CarouselCommon.MiniContainer_MouseLeave)
	end
	if f5_arg0.m_currentItem == nil then
		f5_arg0.m_currentItem = 1
	end
	return f5_local0
end
function CoD.VerticalCarousel.ElemContainer_DefaultAnim(f6_arg0, f6_arg1, f6_arg2)
	f6_arg0:beginAnimation("default", f6_arg2)
	f6_arg0:setLeftRight(false, false, -f6_arg1.m_itemWidth / 2, f6_arg1.m_itemWidth / 2)
	f6_arg0:setTopBottom(true, false, 0, f6_arg1.m_itemHeight)
end
function CoD.VerticalCarousel.ElemContainer_ExpandAnim(f7_arg0, f7_arg1, f7_arg2)
	f7_arg0:beginAnimation("expand", f7_arg2)
	f7_arg0:setLeftRight(false, false, -(f7_arg1.m_itemWidth / 2 * f7_arg1.m_expansionScale), f7_arg1.m_itemWidth / 2 * f7_arg1.m_expansionScale)
	f7_arg0:setTopBottom(true, false, 0, f7_arg1.m_itemHeight * f7_arg1.m_expansionScale)
end
