require("T6.Menus.CRCommon")
CoD.CRMedals = {}
local function f0_local0_p_e_a_U_l_k_(f1_arg0, f1_arg1)
	f1_arg0.medalHitCount:setRGB(CoD.BOIIOrange.r, CoD.BOIIOrange.g, CoD.BOIIOrange.b)
	CoD.ContentGridButton.ButtonOver(f1_arg0, f1_arg1)
end
local function f0_local1_V_b_k_l_r_a_(f2_arg0, f2_arg1)
	f2_arg0.medalHitCount:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	CoD.ContentGridButton.LoseFocus(f2_arg0, f2_arg1)
end
local function f0_local2_I_a_7_a_8_u_d(f3_arg0)
	local f3_local0 = 80
	local f3_local1 = f3_local0
	local f3_local2 = 5
	f3_arg0.button.itemImage = LUI.UIStreamedImage.new()
	f3_arg0.button.itemImage:setTopBottom(true, false, f3_local2, f3_local2 + f3_local0)
	f3_arg0.button.itemImage:setLeftRight(false, false, -f3_local1 / 2, f3_local1 / 2)
	f3_arg0.button.itemImage:setPriority(-70)
	f3_arg0.button:addElement(f3_arg0.button.itemImage)
end
local function f0_local3_a_q_m_k_x_q_u(f4_arg0)
	local f4_local0 = "Default"
	local f4_local1 = 23
	local f4_local2 = 5
	local f4_local3 = LUI.UIText.new()
	f4_local3:setLeftRight(true, true, 0, -f4_local2)
	f4_local3:setTopBottom(false, true, -f4_local1 - CoD.textSize[f4_local0], -f4_local1)
	f4_local3:setAlignment(LUI.Alignment.Center)
	f4_local3:setFont(CoD.fonts[f4_local0])
	f4_local3:setText("")
	f4_arg0.button.medalHitCount = f4_local3
	f4_arg0.button:addElement(f4_local3)
end
local function f0_local4_g_o_p_a_0_h_k(f5_arg0, f5_arg1)
	f0_local3_a_q_m_k_x_q_u(f5_arg1)
	f0_local2_I_a_7_a_8_u_d(f5_arg1)
	CoD.ContentGridButton.SetupButtonText(f5_arg1.button, "")
	CoD.ContentGridButton.SetupButtonImages(f5_arg1.button, CoD.GrenadeGridButton.glowBackColor, CoD.GrenadeGridButton.glowFrontColor)
	f5_arg1.button:registerEventHandler("button_over", f0_local0_p_e_a_U_l_k_)
	f5_arg1.button:registerEventHandler("button_up", f0_local1_V_b_k_l_r_a_)
end
local function f0_local5_C_i_y_j_d_k_o(f6_arg0, f6_arg1, f6_arg2)
	local f6_local0 = Engine.GetCombatRecordSortedItemInfo(f6_arg1.m_index - 1)
	local f6_local1 = f6_local0.itemIndex
	local f6_local2 = f6_local0.itemValue
	local f6_local3 = UIExpression.TableLookupGetColumnValueForRow(f6_arg0, CoD.scoreInfoTable, f6_local1, CoD.AfterActionReport.medalStringCol)
	local f6_local4 = UIExpression.TableLookupGetColumnValueForRow(f6_arg0, CoD.scoreInfoTable, f6_local1, CoD.AfterActionReport.medalImageMaterialNameCol)
	f6_arg1.button.medalHitCount:setText("x" .. f6_local2)
	f6_arg1.button.itemImage:addElement(CoD.GetSpinnerWaitingOnEvent("streamed_image_ready", 64))
	f6_arg1.button.itemImage:setImage(RegisterMaterial(f6_local4))
	f6_arg1.button.itemImage:setupUIStreamedImage(0)
	f6_arg1.button.itemNameText:setText(Engine.Localize(f6_local3))
end
local function f0_local6_w_m_e_a_1_y_l(f7_arg0, f7_arg1)
	local f7_local0 = f7_arg1.controller
	local f7_local1 = Engine.GetCombatRecordSortedItemInfo(f7_arg1.index - 1)
	local f7_local2 = f7_local1.itemIndex
	local f7_local3 = f7_local1.itemValue
	local f7_local4 = UIExpression.TableLookupGetColumnValueForRow(f7_local0, CoD.scoreInfoTable, f7_local2, CoD.AfterActionReport.medalStringCol)
	local f7_local5 = UIExpression.TableLookupGetColumnValueForRow(f7_local0, CoD.scoreInfoTable, f7_local2, CoD.AfterActionReport.medalImageMaterialNameCol)
	f7_arg0.medalPreviewImage:setImage(RegisterMaterial(f7_local5))
	f7_arg0.medalPreviewImage:show()
	f7_arg0.medalNameText:setText(Engine.Localize(f7_local4))
	f7_arg0.medalDescText:setText(Engine.Localize(f7_local4 .. "_DESC"))
	f7_arg0.timesEarnedLabel:setText(Engine.Localize("MENU_TIMES_EARNED"))
	f7_arg0.timesEarnedText:setText(f7_local3)
end
local function f0_local7_t_p_f_e_a_Y_(f8_arg0)
	local f8_local0 = LUI.UIVerticalList.new()
	f8_local0:setLeftRight(true, true, 0, 0)
	f8_local0:setTopBottom(true, true, 0, 0)
	f8_arg0:addElement(f8_local0)
	local f8_local1 = 140
	local f8_local2 = 140
	local f8_local3 = LUI.UIImage.new()
	f8_local3:setLeftRight(false, false, -f8_local1 / 2, f8_local1 / 2)
	f8_local3:setTopBottom(true, false, 0, f8_local2)
	f8_arg0.medalPreviewImage = f8_local3
	f8_local3:hide()
	f8_local0:addSpacer(20)
	f8_local0:addElement(f8_local3)
	f8_local0:addSpacer(20)
	local f8_local4 = CoD.AARPopup.GetBoxText("Condensed", "", 0)
	f8_local4:setAlignment(LUI.Alignment.Left)
	f8_arg0.medalNameText = f8_local4
	f8_local0:addElement(f8_local4)
	local f8_local5 = CoD.AARPopup.GetBoxText("ExtraSmall", "", 0)
	f8_local5:setAlignment(LUI.Alignment.Left)
	f8_arg0.medalDescText = f8_local5
	f8_local0:addElement(f8_local5)
	f8_local0:addSpacer(50)
	local f8_local6 = CoD.AARPopup.GetBoxText("ExtraSmall", "", 0)
	f8_local6:setAlignment(LUI.Alignment.Left)
	f8_arg0.timesEarnedLabel = f8_local6
	f8_local0:addElement(f8_local6)
	local f8_local7 = CoD.AARPopup.GetBoxText("Big", "", 0)
	f8_local7:setAlignment(LUI.Alignment.Left)
	f8_arg0.timesEarnedText = f8_local7
	f8_local0:addElement(f8_local7)
	f8_local0:addSpacer(20)
	f8_arg0:registerEventHandler("grid_focus_changed", f0_local6_w_m_e_a_1_y_l)
end
local function f0_local8_H_h_w_a_S_l_s(f9_arg0, f9_arg1)
	f9_arg0:dispatchEventToChildren({
		name = f9_arg1.name,
		index = f9_arg1.index,
		controller = f9_arg0.m_ownerController
	})
end
function CoD.CRMedals.SetupMedalsGrid(f10_arg0, f10_arg1)
	local f10_local0 = CoD.Menu.TitleHeight + 60
	local f10_local1 = CoD.ButtonPrompt.Height
	local f10_local2 = {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f10_local0 - f10_local1,
		bottom = f10_local0
	}
	f10_arg0.tabManager = CoD.TabManager.new(f10_local2, nil, LUI.Alignment.Right)
	f10_arg0:addElement(f10_arg0.tabManager)
	f10_arg0:registerEventHandler("grid_focus_changed", f0_local8_H_h_w_a_S_l_s)
	local f10_local3 = 0
	local f10_local4 = 130
	local f10_local5 = 100
	local f10_local6 = 240
	local f10_local7 = LUI.UIElement.new()
	f10_local7:setLeftRight(true, false, 0, f10_local6)
	f10_local7:setTopBottom(true, true, f10_local4, -f10_local5)
	f10_arg0:addElement(f10_local7)
	f0_local7_t_p_f_e_a_Y_(f10_local7)
	f10_local3 = f10_local3 + f10_local6 + 20
	local f10_local8 = LUI.UIElement.new()
	f10_local8:setLeftRight(true, true, f10_local3, 0)
	f10_local8:setTopBottom(true, true, f10_local4, -f10_local5)
	f10_arg0.medalGridBox = f10_local8
	f10_arg0:addElement(f10_local8)
	local f10_local9 = 3
	local f10_local10 = 3
	local f10_local11 = 175
	local f10_local12 = 130
	local f10_local13 = 18
	local f10_local14 = f10_local12 * f10_local9 + f10_local13 * (f10_local9 - 1) + 10
	local f10_local15 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		bottom = f10_local14
	}
	local f10_local16 = CoD.ScrollableContentGrid.new(f10_arg0.m_ownerController, f10_local15, f10_local9, f10_local10, f0_local4_g_o_p_a_0_h_k, f0_local5_C_i_y_j_d_k_o, f10_local11, f10_local12, f10_local13)
	Engine.SortItemsForCombatRecord(f10_arg0.m_ownerController, CoD.CRCommon.SortTypes.MEDALS, CoD.CRCommon.OtherPlayerCRMode == true, CoD.CRCommon.MedalCategories.CATEGORY_COMBAT)
	local f10_local17 = Engine.GetCombatRecordSortedItemInfo(0)
	f10_local8:addElement(f10_local16)
	local f10_local18 = f10_local17.numItems
	f10_local16:setTotalItems(f10_local18)
	f10_arg0.scrollableGrid = f10_local16
	f10_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_COMBAT_CAPS")))
	f10_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_SCORESTREAKS")))
	f10_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_ANTISCORESTREAK")))
	f10_arg0.tabManager:addTab(UIExpression.ToUpper(nil, Engine.Localize("MENU_CHALLENGES_GAME_MODES")))
	f10_arg0.tabManager:setCurrentTab()
end
function CoD.CRMedals.SetupElements(f11_arg0, f11_arg1)
	if CoD.CRCommon.CurrentXuid and CoD.CRCommon.CurrentXuid ~= "" and CoD.CRCommon.CurrentXuid ~= "0" then
		f11_arg0:addElement(CoD.MiniIdentity.GetMiniIdentity(f11_arg1, CoD.CRCommon.CurrentXuid))
	end
	CoD.CRMedals.SetupMedalsGrid(f11_arg0, f11_arg1)
end
function CoD.CRMedals.TabChanged(f12_arg0, f12_arg1)
	Engine.SortItemsForCombatRecord(f12_arg0.m_ownerController, CoD.CRCommon.SortTypes.MEDALS, CoD.CRCommon.OtherPlayerCRMode == true, f12_arg1.tabIndex)
	local f12_local0 = Engine.GetCombatRecordSortedItemInfo(0)
	local f12_local1 = f12_local0.numItems
	f12_arg0.scrollableGrid:setTotalItems(f12_local1)
end
LUI.createMenu.CRMedals = function (f13_arg0)
	local f13_local0 = CoD.Menu.New("CRMedals")
	f13_local0:addLargePopupBackground()
	f13_local0:setOwner(f13_arg0)
	f13_local0:setPreviousMenu("Barracks")
	f13_local0:addBackButton()
	f13_local0:addTitle(Engine.Localize("MPUI_MEDALS_CAPS"))
	f13_local0:registerEventHandler("tab_changed", CoD.CRMedals.TabChanged)
	CoD.CRMedals.SetupElements(f13_local0, f13_arg0)
	return f13_local0
end
