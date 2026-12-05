require("T6.Menus.VotingConfirmation")
CoD.VotingPopup = {}
CoD.VotingPopup.MessageTop = 0
CoD.VotingPopup.MessageHeight = 100
CoD.VotingPopup.SelectElementContainerWidth = 100
CoD.VotingPopup.SelectElementContainerHeight = 80
CoD.VotingPopup.ArrowWidth = 32
CoD.VotingPopup.ArrowHeight = 16
CoD.VotingPopup.CenterElementContainerWidth = 160
CoD.VotingPopup.CenterElementContainerHeight = 145
CoD.VotingPopup.CenterElementOffset = 30
CoD.VotingPopup.VotingItemHeight = 180
CoD.VotingPopup.VotingItemWidth = CoD.VotingPopup.VotingItemHeight * 2
CoD.VotingPopup.SelectedItemHeightIncrement = 50
CoD.VotingPopup.SelectedItemWidthIncrement = CoD.VotingPopup.SelectedItemHeightIncrement * 2
CoD.VotingPopup.SelectedCenterElementContainerWidth = CoD.VotingPopup.CenterElementContainerWidth - CoD.VotingPopup.SelectedItemWidthIncrement
CoD.VotingPopup.SelectedCenterElementContainerHeight = CoD.VotingPopup.CenterElementContainerHeight - CoD.VotingPopup.SelectedItemHeightIncrement
CoD.VotingPopup.VotingSelectedItemWidth = CoD.VotingPopup.VotingItemWidth + CoD.VotingPopup.SelectedItemWidthIncrement
CoD.VotingPopup.VotingSelectedItemHeight = CoD.VotingPopup.VotingItemHeight + CoD.VotingPopup.SelectedItemHeightIncrement
CoD.VotingPopup.FadeAlpha = 0.4
CoD.VotingPopup.ResultsXPosition = 70
function CoD.VotingPopup.AddTitle(f1_arg0, f1_arg1, f1_arg2)
	if f1_arg1 ~= nil then
		local f1_local0 = LUI.UIText.new()
		f1_local0:setLeftRight(true, true, 0, 0)
		f1_local0:setTopBottom(true, false, f1_arg2, f1_arg2 + CoD.textSize.Big)
		f1_local0:setFont(CoD.fonts.Big)
		f1_local0:setAlignment(LUI.Alignment.Center)
		f1_local0:setText(f1_arg1)
		f1_arg0:addElement(f1_local0)
		f1_arg0.title = f1_local0
	end
end
function CoD.VotingPopup.AddSubtitle(f2_arg0, f2_arg1, f2_arg2)
	if f2_arg1 ~= nil then
		local f2_local0 = LUI.UIElement.new()
		f2_local0:setLeftRight(true, true, 0, 0)
		f2_local0:setTopBottom(true, false, f2_arg2, f2_arg2 + CoD.VotingPopup.MessageHeight)
		f2_arg0:addElement(f2_local0)
		local f2_local1 = LUI.UIText.new(nil, true)
		f2_local1:setLeftRight(true, true, 0, 0)
		f2_local1:setTopBottom(true, false, 0, CoD.textSize.ExtraSmall)
		f2_local1:setFont(CoD.fonts.ExtraSmall)
		f2_local1:setText(f2_arg1)
		f2_local1:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f2_local1:setAlignment(LUI.Alignment.Center)
		f2_local0:addElement(f2_local1)
	end
end
function CoD.VotingPopup.GetVotingItemsDetails(f3_arg0, f3_arg1)
	for f3_local3 = 1, f3_arg1.votingItemsCount do
		if f3_arg1[f3_local3].votingitemposition == "left" then
			f3_arg0.LeftVotingItem = {}
			f3_arg0.LeftVotingItem.ImageName = f3_arg1[f3_local3].imageName
			f3_arg0.LeftVotingItem.IsLocalImage = f3_arg1[f3_local3].isLocalImage
			f3_arg0.LeftVotingItem.CounterName = f3_arg1[f3_local3].counterName
			f3_arg0.LeftVotingItem.VotingItemString = f3_arg1[f3_local3].votingitemstring
		elseif f3_arg1[f3_local3].votingitemposition == "right" then
			f3_arg0.RightVotingItem = {}
			f3_arg0.RightVotingItem.ImageName = f3_arg1[f3_local3].imageName
			f3_arg0.RightVotingItem.IsLocalImage = f3_arg1[f3_local3].isLocalImage
			f3_arg0.RightVotingItem.CounterName = f3_arg1[f3_local3].counterName
			f3_arg0.RightVotingItem.VotingItemString = f3_arg1[f3_local3].votingitemstring
		elseif f3_arg1[f3_local3].votingitemposition == "top" then
			f3_arg0.TopVotingItem = {}
			f3_arg0.TopVotingItem.ImageName = f3_arg1[f3_local3].imageName
			f3_arg0.TopVotingItem.IsLocalImage = f3_arg1[f3_local3].isLocalImage
			f3_arg0.TopVotingItem.CounterName = f3_arg1[f3_local3].counterName
			f3_arg0.TopVotingItem.VotingItemString = f3_arg1[f3_local3].votingitemstring
		elseif f3_arg1[f3_local3].votingitemposition == "bottom" then
			f3_arg0.BottomVotingItem = {}
			f3_arg0.BottomVotingItem.ImageName = f3_arg1[f3_local3].imageName
			f3_arg0.BottomVotingItem.IsLocalImage = f3_arg1[f3_local3].isLocalImage
			f3_arg0.BottomVotingItem.CounterName = f3_arg1[f3_local3].counterName
			f3_arg0.BottomVotingItem.VotingItemString = f3_arg1[f3_local3].votingitemstring
		end
	end
end
function CoD.VotingPopup.CreateVotingItemElement(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
	local f4_local0 = LUI.UIImage.new()
	f4_local0:setLeftRight(true, true, 0, 0)
	f4_local0:setTopBottom(true, true, 0, 0)
	f4_local0:setImage(RegisterMaterial(f4_arg1))
	f4_arg0:addElement(f4_local0)
	f4_arg0.votingItemEl = f4_local0
	local f4_local1 = LUI.UIImage.new()
	f4_local1:setLeftRight(true, true, 0, 0)
	f4_local1:setTopBottom(true, true, 0, 0)
	f4_local1:setAlpha(0)
	f4_local1:setImage(RegisterMaterial("menu_motd_voteglow"))
	f4_arg0:addElement(f4_local1)
	f4_arg0.votingItemGlowEl = f4_local1
	if f4_arg2 ~= nil then
		local f4_local2 = 10
		local f4_local3 = LUI.UIText.new()
		f4_local3:setLeftRight(true, true, CoD.VotingPopup.ResultsXPosition, 0)
		f4_local3:setTopBottom(false, true, -CoD.textSize.Condensed - f4_local2, -f4_local2)
		f4_local3:setFont(CoD.fonts.Condensed)
		f4_local3:setAlignment(LUI.Alignment.Left)
		f4_local3:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f4_local3:setText(f4_arg2)
		f4_arg0:addElement(f4_local3)
	end
	if f4_arg3 ~= nil then
		local f4_local2 = -30
		local f4_local3 = LUI.UIText.new()
		f4_local3:setLeftRight(true, true, 0, 0)
		f4_local3:setTopBottom(false, true, -CoD.textSize.Condensed - f4_local2, -f4_local2)
		f4_local3:setFont(CoD.fonts.Condensed)
		f4_local3:setAlignment(LUI.Alignment.Center)
		f4_local3:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
		f4_local3:setText(f4_arg3)
		f4_arg0:addElement(f4_local3)
	end
end
function CoD.VotingPopup.CreateVotingMouseListener(f5_arg0, f5_arg1)
	if CoD.useMouse then
		local f5_local0 = CoD.VotingPopup.VotingItemWidth / 5
		local f5_local1 = CoD.VotingPopup.VotingItemHeight / 5
		local f5_local2 = LUI.UIElement.new()
		f5_local2:setLeftRight(true, true, f5_local0, -f5_local0)
		f5_local2:setTopBottom(true, true, f5_local1, -f5_local1)
		f5_local2.m_position = f5_arg1
		f5_arg0:addElement(f5_local2)
		f5_local2:setHandleMouse(true)
		f5_local2:registerEventHandler("mouseenter", function (f6_arg0, f6_arg1)
			f6_arg0:dispatchEventToParent({
				name = "mouse_vote_item",
				position = f6_arg0.m_position,
				controller = f6_arg1.controller
			})
		end)
		f5_local2:registerEventHandler("mouseleave", function (f7_arg0, f7_arg1)
			f7_arg0:dispatchEventToParent({
				name = "mouse_vote_item",
				position = "default",
				controller = f7_arg1.controller
			})
		end)
		f5_local2:registerEventHandler("leftmouseup", function (f8_arg0, f8_arg1)
			if f8_arg1.inside then
				f8_arg0:dispatchEventToParent({
					name = "vote_submit",
					controller = f8_arg1.controller
				})
			end
		end)
		f5_local2:registerEventHandler("leftmousedown", CoD.NullFunction)
	end
end
function CoD.VotingPopup.CreateLeftVotingElement(f9_arg0, f9_arg1, f9_arg2, f9_arg3)
	local f9_local0 = LUI.UIElement.new()
	f9_local0:registerAnimationState("expand", {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = -CoD.VotingPopup.SelectedCenterElementContainerWidth - CoD.VotingPopup.VotingSelectedItemWidth,
		right = -CoD.VotingPopup.SelectedCenterElementContainerWidth,
		top = -CoD.VotingPopup.VotingSelectedItemHeight / 2,
		bottom = CoD.VotingPopup.VotingSelectedItemHeight / 2
	})
	f9_local0:registerAnimationState("default", {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = -CoD.VotingPopup.CenterElementContainerWidth - CoD.VotingPopup.VotingItemWidth,
		right = -CoD.VotingPopup.CenterElementContainerWidth,
		top = -CoD.VotingPopup.VotingItemHeight / 2,
		bottom = CoD.VotingPopup.VotingItemHeight / 2
	})
	f9_local0:registerAnimationState("fade_out", {
		alpha = CoD.VotingPopup.FadeAlpha
	})
	f9_local0:registerAnimationState("fade_in", {
		alpha = 1
	})
	f9_local0:animateToState("default")
	f9_arg0:addElement(f9_local0)
	f9_arg0.leftVotingItemContainer = f9_local0
	CoD.VotingPopup.CreateVotingItemElement(f9_local0, f9_arg1.ImageName, f9_arg2, f9_arg3)
	CoD.VotingPopup.CreateVotingMouseListener(f9_local0, "left")
end
function CoD.VotingPopup.CreateRightVotingElement(f10_arg0, f10_arg1, f10_arg2, f10_arg3)
	local f10_local0 = LUI.UIElement.new()
	f10_local0:registerAnimationState("expand", {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = CoD.VotingPopup.SelectedCenterElementContainerWidth,
		right = CoD.VotingPopup.VotingSelectedItemWidth + CoD.VotingPopup.SelectedCenterElementContainerWidth,
		top = -CoD.VotingPopup.VotingSelectedItemHeight / 2,
		bottom = CoD.VotingPopup.VotingSelectedItemHeight / 2
	})
	f10_local0:registerAnimationState("default", {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = CoD.VotingPopup.CenterElementContainerWidth,
		right = CoD.VotingPopup.VotingItemWidth + CoD.VotingPopup.CenterElementContainerWidth,
		top = -CoD.VotingPopup.VotingItemHeight / 2,
		bottom = CoD.VotingPopup.VotingItemHeight / 2
	})
	f10_local0:registerAnimationState("fade_out", {
		alpha = CoD.VotingPopup.FadeAlpha
	})
	f10_local0:registerAnimationState("fade_in", {
		alpha = 1
	})
	f10_local0:animateToState("default")
	f10_arg0:addElement(f10_local0)
	f10_arg0.rightVotingItemContainer = f10_local0
	CoD.VotingPopup.CreateVotingItemElement(f10_local0, f10_arg1.ImageName, f10_arg2, f10_arg3)
	CoD.VotingPopup.CreateVotingMouseListener(f10_local0, "right")
end
function CoD.VotingPopup.CreateTopVotingElement(f11_arg0, f11_arg1, f11_arg2, f11_arg3)
	local f11_local0 = LUI.UIElement.new()
	f11_local0:registerAnimationState("expand", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = true,
		left = -CoD.VotingPopup.VotingSelectedItemWidth / 2,
		right = CoD.VotingPopup.VotingSelectedItemWidth / 2,
		top = -CoD.VotingPopup.SelectedCenterElementContainerHeight - CoD.VotingPopup.VotingSelectedItemHeight,
		bottom = -CoD.VotingPopup.SelectedCenterElementContainerHeight
	})
	f11_local0:registerAnimationState("default", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = true,
		left = -CoD.VotingPopup.VotingItemWidth / 2,
		right = CoD.VotingPopup.VotingItemWidth / 2,
		top = -CoD.VotingPopup.CenterElementContainerHeight - CoD.VotingPopup.VotingItemHeight,
		bottom = -CoD.VotingPopup.CenterElementContainerHeight
	})
	f11_local0:registerAnimationState("fade_out", {
		alpha = CoD.VotingPopup.FadeAlpha
	})
	f11_local0:registerAnimationState("fade_in", {
		alpha = 1
	})
	f11_local0:animateToState("default")
	f11_arg0:addElement(f11_local0)
	f11_arg0.topVotingItemContainer = f11_local0
	CoD.VotingPopup.CreateVotingItemElement(f11_local0, f11_arg1.ImageName, f11_arg2, f11_arg3)
	CoD.VotingPopup.CreateVotingMouseListener(f11_local0, "up")
end
function CoD.VotingPopup.CreateBottomVotingElement(f12_arg0, f12_arg1, f12_arg2, f12_arg3)
	local f12_local0 = LUI.UIElement.new()
	f12_local0:registerAnimationState("expand", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -CoD.VotingPopup.VotingSelectedItemWidth / 2,
		right = CoD.VotingPopup.VotingSelectedItemWidth / 2,
		top = CoD.VotingPopup.SelectedCenterElementContainerHeight,
		bottom = CoD.VotingPopup.SelectedCenterElementContainerHeight + CoD.VotingPopup.VotingSelectedItemHeight
	})
	f12_local0:registerAnimationState("default", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -CoD.VotingPopup.VotingItemWidth / 2,
		right = CoD.VotingPopup.VotingItemWidth / 2,
		top = CoD.VotingPopup.CenterElementContainerHeight,
		bottom = CoD.VotingPopup.CenterElementContainerHeight + CoD.VotingPopup.VotingItemHeight
	})
	f12_local0:registerAnimationState("fade_out", {
		alpha = CoD.VotingPopup.FadeAlpha
	})
	f12_local0:registerAnimationState("fade_in", {
		alpha = 1
	})
	f12_local0:animateToState("default")
	f12_arg0:addElement(f12_local0)
	f12_arg0.bottomVotingItemContainer = f12_local0
	CoD.VotingPopup.CreateVotingItemElement(f12_local0, f12_arg1.ImageName, f12_arg2, f12_arg3)
	CoD.VotingPopup.CreateVotingMouseListener(f12_local0, "down")
end
function CoD.VotingPopup.HideGlow(f13_arg0)
	if f13_arg0 ~= nil and f13_arg0.votingItemGlowEl ~= nil then
		f13_arg0.votingItemGlowEl:setAlpha(0)
		f13_arg0:animateToState("default", 100, true, true)
		f13_arg0:animateToState("fade_in")
	end
end
function CoD.VotingPopup.SetDefaultCenterElementState(f14_arg0, f14_arg1)
	CoD.VotingPopup.SetVotingArrowsOrange(f14_arg0)
	local f14_local0 = f14_arg0.selectElementContainer.textElement
	f14_local0:setAlpha(1)
	f14_arg0:dispatchEventToParent({
		name = "change_to_default_controls",
		controller = f14_arg1.controller
	})
	f14_arg0:dispatchEventToParent({
		name = "change_title",
		controller = f14_arg1.controller
	})
	CoD.VotingPopup.PulseElement(f14_arg0.selectElementContainer)
end
function CoD.VotingPopup.ResetSelectedVoteGlow(f15_arg0, f15_arg1)
	CoD.VotingPopup.HideGlow(f15_arg0.leftVotingItemContainer)
	CoD.VotingPopup.HideGlow(f15_arg0.rightVotingItemContainer)
	CoD.VotingPopup.HideGlow(f15_arg0.topVotingItemContainer)
	CoD.VotingPopup.HideGlow(f15_arg0.bottomVotingItemContainer)
end
function CoD.VotingPopup.TriggerVoteSelectedEvent(f16_arg0, f16_arg1)
	local f16_local0 = f16_arg0.directionx
	local f16_local1 = f16_arg0.directiony
	if f16_arg1.button == "right" and f16_arg0.rightVotingItemContainer and f16_local0 ~= 1 then
		f16_local0 = f16_local0 + 1
		f16_local1 = 0
		f16_arg0:processEvent({
			name = "resetSelectedVoteGlow",
			controller = f16_arg1.controller
		})
		f16_arg0:processEvent({
			name = "voteSelected",
			controller = f16_arg1.controller,
			button = f16_arg1.button
		})
	elseif f16_arg1.button == "left" and f16_arg0.leftVotingItemContainer and f16_local0 ~= -1 then
		f16_local0 = f16_local0 - 1
		f16_local1 = 0
		f16_arg0:processEvent({
			name = "resetSelectedVoteGlow",
			controller = f16_arg1.controller
		})
		f16_arg0:processEvent({
			name = "voteSelected",
			controller = f16_arg1.controller,
			button = f16_arg1.button
		})
	elseif f16_arg1.button == "up" and f16_arg0.topVotingItemContainer and f16_local1 ~= -1 then
		f16_local1 = f16_local1 - 1
		f16_local0 = 0
		f16_arg0:processEvent({
			name = "resetSelectedVoteGlow",
			controller = f16_arg1.controller
		})
		f16_arg0:processEvent({
			name = "voteSelected",
			controller = f16_arg1.controller,
			button = f16_arg1.button
		})
	elseif f16_arg1.button == "down" and f16_arg0.bottomVotingItemContainer and f16_local1 ~= 1 then
		f16_local1 = f16_local1 + 1
		f16_local0 = 0
		f16_arg0:processEvent({
			name = "resetSelectedVoteGlow",
			controller = f16_arg1.controller
		})
		f16_arg0:processEvent({
			name = "voteSelected",
			controller = f16_arg1.controller,
			button = f16_arg1.button
		})
	elseif f16_arg1.button == "default" then
		f16_local0 = 0
		f16_local1 = 0
	end
	if f16_local0 == 0 and f16_local1 == 0 then
		f16_arg0:processEvent({
			name = "resetSelectedVoteGlow",
			controller = f16_arg1.controller
		})
		f16_arg0:processEvent({
			name = "change_to_default_state",
			controller = f16_arg1.controller
		})
	end
	f16_arg0.directionx = f16_local0
	f16_arg0.directiony = f16_local1
end
function CoD.VotingPopup.HandleGamepadButton(f17_arg0, f17_arg1)
	if LUI.UIElement.handleGamepadButton(f17_arg0, f17_arg1) == true then
		return true
	end
	if f17_arg1.down == true then
		CoD.VotingPopup.TriggerVoteSelectedEvent(f17_arg0, f17_arg1)
	end
end
function CoD.VotingPopup.SetVotingArrowsWhite(f18_arg0)
	f18_arg0.selectElementContainer.leftArrow:setImage(RegisterMaterial("menu_motd_votearrow"))
	f18_arg0.selectElementContainer.rightArrow:setImage(RegisterMaterial("menu_motd_votearrow"))
	f18_arg0.selectElementContainer.topArrow:setImage(RegisterMaterial("menu_motd_votearrow"))
	f18_arg0.selectElementContainer.bottomArrow:setImage(RegisterMaterial("menu_motd_votearrow"))
end
function CoD.VotingPopup.SetVotingArrowsOrange(f19_arg0)
	f19_arg0.selectElementContainer.leftArrow:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f19_arg0.selectElementContainer.rightArrow:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f19_arg0.selectElementContainer.topArrow:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f19_arg0.selectElementContainer.bottomArrow:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
end
function CoD.VotingPopup.SetupSelectedItem(f20_arg0, f20_arg1, f20_arg2, f20_arg3)
	local f20_local0 = f20_arg0.selectElementContainer.textElement
	f20_local0:setAlpha(0)
	f20_arg0.selectElementContainer:beginAnimation("stop_pulsing", 1)
	f20_arg0.selectElementContainer:setAlpha(1)
	f20_arg1:animateToState("expand", 100, true, true)
	f20_arg1.votingItemGlowEl:setAlpha(1)
	f20_arg0.selectedCounterName = f20_arg2.CounterName
	f20_arg0.selectedItemName = f20_arg2.VotingItemString
	f20_arg0:dispatchEventToParent({
		name = "change_title",
		itemName = f20_arg2.VotingItemString
	})
	if f20_arg3 ~= "left" and f20_arg0.leftVotingItemContainer ~= nil then
		f20_arg0.leftVotingItemContainer:animateToState("fade_out")
	end
	if f20_arg3 ~= "right" and f20_arg0.rightVotingItemContainer ~= nil then
		f20_arg0.rightVotingItemContainer:animateToState("fade_out")
	end
	if f20_arg3 ~= "up" and f20_arg0.topVotingItemContainer ~= nil then
		f20_arg0.topVotingItemContainer:animateToState("fade_out")
	end
	if f20_arg3 ~= "down" and f20_arg0.bottomVotingItemContainer ~= nil then
		f20_arg0.bottomVotingItemContainer:animateToState("fade_out")
	end
	CoD.VotingPopup.SetVotingArrowsWhite(f20_arg0)
	Engine.PlaySound("cac_grid_nav")
end
function CoD.VotingPopup.VoteSelected(f21_arg0, f21_arg1)
	f21_arg0:dispatchEventToParent({
		name = "change_to_submission_controls",
		controller = f21_arg1.controller
	})
	if f21_arg1.button == "left" and f21_arg0.leftVotingItemContainer ~= nil then
		f21_arg0.leftVotingItemContainer:close()
		CoD.VotingPopup.CreateLeftVotingElement(f21_arg0, f21_arg0.LeftVotingItem)
		CoD.VotingPopup.SetupSelectedItem(f21_arg0, f21_arg0.leftVotingItemContainer, f21_arg0.LeftVotingItem, f21_arg1.button)
	elseif f21_arg1.button == "right" and f21_arg0.rightVotingItemContainer ~= nil then
		f21_arg0.rightVotingItemContainer:close()
		CoD.VotingPopup.CreateRightVotingElement(f21_arg0, f21_arg0.RightVotingItem)
		CoD.VotingPopup.SetupSelectedItem(f21_arg0, f21_arg0.rightVotingItemContainer, f21_arg0.RightVotingItem, f21_arg1.button)
	elseif f21_arg1.button == "up" and f21_arg0.topVotingItemContainer ~= nil then
		f21_arg0.topVotingItemContainer:close()
		CoD.VotingPopup.CreateTopVotingElement(f21_arg0, f21_arg0.TopVotingItem)
		CoD.VotingPopup.SetupSelectedItem(f21_arg0, f21_arg0.topVotingItemContainer, f21_arg0.TopVotingItem, f21_arg1.button)
	elseif f21_arg1.button == "down" and f21_arg0.bottomVotingItemContainer ~= nil then
		f21_arg0.bottomVotingItemContainer:close()
		CoD.VotingPopup.CreateBottomVotingElement(f21_arg0, f21_arg0.BottomVotingItem)
		CoD.VotingPopup.SetupSelectedItem(f21_arg0, f21_arg0.bottomVotingItemContainer, f21_arg0.BottomVotingItem, f21_arg1.button)
	end
end
function CoD.VotingPopup.CreateCenterElement(f22_arg0)
	local f22_local0 = LUI.UIElement.new()
	f22_local0:setLeftRight(false, false, -CoD.VotingPopup.SelectElementContainerWidth / 2, CoD.VotingPopup.SelectElementContainerWidth / 2)
	f22_local0:setTopBottom(false, false, -CoD.VotingPopup.SelectElementContainerHeight / 2, CoD.VotingPopup.SelectElementContainerHeight / 2)
	f22_arg0:addElement(f22_local0)
	f22_arg0.selectElementContainer = f22_local0
	local f22_local1 = LUI.UIImage.new()
	f22_local1:setLeftRight(true, false, CoD.VotingPopup.SelectElementContainerWidth, CoD.VotingPopup.SelectElementContainerWidth + CoD.VotingPopup.ArrowWidth)
	f22_local1:setTopBottom(false, false, -CoD.VotingPopup.ArrowHeight / 2, CoD.VotingPopup.ArrowHeight / 2)
	f22_local1:setZRot(270)
	f22_local1:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f22_local0:addElement(f22_local1)
	f22_local0.rightArrow = f22_local1
	local f22_local2 = LUI.UIImage.new()
	f22_local2:setLeftRight(false, true, -CoD.VotingPopup.SelectElementContainerWidth - CoD.VotingPopup.ArrowWidth, -CoD.VotingPopup.SelectElementContainerWidth)
	f22_local2:setTopBottom(false, false, -CoD.VotingPopup.ArrowHeight / 2, CoD.VotingPopup.ArrowHeight / 2)
	f22_local2:setZRot(90)
	f22_local2:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f22_local0:addElement(f22_local2)
	f22_local0.leftArrow = f22_local2
	local f22_local3 = LUI.UIImage.new()
	f22_local3:setLeftRight(false, false, -CoD.VotingPopup.ArrowWidth / 2, CoD.VotingPopup.ArrowWidth / 2)
	f22_local3:setTopBottom(false, true, -CoD.VotingPopup.SelectElementContainerHeight - CoD.VotingPopup.ArrowHeight, -CoD.VotingPopup.SelectElementContainerHeight)
	f22_local3:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f22_local0:addElement(f22_local3)
	f22_local0.topArrow = f22_local3
	local f22_local4 = LUI.UIImage.new()
	f22_local4:setLeftRight(false, false, -CoD.VotingPopup.ArrowWidth / 2, CoD.VotingPopup.ArrowWidth / 2)
	f22_local4:setTopBottom(true, false, CoD.VotingPopup.SelectElementContainerHeight, CoD.VotingPopup.ArrowHeight + CoD.VotingPopup.SelectElementContainerHeight)
	f22_local4:setImage(RegisterMaterial("menu_motd_votearrow_glow"))
	f22_local4:setZRot(180)
	f22_local0:addElement(f22_local4)
	f22_local0.bottomArrow = f22_local4
	CoD.VotingPopup.PulseElement(f22_arg0.selectElementContainer)
end
CoD.VotingPopup.PulseDuration = 700
CoD.VotingPopup.PulseOutAlpha = 0.3
function CoD.VotingPopup.PulseElement(f23_arg0)
	f23_arg0:beginAnimation("pulse_out", CoD.VotingPopup.PulseDuration)
	f23_arg0:setAlpha(CoD.VotingPopup.PulseOutAlpha)
	f23_arg0:registerEventHandler("transition_complete_pulse_out", function (f24_arg0, f24_arg1)
		if not f24_arg1.interrupted then
			f24_arg0:beginAnimation("pulse_in", CoD.VotingPopup.PulseDuration)
			f24_arg0:setAlpha(1)
		end
	end)
	f23_arg0:registerEventHandler("transition_complete_pulse_in", function (f25_arg0, f25_arg1)
		if not f25_arg1.interrupted then
			f25_arg0:beginAnimation("pulse_out", CoD.VotingPopup.PulseDuration)
			f25_arg0:setAlpha(CoD.VotingPopup.PulseOutAlpha)
		end
	end)
end
function CoD.VotingPopup.HandleMouseEvent(f26_arg0, f26_arg1)
	local f26_local0 = {
		name = "gamepad_button",
		button = f26_arg1.position,
		controller = f26_arg1.controller
	}
	CoD.VotingPopup.TriggerVoteSelectedEvent(f26_arg0, f26_local0)
end
function CoD.VotingPopup.AddVotingItems(f27_arg0, f27_arg1, f27_arg2)
	local f27_local0 = LUI.UIElement.new()
	f27_local0:setLeftRight(false, false, -CoD.VotingPopup.CenterElementContainerWidth / 2, CoD.VotingPopup.CenterElementContainerWidth / 2)
	f27_local0:setTopBottom(false, false, CoD.VotingPopup.CenterElementOffset - CoD.VotingPopup.CenterElementContainerHeight / 2, CoD.VotingPopup.CenterElementOffset + CoD.VotingPopup.CenterElementContainerHeight / 2)
	f27_local0:registerEventHandler("voteSelected", CoD.VotingPopup.VoteSelected)
	f27_local0:registerEventHandler("resetSelectedVoteGlow", CoD.VotingPopup.ResetSelectedVoteGlow)
	f27_local0:registerEventHandler("pulse_select_container", CoD.VotingPopup.PulseSelectContainer)
	f27_local0:registerEventHandler("change_to_default_state", CoD.VotingPopup.SetDefaultCenterElementState)
	if CoD.useMouse then
		f27_local0:registerEventHandler("mouse_vote_item", CoD.VotingPopup.HandleMouseEvent)
	end
	f27_arg0:addElement(f27_local0)
	f27_arg0.centerElementContainer = f27_local0
	f27_local0.handleGamepadButton = CoD.VotingPopup.HandleGamepadButton
	f27_local0.votingPopup = f27_arg0
	CoD.VotingPopup.CreateCenterElement(f27_local0)
	CoD.VotingPopup.GetVotingItemsDetails(f27_local0, f27_arg2.voteItems)
	local f27_local1 = f27_local0.selectElementContainer
	local f27_local2 = LUI.UIText.new()
	f27_local2:setLeftRight(true, true, 0, 0)
	f27_local2:setTopBottom(false, false, -CoD.textSize.ExtraSmall / 2, CoD.textSize.ExtraSmall / 2)
	f27_local2:setFont(CoD.fonts.ExtraSmall)
	f27_local2:setAlignment(LUI.Alignment.Center)
	f27_local2:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f27_local2:setText(f27_arg2.voteforstring)
	f27_local1:addElement(f27_local2)
	f27_local1.textElement = f27_local2
	if f27_local0.LeftVotingItem ~= nil then
		CoD.VotingPopup.CreateLeftVotingElement(f27_local0, f27_local0.LeftVotingItem)
	end
	if f27_local0.RightVotingItem ~= nil then
		CoD.VotingPopup.CreateRightVotingElement(f27_local0, f27_local0.RightVotingItem)
	end
	if f27_local0.TopVotingItem ~= nil then
		CoD.VotingPopup.CreateTopVotingElement(f27_local0, f27_local0.TopVotingItem)
	end
	if f27_local0.BottomVotingItem ~= nil then
		CoD.VotingPopup.CreateBottomVotingElement(f27_local0, f27_local0.BottomVotingItem)
	end
end
function CoD.VotingPopup.VoteSubmitted(f28_arg0, f28_arg1)
	local f28_local0 = f28_arg0.centerElementContainer.selectedCounterName
	f28_arg0.m_vote = f28_local0
	f28_arg0.m_itemName = f28_arg0.centerElementContainer.selectedItemName
	if f28_local0 ~= nil then
		Engine.ExecNow(f28_arg1.controller, "incrementCounter " .. f28_local0 .. " " .. "1")
		Engine.ExecNow(f28_arg1.controller, "forceFlushCounterQueue")
		Engine.ExecNow(f28_arg1.controller, "setVote")
	end
	CoD.VotingPopup.Close(f28_arg0, f28_arg1)
	if f28_local0 ~= nil then
		CoD.VotingPopup.SendVotingRecordEvent(f28_arg1.controller, "SUBMITTED", f28_local0)
	end
	Engine.PlaySound("cac_grid_equip_item")
end
function CoD.VotingPopup.CreateControls(f29_arg0)
	f29_arg0.backButton = CoD.ButtonPrompt.new("secondary", Engine.Localize("MENU_BACK"), f29_arg0, "button_prompt_back")
	f29_arg0.remindLater = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_VOTING_REMIND_LATER"), f29_arg0, "voting_remind_later")
	f29_arg0:registerEventHandler("voting_remind_later", CoD.VotingPopup.RemindLater)
	f29_arg0.vote = CoD.ButtonPrompt.new("primary", Engine.Localize("MENU_VOTING_VOTE_STRING"), f29_arg0, "vote_submit")
	f29_arg0:registerEventHandler("vote_submit", CoD.VotingPopup.VoteSubmitted)
	if not CoD.isPC then
		f29_arg0.voteSelection = CoD.ButtonPrompt.new("dpad_all", Engine.Localize("MENU_SELECT"))
	end
	f29_arg0.neverRemindAgain = CoD.ButtonPrompt.new("alt1", Engine.Localize("MENU_VOTING_NEVER_REMIND_AGAIN"), f29_arg0, "voting_never_remind", false, nil, false, nil, "N")
	f29_arg0:registerEventHandler("voting_never_remind", CoD.VotingPopup.NeverRemind)
end
function CoD.VotingPopup.AddDefaultControls(f30_arg0, f30_arg1)
	f30_arg0.leftButtonPromptBar:removeAllChildren()
	f30_arg0.rightButtonPromptBar:removeAllChildren()
	local f30_local0 = f30_arg0.viewCount
	if f30_local0 ~= nil then
		local f30_local1 = Engine.GetVotingMenuViewCount(f30_arg1.controller)
		if f30_local0 <= f30_local1 then
			f30_arg0:addRightButtonPrompt(f30_arg0.neverRemindAgain)
		end
	end
	f30_arg0:addLeftButtonPrompt(f30_arg0.remindLater)
	f30_arg0:addLeftButtonPrompt(f30_arg0.backButton)
	if f30_arg0.voteSelection then
		f30_arg0:addLeftButtonPrompt(f30_arg0.voteSelection)
	end
end
function CoD.VotingPopup.AddVoteSubmissionControls(f31_arg0, f31_arg1)
	f31_arg0.leftButtonPromptBar:removeAllChildren()
	f31_arg0:addLeftButtonPrompt(f31_arg0.vote)
	f31_arg0:addLeftButtonPrompt(f31_arg0.backButton)
	if f31_arg0.voteSelection then
		f31_arg0:addLeftButtonPrompt(f31_arg0.voteSelection)
	end
end
function CoD.VotingPopup.NeverRemind(f32_arg0, f32_arg1)
	Engine.ExecNow(f32_arg1.controller, "setVoteOptOut")
	CoD.VotingPopup.Close(f32_arg0, f32_arg1)
	CoD.VotingPopup.SendVotingRecordEvent(f32_arg1.controller, "OPT_OUT")
end
function CoD.VotingPopup.SendVotingRecordEvent(f33_arg0, f33_arg1, f33_arg2)
	if f33_arg2 ~= nil then
		Engine.SendVotingRecordEvent(f33_arg0, CoD.RECORD_EVENT_VOTE_MTX, f33_arg1, f33_arg2)
	else
		Engine.SendVotingRecordEvent(f33_arg0, CoD.RECORD_EVENT_VOTE_MTX, f33_arg1)
	end
end
function CoD.VotingPopup.RemindLater(f34_arg0, f34_arg1)
	CoD.VotingPopup.Close(f34_arg0, f34_arg1)
	CoD.VotingPopup.SendVotingRecordEvent(f34_arg1.controller, "POSTPONED")
end
function CoD.VotingPopup.SetAndUploadVotingStats(f35_arg0, f35_arg1)
	if f35_arg0.version == nil then
		f35_arg0.version = 0
	end
	Engine.ExecNow(f35_arg1.controller, "setVotingMenuViewed " .. f35_arg0.version)
	Engine.Exec(f35_arg1.controller, "uploadstats")
end
function CoD.VotingPopup.Close(f36_arg0, f36_arg1)
	CoD.VotingPopup.SetAndUploadVotingStats(f36_arg0, f36_arg1)
	if f36_arg0.m_vote == nil then
		f36_arg0:goBack()
		f36_arg0.occludedMenu:processEvent({
			name = "voting_popup_closed",
			controller = f36_arg1.controller
		})
	else
		local f36_local0 = f36_arg0.m_vote
		local f36_local1 = f36_arg0.m_itemName
		local f36_local2 = f36_arg0.centerElementContainer.TopVotingItem
		local f36_local3 = f36_arg0.centerElementContainer.LeftVotingItem
		local f36_local4 = f36_arg0.centerElementContainer.RightVotingItem
		local f36_local5 = f36_arg0.centerElementContainer.BottomVotingItem
		local f36_local6 = f36_arg0.occludedMenu
		f36_arg0:close()
		local f36_local7 = f36_local6:openPopup("VotingConfirmation", f36_arg1.controller)
		f36_local7.m_vote = f36_local0
		f36_local7.m_itemName = f36_local1
		f36_local7.TopVotingItem = f36_local2
		f36_local7.LeftVotingItem = f36_local3
		f36_local7.RightVotingItem = f36_local4
		f36_local7.BottomVotingItem = f36_local5
		f36_local7:setup()
	end
end
function CoD.VotingPopup.ChangeTitle(f37_arg0, f37_arg1)
	if f37_arg1.itemName ~= nil then
		f37_arg0.title:setText(Engine.Localize("MENU_CONTEXTUAL_VOTING_TITLE", UIExpression.ToUpper(nil, f37_arg1.itemName)))
	else
		f37_arg0.title:setText(f37_arg0.titleText)
	end
end
LUI.createMenu.VotingPopup = function (f38_arg0)
	local f38_local0 = CoD.Menu.New("VotingPopup")
	f38_local0:addLargePopupBackground()
	f38_local0:registerEventHandler("change_to_submission_controls", CoD.VotingPopup.AddVoteSubmissionControls)
	f38_local0:registerEventHandler("change_to_default_controls", CoD.VotingPopup.AddDefaultControls)
	f38_local0:registerEventHandler("change_title", CoD.VotingPopup.ChangeTitle)
	local f38_local1 = Engine.GetVotingData()
	if f38_local1.isValid == true then
		local f38_local2 = CoD.VotingPopup.MessageTop
		f38_local0.titleText = f38_local1.title
		CoD.VotingPopup.AddTitle(f38_local0, f38_local1.title, f38_local2)
		f38_local2 = f38_local2 + CoD.textSize.Big + 10
		CoD.VotingPopup.AddSubtitle(f38_local0, f38_local1.subtitle, f38_local2)
		f38_local0.version = f38_local1.votingVersion
		CoD.VotingPopup.AddVotingItems(f38_local0, f38_arg0, f38_local1)
		f38_local0.centerElementContainer.directionx = 0
		f38_local0.centerElementContainer.directiony = 0
		f38_local0.viewCount = f38_local1.viewCount
		CoD.VotingPopup.CreateControls(f38_local0)
		local f38_local3 = {}
		f38_local3.controller = f38_arg0
		CoD.VotingPopup.AddDefaultControls(f38_local0, f38_local3)
	else
		f38_local0:addBackButton()
	end
	return f38_local0
end
