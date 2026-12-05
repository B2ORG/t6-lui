require("t6/CoDBase")
CoD.SpiderbotHud = {}
CoD.SpiderbotHud.Red = CoD.RTSColors.red
CoD.SpiderbotHud.Blue = CoD.RTSColors.blue
CoD.SpiderbotHud.Magenta = CoD.RTSColors.magenta
CoD.SpiderbotHud.Yellow = CoD.RTSColors.yellow
CoD.SpiderbotHud.Servo = {}
CoD.SpiderbotHud.Servo.FontName = "ExtraSmall"
CoD.SpiderbotHud.Servo.FontSize = CoD.textSize[CoD.SpiderbotHud.Servo.FontName]
CoD.SpiderbotHud.Servo.Font = CoD.fonts[CoD.SpiderbotHud.Servo.FontName]
CoD.SpiderbotHud.Servo.LabelColor = CoD.SpiderbotHud.Blue
CoD.SpiderbotHud.Servo.ValueColor = CoD.SpiderbotHud.Yellow
CoD.SpiderbotHud.Servo.TextBoxWidth = 130
CoD.SpiderbotHud.Servo.TextBoxHeight = 100
CoD.SpiderbotHud.Servo.LabelRatio = 0.6
CoD.SpiderbotHud.Servo.LabelWidth = CoD.SpiderbotHud.Servo.TextBoxWidth * CoD.SpiderbotHud.Servo.LabelRatio
CoD.SpiderbotHud.Servo.ColumnSpacerRatio = 0.1
CoD.SpiderbotHud.Servo.ColumnSpacerWidth = CoD.SpiderbotHud.Servo.TextBoxWidth * CoD.SpiderbotHud.Servo.ColumnSpacerRatio
CoD.SpiderbotHud.Servo.ValueWidth = CoD.SpiderbotHud.Servo.TextBoxWidth - CoD.SpiderbotHud.Servo.LabelWidth - CoD.SpiderbotHud.Servo.ColumnSpacerWidth
CoD.SpiderbotHud.BottomRightHud = {}
CoD.SpiderbotHud.BottomRightHud.TextBoxWidth = 130
CoD.SpiderbotHud.BottomRightHud.TextBoxHeight = 130
CoD.SpiderbotHud.QuarterWidth = 490
CoD.SpiderbotHud.QuarterHeight = CoD.SpiderbotHud.QuarterWidth / 2
CoD.SpiderbotHud.ArrowContainerSize = 235
CoD.SpiderbotHud.ArrowWidth = 150
CoD.SpiderbotHud.ArrowHeight = CoD.SpiderbotHud.ArrowWidth
CoD.SpiderbotHud.CrosshairWidth = 128
CoD.SpiderbotHud.CrosshairHeight = CoD.SpiderbotHud.CrosshairWidth
CoD.SpiderbotHud.MidLineWidth = 550
CoD.SpiderbotHud.MidLineHeight = CoD.SpiderbotHud.MidLineWidth / 2
CoD.SpiderbotHud.ChargerIconWidth = 16
CoD.SpiderbotHud.ChargerIconHeight = CoD.SpiderbotHud.ChargerIconWidth * 7
CoD.SpiderbotHud.ChargerWidthOffset = 5
CoD.SpiderbotHud.ChargerHeightOffset = 2
CoD.SpiderbotHud.BoltArrowWidth = 50
CoD.SpiderbotHud.BoltArrowHeight = CoD.SpiderbotHud.BoltArrowWidth
CoD.SpiderbotHud.Spinner3DSize = 110
CoD.SpiderbotHud.TopBarHeight = 64
CoD.SpiderbotHud.CompassArrowHeight = 16
CoD.SpiderbotHud.CompassArrowWidth = CoD.SpiderbotHud.CompassArrowHeight * 2
CoD.SpiderbotHud.BaseColor = CoD.SpiderbotHud.Red
CoD.SpiderbotHud.PercentColor = CoD.SpiderbotHud.Yellow
CoD.SpiderbotHud.FontAlpha = 0.6
CoD.SpiderbotHud.ScanningColor = CoD.SpiderbotHud.Blue
CoD.SpiderbotHud.TextScanDuration = 6000
function CoD.SpiderbotHud.new(f1_arg0, f1_arg1)
	CoD.SpiderbotHud.QuarterTopMaterial = RegisterMaterial("hud_spiderbot_bottom_bracket")
	CoD.SpiderbotHud.QuarterBottomMaterial = RegisterMaterial("hud_spiderbot_top_bracket")
	CoD.SpiderbotHud.ArrowMaterial = RegisterMaterial("hud_spiderbot_arrow02")
	CoD.SpiderbotHud.BoltArrowMaterial = RegisterMaterial("hud_spiderbot_bolt_arrow")
	CoD.SpiderbotHud.CrosshairMaterial = RegisterMaterial("hud_spiderbot_crosshair02")
	CoD.SpiderbotHud.MidLineMaterial = RegisterMaterial("hud_spiderbot_mid_line")
	CoD.SpiderbotHud.ChargerKeyLineMaterial = RegisterMaterial("hud_spiderbot_charge")
	CoD.SpiderbotHud.GlowMaterial = RegisterMaterial("hud_sam_glow")
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0.id = f1_local0.id .. ".SpiderbotHud"
	local f1_local1 = LUI.UIImage.new()
	f1_local1:setLeftRight(false, false, -640, 640)
	f1_local1:setTopBottom(false, false, -360, 360)
	f1_local1:setImage(CoD.SpiderbotHud.GlowMaterial)
	local f1_local2 = CoD.SpiderbotHud.CreateHudContainer(f1_local0, f1_arg0, f1_arg1)
	f1_local0:addElement(f1_local2)
	f1_local0.hudContainer = f1_local2
	CoD.SpiderbotHud.AddMidLinesAndArrows(f1_local0, f1_local2)
	CoD.SpiderbotHud.AddCompass(f1_local0, f1_local2)
	CoD.SpiderbotHud.AddChargers(f1_local0, f1_local2)
	CoD.SpiderbotHud.AddDynamicText(f1_local0, f1_local2)
	f1_local0.moveToDefault = CoD.SpiderbotHud.MoveToDefault
	f1_local0.moveToBinkStart = CoD.SpiderbotHud.MoveToBinkStart
	f1_local0:registerEventHandler("hud_vehicle_turret_fire", CoD.SpiderbotHud.VehicleTurretFire)
	f1_local0:registerEventHandler("hud_spiderbot_eyescan", CoD.SpiderbotHud.EyescanEventBegin)
	f1_local0:registerEventHandler("hud_spiderbot_eyescan_end", CoD.SpiderbotHud.EyescanEventEnd)
	f1_local0:registerEventHandler("hud_update_refresh", CoD.SpiderbotHud.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_HUD_VISIBLE, CoD.SpiderbotHud.UpdateVisibility)
	f1_local0:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.SpiderbotHud.UpdateVisibility)
	f1_local0:registerEventHandler("move_to_default", CoD.SpiderbotHud.MoveToDefault)
	f1_local0:registerEventHandler("bink_bootup_sequence", CoD.SpiderbotHud.BinkSequence)
	f1_local0:processEvent({
		name = "move_to_default"
	})
	return f1_local0
end
function CoD.SpiderbotHud.CreateHudContainer(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = LUI.UIElement.new(f2_arg1)
	f2_local0.id = f2_local0.id .. ".HudContainer"
	local f2_local1 = 0
	local f2_local2 = 70
	local f2_local3 = LUI.UIImage.new()
	f2_local3:setImage(CoD.SpiderbotHud.QuarterTopMaterial)
	f2_local3:setXRot(180)
	f2_local3:setYRot(180)
	f2_local3.id = f2_local3.id .. ".LeftTopQuarter"
	f2_local0:addElement(f2_local3)
	f2_arg0.leftTopQuarter = f2_local3
	local f2_local4 = LUI.UIImage.new()
	f2_local4:setImage(CoD.SpiderbotHud.QuarterBottomMaterial)
	f2_local4:setXRot(180)
	f2_local4:setYRot(180)
	f2_local4.id = f2_local4.id .. ".LeftBottomQuarter"
	f2_local0:addElement(f2_local4)
	f2_arg0.leftBottomQuarter = f2_local4
	local f2_local5 = LUI.UIImage.new()
	f2_local5:setImage(CoD.SpiderbotHud.QuarterTopMaterial)
	f2_local5:setXRot(180)
	f2_local5.id = f2_local5.id .. ".RightTopQuarter"
	f2_local0:addElement(f2_local5)
	f2_arg0.rightTopQuarter = f2_local5
	local f2_local6 = LUI.UIImage.new()
	f2_local6:setImage(CoD.SpiderbotHud.QuarterBottomMaterial)
	f2_local6:setXRot(180)
	f2_local6.id = f2_local6.id .. ".RightBottomQuarter"
	f2_local0:addElement(f2_local6)
	f2_arg0.rightBottomQuarter = f2_local6
	local f2_local7 = LUI.UIElement.new()
	f2_local7.id = f2_local7.id .. ".CrosshairContainer"
	f2_local0:addElement(f2_local7)
	f2_local7:setupMovingCrosshair(f2_arg2)
	f2_arg0.crosshairContainer = f2_local7
	local f2_local8 = LUI.UIImage.new()
	f2_local8:setLeftRight(true, true, 0, 0)
	f2_local8:setTopBottom(true, true, 0, 0)
	f2_local8:setImage(CoD.SpiderbotHud.CrosshairMaterial)
	f2_local8:setAlpha(0.5)
	f2_local8.id = f2_local8.id .. ".Crosshair"
	f2_local7:addElement(f2_local8)
	f2_local8:registerEventHandler("show_elem", CoD.SpiderbotHud.HudContainer_ShowAnim)
	f2_local0.crosshair = f2_local8
	return f2_local0
end
function CoD.SpiderbotHud.AddMidLinesAndArrows(f3_arg0, f3_arg1)
	local f3_local0 = LUI.UIElement.new()
	f3_local0:setLeftRight(true, true, 0, 0)
	f3_local0:setTopBottom(true, true, 0, 0)
	f3_arg1:addElement(f3_local0)
	f3_arg0.midLineContainer = f3_local0
	local f3_local1 = 45
	local f3_local2 = LUI.UIImage.new()
	f3_local2:setImage(CoD.SpiderbotHud.MidLineMaterial)
	f3_local2.id = f3_local2.id .. ".LeftMidLine"
	f3_local0:addElement(f3_local2)
	f3_arg0.leftMidLine = f3_local2
	local f3_local3 = LUI.UIImage.new()
	f3_local3:setImage(CoD.SpiderbotHud.MidLineMaterial)
	f3_local3:setYRot(180)
	f3_local3.id = f3_local3.id .. ".RightMidLine"
	f3_local0:addElement(f3_local3)
	f3_arg0.rightMidLine = f3_local3
	local f3_local4 = LUI.UIElement.new()
	f3_local0:addElement(f3_local4)
	f3_arg0.arrowContainer = f3_local4
	local f3_local5 = LUI.UIElement.new()
	f3_local5:setTopBottom(true, true, 0, 0)
	f3_local5:setLeftRight(true, true, 0, 0)
	f3_local5:setupRollLevel()
	f3_arg0.arrowContainer:addElement(f3_local5)
	local f3_local6 = 50
	local f3_local7 = LUI.UIImage.new()
	f3_local7:setLeftRight(true, false, -f3_local6, CoD.SpiderbotHud.ArrowWidth - f3_local6)
	f3_local7:setTopBottom(false, false, -CoD.SpiderbotHud.ArrowHeight / 2, CoD.SpiderbotHud.ArrowHeight / 2)
	f3_local7:setImage(CoD.SpiderbotHud.ArrowMaterial)
	f3_local7.id = f3_local7.id .. ".LeftSideArrow"
	f3_local7:registerEventHandler("show_elem", CoD.SpiderbotHud.HudContainer_ShowAnim)
	f3_local5:addElement(f3_local7)
	f3_arg1.leftSideArrow = f3_local7
	local f3_local8 = LUI.UIImage.new()
	f3_local8:setLeftRight(false, true, -CoD.SpiderbotHud.ArrowWidth + f3_local6, f3_local6)
	f3_local8:setTopBottom(false, false, -CoD.SpiderbotHud.ArrowHeight / 2, CoD.SpiderbotHud.ArrowHeight / 2)
	f3_local8:setImage(CoD.SpiderbotHud.ArrowMaterial)
	f3_local8:setZRot(180)
	f3_local8.id = f3_local8.id .. ".RightSideArrow"
	f3_local8:registerEventHandler("show_elem", CoD.SpiderbotHud.HudContainer_ShowAnim)
	f3_local5:addElement(f3_local8)
	f3_arg1.rightSideArrow = f3_local8
end
local function f0_local0__n_o_y_a_m_r_f(f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4)
	local f4_local0 = CoD.SpiderbotHud.Servo.FontSize * 0.9
	local f4_local1 = LUI.UIElement.new()
	f4_local1:setLeftRight(true, true, 0, 0)
	f4_local1:setTopBottom(true, false, f4_local0 * f4_arg1, f4_local0 * f4_arg1 + CoD.SpiderbotHud.Servo.FontSize * 0.7)
	f4_local1.label = LUI.UIText.new()
	f4_local1.label:setAlignment(LUI.Alignment.Right)
	f4_local1.label:setLeftRight(true, false, 0, CoD.SpiderbotHud.Servo.LabelWidth)
	f4_local1.label:setTopBottom(true, true, 0, 0)
	f4_local1.label:setAlpha(0.5)
	f4_local1.label:setText(f4_arg2)
	f4_local1.label:setRGB(CoD.SpiderbotHud.Servo.LabelColor.r, CoD.SpiderbotHud.Servo.LabelColor.g, CoD.SpiderbotHud.Servo.LabelColor.b)
	f4_local1:addElement(f4_local1.label)
	f4_local1.value = LUI.UIText.new()
	f4_local1.value:setAlignment(LUI.Alignment.Left)
	f4_local1.value:setLeftRight(false, true, -CoD.SpiderbotHud.Servo.ValueWidth, 0)
	f4_local1.value:setTopBottom(true, true, 0, 0)
	f4_local1.value:setAlpha(0.5)
	f4_local1.value:setText(f4_arg3)
	f4_local1.value:setRGB(CoD.SpiderbotHud.Servo.ValueColor.r, CoD.SpiderbotHud.Servo.ValueColor.g, CoD.SpiderbotHud.Servo.ValueColor.b)
	f4_local1:addElement(f4_local1.value)
	f4_arg0:addElement(f4_local1)
	return f4_local1
end
function CoD.SpiderbotHud.Timer(f5_arg0, f5_arg1, f5_arg2)
	if f5_arg0.value ~= nil and f5_arg2.start ~= nil then
		CoD.SpiderbotHud.Blink(f5_arg0, f5_arg1)
		local f5_local0 = os.clock() - f5_arg2.start
		local f5_local1 = math.floor(f5_local0 / 60)
		local f5_local2 = math.floor(f5_local1 / 60)
		f5_arg0.value:setText(string.format("%02d:%02d", math.abs(f5_local1 % 60), math.abs(f5_local0 % 60)))
	end
end
function CoD.SpiderbotHud.Blink(f6_arg0, f6_arg1)
	if f6_arg0.value ~= nil then
		local f6_local0 = math.random(200)
		f6_arg0.value:setAlpha(0.5)
		if f6_local0 == 100 then
			f6_arg0.value:setAlpha(0.2)
		end
	end
end
function CoD.SpiderbotHud.UpdatePercentages(f7_arg0, f7_arg1, f7_arg2)
	if f7_arg0.value ~= nil then
		CoD.SpiderbotHud.Blink(f7_arg0, f7_arg1)
		local f7_local0 = math.random(100)
		if f7_local0 > 95 then
			if f7_arg2 ~= nil then
				f7_arg0.value:setText(math.random(f7_arg2.low, f7_arg2.high) .. "%")
			else
				f7_arg0.value:setText(math.random(82, 89) .. "%")
			end
		end
	end
end
function CoD.SpiderbotHud.OverlayUpdate(f8_arg0, f8_arg1)
	if f8_arg0.updateRows ~= nil then
		for f8_local3, f8_local4 in pairs(f8_arg0.updateRows) do
			if f8_local4 ~= nil and f8_local4.callback ~= nil then
				f8_local4.callback(f8_local4.self, f8_arg1, f8_local4.values)
			end
		end
	end
end
function CoD.SpiderbotHud.AddDynamicText(f9_arg0, f9_arg1)
	local f9_local0 = LUI.UIElement.new()
	f9_local0.updateRows = {}
	f9_local0:setLeftRight(true, true, CoD.SpiderbotHud.Servo.TextBoxWidth / 2, -CoD.SpiderbotHud.Servo.TextBoxWidth / 2)
	f9_local0:setTopBottom(true, true, 0, 0)
	f9_local0:registerEventHandler("spiderhud_update_tick", CoD.SpiderbotHud.OverlayUpdate)
	f9_arg1:addElement(LUI.UITimer.new(100, "spiderhud_update_tick", false, f9_local0))
	f9_arg1:addElement(f9_local0)
	f9_arg0.textOverlayContainer = f9_local0
	local f9_local1 = LUI.UIElement.new()
	f9_local1:setLeftRight(true, false, -CoD.SpiderbotHud.Servo.TextBoxWidth / 2, 2 * CoD.SpiderbotHud.Servo.TextBoxWidth / 4)
	f9_local1:setTopBottom(true, false, 0, CoD.SpiderbotHud.Servo.TextBoxHeight)
	f9_local0:addElement(f9_local1)
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 0, "JRZ-ACTUATER:", "95%"),
		callback = CoD.SpiderbotHud.UpdatePercentages,
		values = {
			low = "92",
			high = "99"
		}
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 1, "ARM SERVO 1:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 2, "ARM SERVO 2:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 3, "ARM SERVO 3:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 4, "ARM SERVO 4:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 5, "ARM SERVO 5:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 6, "ARM SERVO 6:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 7, "RTG BATTERY:", "80%"),
		callback = CoD.SpiderbotHud.UpdatePercentages
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 8, "KLIM SYSTEM:", "NOMINAL"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local1, 9, "STAT PRESSURE:", "NOMINAL"),
		callback = CoD.SpiderbotHud.Blink
	})
	local f9_local2 = LUI.UIElement.new()
	f9_local2:setLeftRight(true, false, -CoD.SpiderbotHud.Servo.TextBoxWidth / 2, 2 * CoD.SpiderbotHud.Servo.TextBoxWidth / 4)
	f9_local2:setTopBottom(false, true, -CoD.SpiderbotHud.Servo.TextBoxHeight, 0)
	f9_local0:addElement(f9_local2)
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local2, 0, "MISSION TIME:", "00:00"),
		callback = CoD.SpiderbotHud.Timer,
		values = {
			start = os.clock()
		}
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local2, 1, "CAC FEED:", "LIVE"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local2, 2, "DTO:", "45M"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local2, 3, "X:", "1200"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local2, 4, "Y:", "-1230"),
		callback = CoD.SpiderbotHud.Blink
	})
	local f9_local3 = LUI.UIText.new()
	f9_local3.font = "Condensed"
	f9_local3:setLeftRight(true, false, -CoD.SpiderbotHud.Servo.TextBoxWidth / 2, 2 * CoD.SpiderbotHud.Servo.TextBoxWidth / 4)
	f9_local3:setTopBottom(false, true, -CoD.SpiderbotHud.Servo.TextBoxHeight - CoD.textSize[f9_local3.font], -CoD.SpiderbotHud.Servo.TextBoxHeight)
	f9_local3:setFont(CoD.fonts[f9_local3.font])
	f9_local3:setRGB(CoD.SpiderbotHud.Yellow.r, CoD.SpiderbotHud.Yellow.g, CoD.SpiderbotHud.Yellow.b)
	f9_local3:setText("TA-45")
	f9_local3:setAlpha(0.5)
	f9_local3:setAlignment(LUI.Alignment.Center)
	f9_local0:addElement(f9_local3)
	local f9_local4 = LUI.UIElement.new()
	f9_local4:setLeftRight(false, true, 2 * -CoD.SpiderbotHud.BottomRightHud.TextBoxWidth / 3, CoD.SpiderbotHud.BottomRightHud.TextBoxWidth / 3)
	f9_local4:setTopBottom(false, true, -CoD.SpiderbotHud.BottomRightHud.TextBoxHeight, 0)
	f9_local0:addElement(f9_local4)
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local4, 0, "ADL OUT:", "10:08"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local4, 1, "TARGET ID:", "NONE"),
		callback = CoD.SpiderbotHud.Blink
	})
	table.insert(f9_local0.updateRows, {
		self = f0_local0__n_o_y_a_m_r_f(f9_local4, 2, "TRAC-E", "INACTIVE"),
		callback = CoD.SpiderbotHud.Blink
	})
end
function CoD.SpiderbotHud.AddCompass(f10_arg0, f10_arg1)
	local f10_local0 = 0.8
	local f10_local1 = 25
	local f10_local2 = LUI.UIElement.new()
	f10_local2:setLeftRight(false, false, -234 * f10_local0, 234 * f10_local0)
	f10_local2:setTopBottom(false, false, -CoD.SpiderbotHud.TopBarHeight / 2 + CoD.SpiderbotHud.QuarterHeight + f10_local1, CoD.SpiderbotHud.TopBarHeight / 2 + CoD.SpiderbotHud.QuarterHeight + f10_local1)
	f10_local2:setAlpha(0.5)
	f10_local2:setImage(RegisterMaterial("hud_spiderbot_compass"))
	f10_local2:setShaderVector(0, f10_local0, -0.5, 0, 0)
	f10_local2:setupHorizontalCompass()
	f10_arg1:addElement(f10_local2)
end
function CoD.SpiderbotHud.AddChargers(f11_arg0, f11_arg1)
	local f11_local0 = LUI.UIElement.new()
	f11_local0.id = f11_local0.id .. ".ChargerLeftContainer"
	f11_arg1:addElement(f11_local0)
	f11_arg0.chargerLeftContainer = f11_local0
	local f11_local1 = LUI.UIImage.new()
	f11_local1:setLeftRight(false, true, -CoD.SpiderbotHud.ChargerIconWidth, 0)
	f11_local1:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
	f11_local1:setImage(CoD.SpiderbotHud.ChargerKeyLineMaterial)
	f11_local1.id = f11_local1.id .. ".ChargerLeftLine"
	f11_local0:addElement(f11_local1)
	local f11_local2 = CoD.SpiderbotHud.ChargerWidthOffset
	local f11_local3 = CoD.SpiderbotHud.ChargerHeightOffset
	local f11_local4 = LUI.UIImage.new()
	f11_local4:setLeftRight(false, true, -CoD.SpiderbotHud.ChargerIconWidth + f11_local2, -f11_local2)
	f11_local4:setTopBottom(false, true, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3, -f11_local3)
	f11_local4:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f11_local4:setAlpha(0.5)
	f11_local4.id = f11_local4.id .. ".ChargerLeftFill"
	f11_local0:addElement(f11_local4)
	f11_arg0.chargerLeftFill = f11_local4
	f11_local4:registerEventHandler("change_topBottom", CoD.SpiderbotHud.Charger_ChangeTopBottom)
	local f11_local5 = 15
	local f11_local6 = 22
	local f11_local7 = LUI.UIImage.new()
	f11_local7:setLeftRight(true, false, f11_local5, CoD.SpiderbotHud.BoltArrowWidth + f11_local5)
	f11_local7:setTopBottom(false, true, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3 - CoD.SpiderbotHud.BoltArrowHeight / 2, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3 * 2 + CoD.SpiderbotHud.BoltArrowHeight / 2)
	f11_local7:setImage(CoD.SpiderbotHud.BoltArrowMaterial)
	f11_local7:setYRot(180)
	f11_local7.id = f11_local7.id .. ".LeftBoltArrow"
	f11_local0:addElement(f11_local7)
	f11_arg0.leftBoltArrow = f11_local7
	f11_local7:registerEventHandler("change_topBottom", CoD.SpiderbotHud.BoltArrow_ChangeTopBottom)
	local f11_local8 = LUI.UIElement.new()
	f11_local8.id = f11_local8.id .. ".ChargerRightContainer"
	f11_arg1:addElement(f11_local8)
	f11_arg0.chargerRightContainer = f11_local8
	local f11_local9 = LUI.UIImage.new()
	f11_local9:setLeftRight(true, false, 0, CoD.SpiderbotHud.ChargerIconWidth)
	f11_local9:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
	f11_local9:setImage(CoD.SpiderbotHud.ChargerKeyLineMaterial)
	f11_local9.id = f11_local9.id .. ".ChargerRightLine"
	f11_local8:addElement(f11_local9)
	local f11_local10 = LUI.UIImage.new()
	f11_local10:setLeftRight(true, false, f11_local2, CoD.SpiderbotHud.ChargerIconWidth - f11_local2)
	f11_local10:setTopBottom(false, true, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3, -f11_local3)
	f11_local10:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f11_local10:setAlpha(0.5)
	f11_local10.id = f11_local10.id .. ".ChargerRightFill"
	f11_local8:addElement(f11_local10)
	f11_arg0.chargerRightFill = f11_local10
	f11_local10:registerEventHandler("change_topBottom", CoD.SpiderbotHud.Charger_ChangeTopBottom)
	local f11_local11 = LUI.UIImage.new()
	f11_local11:setLeftRight(false, true, -CoD.SpiderbotHud.BoltArrowWidth - f11_local5, -f11_local5)
	f11_local11:setTopBottom(false, true, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3 - CoD.SpiderbotHud.BoltArrowHeight / 2, -CoD.SpiderbotHud.ChargerIconHeight + f11_local3 * 2 + CoD.SpiderbotHud.BoltArrowHeight / 2)
	f11_local11:setImage(CoD.SpiderbotHud.BoltArrowMaterial)
	f11_local11.id = f11_local11.id .. ".RightBoltArrow"
	f11_local8:addElement(f11_local11)
	f11_arg0.rightBoltArrow = f11_local11
	f11_local11:registerEventHandler("change_topBottom", CoD.SpiderbotHud.BoltArrow_ChangeTopBottom)
end
function CoD.SpiderbotHud.Charger_ChangeTopBottom(f12_arg0, f12_arg1)
	local f12_local0 = 0
	if f12_arg1.time then
		f12_local0 = f12_arg1.time
	end
	local f12_local1 = 1
	if f12_arg1.scale then
		f12_local1 = f12_arg1.scale
	end
	local f12_local2 = CoD.SpiderbotHud.ChargerHeightOffset
	local f12_local3 = -f12_local2 + f12_local1 * (-CoD.SpiderbotHud.ChargerIconHeight + 2 * f12_local2)
	f12_arg0:beginAnimation("grow", f12_local0)
	f12_arg0:setTopBottom(false, true, f12_local3, -f12_local2)
end
function CoD.SpiderbotHud.BoltArrow_ChangeTopBottom(f13_arg0, f13_arg1)
	local f13_local0 = 0
	if f13_arg1.time then
		f13_local0 = f13_arg1.time
	end
	local f13_local1 = 1
	if f13_arg1.scale then
		f13_local1 = f13_arg1.scale
	end
	local f13_local2 = CoD.SpiderbotHud.ChargerHeightOffset
	local f13_local3 = -f13_local2 + f13_local1 * (-CoD.SpiderbotHud.ChargerIconHeight + 2 * f13_local2)
	f13_arg0:beginAnimation("grow", f13_local0)
	f13_arg0:setTopBottom(false, true, f13_local3 - CoD.SpiderbotHud.BoltArrowHeight / 2, f13_local3 - f13_local2 + CoD.SpiderbotHud.BoltArrowHeight / 2)
end
function CoD.SpiderbotHud.VehicleTurretFire(f14_arg0, f14_arg1)
	local f14_local0 = f14_arg1.data[1]
	if f14_arg0.chargerLeftFill then
		f14_arg0.chargerLeftFill:processEvent({
			name = "change_topBottom",
			scale = 0,
			time = f14_local0
		})
		f14_arg0.chargerLeftFill:addElement(LUI.UITimer.new(f14_local0, "change_topBottom", true, f14_arg0.chargerLeftFill))
	end
	if f14_arg0.chargerRightFill then
		f14_arg0.chargerRightFill:processEvent({
			name = "change_topBottom",
			scale = 0,
			time = f14_local0
		})
		f14_arg0.chargerRightFill:addElement(LUI.UITimer.new(f14_local0, "change_topBottom", true, f14_arg0.chargerRightFill))
	end
	if f14_arg0.leftBoltArrow then
		f14_arg0.leftBoltArrow:processEvent({
			name = "change_topBottom",
			scale = 0,
			time = f14_local0
		})
		f14_arg0.leftBoltArrow:addElement(LUI.UITimer.new(f14_local0, "change_topBottom", true, f14_arg0.leftBoltArrow))
	end
	if f14_arg0.rightBoltArrow then
		f14_arg0.rightBoltArrow:processEvent({
			name = "change_topBottom",
			scale = 0,
			time = f14_local0
		})
		f14_arg0.rightBoltArrow:addElement(LUI.UITimer.new(f14_local0, "change_topBottom", true, f14_arg0.rightBoltArrow))
	end
end
function CoD.SpiderbotHud.MoveToDefault(f15_arg0, f15_arg1)
	local f15_local0 = 0
	if f15_arg1.totalTime then
		f15_local0 = f15_arg1.totalTime
	end
	local f15_local1 = 1
	if f15_arg1.step then
		f15_local1 = f15_arg1.step
	end
	local f15_local2 = 0
	if f15_local1 == 1 then
		if f15_local0 == 0 then
			f15_arg0:setAlpha(0)
			f15_arg0.textOverlayContainer:setAlpha(0)
		else
			f15_arg0:flicker(0, 1, 0.6, 1, 150, 250)
		end
		local f15_local3 = f15_local0 / 5
		f15_local2 = f15_local3
		local f15_local4 = 0
		local f15_local5 = 70
		f15_arg0.leftTopQuarter:beginAnimation("move", f15_local3)
		f15_arg0.leftTopQuarter:setLeftRight(false, false, -CoD.SpiderbotHud.QuarterWidth, 0)
		f15_arg0.leftTopQuarter:setTopBottom(false, false, -CoD.SpiderbotHud.QuarterHeight - f15_local5, -f15_local5)
		f15_arg0.leftBottomQuarter:beginAnimation("move", f15_local3)
		f15_arg0.leftBottomQuarter:setLeftRight(false, false, -CoD.SpiderbotHud.QuarterWidth, 0)
		f15_arg0.leftBottomQuarter:setTopBottom(false, false, f15_local5, CoD.SpiderbotHud.QuarterHeight + f15_local5)
		f15_arg0.rightTopQuarter:beginAnimation("move", f15_local3)
		f15_arg0.rightTopQuarter:setLeftRight(false, false, 0, CoD.SpiderbotHud.QuarterWidth)
		f15_arg0.rightTopQuarter:setTopBottom(false, false, -CoD.SpiderbotHud.QuarterHeight - f15_local5, -f15_local5)
		f15_arg0.rightBottomQuarter:beginAnimation("move", f15_local3)
		f15_arg0.rightBottomQuarter:setLeftRight(false, false, 0, CoD.SpiderbotHud.QuarterWidth)
		f15_arg0.rightBottomQuarter:setTopBottom(false, false, f15_local5, CoD.SpiderbotHud.QuarterHeight + f15_local5)
	elseif f15_local1 == 2 then
		local f15_local3 = f15_local0 * 2 / 5
		f15_local2 = f15_local3
		local f15_local4 = 45
		f15_arg0.midLineContainer:beginAnimation("move", f15_local3)
		f15_arg0.midLineContainer:setZRot(0)
		f15_arg0.leftMidLine:beginAnimation("move", f15_local3)
		f15_arg0.leftMidLine:setLeftRight(false, false, -CoD.SpiderbotHud.MidLineWidth - f15_local4, -f15_local4)
		f15_arg0.leftMidLine:setTopBottom(false, false, -CoD.SpiderbotHud.MidLineHeight / 2, CoD.SpiderbotHud.MidLineHeight / 2)
		f15_arg0.rightMidLine:beginAnimation("move", f15_local3)
		f15_arg0.rightMidLine:setLeftRight(false, false, f15_local4, CoD.SpiderbotHud.MidLineWidth + f15_local4)
		f15_arg0.rightMidLine:setTopBottom(false, false, -CoD.SpiderbotHud.MidLineHeight / 2, CoD.SpiderbotHud.MidLineHeight / 2)
		f15_arg0.arrowContainer:beginAnimation("move", f15_local3)
		f15_arg0.arrowContainer:setLeftRight(false, false, -CoD.SpiderbotHud.ArrowContainerSize, CoD.SpiderbotHud.ArrowContainerSize)
		f15_arg0.arrowContainer:setTopBottom(false, false, -CoD.SpiderbotHud.ArrowContainerSize, CoD.SpiderbotHud.ArrowContainerSize)
	elseif f15_local1 == 3 then
		if f15_local0 ~= 0 then
			f15_arg0:processEvent({
				name = "close_flicker_timer"
			})
			f15_arg0.textOverlayContainer:flicker(0, 1, 0.6, 1, 150, 250)
		end
		local f15_local3 = f15_local0 / 5
		f15_local2 = f15_local3
		f15_arg0.chargerLeftContainer:beginAnimation("move", f15_local3)
		f15_arg0.chargerLeftContainer:setAlpha(1)
		f15_arg0.chargerRightContainer:beginAnimation("move", f15_local3)
		f15_arg0.chargerRightContainer:setAlpha(1)
		f15_arg0.arrowContainer:beginAnimation("move", f15_local3)
		f15_arg0.arrowContainer:setAlpha(1)
	elseif f15_local1 == 4 then
		local f15_local3 = f15_local0 / 5
		f15_local2 = f15_local3
		f15_arg0.arrowContainer:beginAnimation("move", f15_local3)
		f15_arg0.arrowContainer:setZRot(0)
		local f15_local4 = 30
		local f15_local5 = CoD.SpiderbotHud.ChargerIconWidth + CoD.SpiderbotHud.BoltArrowWidth
		f15_arg0.chargerLeftContainer:beginAnimation("move", f15_local3)
		f15_arg0.chargerLeftContainer:setLeftRight(false, false, -f15_local5 / 2 - CoD.SpiderbotHud.QuarterWidth, f15_local5 / 2 - CoD.SpiderbotHud.QuarterWidth)
		f15_arg0.chargerLeftContainer:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
		f15_arg0.chargerRightContainer:beginAnimation("move", f15_local3)
		f15_arg0.chargerRightContainer:setLeftRight(false, false, -f15_local5 / 2 + CoD.SpiderbotHud.QuarterWidth, f15_local5 / 2 + CoD.SpiderbotHud.QuarterWidth)
		f15_arg0.chargerRightContainer:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
		f15_arg0.chargerLeftFill:processEvent({
			name = "change_topBottom",
			scale = 1,
			time = f15_local3
		})
		f15_arg0.chargerRightFill:processEvent({
			name = "change_topBottom",
			scale = 1,
			time = f15_local3
		})
		f15_arg0.leftBoltArrow:processEvent({
			name = "change_topBottom",
			scale = 1,
			time = f15_local3
		})
		f15_arg0.rightBoltArrow:processEvent({
			name = "change_topBottom",
			scale = 1,
			time = f15_local3
		})
	else
		if f15_local0 == 0 then
			f15_arg0:setAlpha(1)
			f15_arg0.textOverlayContainer:setAlpha(1)
		else
			f15_arg0.textOverlayContainer:processEvent({
				name = "close_flicker_timer"
			})
		end
		return
	end
	f15_arg0:addElement(LUI.UITimer.new(f15_local2, {
		name = "move_to_default",
		step = f15_local1 + 1,
		totalTime = f15_local0
	}, true, f15_arg0))
end
function CoD.SpiderbotHud.MoveToBinkStart(f16_arg0)
	local f16_local0 = 0
	local f16_local1 = 0
	local f16_local2 = 70
	f16_arg0.leftTopQuarter:beginAnimation("move_to_start", f16_local0)
	f16_arg0.leftTopQuarter:setLeftRight(false, false, 0, 0)
	f16_arg0.leftTopQuarter:setTopBottom(false, false, 0, 0)
	f16_arg0.leftBottomQuarter:beginAnimation("move_to_start", f16_local0)
	f16_arg0.leftBottomQuarter:setLeftRight(false, false, 0, 0)
	f16_arg0.leftBottomQuarter:setTopBottom(false, false, 0, 0)
	f16_arg0.rightTopQuarter:beginAnimation("move_to_start", f16_local0)
	f16_arg0.rightTopQuarter:setLeftRight(false, false, 0, 0)
	f16_arg0.rightTopQuarter:setTopBottom(false, false, 0, 0)
	f16_arg0.rightBottomQuarter:beginAnimation("move_to_start", f16_local0)
	f16_arg0.rightBottomQuarter:setLeftRight(false, false, 0, 0)
	f16_arg0.rightBottomQuarter:setTopBottom(false, false, 0, 0)
	local f16_local3 = 45
	f16_arg0.midLineContainer:beginAnimation("move", f16_local0)
	f16_arg0.midLineContainer:setZRot(-45)
	f16_arg0.leftMidLine:beginAnimation("move_to_start", f16_local0)
	f16_arg0.leftMidLine:setLeftRight(false, false, -f16_local3, -f16_local3)
	f16_arg0.rightMidLine:beginAnimation("move_to_start", f16_local0)
	f16_arg0.rightMidLine:setLeftRight(false, false, f16_local3, f16_local3)
	f16_arg0.arrowContainer:beginAnimation("move_to_start", f16_local0)
	f16_arg0.arrowContainer:setZRot(135)
	f16_arg0.arrowContainer:setAlpha(0)
	local f16_local4 = 30
	local f16_local5 = CoD.SpiderbotHud.ChargerIconWidth + CoD.SpiderbotHud.BoltArrowWidth
	local f16_local6 = CoD.SpiderbotHud.QuarterWidth * 1.2
	f16_arg0.chargerLeftContainer:beginAnimation("move_to_start", f16_local0)
	f16_arg0.chargerLeftContainer:setLeftRight(false, false, -f16_local5 / 2 - f16_local6, f16_local5 / 2 - f16_local6)
	f16_arg0.chargerLeftContainer:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
	f16_arg0.chargerLeftContainer:setAlpha(0)
	f16_arg0.chargerRightContainer:beginAnimation("move_to_start", f16_local0)
	f16_arg0.chargerRightContainer:setLeftRight(false, false, -f16_local5 / 2 + f16_local6, f16_local5 / 2 + f16_local6)
	f16_arg0.chargerRightContainer:setTopBottom(false, false, -CoD.SpiderbotHud.ChargerIconHeight / 2, CoD.SpiderbotHud.ChargerIconHeight / 2)
	f16_arg0.chargerRightContainer:setAlpha(0)
	f16_arg0.chargerLeftFill:processEvent({
		name = "change_topBottom",
		scale = 0,
		time = f16_local0
	})
	f16_arg0.chargerRightFill:processEvent({
		name = "change_topBottom",
		scale = 0,
		time = f16_local0
	})
	f16_arg0.leftBoltArrow:processEvent({
		name = "change_topBottom",
		scale = 0,
		time = f16_local0
	})
	f16_arg0.rightBoltArrow:processEvent({
		name = "change_topBottom",
		scale = 0,
		time = f16_local0
	})
	f16_arg0.textOverlayContainer:beginAnimation("move", 0)
	f16_arg0.textOverlayContainer:setAlpha(0)
end
function CoD.SpiderbotHud.BinkSequence(f17_arg0, f17_arg1)
	f17_arg0:moveToBinkStart()
	f17_arg0:addElement(LUI.UITimer.new(500, {
		name = "move_to_default",
		totalTime = 3500
	}, true, f17_arg0))
end
CoD.SpiderbotHud.BigEyeToSmallEyeRatio = 0.6
CoD.SpiderbotHud.EyeScanCircleSize = 270
CoD.SpiderbotHud.BlurShapeWidth = CoD.SpiderbotHud.EyeScanCircleSize
CoD.SpiderbotHud.BlurShapeHeight = CoD.SpiderbotHud.BlurShapeWidth / 2
CoD.SpiderbotHud.SmallEyeSize = CoD.SpiderbotHud.EyeScanCircleSize * CoD.SpiderbotHud.BigEyeToSmallEyeRatio
CoD.SpiderbotHud.CircleBarSize = CoD.SpiderbotHud.SmallEyeSize * 1.3
CoD.SpiderbotHud.RedDotSize = 20
CoD.SpiderbotHud.RedDotSmallSize = 15
function CoD.SpiderbotHud.EyescanEventBegin(f18_arg0, f18_arg1)
	CoD.SpiderbotHud.BlurCircleMaterial = RegisterMaterial("hud_eyescan_blur_circle")
	CoD.SpiderbotHud.BlurShapeMaterial = RegisterMaterial("hud_eyescan_blur_shape")
	CoD.SpiderbotHud.CircleMeterMaterial = RegisterMaterial("hud_eyescan_circle_meter")
	CoD.SpiderbotHud.EyeShapeMaterial = RegisterMaterial("hud_eyescan_retina")
	CoD.SpiderbotHud.EyeScanLinesMaterial = RegisterMaterial("hud_eyescan_lines")
	CoD.SpiderbotHud.HoneyCombMaterial = RegisterMaterial("hud_eyescan_honeycomb")
	CoD.SpiderbotHud.RedDotMaterial = RegisterMaterial("hud_eyescan_red_dot")
	CoD.SpiderbotHud.RedDotSmallMaterial = RegisterMaterial("hud_eyescan_yellow_dot")
	CoD.SpiderbotHud.RotateCircleMaterial = RegisterMaterial("hud_eyescan_rotate_circle")
	local f18_local0 = f18_arg0.hudContainer
	f18_local0.crosshair:setAlpha(0)
	f18_local0.leftSideArrow:setAlpha(0)
	f18_local0.rightSideArrow:setAlpha(0)
	local f18_local1 = -15
	local f18_local2 = -115
	local f18_local3 = CoD.SpiderbotHud.QuarterWidth / 2 + CoD.SpiderbotHud.SmallEyeSize + f18_local2
	local f18_local4 = CoD.SpiderbotHud.QuarterHeight / 4 + f18_local1
	local f18_local5 = LUI.UIElement.new()
	f18_local5:setLeftRight(false, false, f18_local3, CoD.SpiderbotHud.SmallEyeSize + f18_local3)
	f18_local5:setTopBottom(false, false, -CoD.SpiderbotHud.SmallEyeSize - f18_local4, -f18_local4)
	f18_local5.id = f18_local5.id .. ".SmallEyeContainer"
	f18_local0:addElement(f18_local5)
	f18_local5:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	f18_local0.smallEyeContainer = f18_local5
	local f18_local6 = LUI.UIElement.new()
	f18_local6:setLeftRight(false, false, -CoD.SpiderbotHud.EyeScanCircleSize / 2, CoD.SpiderbotHud.EyeScanCircleSize / 2)
	f18_local6:setTopBottom(false, false, -CoD.SpiderbotHud.EyeScanCircleSize / 2, CoD.SpiderbotHud.EyeScanCircleSize / 2)
	f18_local6.id = f18_local6.id .. ".BigCircleContainer"
	f18_local6:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	f18_local0:addElement(f18_local6)
	f18_local0.bigCircleContainer = f18_local6
	local f18_local7 = LUI.UIImage.new()
	f18_local7:setLeftRight(true, true, 0, 0)
	f18_local7:setTopBottom(true, true, 0, 0)
	f18_local7:setImage(CoD.SpiderbotHud.BlurCircleMaterial)
	f18_local7.id = f18_local7.id .. ".BlurCircle"
	f18_local6:addElement(f18_local7)
	local f18_local8 = LUI.UIImage.new()
	f18_local8:setLeftRight(true, true, 0, 0)
	f18_local8:setTopBottom(true, true, 0, 0)
	f18_local8:setImage(CoD.SpiderbotHud.EyeScanLinesMaterial)
	f18_local8.id = f18_local8.id .. ".CircleLines"
	local f18_local9 = LUI.UIImage.new()
	f18_local9:setLeftRight(false, false, -2 * CoD.SpiderbotHud.EyeScanCircleSize / 5, 2 * CoD.SpiderbotHud.EyeScanCircleSize / 5)
	f18_local9:setTopBottom(false, false, -2 * CoD.SpiderbotHud.EyeScanCircleSize / 5, 2 * CoD.SpiderbotHud.EyeScanCircleSize / 5)
	f18_local9:setImage(CoD.SpiderbotHud.HoneyCombMaterial)
	f18_local9:setAlpha(0.4)
	f18_local9.id = f18_local9.id .. ".HoneyComb"
	f18_local6:addElement(f18_local9)
	local f18_local10 = 25
	local f18_local11 = LUI.UIImage.new()
	f18_local11:setLeftRight(true, true, f18_local10, -f18_local10)
	f18_local11:setTopBottom(true, true, f18_local10, -f18_local10)
	f18_local11:setImage(CoD.SpiderbotHud.RotateCircleMaterial)
	f18_local11:setAlpha(0.25)
	f18_local11.id = f18_local11.id .. ".RotateCircle"
	f18_local6:addElement(f18_local11)
	f18_local11:registerAnimationState("rotate_0", {
		zRot = 0
	})
	f18_local11:registerAnimationState("rotate_360", {
		zRot = -360
	})
	f18_local11:registerEventHandler("transition_complete_rotate_0", function (f19_arg0, f19_arg1)
		if not f19_arg1.interrupted then
			f19_arg0:animateToState("rotate_360", 1500)
		end
	end)
	f18_local11:registerEventHandler("transition_complete_rotate_360", function (f20_arg0, f20_arg1)
		if not f20_arg1.interrupted then
			f20_arg0:animateToState("rotate_0")
		end
	end)
	f18_local11:animateToState("rotate_0")
	local f18_local12 = LUI.UIImage.new()
	f18_local12:setLeftRight(false, false, -CoD.SpiderbotHud.BlurShapeWidth / 2, CoD.SpiderbotHud.BlurShapeWidth / 2)
	f18_local12:setTopBottom(true, false, -CoD.SpiderbotHud.BlurShapeHeight / 2, CoD.SpiderbotHud.BlurShapeHeight / 2)
	f18_local12:setImage(CoD.SpiderbotHud.BlurShapeMaterial)
	f18_local12:setAlpha(0.5)
	f18_local12.id = f18_local12.id .. ".ScanBlur"
	f18_local12:registerAnimationState("scan_top", {
		topAnchor = true,
		bottomAnchor = false,
		top = -CoD.SpiderbotHud.BlurShapeHeight / 2,
		bottom = CoD.SpiderbotHud.BlurShapeHeight / 2,
		alpha = 0.2
	})
	f18_local12:registerAnimationState("scan_bottom", {
		topAnchor = false,
		bottomAnchor = true,
		top = -CoD.SpiderbotHud.BlurShapeHeight,
		bottom = 20,
		alpha = 0.2
	})
	f18_local12:registerEventHandler("transition_complete_scan_bottom", function (f21_arg0, f21_arg1)
		if not f21_arg1.interrupted then
			f21_arg0:animateToState("scan_top", 1250)
		end
	end)
	f18_local12:registerEventHandler("blur_scan_update", CoD.SpiderbotHud.BlurScanUpdate)
	f18_local0.scanBlur = f18_local12
	local f18_local13 = LUI.UIImage.new()
	f18_local13:setLeftRight(true, true, 0, 0)
	f18_local13:setTopBottom(true, true, 0, 0)
	f18_local13:setImage(CoD.SpiderbotHud.EyeShapeMaterial)
	f18_local13:setAlpha(0.8)
	f18_local13.id = f18_local13.id .. ".SmallEyeShape"
	f18_local5:addElement(f18_local13)
	f18_local0:registerEventHandler("progress_scan", CoD.SpiderbotHud.ScanProgress)
	f18_local0:registerEventHandler("progress_update", CoD.SpiderbotHud.UpdateScanPercent)
	local f18_local14 = -15
	local f18_local15 = -115
	local f18_local16 = CoD.SpiderbotHud.QuarterWidth / 2 + CoD.SpiderbotHud.SmallEyeSize + f18_local15
	local f18_local17 = CoD.SpiderbotHud.QuarterHeight / 4 + f18_local14
	local f18_local18 = LUI.UIElement.new()
	f18_local18:setLeftRight(false, false, f18_local16 - 25, CoD.SpiderbotHud.SmallEyeSize + f18_local16 + 25)
	f18_local18:setTopBottom(false, false, -CoD.SpiderbotHud.SmallEyeSize - f18_local17 - 25, -f18_local17 + 25)
	f18_local18.id = f18_local18.id .. ".SmallCombContainer"
	f18_local0:addElement(f18_local18)
	f18_local18:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	f18_local0.smallCombContainer = f18_local18
	local f18_local19 = LUI.UIImage.new()
	f18_local19:setLeftRight(true, true, 0, 0)
	f18_local19:setTopBottom(true, true, 0, 0)
	f18_local19:setAlpha(0.4)
	f18_local19:setImage(CoD.SpiderbotHud.HoneyCombMaterial)
	f18_local19.id = f18_local19.id .. ".CombEyeShape"
	f18_local18:addElement(f18_local19)
	f18_local19:registerAnimationState("pulse_scanning_text", {
		alpha = 0.4
	})
	f18_local19:registerAnimationState("pulse_scanning_text_transparent", {
		alpha = 0.2
	})
	f18_local19:registerEventHandler("transition_complete_pulse_scanning_text", function (f22_arg0, f22_arg1)
		if not f22_arg1.interrupted then
			f22_arg0:animateToState("pulse_scanning_text_transparent", 1250)
		end
	end)
	f18_local19:registerEventHandler("transition_complete_pulse_scanning_text_transparent", function (f23_arg0, f23_arg1)
		if not f23_arg1.interrupted then
			f23_arg0:animateToState("pulse_scanning_text", 1250)
		end
	end)
	local f18_local20 = 0
	local f18_local21 = LUI.UIElement.new()
	f18_local21:setLeftRight(false, false, -CoD.SpiderbotHud.CircleBarSize / 2 + f18_local20, CoD.SpiderbotHud.CircleBarSize / 2 + f18_local20)
	f18_local21:setTopBottom(false, false, -CoD.SpiderbotHud.CircleBarSize / 2, CoD.SpiderbotHud.CircleBarSize / 2)
	f18_local21.id = f18_local21.id .. ".CircleBarContainer"
	f18_local5:addElement(f18_local21)
	local f18_local22 = LUI.UIImage.new()
	f18_local22:setLeftRight(true, true, 0, 0)
	f18_local22:setTopBottom(true, true, 0, 0)
	f18_local22:setImage(CoD.SpiderbotHud.CircleMeterMaterial)
	f18_local22:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f18_local22:setAlpha(0.15)
	f18_local22:setShaderVector(0, 0.5, 0, 0, 0)
	f18_local22.id = f18_local22.id .. ".CircleBarEmtpy"
	f18_local21:addElement(f18_local22)
	local f18_local23 = LUI.UIImage.new()
	f18_local23:setLeftRight(true, true, 0, 0)
	f18_local23:setTopBottom(true, true, 0, 0)
	f18_local23:setImage(CoD.SpiderbotHud.CircleMeterMaterial)
	f18_local23:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f18_local23:setAlpha(0.55)
	f18_local23:setXRot(180)
	f18_local23:setShaderVector(0, 0.35, 0, 0, 0)
	f18_local23.id = f18_local23.id .. ".CircleBarFill"
	f18_local21:addElement(f18_local23)
	f18_local0.circleBarFill = f18_local23
	local f18_local24 = LUI.UIText.new()
	local f18_local25 = 2
	f18_local24:setLeftRight(false, false, -CoD.SpiderbotHud.SmallEyeSize / 14, -CoD.SpiderbotHud.SmallEyeSize / 14)
	f18_local24:setTopBottom(false, false, CoD.SpiderbotHud.SmallEyeSize / 2 - f18_local25, CoD.textSize.Condensed * 1.2 + CoD.SpiderbotHud.SmallEyeSize / 2 - f18_local25)
	f18_local24:setFont(CoD.fonts.Condensed)
	f18_local24:setAlignment(LUI.Alignment.Right)
	f18_local24:setRGB(CoD.SpiderbotHud.PercentColor.r, CoD.SpiderbotHud.PercentColor.g, CoD.SpiderbotHud.PercentColor.b)
	f18_local24:setAlpha(CoD.SpiderbotHud.FontAlpha)
	f18_local24.id = f18_local24.id .. ".ScanPercentText"
	f18_local5:addElement(f18_local24)
	f18_local24:setText("0%")
	f18_local0.scanPercentText = f18_local24
	local f18_local26 = LUI.UIText.new()
	f18_local26.scanningTextFont = "Default"
	f18_local26.scanningFont = CoD.fonts[f18_local26.scanningTextFont]
	f18_local26.localizedScanningText = Engine.Localize("MENU_SCANNING_CAPS")
	f18_local26.fontSize = CoD.textSize[f18_local26.scanningTextFont]
	f18_local26.metrics = {}
	f18_local26.metrics.textLeft, f18_local26.metrics.textTop, f18_local26.metrics.textRight, f18_local26.metrics.textBottom = GetTextDimensions(f18_local26.localizedScanningText, f18_local26.scanningFont, f18_local26.fontSize)
	f18_local26:setLeftRight(false, false, -f18_local26.metrics.textRight / 2, -f18_local26.metrics.textRight / 2)
	f18_local26:setTopBottom(false, false, CoD.SpiderbotHud.EyeScanCircleSize / 2 - f18_local26.metrics.textTop / 4, CoD.SpiderbotHud.EyeScanCircleSize / 2 + 3 * f18_local26.metrics.textTop / 4)
	f18_local26:setFont(f18_local26.scanningFont)
	f18_local26:setRGB(CoD.SpiderbotHud.ScanningColor.r, CoD.SpiderbotHud.ScanningColor.g, CoD.SpiderbotHud.ScanningColor.b)
	f18_local26:setAlpha(CoD.SpiderbotHud.FontAlpha)
	f18_local26.id = f18_local26.id .. ".ScanningText"
	f18_local26:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	f18_local5:addElement(f18_local26)
	f18_local26:setText(Engine.Localize("MENU_SCANNING_CAPS"))
	f18_local26:registerAnimationState("pulse_scanning_text", {
		alpha = CoD.SpiderbotHud.FontAlpha
	})
	f18_local26:registerAnimationState("pulse_scanning_text_transparent", {
		alpha = 0.1
	})
	f18_local26:registerEventHandler("transition_complete_pulse_scanning_text", function (f24_arg0, f24_arg1)
		if not f24_arg1.interrupted then
			f24_arg0:animateToState("pulse_scanning_text_transparent", 400)
		end
	end)
	f18_local26:registerEventHandler("transition_complete_pulse_scanning_text_transparent", function (f25_arg0, f25_arg1)
		if not f25_arg1.interrupted then
			f25_arg0:animateToState("pulse_scanning_text", 400)
		end
	end)
	f18_local0.scanningText = f18_local26
	local f18_local27 = LUI.UIText.new()
	f18_local27.matchingTextFont = "Default"
	f18_local27.matchingFont = CoD.fonts[f18_local27.matchingTextFont]
	f18_local27.fontSize = CoD.textSize[f18_local27.matchingTextFont]
	f18_local27.localizedMatchingText = Engine.Localize("MENU_MATCHING_CAPS")
	f18_local27.metrics = {}
	f18_local27.metrics.textLeft, f18_local27.metrics.textTop, f18_local27.metrics.textRight, f18_local27.metrics.textBottom = GetTextDimensions("0/5" .. f18_local27.localizedMatchingText, f18_local27.matchingFont, f18_local27.fontSize)
	f18_local27:setLeftRight(false, false, -2 * f18_local27.metrics.textRight / 3, 0)
	f18_local27:setTopBottom(false, false, CoD.SpiderbotHud.EyeScanCircleSize / 2 + 2 * f18_local27.metrics.textTop / 3, CoD.SpiderbotHud.EyeScanCircleSize / 2 + 5 * f18_local27.metrics.textTop / 3)
	f18_local27:setFont(CoD.fonts.Default)
	f18_local27:setRGB(CoD.SpiderbotHud.ScanningColor.r, CoD.SpiderbotHud.ScanningColor.g, CoD.SpiderbotHud.ScanningColor.b)
	f18_local27:setAlpha(CoD.SpiderbotHud.FontAlpha)
	f18_local27.id = f18_local27.id .. ".MatchingText"
	f18_local5:addElement(f18_local27)
	f18_local27:registerEventHandler("matching_text", CoD.SpiderbotHud.MatchingText)
	f18_local27:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	f18_local27:setText("0/5 " .. f18_local27.localizedMatchingText)
	f18_local0.matchingText = f18_local27
	CoD.SpiderbotHud.AddRedDots(f18_local6, f18_local5, 1, -60, -40)
	CoD.SpiderbotHud.AddLines(f18_local6, 1, 70, -100, 403, 17)
	CoD.SpiderbotHud.AddRedDots(f18_local6, f18_local5, 2, -40, 25)
	CoD.SpiderbotHud.AddLines(f18_local6, 2, 85, -43, 406, 19)
	CoD.SpiderbotHud.AddRedDots(f18_local6, f18_local5, 3, 30, 55)
	CoD.SpiderbotHud.AddLines(f18_local6, 3, 150, -16, 395, 21)
	CoD.SpiderbotHud.AddRedDots(f18_local6, f18_local5, 4, 70, 10)
	CoD.SpiderbotHud.AddLines(f18_local6, 4, 193, -55, 380, 20)
	CoD.SpiderbotHud.AddRedDots(f18_local6, f18_local5, 5, 20, -80)
	CoD.SpiderbotHud.AddLines(f18_local6, 5, 146, -135, 383, 16)
	f18_local0.bar1 = CoD.SpiderbotHud.AddEyeScanBars(f18_local0, 1, 0.5, 0.85, -5, -3, 0, -90)
	f18_local0.bar2 = CoD.SpiderbotHud.AddEyeScanBars(f18_local0, 2, 0.5, 0.85, 0, 2, 0, -90)
	f18_local0.bar3 = CoD.SpiderbotHud.AddEyeScanBars(f18_local0, 3, -0.85, -0.5, -5, -3, 90, 0)
	f18_local0.bar4 = CoD.SpiderbotHud.AddEyeScanBars(f18_local0, 4, -0.85, -0.5, 0, 2, 90, 0)
	f18_local0.signalBar1 = CoD.SpiderbotHud.AddSignalBar(f18_local0, 1, 0, 1)
	f18_local0.signalBar2 = CoD.SpiderbotHud.AddSignalBar(f18_local0, 2, 7, 0.7)
	f18_local0.signalBar3 = CoD.SpiderbotHud.AddSignalBar(f18_local0, 3, 14, 0.4)
	f18_local0:processEvent({
		name = "progress_scan"
	})
end
function CoD.SpiderbotHud.ScanNumbers(f26_arg0, f26_arg1)
	f26_arg0.testTime = f26_arg0.testTime + f26_arg1.timeElapsed
	local f26_local0 = f26_arg0.testTime / CoD.SpiderbotHud.TextScanDuration
	if f26_local0 > 1 then
		f26_arg1.timer:close()
		f26_local0 = 1
	end
	local f26_local1 = 12345.679 * f26_local0
	f26_arg0:setText(f26_local1)
end
function CoD.SpiderbotHud.AddSignalBar(f27_arg0, f27_arg1, f27_arg2, f27_arg3)
	local f27_local0 = CoD.SpiderbotHud.MidLineWidth / 2 - 40
	local f27_local1 = -25
	local f27_local2 = LUI.UIImage.new()
	f27_local2:setLeftRight(true, false, f27_local0 + f27_arg2, f27_local0 + f27_arg2 + 4)
	f27_local2:setTopBottom(false, false, f27_local1 * f27_arg3, f27_local1 + 20)
	f27_local2:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f27_local2:setAlpha(0.5)
	f27_arg0:addElement(f27_local2)
	f27_local2.id = f27_local2.id .. ".SignalBar_" .. f27_arg1
	f27_local2:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	return f27_local2
end
function CoD.SpiderbotHud.AddEyeScanBars(f28_arg0, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5, f28_arg6, f28_arg7)
	local f28_local0 = 20
	local f28_local1 = LUI.UIImage.new()
	f28_local1:setLeftRight(false, false, (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg2, (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg3)
	f28_local1:setTopBottom(false, false, 2 * f28_arg4, 2 * f28_arg5)
	f28_local1:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f28_local1:setAlpha(0.5)
	f28_arg0:addElement(f28_local1)
	f28_local1.id = f28_local1.id .. ".Bar_" .. f28_arg1
	f28_local1:registerAnimationState("bar_short", {
		leftAnchor = false,
		rightAnchor = false,
		left = (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg2,
		right = (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg3
	})
	f28_local1:registerAnimationState("bar_wide", {
		leftAnchor = false,
		rightAnchor = false,
		left = (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg2 + f28_arg6,
		right = (CoD.SpiderbotHud.EyeScanCircleSize + f28_local0) * f28_arg3 + f28_arg7
	})
	f28_local1:registerAnimationState("bar_hide", {
		alpha = 0
	})
	f28_local1:registerEventHandler("transition_complete_bar_short", CoD.SpiderbotHud.BarShort)
	f28_local1:registerEventHandler("transition_complete_bar_wide", CoD.SpiderbotHud.BarWide)
	f28_local1:registerEventHandler("hide_scan_elem", CoD.SpiderbotHud.HudContainer_HideAnim)
	return f28_local1
end
function CoD.SpiderbotHud.BarShort(f29_arg0, f29_arg1)
	if not f29_arg1.interrupted then
		local f29_local0 = math.random(3, 7) * 250
		f29_arg0:animateToState("bar_wide", f29_local0)
	end
end
function CoD.SpiderbotHud.BarWide(f30_arg0, f30_arg1)
	if not f30_arg1.interrupted then
		local f30_local0 = math.random(3, 7) * 100
		f30_arg0:animateToState("bar_short", f30_local0)
	end
end
function CoD.SpiderbotHud.AddRedDots(f31_arg0, f31_arg1, f31_arg2, f31_arg3, f31_arg4)
	local f31_local0 = LUI.UIImage.new()
	f31_local0:setLeftRight(false, false, -CoD.SpiderbotHud.RedDotSize / 2 + f31_arg3, CoD.SpiderbotHud.RedDotSize / 2 + f31_arg3)
	f31_local0:setTopBottom(false, false, -CoD.SpiderbotHud.RedDotSize / 2 + f31_arg4, CoD.SpiderbotHud.RedDotSize / 2 + f31_arg4)
	f31_local0:setImage(CoD.SpiderbotHud.RedDotMaterial)
	f31_local0:setAlpha(0)
	f31_local0.id = f31_local0.id .. ".RedDot_" .. f31_arg2
	f31_arg0:addElement(f31_local0)
	f31_local0:registerAnimationState("show_dot" .. f31_arg2, {
		alpha = 1
	})
	local f31_local1 = 0.75
	local f31_local2 = LUI.UIImage.new()
	f31_local2:setLeftRight(false, false, -CoD.SpiderbotHud.RedDotSmallSize / 2 + f31_arg3 * f31_local1, CoD.SpiderbotHud.RedDotSmallSize / 2 + f31_arg3 * f31_local1)
	f31_local2:setTopBottom(false, false, -CoD.SpiderbotHud.RedDotSmallSize / 2 + f31_arg4 * f31_local1, CoD.SpiderbotHud.RedDotSmallSize / 2 + f31_arg4 * f31_local1)
	f31_local2:setImage(CoD.SpiderbotHud.RedDotSmallMaterial)
	f31_local2:setAlpha(0)
	f31_local2.id = f31_local2.id .. ".RedDotSmall_" .. f31_arg2
	f31_arg1:addElement(f31_local2)
	f31_local2:registerAnimationState("show_dotSmall" .. f31_arg2, {
		alpha = 0.3
	})
end
function CoD.SpiderbotHud.AddLines(f32_arg0, f32_arg1, f32_arg2, f32_arg3, f32_arg4, f32_arg5)
	local f32_local0 = LUI.UIImage.new()
	f32_local0:setLeftRight(true, false, f32_arg2, f32_arg2 + f32_arg4)
	f32_local0:setTopBottom(false, false, f32_arg3, f32_arg3 + 1)
	f32_local0:setRGB(CoD.SpiderbotHud.BaseColor.r, CoD.SpiderbotHud.BaseColor.g, CoD.SpiderbotHud.BaseColor.b)
	f32_local0:setAlpha(0)
	f32_local0:setZRot(f32_arg5)
	f32_local0.id = f32_local0.id .. ".Line_" .. f32_arg1
	f32_arg0:addElement(f32_local0)
	f32_local0:registerAnimationState("show_dotLine" .. f32_arg1, {
		alpha = 0.6
	})
end
function CoD.SpiderbotHud.BlurScanUpdate(f33_arg0, f33_arg1)
	if f33_arg0.scanCount >= 1 then
		f33_arg1.timer:close()
		f33_arg0:registerAnimationState("fade_scan", {
			topAnchor = false,
			bottomAnchor = false,
			top = 0,
			bottom = 0,
			alpha = 0
		})
		f33_arg0:animateToState("fade_scan")
	else
		f33_arg0.scanCount = f33_arg0.scanCount + 1
		f33_arg0:animateToState("scan_bottom", 1250)
	end
end
local function f0_local1__C_h_a_n_q_h(f34_arg0, f34_arg1)
	local f34_local0 = math.ceil(f34_arg1.interval / 3)
	f34_arg0:addElement(LUI.UITimer.new(f34_arg1.delayTime, {
		name = "animate",
		animationStateName = "show_dot" .. f34_arg1.number,
		duration = 0
	}, true, f34_arg0))
	f34_arg0:addElement(LUI.UITimer.new(f34_arg1.delayTime + f34_local0, {
		name = "animate",
		animationStateName = "show_dotLine" .. f34_arg1.number,
		duration = f34_local0
	}, true, f34_arg0))
	f34_arg0:addElement(LUI.UITimer.new(f34_arg1.delayTime + f34_local0, {
		name = "animate",
		animationStateName = "show_dotSmall" .. f34_arg1.number,
		duration = 0
	}, true, f34_arg0))
	f34_arg0:addElement(LUI.UITimer.new(f34_arg1.delayTime + f34_local0, {
		name = "matching_text",
		text = string.format("%i/5 %s", f34_arg1.number, Engine.Localize("MENU_MATCHING_CAPS"))
	}, true, f34_arg0.matchingText))
end
function CoD.SpiderbotHud.ScanProgress(f35_arg0, f35_arg1)
	f35_arg0.scanTime = {}
	f35_arg0.scanTime.totalTime = 4250
	f35_arg0.scanTime.minimum = 400
	f35_arg0.scanTime.maximum = 1000
	f35_arg0.scanTime.updateInterval = 33
	f35_arg0.currentPercentage = 0
	f35_arg0:addElement(LUI.UITimer.new(f35_arg0.scanTime.updateInterval, "progress_update", false, f35_arg0))
	f35_arg0.scanBlur.scanCount = 0
	f35_arg0.scanBlur:animateToState("scan_bottom", 1250)
	f35_arg0.scanBlur:addElement(LUI.UITimer.new(2500, "blur_scan_update", false, f35_arg0.scanBlur))
	f35_arg0.scanTime.dot = {}
	f35_arg0.scanTime.dot.dots = 5
	local f35_local0 = f35_arg0.scanTime.totalTime - f35_arg0.scanTime.minimum * f35_arg0.scanTime.dot.dots
	for f35_local4 = 1, f35_arg0.scanTime.dot.dots - 1 do
		f35_arg0.scanTime.dot[f35_local4] = {}
		f35_arg0.scanTime.dot[f35_local4].time = math.random(0, math.min(f35_arg0.scanTime.maximum, f35_local0))
		f35_local0 = f35_local0 - f35_arg0.scanTime.dot[f35_local4].time
		f35_arg0.scanTime.dot[f35_local4].time = f35_arg0.scanTime.dot[f35_local4].time + f35_arg0.scanTime.minimum
	end
	f35_arg0.scanTime.dot[5] = {}
	f35_arg0.scanTime.dot[5].time = f35_arg0.scanTime.minimum + f35_local0
	local f35_local1 = 0
	for f35_local5 = 1, 5 do
		f35_local1 = f35_local1 + f35_arg0.scanTime.dot[f35_local5].time
		f0_local1__C_h_a_n_q_h(f35_arg0, {
			delayTime = f35_local1,
			interval = f35_arg0.scanTime.dot[f35_local5].time,
			number = f35_local5
		})
	end
	f35_arg0:dispatchEventToChildren({
		name = "animate",
		animationStateName = "bar_wide"
	})
	f35_arg0:dispatchEventToChildren({
		name = "animate",
		animationStateName = "pulse_scanning_text"
	})
end
function CoD.SpiderbotHud.UpdateScanPercent(f36_arg0, f36_arg1)
	if f36_arg0.scanPercentText and f36_arg0.circleBarFill and f36_arg0.scanBlur then
		if f36_arg0.currentPercentage >= 100 then
			f36_arg1.timer:close()
			f36_arg0.scanPercentText:setText("100%")
			f36_arg0.circleBarFill:beginAnimation("progress")
			f36_arg0.circleBarFill:setShaderVector(0, 0.5, 0, 0, 0)
			f36_arg0:dispatchEventToChildren({
				name = "animate",
				animationStateName = "bar_hide",
				duration = 250
			})
		else
			if f36_arg0.scanTime.currentTime == nil then
				f36_arg0.scanTime.currentTime = 0
				f36_arg0.scanTime.endtime = f36_arg0.scanTime.totalTime * 1.2
				f36_arg0.scanTime.intervals = table.getn(f36_arg0.scanTime.dot)
				f36_arg0.scanTime.interval = 1
				f36_arg0.scanTime.intervalPercentage = 100 / f36_arg0.scanTime.intervals
				f36_arg0.scanTime.intervalGrowthRate = f36_arg0.scanTime.intervalPercentage / f36_arg0.scanTime.dot[f36_arg0.scanTime.interval].time * f36_arg0.scanTime.updateInterval
			end
			f36_arg0.scanTime.currentTime = f36_arg0.scanTime.currentTime + f36_arg0.scanTime.updateInterval
			f36_arg0.scanPercentText:setText(math.ceil(f36_arg0.currentPercentage) .. "%")
			f36_arg0.circleBarFill:beginAnimation("progress")
			f36_arg0.circleBarFill:setShaderVector(0, f36_arg0.currentPercentage * 0.005, 0, 0, 0)
			if f36_arg0.currentPercentage >= f36_arg0.scanTime.intervalPercentage * f36_arg0.scanTime.interval then
				f36_arg0.scanTime.interval = f36_arg0.scanTime.interval + 1
				f36_arg0.scanTime.intervalGrowthRate = f36_arg0.scanTime.intervalPercentage / f36_arg0.scanTime.dot[f36_arg0.scanTime.interval].time * f36_arg0.scanTime.updateInterval
			end
			f36_arg0.currentPercentage = f36_arg0.currentPercentage + f36_arg0.scanTime.intervalGrowthRate
		end
	end
end
function CoD.SpiderbotHud.MatchingText(f37_arg0, f37_arg1)
	if not f37_arg1.text then
		f37_arg0:animateToState("default")
		f37_arg0:setText("")
		return
	end
	f37_arg0:setText(f37_arg1.text)
end
function CoD.SpiderbotHud.EyescanEventEnd(f38_arg0, f38_arg1)
	f38_arg0.hudContainer:dispatchEventToChildren({
		name = "show_elem"
	})
	f38_arg0.hudContainer:dispatchEventToChildren({
		name = "hide_scan_elem"
	})
end
function CoD.SpiderbotHud.HudContainer_HideAnim(f39_arg0, f39_arg1)
	f39_arg0:setAlpha(0)
end
function CoD.SpiderbotHud.HudContainer_ShowAnim(f40_arg0, f40_arg1)
	f40_arg0:setAlpha(1)
end
function CoD.SpiderbotHud.UpdateVisibility(f41_arg0, f41_arg1)
	local f41_local0 = f41_arg1.controller
	if UIExpression.IsVisibilityBitSet(f41_local0, CoD.BIT_HUD_VISIBLE) == 1 and UIExpression.IsVisibilityBitSet(f41_local0, CoD.BIT_UI_ACTIVE) == 0 then
		if f41_arg0.visible ~= true then
			f41_arg0:setAlpha(1)
			f41_arg0.visible = true
		end
	elseif f41_arg0.visible == true then
		f41_arg0:setAlpha(0)
		f41_arg0.visible = nil
	end
	f41_arg0:dispatchEventToChildren(f41_arg1)
end
