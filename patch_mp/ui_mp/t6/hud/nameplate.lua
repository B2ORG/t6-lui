CoD.NamePlate = {}
CoD.NamePlate.Height = 60
CoD.NamePlate.Width = 240
CoD.NamePlate.PlayerEmblem_Size = 55
CoD.NamePlate.Alpha = 0.85
CoD.NamePlate.Spacing = 8
CoD.NamePlate.ClanTagWidth = 60
CoD.NamePlate.RankIconSize = 25
CoD.NamePlate.RankWidth = 20
function CoD.NamePlate.New(f1_arg0, f1_arg1, f1_arg2)
	local f1_local0 = CoD.SplitscreenScaler.new(nil, CoD.SplitscreenNotificationMultiplier)
	f1_local0:setAlpha(CoD.NamePlate.Alpha)
	f1_local0:setLeftRight(false, false, -CoD.NamePlate.Width / 2, CoD.NamePlate.Width / 2)
	f1_local0:setTopBottom(false, true, -CoD.NamePlate.Height, 0)
	if f1_arg1 ~= nil then
		local f1_local1 = LUI.UIStreamedImage.new()
		f1_local1:setLeftRight(true, true, 0, 0)
		f1_local1:setTopBottom(true, true, 0, 0)
		local f1_local2 = UIExpression.GetXUID(f1_arg0) == f1_arg1.xuid
		local f1_local3 = 1
		if f1_local2 then
			f1_local3 = 0
		end
		local f1_local4 = UIExpression.EmblemPlayerBackgroundMaterial(f1_arg0, f1_arg1.xuid, f1_local3)
		if f1_local4 ~= nil then
			local f1_local5 = RegisterMaterial(f1_local4)
			f1_local1:setImage(f1_local5)
		end
		f1_local0:addElement(f1_local1)
		f1_local0.namePlateSelectedBg = f1_local1
		if f1_arg2 ~= nil then
			local f1_local5 = LUI.UIText.new()
			f1_local5:setLeftRight(true, true, 0, CoD.NamePlate.Width)
			f1_local5:setTopBottom(true, false, -CoD.textSize.ExtraSmall, 0)
			f1_local5:setFont(CoD.fonts.ExtraSmall)
			f1_local0:addElement(f1_local5)
			f1_local5:setText(f1_arg2)
			f1_local5:setAlignment(LUI.Alignment.Left)
		end
		local f1_local5 = LUI.UIText.new()
		f1_local5:setLeftRight(true, true, CoD.NamePlate.PlayerEmblem_Size, 0)
		f1_local5:setTopBottom(true, false, CoD.NamePlate.Spacing, CoD.NamePlate.Spacing + CoD.textSize.ExtraSmall)
		f1_local5:setFont(CoD.fonts.ExtraSmall)
		f1_local0:addElement(f1_local5)
		f1_local5:setText(f1_arg1.playerName)
		f1_local5:setAlignment(LUI.Alignment.Left)
		if f1_arg1.clanTag ~= nil then
			local f1_local6 = LUI.UIText.new()
			f1_local6:setLeftRight(true, false, CoD.NamePlate.PlayerEmblem_Size, CoD.NamePlate.PlayerEmblem_Size + CoD.NamePlate.ClanTagWidth)
			f1_local6:setTopBottom(false, true, -CoD.NamePlate.Spacing - CoD.textSize.ExtraSmall, -CoD.NamePlate.Spacing)
			f1_local6:setFont(CoD.fonts.ExtraSmall)
			f1_local0:addElement(f1_local6)
			f1_local6:setText(CoD.getClanTag(f1_arg1.clanTag))
			f1_local6:setAlignment(LUI.Alignment.Left)
		end
		local f1_local6 = LUI.UIElement.new()
		f1_local6:setLeftRight(true, false, 0, CoD.NamePlate.PlayerEmblem_Size)
		f1_local6:setTopBottom(true, true, 0, 0)
		f1_local6:setupPlayerEmblemServer(f1_arg1.playerClientNum)
		f1_local0:addElement(f1_local6)
		local f1_local7 = CoD.NamePlate.PlayerEmblem_Size + CoD.NamePlate.ClanTagWidth
		local f1_local8 = LUI.UIImage.new()
		f1_local8:setLeftRight(true, false, f1_local7, f1_local7 + CoD.NamePlate.RankIconSize)
		f1_local8:setTopBottom(false, true, -CoD.NamePlate.Spacing - CoD.NamePlate.RankIconSize + 3, -CoD.NamePlate.Spacing + 3)
		f1_local8:hide()
		f1_local0:addElement(f1_local8)
		local f1_local9 = f1_local7 + CoD.NamePlate.RankIconSize + 5
		local f1_local10 = LUI.UIText.new()
		f1_local10:setLeftRight(true, false, f1_local9, f1_local9 + CoD.NamePlate.RankWidth)
		f1_local10:setTopBottom(false, true, -CoD.NamePlate.Spacing - CoD.textSize.ExtraSmall, -CoD.NamePlate.Spacing)
		f1_local10:setFont(CoD.fonts.ExtraSmall)
		f1_local10:setAlignment(LUI.Alignment.Left)
		f1_local10:hide()
		f1_local0:addElement(f1_local10)
		if not Engine.GameModeIsMode(CoD.GAMEMODE_LEAGUE_MATCH) then
			if f1_arg1.rankIcon ~= nil then
				f1_local8:setImage(RegisterMaterial(f1_arg1.rankIcon))
				f1_local8:show()
			end
			if f1_arg1.rank ~= nil and (not f1_arg1.prestige or f1_arg1.prestige ~= tonumber(CoD.MAX_PRESTIGE)) then
				f1_local10:setText(f1_arg1.rank)
				f1_local10:show()
			end
		else
			if f1_arg1.divisionIcon ~= nil then
				f1_local8:setImage(f1_arg1.divisionIcon)
				f1_local8:show()
			end
			if f1_arg1.subdivisionRank ~= nil then
				f1_local10:setText(f1_arg1.subdivisionRank)
				f1_local10:show()
			end
		end
	end
	return f1_local0
end
