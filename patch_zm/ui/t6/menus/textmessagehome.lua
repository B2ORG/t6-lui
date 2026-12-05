CoD.TextMessageHome = {}
CoD.TextMessageHome.Messages = {}
CoD.TextMessageHome.RecentlyDeleted = {}
CoD.TextMessageHome.RecentlyDeletedInsertIndex = 1
CoD.TextMessageHome.HeaderHeight = 40
CoD.TextMessageHome.InboxHeight = 270
CoD.TextMessageHome.MessageHeight = 275
CoD.TextMessageHome.FromColumnWidth = 200
CoD.TextMessageHome.SentColumnWidth = 200
CoD.TextMessageHome.InboxButtonsPerPage = 10
CoD.TextMessageHome.InboxButtonWidth = 840
CoD.TextMessageHome.PreviewMaxCharacters = 50
local function f0_local0_u_m_Z_n_a_r_(f1_arg0, f1_arg1)
	f1_arg1.senderText = LUI.UIText.new({
		font = CoD.fonts.Default
	})
	f1_arg1.senderText:setLeftRight(true, false, 10, 0)
	f1_arg1.senderText:setTopBottom(true, false, 0, CoD.textSize.Default)
	f1_arg1:addElement(f1_arg1.senderText)
	f1_arg1.timeText = LUI.UIText.new({
		font = CoD.fonts.Default
	})
	f1_arg1.timeText:setLeftRight(true, false, 10 + CoD.TextMessageHome.FromColumnWidth, 0)
	f1_arg1.timeText:setTopBottom(true, false, 0, CoD.textSize.Default)
	f1_arg1:addElement(f1_arg1.timeText)
	f1_arg1.prevText = LUI.UIText.new({
		font = CoD.fonts.Default
	})
	f1_arg1.prevText:setLeftRight(true, false, 10 + CoD.TextMessageHome.FromColumnWidth + CoD.TextMessageHome.SentColumnWidth, 0)
	f1_arg1.prevText:setTopBottom(true, false, 0, CoD.textSize.Default)
	f1_arg1:addElement(f1_arg1.prevText)
end
local function f0_local1_5_j_p_a_P_l_p(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = CoD.TextMessageHome.Messages[f2_arg0][f2_arg1]
	f2_arg2.senderText:setText(f2_local0.sender)
	f2_arg2.timeText:setText(f2_local0.time)
	local f2_local1 = f2_local0.body
	if string.len(f2_local1) > CoD.TextMessageHome.PreviewMaxCharacters then
		f2_local1 = string.sub(f2_local0.body, 0, CoD.TextMessageHome.PreviewMaxCharacters) .. "..."
	end
	f2_arg2.prevText:setText(f2_local1)
end
local function f0_local2_0_z_d_b_s_Z_j(f3_arg0, f3_arg1)
	local f3_local0 = CoD.TextMessageHome.Messages[f3_arg0.controllerIndex][f3_arg1.index]
	f3_arg0.messageElement.textElement:setText(f3_local0.body)
end
local function f0_local3_I_m_p_a_a_V_p(f4_arg0)
	for f4_local3 = 1, #CoD.TextMessageHome.RecentlyDeleted do
		if f4_arg0 == CoD.TextMessageHome.RecentlyDeleted[f4_local3] then
			return true
		end
	end
	return false
end
local function f0_local4_a_i_o_a_4_x_d(f5_arg0)
	CoD.TextMessageHome.RecentlyDeleted[CoD.TextMessageHome.RecentlyDeletedInsertIndex] = f5_arg0
	CoD.TextMessageHome.RecentlyDeletedInsertIndex = (CoD.TextMessageHome.RecentlyDeletedInsertIndex + 1) % 10
end
local function f0_local5_O_m_w_a_H_w_u(f6_arg0)
	local f6_local0 = {}
	local f6_local1 = 1
	for f6_local5 = 1, #f6_arg0 do
		if not f0_local3_I_m_p_a_a_V_p(f6_arg0[f6_local5].messageId) then
			f6_local0[f6_local1] = f6_arg0[f6_local5]
			f6_local1 = f6_local1 + 1
		end
	end
	return f6_local0
end
local function f0_local6_q_k_o_i_i_a_0(f7_arg0)
	local f7_local0 = Engine.GetTextMessageInfo(f7_arg0.controllerIndex)
	f7_local0 = f0_local5_O_m_w_a_H_w_u(f7_local0)
	CoD.TextMessageHome.Messages[f7_arg0.controllerIndex] = f7_local0
	f7_arg0.inboxElement.inboxList:setTotalItems(#f7_local0)
	if #f7_local0 == 0 then
		f7_arg0.inboxElement.inboxList.m_messageElement.textField:setText(Engine.Localize("PLATFORM_UI_TM_NO_MESSAGES"))
	else
		f7_arg0.inboxElement.inboxList.m_messageElement.textField:setText("")
	end
	f7_arg0:updatePromptButtonVis()
end
local function f0_local7_x_n_e_w_n_t_(f8_arg0)
	local f8_local0 = f8_arg0.ownerElement.parentMenu
	f8_local0.leftButtonPromptBar:removeAllChildren()
	f8_local0.rightButtonPromptBar:removeAllChildren()
	f8_local0:addRightButtonPrompt(f8_arg0.backButton)
	f8_local0:addRightButtonPrompt(f8_arg0.composeButton)
	if #CoD.TextMessageHome.Messages[f8_arg0.controllerIndex] ~= 0 then
		f8_local0:addRightButtonPrompt(f8_arg0.replyButton)
		f8_local0:addRightButtonPrompt(f8_arg0.deleteButton)
	end
end
local function f0_local8_w_g_j_w_l_p_(f9_arg0, f9_arg1, f9_arg2)
	f9_arg0.ownerElement:switchToEditElement()
	if f9_arg1 ~= nil and f9_arg2 ~= nil then
		f9_arg0.ownerElement.editElement:setReplyRecipient(f9_arg1, f9_arg2)
	end
end
local function f0_local9_C_i_h_b_a_m_f(f10_arg0)
	local f10_local0 = f10_arg0.inboxElement.inboxList:getFocussedIndex()
	if f10_local0 ~= nil then
		local f10_local1 = CoD.TextMessageHome.Messages[f10_arg0.ownerElement.parentMenu:getOwner()][f10_local0]
		f0_local8_w_g_j_w_l_p_(f10_arg0, f10_local1.sender, f10_local1.senderXuid)
	else
		f0_local8_w_g_j_w_l_p_(f10_arg0)
	end
end
local function f0_local10__J_a_O_q_x_y(f11_arg0)
	f0_local8_w_g_j_w_l_p_(f11_arg0)
end
local function f0_local11__D_i_u_c_w_g_f(f12_arg0, f12_arg1)
	local f12_local0 = f12_arg0.inboxElement.inboxList:getFocussedIndex()
	if f12_local0 ~= nil then
		local f12_local1 = CoD.TextMessageHome.Messages[f12_arg0.controllerIndex][f12_local0]
		if f12_local1 ~= nil then
			local f12_local2 = f12_arg0.ownerElement.parentMenu:openPopup("ConfirmDeleteTextMessage", f12_arg1.controller)
			f12_local2.homeRoot = f12_arg0
			f12_local2.messageId = f12_local1.messageId
		end
	end
end
local function f0_local12__n_Z_k_a_z_x_d(f13_arg0, f13_arg1)
	Engine.DeleteTextMessage(f13_arg0.controllerIndex, f13_arg1)
	f0_local4_a_i_o_a_4_x_d(f13_arg1)
	CoD.TextMessageHome.Messages[f13_arg0.controllerIndex] = f0_local5_O_m_w_a_H_w_u(CoD.TextMessageHome.Messages[f13_arg0.controllerIndex])
	local f13_local0 = #CoD.TextMessageHome.Messages[f13_arg0.controllerIndex]
	f13_arg0.inboxElement.inboxList:setTotalItems(f13_local0)
	if f13_local0 == 0 then
		f13_arg0.inboxElement.inboxList.m_messageElement.textField:setText(Engine.Localize("PLATFORM_UI_TM_NO_MESSAGES"))
		f13_arg0.messageElement.textElement:setText("")
	end
	f13_arg0:updatePromptButtonVis()
end
function CoD.TextMessageHome.CreateHomeElement(f14_arg0)
	local f14_local0 = LUI.UIElement.new()
	f14_local0.ownerElement = f14_arg0
	f14_local0.controllerIndex = f14_arg0.parentMenu:getOwner()
	f14_local0:setLeftRight(true, true, 0, 0)
	f14_local0:setTopBottom(true, true, 0, 0)
	local f14_local1 = LUI.UIElement.new()
	f14_local1.background = LUI.UIImage.new({
		red = 0,
		green = 0,
		blue = 0,
		alpha = 0.2
	})
	f14_local1.background:setLeftRight(true, true, 0, 0)
	f14_local1.background:setTopBottom(true, true, 0, 0)
	f14_local1:addElement(f14_local1.background)
	f14_local1:setLeftRight(true, true, 0, 0)
	local f14_local2 = LUI.UIText.new({
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	f14_local2:setLeftRight(true, false, 20, 0)
	f14_local2:setTopBottom(false, true, -CoD.textSize.Default, 0)
	f14_local2:setText(Engine.Localize("PLATFORM_UI_TM_FROM"))
	f14_local1:addElement(f14_local2)
	local f14_local3 = LUI.UIText.new({
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	f14_local3:setLeftRight(true, false, 20 + CoD.TextMessageHome.FromColumnWidth, 0)
	f14_local3:setTopBottom(false, true, -CoD.textSize.Default, 0)
	f14_local3:setText(Engine.Localize("PLATFORM_UI_TM_SENT"))
	f14_local1:addElement(f14_local3)
	local f14_local4 = LUI.UIText.new({
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	f14_local4:setLeftRight(true, false, 20 + CoD.TextMessageHome.FromColumnWidth + CoD.TextMessageHome.SentColumnWidth, 0)
	f14_local4:setTopBottom(false, true, -CoD.textSize.Default, 0)
	f14_local4:setText(Engine.Localize("PLATFORM_UI_TM_PREVIEW"))
	f14_local1:addElement(f14_local4)
	local f14_local5 = LUI.UIElement.new()
	f14_local5:setLeftRight(true, true, 0, 0)
	local f14_local6 = CoD.TextMessageHome.InboxHeight / CoD.TextMessageHome.InboxButtonsPerPage
	local f14_local7 = CoD.ListBox.new({}, f14_arg0.parentMenu:getOwner(), 10, f14_local6, CoD.TextMessageHome.InboxButtonWidth, f0_local0_u_m_Z_n_a_r_, f0_local1_5_j_p_a_P_l_p, 5)
	f14_local7:setLeftRight(true, true, 10, -10)
	f14_local7:setTopBottom(true, true, 0, 0)
	f14_local7.homeRoot = f14_local0
	f14_local7.m_positionText.setText = function (f15_arg0, f15_arg1)
	end
	f14_local5:addElement(f14_local7)
	f14_local5.inboxList = f14_local7
	f14_local7:removeElement(f14_local7.m_positionText)
	local f14_local8 = LUI.UIElement.new()
	f14_local8.background = LUI.UIImage.new({
		red = 0,
		green = 0,
		blue = 0,
		alpha = 0.2
	})
	f14_local8.background:setLeftRight(true, true, 0, 0)
	f14_local8.background:setTopBottom(true, true, 0, 0)
	f14_local8:addElement(f14_local8.background)
	f14_local8:setLeftRight(true, true, 0, 0)
	f14_local8.textElement = LUI.UIText.new({
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	})
	f14_local8.textElement:setLeftRight(true, true, 40, -40)
	f14_local8.textElement:setTopBottom(true, false, 10, 10 + CoD.textSize.Big)
	f14_local8.textElement:setAlignment(LUI.Alignment.Left)
	f14_local8.textElement:setFont(CoD.fonts.Big)
	f14_local8.textElement:setText("")
	f14_local8:addElement(f14_local8.textElement)
	f14_local0:registerEventHandler("listbox_focus_changed", f0_local2_0_z_d_b_s_Z_j)
	f14_local0.messageElement = f14_local8
	f14_local0.inboxElement = f14_local5
	f14_local0:addElement(f14_local1)
	f14_local0:addElement(f14_local5)
	f14_local0:addElement(f14_local8)
	f14_local0.backButton = CoD.ButtonPrompt.new("secondary", Engine.Localize("MPUI_DONE"), f14_arg0.parentMenu, "button_prompt_back")
	f14_local0.replyButton = CoD.ButtonPrompt.new("primary", Engine.Localize("PLATFORM_UI_TM_REPLY"), f14_arg0.parentMenu, "button_prompt_reply")
	f14_local0.composeButton = CoD.ButtonPrompt.new("alt1", Engine.Localize("PLATFORM_UI_TM_COMPOSE"), f14_arg0.parentMenu, "button_prompt_compose")
	f14_local0.deleteButton = CoD.ButtonPrompt.new("alt2", Engine.Localize("PLATFORM_UI_TM_DELETE"), f14_arg0.parentMenu, "button_prompt_delete")
	f14_local0:registerEventHandler("button_prompt_reply", f0_local9_C_i_h_b_a_m_f)
	f14_local0:registerEventHandler("button_prompt_compose", f0_local10__J_a_O_q_x_y)
	f14_local0:registerEventHandler("button_prompt_delete", f0_local11__D_i_u_c_w_g_f)
	f14_local0.updateMessages = f0_local6_q_k_o_i_i_a_0
	f14_local0.updatePromptButtonVis = f0_local7_x_n_e_w_n_t_
	local f14_local9 = 0
	f14_local1:setTopBottom(true, false, f14_local9, CoD.TextMessageHome.HeaderHeight)
	f14_local9 = f14_local9 + CoD.TextMessageHome.HeaderHeight
	f14_local5:setTopBottom(true, false, f14_local9, f14_local9 + CoD.TextMessageHome.InboxHeight)
	f14_local9 = f14_local9 + CoD.TextMessageHome.InboxHeight
	f14_local8:setTopBottom(true, true, f14_local9, 0)
	f14_local0:updateMessages()
	return f14_local0
end
local function f0_local13__d_q_n_x_r_b(f16_arg0, f16_arg1)
	f0_local12__n_Z_k_a_z_x_d(f16_arg0.homeRoot, f16_arg0.messageId)
	CoD.Menu.ButtonPromptBack(f16_arg0, f16_arg1)
end
LUI.createMenu.ConfirmDeleteTextMessage = function (f17_arg0)
	local f17_local0 = CoD.Menu.NewSmallPopup("ConfirmDeleteTextMessage")
	f17_local0:addSelectButton()
	f17_local0:addBackButton()
	f17_local0:registerEventHandler("confirm_action", f0_local13__d_q_n_x_r_b)
	f17_local0:registerEventHandler("cancel_action", CoD.Menu.ButtonPromptBack)
	local f17_local1 = 0
	f17_local0.messageText = LUI.UIText.new()
	f17_local0.messageText:setLeftRight(true, true, 0, 0)
	f17_local0.messageText:setTopBottom(true, false, f17_local1, f17_local1 + CoD.textSize.Big)
	f17_local0.messageText:setFont(CoD.fonts.Big)
	f17_local0.messageText:setAlignment(LUI.Alignment.Left)
	f17_local0.messageText:setText(Engine.Localize("PLATFORM_UI_TM_COMFIRM_DELETE"))
	f17_local0:addElement(f17_local0.messageText)
	local f17_local2 = CoD.ButtonList.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = true,
		top = -CoD.ButtonPrompt.Height - CoD.CoD9Button.Height * 3 + 10,
		bottom = 0
	})
	f17_local0:addElement(f17_local2)
	local f17_local3 = f17_local2:addButton(Engine.Localize("MPUI_YES"))
	f17_local3:setActionEventName("confirm_action")
	local f17_local4 = f17_local2:addButton(Engine.Localize("MPUI_NO"))
	f17_local4:setActionEventName("cancel_action")
	f17_local4:processEvent({
		name = "gain_focus"
	})
	return f17_local0
end
