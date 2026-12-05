require("T6.CoDBase")
CoD.MusicTrackInfo = {}
function CoD.MusicTrackInfo.new()
	local f1_local0 = LUI.UIElement.new({
		left = -CoD.SDSafeWidth / 2 + 64,
		right = CoD.SDSafeWidth / 2,
		top = -CoD.SDSafeHeight / 2 + 22,
		bottom = -CoD.SDSafeHeight / 2 + 20 + 22,
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		alpha = 0
	})
	f1_local0:registerAnimationState("visible", {
		alpha = 0.5
	})
	f1_local0:registerAnimationState("hidden", {
		alpha = 0
	})
	f1_local0:registerEventHandler("show_track_info", CoD.MusicTrackInfo.ShowTrackInfo)
	f1_local0:registerEventHandler("hide_track_info", CoD.MusicTrackInfo.HideTrackInfo)
	f1_local0.background = LUI.UIImage.new({
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		red = 0,
		green = 0,
		blue = 0,
		alpha = 1,
		material = RegisterMaterial("white")
	})
	f1_local0:addElement(f1_local0.background)
	f1_local0.musicTrackInfo = LUI.UIText.new({
		left = 36,
		right = 0,
		top = 2,
		bottom = -2,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0.8,
		font = CoD.fonts.SmallItalic,
		alignment = LUI.Alignment.Left
	})
	f1_local0:addElement(f1_local0.musicTrackInfo)
	return f1_local0
end
function CoD.MusicTrackInfo.ShowTrackInfo(f2_arg0, f2_arg1)
	local f2_local0 = Engine.GetIString(f2_arg1.data[1], "CS_LOCALIZED_STRINGS")
	f2_arg0.musicTrackInfo:setText(f2_local0)
	f2_arg0:animateToState("visible", 200)
end
function CoD.MusicTrackInfo.HideTrackInfo(f3_arg0, f3_arg1)
	f3_arg0:animateToState("hidden", 200)
end
