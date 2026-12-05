CoD.CarouselCommon = {}
CoD.CarouselCommon.MouseDragDistance = 25
function CoD.CarouselCommon.SetupCarousel(f1_arg0)
	f1_arg0.clearAllItems = CoD.CarouselCommon.ClearAllItems
	f1_arg0.getNumItems = CoD.CarouselCommon.GetNumItems
	f1_arg0.getCurrentItemIndex = CoD.CarouselCommon.GetCurrentItemIndex
	f1_arg0.getCurrentItem = CoD.CarouselCommon.GetCurrentItem
	f1_arg0.setStartItem = CoD.CarouselCommon.SetStartItem
	f1_arg0.setPipPosition = CoD.CarouselCommon.SetPipPosition
	f1_arg0.getMouseRange = CoD.CarouselCommon.GetMouseRange
	f1_arg0.setMouseRange = CoD.CarouselCommon.SetMouseRange
	f1_arg0.setMouseDragDistance = CoD.CarouselCommon.SetMouseDragDistance
	f1_arg0:registerEventHandler("mouseup", CoD.CarouselCommon.MouseUp)
	f1_arg0:registerEventHandler("container_mouse_click", CoD.CarouselCommon.ContainerMouseClick)
	f1_arg0:registerEventHandler("container_mouse_enter", CoD.CarouselCommon.ContainerMouseEnter)
	f1_arg0:registerEventHandler("container_mouse_leave", CoD.CarouselCommon.ContainerMouseLeave)
	f1_arg0:registerEventHandler("minicontainer_mouse_click", CoD.CarouselCommon.MiniContainerMouseClick)
	f1_arg0:registerEventHandler("minicontainer_mouse_enter", CoD.CarouselCommon.MiniContainerMouseEnter)
	f1_arg0:registerEventHandler("minicontainer_mouse_leave", CoD.CarouselCommon.MiniContainerMouseLeave)
	f1_arg0.list:registerEventHandler("transition_complete_edge_bounce", CoD.CarouselCommon.List_EdgeBounce)
	f1_arg0.list:registerEventHandler("transition_complete_carousel_scroll", CoD.CarouselCommon.List_CarouselScrollComplete)
end
function CoD.CarouselCommon.List_EdgeBounce(f2_arg0, f2_arg1)
	local f2_local0 = f2_arg0:getParent()
	f2_local0:scrollToItem(f2_local0.m_currentItem, f2_local0.m_scrollTime)
end
function CoD.CarouselCommon.List_CarouselScrollComplete(f3_arg0, f3_arg1)
	f3_arg0.m_scrolling = nil
	local f3_local0 = f3_arg0:getParent()
	local f3_local1 = f3_arg0.containers[f3_local0.m_currentItem]
	if f3_local1 ~= nil then
		f3_local1:dispatchEventToChildren({
			name = "carousel_scroll_complete"
		})
	end
end
function CoD.CarouselCommon.SetStartItem(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.list:getNumChildren()
	if f4_local0 == 0 then
		return
	end
	if f4_local0 < f4_arg1 then
		f4_arg1 = f4_arg0:getNumItems()
	end
	local f4_local1 = f4_arg0.list.containers[f4_arg1]
	f4_local1:dispatchEventToChildren({
		name = "animate",
		animationStateName = "carousel_set_start"
	})
	f4_arg0:scrollToItem(f4_arg1, 0)
end
function CoD.CarouselCommon.GetNumItems(f5_arg0)
	return f5_arg0.list:getNumChildren()
end
function CoD.CarouselCommon.GetCurrentItemIndex(f6_arg0)
	return f6_arg0.m_currentItem
end
function CoD.CarouselCommon.GetCurrentItem(f7_arg0)
	local f7_local0 = f7_arg0:getCurrentItemIndex()
	local f7_local1 = f7_arg0.list.containers[f7_local0]
	return f7_local1.content
end
function CoD.CarouselCommon.ClearAllItems(f8_arg0)
	if f8_arg0:getNumItems() == 0 then
		return
	end
	local f8_local0
	for f8_local4 = 1, #f8_arg0.list.containers do
		f8_local0 = f8_arg0.list.containers[f8_local4]
		f8_local0:processEvent({
			name = "lose_focus"
		})
		f8_local0:removeAllChildren()
		f8_arg0.miniList.miniContainers[f8_local4]:removeAllChildren()
	end
	f8_arg0.list:removeAllChildren()
	f8_arg0.list.containers = {}
	f8_arg0.miniList:removeAllChildren()
	f8_arg0.miniList.miniContainers = {}
	f8_arg0.m_currentItem = nil
end
function CoD.CarouselCommon.SetPipPosition(f9_arg0, f9_arg1)
	f9_arg0.miniList:registerAnimationState("default", f9_arg1)
	f9_arg0.miniList:animateToState("default")
end
function CoD.CarouselCommon.GetMouseRange(f10_arg0)
	return f10_arg0.m_mouseRange
end
function CoD.CarouselCommon.SetMouseRange(f11_arg0, f11_arg1)
	f11_arg0.m_mouseRange = f11_arg1
end
function CoD.CarouselCommon.SetMouseDragDistance(f12_arg0, f12_arg1)
	f12_arg0.m_mouseDragDistance = f12_arg1
end
function CoD.CarouselCommon.MouseUp(f13_arg0, f13_arg1)
	if f13_arg0.m_mouseDrag then
		f13_arg0.m_mouseDrag = nil
		f13_arg0.mouseDragListener:processEvent(f13_arg1)
	else
		f13_arg0:dispatchEventToChildren(f13_arg1)
	end
end
function CoD.CarouselCommon.Container_LeftMouseUp(f14_arg0, f14_arg1)
	if f14_arg1.inside then
		f14_arg0:dispatchEventToParent({
			name = "container_mouse_click",
			controller = f14_arg1.controller,
			index = f14_arg0.index
		})
	end
end
function CoD.CarouselCommon.Container_MouseEnter(f15_arg0, f15_arg1)
	f15_arg0:dispatchEventToParent({
		name = "container_mouse_enter",
		controller = f15_arg1.controller,
		index = f15_arg0.index,
		container = f15_arg0
	})
end
function CoD.CarouselCommon.Container_MouseLeave(f16_arg0, f16_arg1)
	f16_arg0:dispatchEventToParent({
		name = "container_mouse_leave",
		controller = f16_arg1.controller,
		index = f16_arg0.index,
		container = f16_arg0
	})
end
function CoD.CarouselCommon.MiniContainer_LeftMouseUp(f17_arg0, f17_arg1)
	if f17_arg1.inside then
		f17_arg0:dispatchEventToParent({
			name = "minicontainer_mouse_click",
			controller = f17_arg1.controller,
			index = f17_arg0.index
		})
	end
end
function CoD.CarouselCommon.MiniContainer_MouseEnter(f18_arg0, f18_arg1)
	f18_arg0:dispatchEventToParent({
		name = "minicontainer_mouse_enter",
		controller = f18_arg1.controller,
		index = f18_arg0.index,
		miniContainer = f18_arg0
	})
end
function CoD.CarouselCommon.MiniContainer_MouseLeave(f19_arg0, f19_arg1)
	f19_arg0:dispatchEventToParent({
		name = "minicontainer_mouse_leave",
		controller = f19_arg1.controller,
		index = f19_arg0.index,
		miniContainer = f19_arg0
	})
end
function CoD.CarouselCommon.ContainerMouseClick(f20_arg0, f20_arg1)
	local f20_local0 = f20_arg0:getMouseRange()
	local f20_local1 = f20_arg0:getCurrentItemIndex()
	local f20_local2 = f20_arg1.index
	if f20_local0 ~= nil and f20_local0 < math.abs(f20_local2 - f20_local1) or f20_arg0.m_mouseDrag then
		return
	end
	if f20_local2 ~= f20_local1 then
		f20_arg0:scrollToItem(f20_local2, f20_arg0.m_scrollTime)
	else
		local f20_local3 = f20_arg0:getCurrentItem()
		f20_local3:processEvent({
			name = "button_action",
			controller = f20_arg1.controller
		})
	end
end
function CoD.CarouselCommon.ContainerMouseEnter(f21_arg0, f21_arg1)
	local f21_local0 = f21_arg0:getCurrentItemIndex()
	f21_arg1.container:dispatchEventToChildren({
		name = "carousel_mouse_enter",
		controller = f21_arg1.controller,
		isSelected = f21_arg1.index == f21_local0
	})
end
function CoD.CarouselCommon.ContainerMouseLeave(f22_arg0, f22_arg1)
	local f22_local0 = f22_arg0:getCurrentItemIndex()
	f22_arg1.container:dispatchEventToChildren({
		name = "carousel_mouse_leave",
		controller = f22_arg1.controller,
		isSelected = f22_arg1.index == f22_local0
	})
end
function CoD.CarouselCommon.MiniContainerMouseClick(f23_arg0, f23_arg1)
	local f23_local0 = f23_arg0:getCurrentItemIndex()
	local f23_local1 = f23_arg1.index
	if f23_local1 ~= f23_local0 then
		f23_arg0:scrollToItem(f23_local1, f23_arg0.m_scrollTime)
	end
end
function CoD.CarouselCommon.MiniContainerMouseEnter(f24_arg0, f24_arg1)
	local f24_local0 = f24_arg0:getCurrentItemIndex()
	if f24_arg1.index ~= f24_local0 then
		f24_arg1.miniContainer.background:beginAnimation("selected", 100)
		f24_arg1.miniContainer.background:setImage(CoD.HorizontalCarousel.PipFillMaterial)
	end
end
function CoD.CarouselCommon.MiniContainerMouseLeave(f25_arg0, f25_arg1)
	local f25_local0 = f25_arg0:getCurrentItemIndex()
	if f25_arg1.index ~= f25_local0 then
		f25_arg1.miniContainer.background:beginAnimation("default", 100)
		f25_arg1.miniContainer.background:setImage(CoD.HorizontalCarousel.PipMaterial)
	end
end
