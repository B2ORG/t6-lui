CoD.ObjectiveWaypoint = InheritFrom(LUI.UIElement)
CoD.ObjectiveWaypoint.PlayerZOffset = 75
CoD.ObjectiveWaypoint.iconWidth = 56
CoD.ObjectiveWaypoint.iconHeight = 56
CoD.ObjectiveWaypoint.iconAlpha = 0.5
CoD.ObjectiveWaypoint.largeIconWidth = 64
CoD.ObjectiveWaypoint.largeIconHeight = 64
CoD.ObjectiveWaypoint.progressWidth = CoD.ObjectiveWaypoint.largeIconWidth + 4
CoD.ObjectiveWaypoint.progressHeight = CoD.ObjectiveWaypoint.largeIconHeight + 4
CoD.ObjectiveWaypoint.progressHeightNudge = 0
CoD.ObjectiveWaypoint.snapToHeight = 112
CoD.ObjectiveWaypoint.snapToTime = 250
CoD.ObjectiveWaypoint.pulseAlphaLow = CoD.ObjectiveWaypoint.iconAlpha * 0.35
CoD.ObjectiveWaypoint.pulseAlphaHigh = CoD.ObjectiveWaypoint.iconAlpha
CoD.ObjectiveWaypoint.pulseTime = 700
CoD.ObjectiveWaypoint.pulseStopTime = 200
CoD.ObjectiveWaypoint.ArrowMaterialNameWhite = "waypoint_circle_arrow"
CoD.ObjectiveWaypoint.ArrowMaterialNameRed = "waypoint_circle_arrow_red"
CoD.ObjectiveWaypoint.ArrowMaterialNameGreen = "waypoint_circle_arrow_green"
CoD.ObjectiveWaypoint.ArrowMaterialNameYellow = "waypoint_circle_arrow_yellow"
CoD.ObjectiveWaypoint.contestedProgressColor = CoD.BOIIOrange
CoD.ObjectiveWaypoint.progressColor = CoD.white
local f0_local0 = {
	name = "set_carry_icon"
}
function CoD.ObjectiveWaypoint.new(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = Engine.GetObjectiveName(f1_arg0, f1_arg1)
	local f1_local1 = LUI.UIElement.new()
	f1_local1:setClass(CoD.ObjectiveWaypoint)
	f1_local1:setupEntityContainer(-1)
	f1_local1:setEntityContainerClamp(true)
	f1_local1:setEntityContainerFadeWhenTargeted(true)
	f1_local1.index = f1_arg1
	f1_local1.zOffset = f1_arg2
	f1_local1.snapToTime = CoD.ObjectiveWaypoint.snapToTime
	f1_local1.snapToCenterForObjectiveTeam = true
	local f1_local2 = LUI.UIElement.new()
	f1_local2:setLeftRight(false, false, 0, 0)
	f1_local2:setTopBottom(false, false, 0, 0)
	f1_local2:setAlpha(0)
	f1_local1:addElement(f1_local2)
	f1_local1.progressController = f1_local2
	local f1_local3 = LUI.UIImage.new()
	f1_local3:setLeftRight(true, true, 0, 0)
	f1_local3:setTopBottom(true, true, 0, 0)
	f1_local3:setImage(RegisterMaterial("hud_objective_full_circle_meter"))
	f1_local3:setRGB(0, 0, 0)
	f1_local3:setAlpha(0.5)
	f1_local3:setShaderVector(0, 1, 0, 0, 0)
	f1_local2:addElement(f1_local3)
	f1_local1.progressBackground = f1_local3
	local f1_local4 = LUI.UIImage.new()
	f1_local4:setupObjectiveProgress(f1_arg1)
	f1_local4:setLeftRight(true, true, 0, 0)
	f1_local4:setTopBottom(true, true, 0, 0)
	f1_local4:setImage(RegisterMaterial("hud_objective_circle_meter"))
	f1_local2:addElement(f1_local4)
	f1_local1.progressBar = f1_local4
	local f1_local5 = LUI.UIElement.new()
	f1_local5:setLeftRight(true, true, 0, 0)
	f1_local5:setTopBottom(true, true, 0, 0)
	f1_local5:setAlpha(f1_local1.iconAlpha)
	f1_local5:registerEventHandler("transition_complete_pulse_low", function (f2_arg0, f2_arg1)
		if f2_arg1.interrupted ~= true then
			f2_arg0:beginAnimation("pulse_high", f1_local1.pulseTime, false, false)
			f2_arg0:setAlpha(f1_local1.pulseAlphaHigh)
		end
	end)
	f1_local5:registerEventHandler("transition_complete_pulse_high", function (f3_arg0, f3_arg1)
		if f3_arg1.interrupted ~= true then
			f3_arg0:beginAnimation("pulse_low", f1_local1.pulseTime, false, false)
			f3_arg0:setAlpha(f1_local1.pulseAlphaLow)
		end
	end)
	f1_local1:addElement(f1_local5)
	f1_local1.alphaController = f1_local5
	local f1_local6 = LUI.UIImage.new()
	f1_local6:setLeftRight(true, true, 0, 0)
	f1_local6:setTopBottom(true, true, 0, 0)
	f1_local5:addElement(f1_local6)
	f1_local1.mainImage = f1_local6
	local f1_local7 = LUI.UIElement.new()
	f1_local7:setLeftRight(true, true, 0, 0)
	f1_local7:setTopBottom(true, true, 0, 0)
	f1_local5:addElement(f1_local7)
	f1_local1.edgePointerContainer = f1_local7
	local f1_local8 = LUI.UIImage.new()
	f1_local8:setLeftRight(false, false, -16, 16)
	f1_local8:setTopBottom(false, true, -10, 22)
	f1_local8:setImage(RegisterMaterial(CoD.ObjectiveWaypoint.ArrowMaterialNameWhite))
	f1_local7:addElement(f1_local8)
	f1_local1.arrowImage = f1_local8
	f1_local1.showingProgress = false
	f1_local1.updateProgress = CoD.ObjectiveWaypoint.updateProgress
	f1_local1.updatePlayerUsing = CoD.ObjectiveWaypoint.updatePlayerUsing
	return f1_local1
end
function CoD.ObjectiveWaypoint.Clamped(f4_arg0, f4_arg1)
	if f4_arg0.edgePointerContainer.setupEdgePointer then
		f4_arg0.edgePointerContainer:setupEdgePointer(90)
	end
end
function CoD.ObjectiveWaypoint.Unclamped(f5_arg0, f5_arg1)
	f5_arg0.edgePointerContainer:setupUIElement()
	f5_arg0.edgePointerContainer:setZRot(0)
end
function CoD.ObjectiveWaypoint.isOwnedByMyTeam(f6_arg0, f6_arg1)
	local f6_local0 = Engine.GetPredictedClientNum(f6_arg1)
	local f6_local1 = Engine.GetTeamID(f6_arg1, f6_local0)
	local f6_local2 = Engine.GetObjectiveTeam(f6_arg1, f6_arg0.index)
	if f6_local1 ~= f6_local2 then
		return false
	end
	return true
end
function CoD.ObjectiveWaypoint.setCarryIcon(f7_arg0, f7_arg1)
	if f7_arg1 ~= f7_arg0.carryIconMaterial then
		f7_arg0.carryIconMaterial = f7_arg1
		f0_local0.material = f7_arg1
		f7_arg0:dispatchEventToParent(f0_local0)
	end
end
function CoD.ObjectiveWaypoint.shouldShow(f8_arg0, f8_arg1)
	local f8_local0 = f8_arg1.controller
	local f8_local1 = f8_arg0.index
	local f8_local2 = Engine.GetObjectiveState(f8_local0, f8_local1)
	if f8_local2 ~= CoD.OBJECTIVESTATE_ACTIVE then
		return false
	end
	local f8_local3 = Engine.GetObjectiveEntity(f8_local0, f8_local1)
	if f8_local3 == Engine.GetPredictedClientNum(f8_local0) then
		return false
	end
	return true
end
function CoD.ObjectiveWaypoint.update(f9_arg0, f9_arg1)
	local f9_local0 = f9_arg1.controller
	local f9_local1 = f9_arg0.index
	local f9_local2 = f9_arg0.ping
	local f9_local3 = Engine.GetObjectiveEntity(f9_local0, f9_local1)
	if f9_local3 and not f9_local2 then
		f9_arg0:setupEntityContainer(f9_local3, 0, 0, f9_arg0.zOffset)
	else
		local f9_local4, f9_local5, f9_local6 = Engine.GetObjectivePosition(f9_local0, f9_local1)
		f9_arg0:setupEntityContainer(-1, f9_local4, f9_local5, f9_local6 + f9_arg0.zOffset)
		if f9_local2 then
			f9_arg0.alphaController:setAlpha(f9_arg0.iconAlpha)
			local f9_local7 = Engine.GetGametypeSetting("objectivePingTime") * 1000 + 1000
			f9_arg0.alphaController:beginAnimation("ping", f9_local7)
			f9_arg0.alphaController:setAlpha(0.1)
		end
	end
	if not f9_arg0:shouldShow(f9_arg1) then
		f9_arg0.progressController:close()
		f9_arg0.alphaController:close()
		return
	end
	f9_arg0:addElement(f9_arg0.progressController)
	f9_arg0:addElement(f9_arg0.alphaController)
	local f9_local4 = Engine.GetPredictedClientNum(f9_local0)
	local f9_local5 = Engine.GetTeamID(f9_local0, f9_local4)
	local f9_local6 = Engine.ObjectiveIsTeamUsing(f9_local0, f9_arg0.index, f9_local5)
	local f9_local7 = Engine.ObjectiveIsAnyOtherTeamUsing(f9_local0, f9_arg0.index, f9_local5)
	f9_arg0:updatePlayerUsing(f9_local0, f9_local6, f9_local7)
	f9_arg0:updateProgress(f9_local0, f9_local6, f9_local7)
end
function CoD.ObjectiveWaypoint.isPlayerUsing(f10_arg0, f10_arg1, f10_arg2, f10_arg3)
	if Engine.IsPlayerInVehicle(f10_arg1) == true then
		return false
	end
	if Engine.IsPlayerRemoteControlling(f10_arg1) == true then
		return false
	end
	if Engine.IsPlayerWeaponViewOnlyLinked(f10_arg1) == true then
		return false
	end
	local f10_local0 = Engine.GetPredictedClientNum(f10_arg1)
	local f10_local1 = f10_arg2 and f10_arg3
	if f10_arg0.snapToCenterForObjectiveTeam == false and not f10_local1 then
		local f10_local2 = Engine.GetTeamID(f10_arg1, f10_local0)
		local f10_local3 = Engine.GetObjectiveTeam(f10_arg1, f10_arg0.index)
		if f10_local2 == f10_local3 then
			return false
		end
	end
	return Engine.ObjectiveIsPlayerUsing(f10_arg1, f10_arg0.index, f10_local0)
end
function CoD.ObjectiveWaypoint.updatePlayerUsing(f11_arg0, f11_arg1, f11_arg2, f11_arg3)
	local f11_local0 = CoD.ObjectiveWaypoint.isPlayerUsing(f11_arg0, f11_arg1, f11_arg2, f11_arg3)
	if f11_arg0.playerUsing == f11_local0 then
		return
	end
	if f11_local0 == true then
		if f11_arg0.playerUsing ~= nil then
			f11_arg0:beginAnimation("snap_in", f11_arg0.snapToTime, true, true)
		end
		f11_arg0:setEntityContainerStopUpdating(true)
		f11_arg0:setLeftRight(false, false, -f11_arg0.largeIconWidth / 2, f11_arg0.largeIconWidth / 2)
		f11_arg0:setTopBottom(false, false, -f11_arg0.largeIconHeight - f11_arg0.snapToHeight, -f11_arg0.snapToHeight)
		f11_arg0.edgePointerContainer:setAlpha(0)
	else
		if f11_arg0.playerUsing ~= nil then
			f11_arg0:beginAnimation("snap_out", f11_arg0.snapToTime, true, true)
		end
		f11_arg0:setEntityContainerStopUpdating(false)
		f11_arg0:setLeftRight(false, false, -f11_arg0.iconWidth / 2, f11_arg0.iconWidth / 2)
		f11_arg0:setTopBottom(false, true, -f11_arg0.iconHeight, 0)
		f11_arg0.edgePointerContainer:setAlpha(1)
	end
	f11_arg0.playerUsing = f11_local0
end
function CoD.ObjectiveWaypoint.updateProgress(f12_arg0, f12_arg1, f12_arg2, f12_arg3)
	local f12_local0 = Engine.GetObjectiveProgress(f12_arg1, f12_arg0.index)
	local f12_local1 = true
	if not f12_arg0.showProgressToEveryone and (f12_arg0.playerUsing == nil or f12_arg0.playerUsing == false) then
		f12_local1 = false
	end
	local f12_local2 = true
	if f12_local1 and f12_arg0.mayShowProgress then
		f12_local2 = f12_arg0:mayShowProgress(f12_arg1)
	end
	local f12_local3 = f12_arg2 and f12_arg3
	if not f12_local3 and f12_local1 then
		f12_local1 = f12_local2
	end
	if f12_local1 and not f12_arg0.showProgressToEveryone then
		if f12_local3 then
			f12_arg0.progressBar:setRGB(f12_arg0.contestedProgressColor.r, f12_arg0.contestedProgressColor.g, f12_arg0.contestedProgressColor.b)
			f12_arg0.progressBar:setupUIImage()
			f12_arg0.progressBar:setShaderVector(0, 1, 0, 0, 0)
		else
			f12_arg0.progressBar:setRGB(f12_arg0.progressColor.r, f12_arg0.progressColor.g, f12_arg0.progressColor.b)
			f12_arg0.progressBar:setupObjectiveProgress(f12_arg0.index)
		end
	end
	if f12_arg0.showingProgress == false and f12_local1 == true and (f12_local0 > 0 or f12_local3) then
		if f12_arg0.showProgressToEveryone then
			if f12_arg2 and f12_arg3 then
				f12_arg0.progressBar:setRGB(f12_arg0.contestedProgressColor.r, f12_arg0.contestedProgressColor.g, f12_arg0.contestedProgressColor.b)
			elseif f12_arg2 then
				f12_arg0.progressBar:setRGB(CoD.teamColorFriendly.r, CoD.teamColorFriendly.g, CoD.teamColorFriendly.b)
			else
				f12_arg0.progressBar:setRGB(CoD.teamColorEnemy.r, CoD.teamColorEnemy.g, CoD.teamColorEnemy.b)
			end
		end
		local f12_local4 = CoD.ObjectiveWaypoint.progressHeight / 2
		f12_arg0.progressController:beginAnimation("progress", f12_arg0.snapToTime, true, true)
		f12_arg0.progressController:setLeftRight(false, false, -CoD.ObjectiveWaypoint.progressWidth / 2, CoD.ObjectiveWaypoint.progressWidth / 2)
		f12_arg0.progressController:setTopBottom(false, false, -f12_local4 - CoD.ObjectiveWaypoint.progressHeightNudge, f12_local4 - CoD.ObjectiveWaypoint.progressHeightNudge)
		f12_arg0.progressController:setAlpha(1)
		f12_arg0.showingProgress = true
	elseif f12_arg0.showingProgress == true and (f12_local0 == 0 and not f12_local3 or f12_local1 == false) then
		f12_arg0.progressController:beginAnimation("progress", f12_arg0.snapToTime, true, true)
		f12_arg0.progressController:setLeftRight(false, false, 0, 0)
		f12_arg0.progressController:setTopBottom(false, false, 0, 0)
		f12_arg0.progressController:setAlpha(0)
		f12_arg0.showingProgress = false
	end
	if not f12_arg0.disablePulse then
		if not f12_arg0.pulsing and f12_local0 > 0 then
			f12_arg0.alphaController:beginAnimation("pulse_low", f12_arg0.pulseTime, false, false)
			f12_arg0.alphaController:setAlpha(f12_arg0.pulseAlphaLow)
			f12_arg0.pulsing = true
		elseif f12_arg0.pulsing and f12_local0 == 0 then
			f12_arg0.alphaController:beginAnimation("pulse_stop", f12_arg0.pulseStopTime, false, false)
			f12_arg0.alphaController:setAlpha(f12_arg0.iconAlpha)
			f12_arg0.pulsing = nil
		end
	end
end
function CoD.ObjectiveWaypoint.setPing(f13_arg0, f13_arg1)
	if f13_arg0.ping and not f13_arg1 then
		f13_arg0.alphaController:setAlpha(f13_arg0.iconAlpha)
	end
	f13_arg0.ping = f13_arg1
end
function CoD.ObjectiveWaypoint.SnapInFinished(f14_arg0, f14_arg1)
	if f14_arg1.interrupted ~= true then
	end
end
CoD.ObjectiveWaypoint:registerEventHandler("transition_complete_snap_in", CoD.ObjectiveWaypoint.SnapInFinished)
CoD.ObjectiveWaypoint:registerEventHandler("entity_container_clamped", CoD.ObjectiveWaypoint.Clamped)
CoD.ObjectiveWaypoint:registerEventHandler("entity_container_unclamped", CoD.ObjectiveWaypoint.Unclamped)
