require("T6.KeyboardButton")
require("T6.CodMenu")
CoD.Keyboard = {}
CoD.Keyboard.Qwerty = {
	{
		{
			"q",
			"Q",
			"1",
			"[",
			up = " ",
			down = "a"
		},
		{
			"w",
			"W",
			"2",
			"]"
		},
		{
			"e",
			"E",
			"3",
			"{"
		},
		{
			"r",
			"R",
			"4",
			"}"
		},
		{
			"t",
			"T",
			"5",
			"#"
		},
		{
			"y",
			"Y",
			"6",
			"%",
			down = "g"
		},
		{
			"u",
			"U",
			"7",
			"^"
		},
		{
			"i",
			"I",
			"8",
			"*"
		},
		{
			"o",
			"O",
			"9",
			"+"
		},
		{
			"p",
			"P",
			"0",
			"="
		}
	},
	{
		{
			"a",
			"A",
			"-",
			"_",
			up = "q",
			down = "z",
			spacer = {
				tv = 38,
				drc = 60
			}
		},
		{
			"s",
			"S",
			"/",
			"\\"
		},
		{
			"d",
			"D",
			":",
			"|"
		},
		{
			"f",
			"F",
			";",
			"~"
		},
		{
			"g",
			"G",
			"(",
			"<"
		},
		{
			"h",
			"H",
			")",
			">",
			down = "b",
			up = "u"
		},
		{
			"j",
			"J",
			"$",
			")",
			"INV"
		},
		{
			"k",
			"K",
			"&",
			"INV"
		},
		{
			"l",
			"L",
			"@",
			"INV"
		}
	},
	{
		{
			"ABC",
			"abc",
			"#+=",
			"123",
			width = {
				drc = 5,
				tv = 15
			},
			down = " ",
			up = "a",
			action = "shift"
		},
		{
			"z",
			"Z",
			".",
			"."
		},
		{
			"x",
			"X",
			",",
			","
		},
		{
			"c",
			"C",
			"?",
			"?"
		},
		{
			"v",
			"V",
			"!",
			"!"
		},
		{
			"b",
			"B",
			"\"",
			"\""
		},
		{
			"n",
			"N",
			"'",
			"'",
			up = "j"
		},
		{
			"m",
			"M",
			"_",
			"_"
		},
		{
			"Back",
			down = "space",
			action = "delete",
			width = {
				tv = 20,
				drc = 20
			}
		}
	},
	{
		{
			"123",
			"Abc",
			width = {
				tv = 27,
				drc = 27
			},
			up = "ABC",
			down = "q",
			spacer = {
				tv = 45,
				drc = 60
			},
			action = "123"
		},
		{
			" ",
			width = {
				drc = 700,
				tv = 400
			},
			up = "b",
			down = "6",
			value = " "
		},
		{
			"Enter",
			up = "Back",
			down = "p",
			width = {
				tv = 47,
				drc = 47
			},
			action = "enter"
		}
	}
}
CoD.Keyboard.Layouts = {
	qwerty = CoD.Keyboard.Qwerty
}
CoD.Keyboard.ActiveLayout = "qwerty"
CoD.Keyboard.ButtonSize = {
	drc = {
		width = 120,
		height = 110,
		textHeight = 2.5 * CoD.textSize.Condensed
	},
	tv = {
		width = 77,
		height = 70,
		textHeight = 1.5 * CoD.textSize.Condensed
	}
}
function CoD.Keyboard.BlinkCursor(f1_arg0, f1_arg1)
	if f1_arg0.cursor == "|" then
		f1_arg0.cursor = " "
	else
		f1_arg0.cursor = "|"
	end
	f1_arg0.textDisplay:setText(f1_arg0.text .. f1_arg0.cursor)
end
function CoD.Keyboard.Back(f2_arg0, f2_arg1)
	f2_arg0:goBack(f2_arg1.controller)
end
function CoD.Keyboard.ToggleNumbersAndSymbols(f3_arg0, f3_arg1)
	local f3_local0 = f3_arg0.numberKey
	local f3_local1 = f3_arg0.shiftKey
	local f3_local2 = (1 + f3_local0.showIndex) % 2
	f3_local0:indexLabel(f3_local2)
	local f3_local3
	if f3_local2 == 1 then
		f3_local3 = 2
		f3_local1:indexLabel(2)
	else
		f3_local3 = 0
		f3_local1:indexLabel(0)
	end
	for f3_local7, f3_local8 in ipairs(f3_arg0.keys) do
		f3_local8:indexLabel(f3_local3)
	end
end
function CoD.Keyboard.ShiftKeyPressed(f4_arg0, f4_arg1)
	local f4_local0 = f4_arg0.shiftKey
	if f4_local0.showIndex == 2 then
		f4_local0:indexLabel(3)
		for f4_local4, f4_local5 in ipairs(f4_arg0.keys) do
			f4_local5:indexLabel(3)
		end
	elseif f4_local0.showIndex == 3 then
		f4_local0:indexLabel(2)
		for f4_local4, f4_local5 in ipairs(f4_arg0.keys) do
			f4_local5:indexLabel(2)
		end
	else
		f4_local0:indexLabel((1 + f4_local0.showIndex) % 2)
		for f4_local4, f4_local5 in ipairs(f4_arg0.keys) do
			f4_local5:indexLabel((1 + f4_local5.showIndex) % 2)
		end
	end
end
function CoD.Keyboard.DeleteKeyPressed(f5_arg0, f5_arg1)
	f5_arg0.text = string.sub(f5_arg0.text, 1, -2)
	f5_arg0.textDisplay:setText(f5_arg0.text .. f5_arg0.cursor)
	f5_arg1.button.background:animateToState("pressed", 0)
end
function CoD.Keyboard.GenericKeyPressed(f6_arg0, f6_arg1)
	local f6_local0 = f6_arg1.button
	local f6_local1 = f6_local0.def[1 + f6_local0.showIndex]
	if f6_local1 == nil then
		f6_local1 = f6_local0.def[1]
	end
	local f6_local2
	if f6_local1 == " " then
		f6_local2 = " "
	else
		f6_local2 = f6_local1
	end
	local f6_local3 = f6_arg0.text .. f6_local2
	f6_arg0.text = f6_local3
	f6_arg0.textDisplay:setText(f6_local3 .. f6_arg0.cursor)
	f6_local0.background:animateToState("pressed", 0)
end
function CoD.Keyboard.EnterKeyPressed(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg0.finishedEvent
	if f7_local0 ~= nil then
		if f7_local0.dvar ~= nil then
			Engine.SetDvar(f7_local0.dvar, f7_arg0.text)
		end
		f7_local0.recipient:processEvent({
			name = f7_local0.name,
			input = f7_arg0.text
		})
	end
	f7_arg1.button.background:animateToState("pressed", 0)
	print("CoD.Keyboard.EnterKeyPressed:  goBack")
	f7_arg0:goBack(f7_arg1.controller)
end
function CoD.Keyboard.ShowOnDrc(f8_arg0)
	f8_arg0:setUI3DWindow(6)
end
function CoD.Keyboard.ShowOnTv(f9_arg0)
	f9_arg0:addBackButton()
end
function CoD.Keyboard.SetText(f10_arg0, f10_arg1)
	f10_arg0.text = f10_arg1
	f10_arg0.textDisplay:setText(f10_arg1 .. f10_arg0.cursor)
end
function CoD.Keyboard.SetFinishedEvent(f11_arg0, f11_arg1)
	f11_arg0.finishedEvent = f11_arg1
end
function CoD.Keyboard.Create(f12_arg0, f12_arg1, f12_arg2)
	local f12_local0 = CoD.Menu.Width
	local f12_local1 = CoD.Menu.Height
	local f12_local2 = CoD.Menu.NewFromState(f12_arg0, f12_arg1)
	f12_local2.showOnDrc = CoD.Keyboard.ShowOnDrc
	f12_local2.showOnTv = CoD.Keyboard.ShowOnTv
	f12_local2.setText = CoD.Keyboard.SetText
	f12_local2.setFinishedEvent = CoD.Keyboard.SetFinishedEvent
	f12_local2.blinkCursor = CoD.Keyboard.BlinkCursor
	f12_local2.cursor = "|"
	local f12_local3 = LUI.UITimer.new(900, {
		name = "blink_cursor"
	}, false, f12_local2)
	f12_local2:addElement(f12_local3)
	f12_local2:registerEventHandler("key_pressed", CoD.Keyboard.GenericKeyPressed)
	f12_local2:registerEventHandler("enter", CoD.Keyboard.EnterKeyPressed)
	f12_local2:registerEventHandler("delete", CoD.Keyboard.DeleteKeyPressed)
	f12_local2:registerEventHandler("shift", CoD.Keyboard.ShiftKeyPressed)
	f12_local2:registerEventHandler("123", CoD.Keyboard.ToggleNumbersAndSymbols)
	f12_local2:registerEventHandler("blink_cursor", CoD.Keyboard.BlinkCursor)
	f12_local2.width = f12_local0
	f12_local2.height = f12_local1
	f12_local2:makeFocusable()
	local f12_local4 = {}
	f12_local2.keys = f12_local4
	f12_local2.genericKeyPressed = CoD.Keyboard.GenericKeyPressed
	f12_local2.deleteKeyPressed = CoD.Keyboard.DeleteKeyPressed
	f12_local2.text = ""
	f12_local2:registerEventHandler("button_prompt_back", CoD.Keyboard.Back)
	f12_local2:addElement(LUI.UIButtonRepeater.new("up", {
		name = "gamepad_button",
		button = "up",
		down = true
	}))
	f12_local2:addElement(LUI.UIButtonRepeater.new("down", {
		name = "gamepad_button",
		button = "down",
		down = true
	}))
	f12_local2:addElement(LUI.UIButtonRepeater.new("right", {
		name = "gamepad_button",
		button = "right",
		down = true
	}))
	f12_local2:addElement(LUI.UIButtonRepeater.new("left", {
		name = "gamepad_button",
		button = "left",
		down = true
	}))
	local f12_local5 = {
		tv = 25,
		drc = -300
	}
	local f12_local6 = {
		drc = 100,
		tv = 50
	}
	local f12_local7 = {
		leftAnchor = true,
		rightAnchor = false,
		left = 100,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f12_local5[f12_arg2],
		bottom = f12_local5[f12_arg2] + f12_local6[f12_arg2],
		font = CoD.fonts.Condensed
	}
	f12_local2.textDisplay = LUI.UITightText.new(f12_local7)
	f12_local2:addElement(f12_local2.textDisplay)
	local f12_local8 = LUI.UIVerticalList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = -20,
		bottom = 0
	})
	f12_local2:addElement(f12_local8)
	f12_local8:makeFocusable()
	local f12_local9 = true
	local f12_local10 = 0
	local f12_local11 = CoD.Keyboard.ButtonSize[f12_arg2]
	local f12_local12 = f12_local11.width
	local f12_local13 = f12_local11.height
	local f12_local14 = CoD.Keyboard.Layouts[CoD.Keyboard.ActiveLayout]
	for f12_local18, f12_local19 in pairs(f12_local14) do
		local f12_local20 = LUI.UIHorizontalList.new({
			left = CoD.CoD9Button.Height,
			top = CoD.CoD9Button.Height,
			right = 0,
			bottom = f12_local13 + 28,
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false,
			spacing = 1
		})
		f12_local8:addElement(f12_local20)
		f12_local20:makeFocusable()
		for f12_local24, f12_local25 in pairs(f12_local19) do
			local f12_local26 = {
				leftAnchor = false,
				rightAnchor = false,
				left = 0,
				right = f12_local12,
				topAnchor = true,
				bottomAnchor = false,
				top = 0,
				bottom = f12_local13
			}
			local f12_local27 = f12_local25.spacer
			if f12_local27 ~= nil then
				f12_local20:addSpacer(f12_local27[f12_arg2])
			end
			local f12_local28 = f12_local25.action
			if f12_local28 == nil then
				f12_local28 = "key_pressed"
			end
			local f12_local29 = CoD.KeyboardButton.new(f12_local25, f12_local26, f12_local2, f12_local28, f12_arg2, f12_local11.textHeight)
			f12_local20:addElement(f12_local29)
			f12_local25.button = f12_local29
			if f12_local9 then
				f12_local9 = false
				f12_local29:processEvent({
					name = "gain_focus"
				})
			end
			local f12_local30 = f12_local25[1]
			if f12_local30 == "ABC" then
				f12_local2.shiftKey = f12_local29
			elseif f12_local30 == "123" then
				f12_local2.numberKey = f12_local29
			elseif f12_local28 == "key_pressed" then
				f12_local10 = f12_local10 + 1
				f12_local4[f12_local10] = f12_local29
			end
		end
	end
	local f12_local15 = table.getn(f12_local14)
	for f12_local19 = 1, f12_local15 do
		local f12_local20 = f12_local14[f12_local19]
		local f12_local21 = table.getn(f12_local20)
		local f12_local22 = f12_local14[1 + f12_local19 % f12_local15]
		local f12_local23 = f12_local14[1 + (f12_local19 + f12_local15 - 2) % f12_local15]
		local f12_local24
		local f12_local25
		for f12_local29 = 1, f12_local21 do
			local f12_local30 = f12_local20[f12_local29]
			if f12_local30.up ~= nil then
				f12_local24 = 1
				while f12_local24 <= table.getn(f12_local23) do
					if f12_local23[f12_local24][1] == f12_local30.up then
						break
					end
					f12_local24 = f12_local24 + 1
				end
			else
				f12_local24 = f12_local24 + 1
			end
			if f12_local30.down ~= nil then
				f12_local25 = 1
				while f12_local25 <= table.getn(f12_local22) do
					if f12_local22[f12_local25][1] == f12_local30.down then
						break
					end
					f12_local25 = f12_local25 + 1
				end
			else
				f12_local25 = f12_local25 + 1
			end
			f12_local24 = math.min(table.getn(f12_local23), f12_local24)
			f12_local25 = math.min(table.getn(f12_local22), f12_local25)
			local f12_local31 = f12_local30.button.navigation
			f12_local31.up = f12_local23[f12_local24].button
			f12_local31.down = f12_local22[f12_local25].button
		end
	end
	return f12_local2
end
LUI.createMenu.KeyboardMenuDrc = function ()
	local f13_local0 = CoD.Menu.Width
	local f13_local1 = CoD.Menu.Height
	local f13_local2 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = -40,
		bottom = 0
	}
	local f13_local3 = CoD.Keyboard.Create("KeyboardMenuDrc", f13_local2, "drc")
	f13_local3:setPreviousMenu("MainMenu")
	f13_local3:setUI3DWindow(6)
	return f13_local3
end
LUI.createMenu.KeyboardMenuTv = function ()
	local f14_local0 = CoD.Menu.Width
	local f14_local1 = CoD.Menu.Height
	local f14_local2 = {
		leftAnchor = false,
		rightAnchor = false,
		left = -f14_local0 / 2,
		right = f14_local0 / 2,
		topAnchor = false,
		bottomAnchor = false,
		top = -f14_local1 / 2,
		bottom = f14_local1 / 2
	}
	local f14_local3 = CoD.Keyboard.Create("KeyboardMenuTv", f14_local2, "tv")
	f14_local3:addBackButton()
	return f14_local3
end
