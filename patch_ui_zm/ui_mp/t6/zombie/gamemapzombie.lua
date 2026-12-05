CoD.GameMapZombie = {}
CoD.GameMapZombie.gameMap = nil
CoD.GameMapZombie.ScalingSpeed = 1.3
CoD.GameMapZombie.ShakingScaleSmall = 1
CoD.GameMapZombie.ShakingScaleMedium = 2
CoD.GameMapZombie.ShakingAnimTimeMedium = 15
CoD.GameMapZombie.ShakingAnimTimeLong = 30
CoD.GameMapZombie.ShakingAnimTimeFloating = 1500
CoD.GameMapZombie.BlurredImages = {}
function CoD.GameMapZombie.Init(f1_arg0, f1_arg1)
	CoD.GameMapZombie.gameMap = f1_arg0
	CoD.GameMapZombie.gameMap.id = "gamemap"
	CoD.GameMapZombie.defaultMaterial = f1_arg1
	CoD.GameMapZombie.gameMap:setLeftRight(false, false, -CoD.Zombie.FullScreenSize.w * 0.5, CoD.Zombie.FullScreenSize.w * 0.5)
	CoD.GameMapZombie.gameMap:setTopBottom(false, false, -CoD.Zombie.FullScreenSize.h * 0.5, CoD.Zombie.FullScreenSize.h * 0.5)
	CoD.GameMapZombie.gameMap:registerEventHandler("transition_complete_move_down", CoD.GameMapZombie.MoveDownFinish)
	CoD.GameMapZombie.gameMap:registerEventHandler("transition_complete_move_up", CoD.GameMapZombie.MoveUpFinish)
end
function CoD.GameMapZombie.SwitchToMapDirect(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = CoD.Zombie.GetUIMapName()
	local f2_local1 = "menu_" .. f2_local0 .. "_map"
	if f2_arg1 == true then
		f2_local1 = f2_local1 .. "_blur"
	end
	local f2_local2 = Engine.HasDLCContent(UIExpression.TableLookup(nil, CoD.mapsTable, 0, f2_local0, 11))
	if not f2_local2 then
		CoD.GameMapZombie.gameMap:setAlpha(0)
	else
		if CoD.GameMapZombie.BlurredImages[f2_local1] then
			CoD.GameMapZombie.gameMap:setAlpha(1)
		else
			CoD.GameMapZombie.gameMap:setAlpha(0)
		end
		CoD.GameMapZombie.gameMap:setImage(RegisterMaterial(f2_local1))
	end
	CoD.GameMapZombie.gameMap:registerEventHandler("streamed_image_ready", function (f3_arg0, f3_arg1)
		f3_arg0:setAlpha(1)
		CoD.GameMapZombie.BlurredImages[f2_local1] = true
	end)
	CoD.GameMapZombie.gameMap:setupUIStreamedImage(0)
	if f2_arg2 ~= nil and f2_arg2 > 0 then
		CoD.GameMapZombie.gameMap:beginAnimation("map", f2_arg2)
	end
	CoD.GameMapZombie.gameMap:setScale(f2_arg0)
	CoD.GameRockZombie.HideAll()
end
function CoD.GameMapZombie.SwitchToMap()
	CoD.GameMapZombie.SwitchToMapDirect(1)
	CoD.Fog.Show(500 / CoD.GameMapZombie.ScalingSpeed)
	CoD.Fog.StartMoving()
	CoD.GameMapZombie.MoveUpAnim(500 / CoD.GameMapZombie.ScalingSpeed)
end
function CoD.GameMapZombie.MoveDown(f5_arg0)
	CoD.GameMapZombie.MoveDownAnim(f5_arg0)
	CoD.Fog.Hide(f5_arg0)
end
function CoD.GameMapZombie.MoveDownFinish(f6_arg0, f6_arg1)
	if f6_arg1.interrupted == nil then
		if CoD.GameGlobeZombie.gameGlobe.isToCorner == true then
			CoD.GameGlobeZombie.gameGlobe.currentMenu:processEvent({
				name = "confirm_leave_animfinished",
				controller = CoD.GameGlobeZombie.gameGlobe.controller
			})
		else
			f6_arg0.currentMenu:goBack(CoD.GameGlobeZombie.gameGlobe.controller)
		end
		CoD.GameMapZombie.DefaultAnim(0)
		CoD.GameRockZombie.ShowAll()
	elseif Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) == true and CoD.GameGlobeZombie.gameGlobe.isToCorner == true then
		CoD.GameGlobeZombie.gameGlobe.currentMenu:processEvent({
			name = "confirm_leave_animfinished",
			controller = CoD.GameGlobeZombie.gameGlobe.controller
		})
	end
end
function CoD.GameMapZombie.MoveUpFinish(f7_arg0, f7_arg1)
	if f7_arg1.interrupted == nil then
		CoD.SelectStartLocZombie.ShowStartLoc(f7_arg0.currentMenu)
		f7_arg0:setLeftRight(false, false, -CoD.Zombie.FullScreenSize.w * 0.5, CoD.Zombie.FullScreenSize.w * 0.5)
		f7_arg0:setTopBottom(false, false, -CoD.Zombie.FullScreenSize.h * 0.5, CoD.Zombie.FullScreenSize.h * 0.5)
	end
end
function CoD.GameMapZombie.DefaultAnim(f8_arg0)
	CoD.GameMapZombie.gameMap:setImage(CoD.GameMapZombie.defaultMaterial)
	CoD.GameMapZombie.gameMap:beginAnimation("default", f8_arg0)
	CoD.GameMapZombie.gameMap:setScale(1)
end
function CoD.GameMapZombie.ShowAnim(f9_arg0)
	CoD.GameMapZombie.gameMap:beginAnimation("show", f9_arg0)
	CoD.GameMapZombie.gameMap:setAlpha(1)
end
function CoD.GameMapZombie.HideAnim(f10_arg0)
	CoD.GameMapZombie.gameMap:beginAnimation("hide", f10_arg0)
	CoD.GameMapZombie.gameMap:setAlpha(0)
end
function CoD.GameMapZombie.MoveUpAnim(f11_arg0)
	CoD.GameMapZombie.gameMap:beginAnimation("move_up", f11_arg0)
	CoD.GameMapZombie.gameMap:setScale(2)
end
function CoD.GameMapZombie.MoveDownAnim(f12_arg0)
	CoD.GameMapZombie.gameMap:beginAnimation("move_down", f12_arg0)
	CoD.GameMapZombie.gameMap:setScale(1)
end
