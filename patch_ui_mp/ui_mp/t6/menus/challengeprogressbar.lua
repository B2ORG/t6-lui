CoD.ChallengeProgressBar = {}
CoD.ChallengeProgressBar.FontName = "Default"
CoD.ChallengeProgressBar.Font = CoD.fonts[CoD.ChallengeProgressBar.FontName]
CoD.ChallengeProgressBar.FontHeight = CoD.textSize[CoD.ChallengeProgressBar.FontName]
CoD.ChallengeProgressBar.FontAlpha = 0.4
CoD.ChallengeProgressBar.FillInset = 2
function CoD.ChallengeProgressBar.new(f1_arg0, f1_arg1)
	local f1_local0 = LUI.UIElement.new(f1_arg0)
	f1_local0.width = f1_arg1
	f1_local0.update = CoD.ChallengeProgressBar.Update
	local f1_local1 = LUI.UIText.new()
	f1_local1:setLeftRight(true, true, 0, 0)
	f1_local1:setTopBottom(true, false, 0, CoD.ChallengeProgressBar.FontHeight)
	f1_local1:setAlpha(CoD.ChallengeProgressBar.FontAlpha)
	f1_local1:setAlignment(LUI.Alignment.Left)
	f1_local1:setFont(CoD.ChallengeProgressBar.Font)
	f1_local1:setText(Engine.Localize("MPUI_PROGRESS"))
	f1_local0:addElement(f1_local1)
	local f1_local2 = CoD.ChallengeProgressBar.FontHeight + 2
	f1_local0.barContainer = LUI.UIElement.new()
	f1_local0.barContainer:setLeftRight(true, true, 0, 0)
	f1_local0.barContainer:setTopBottom(true, false, f1_local2, f1_local2 + CoD.ChallengeProgressBar.FontHeight)
	f1_local0:addElement(f1_local0.barContainer)
	local f1_local3 = LUI.UIImage.new()
	f1_local3:setLeftRight(true, true, 1, -1)
	f1_local3:setTopBottom(true, true, 1, -1)
	f1_local3:setRGB(0, 0, 0)
	f1_local3:setAlpha(0.4)
	f1_local0.barContainer:addElement(f1_local3)
	local f1_local4 = LUI.UIImage.new()
	f1_local4:setLeftRight(true, true, CoD.ChallengeProgressBar.FillInset, -CoD.ChallengeProgressBar.FillInset)
	f1_local4:setTopBottom(true, false, CoD.ChallengeProgressBar.FillInset, 12)
	f1_local4:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f1_local4:setAlpha(0.1)
	f1_local0.barContainer:addElement(f1_local4)
	local f1_local5 = CoD.Border.new(1, 1, 1, 1, 0.05)
	f1_local0.barContainer:addElement(f1_local5)
	f1_local0.fill = LUI.UIElement.new()
	f1_local0.fill:setLeftRight(true, false, CoD.ChallengeProgressBar.FillInset, -CoD.ChallengeProgressBar.FillInset)
	f1_local0.fill:setTopBottom(true, true, CoD.ChallengeProgressBar.FillInset, -CoD.ChallengeProgressBar.FillInset)
	f1_local0.barContainer:addElement(f1_local0.fill)
	local f1_local6 = LUI.UIImage.new()
	f1_local6:setLeftRight(true, true, 0, 0)
	f1_local6:setTopBottom(true, true, 0, 0)
	f1_local6:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	f1_local0.fill:addElement(f1_local6)
	local f1_local7 = LUI.UIImage.new()
	f1_local7:setLeftRight(true, true, 0, 0)
	f1_local7:setTopBottom(true, false, 0, 12)
	f1_local7:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	f1_local7:setAlpha(0.4)
	f1_local0.fill:addElement(f1_local7)
	f1_local0.nextLabel = LUI.UIText.new()
	f1_local0.nextLabel:setLeftRight(false, true, -50, 0)
	f1_local0.nextLabel:setTopBottom(true, false, -CoD.ChallengeProgressBar.FontHeight, 0)
	f1_local0.nextLabel:setAlpha(CoD.ChallengeProgressBar.FontAlpha)
	f1_local0.nextLabel:setAlignment(LUI.Alignment.Right)
	f1_local0.nextLabel:setFont(CoD.ChallengeProgressBar.Font)
	f1_local0.barContainer:addElement(f1_local0.nextLabel)
	return f1_local0
end
function CoD.ChallengeProgressBar.Update(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = 0
	if f2_arg2 ~= nil then
		local f2_local1 = 0
		if f2_arg1 then
			f2_local1 = f2_arg1
		end
		f2_arg0.nextLabel:setText(Engine.Localize("MPUI_X_SLASH_Y", f2_local1, f2_arg2))
		f2_local0 = f2_local1 / f2_arg2
		local f2_local2 = (f2_arg0.width - CoD.ChallengeProgressBar.FillInset * 2) * f2_local0
		f2_arg0.fill:beginAnimation("fill")
		f2_arg0.fill:setLeftRight(true, false, CoD.ChallengeProgressBar.FillInset, f2_local2)
	end
end
