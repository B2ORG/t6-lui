require("T6.Menus.TextMessageHome")
require("T6.Menus.TextMessageEdit")
CoD.TextMessage = {}
function CoD.TextMessage.UpdatePromptButtonVis(f1_arg0)
	f1_arg0.parentMenu.leftButtonPromptBar:removeAllChildren()
	f1_arg0.parentMenu.rightButtonPromptBar:removeAllChildren()
	f1_arg0.mainElement:updatePromptButtonVis()
end
local function f0_local0_L_a_K_b_c_f_n(f2_arg0, f2_arg1)
	if f2_arg0.mainElement ~= nil then
		f2_arg0:removeElement(f2_arg0.mainElement)
	end
	if f2_arg1 == true or f2_arg0.editElement == nil then
		f2_arg0.editElement = CoD.TextMessageEdit.CreateEditElement(f2_arg0)
	end
	f2_arg0.mainElement = f2_arg0.editElement
	f2_arg0:addElement(f2_arg0.editElement)
	f2_arg0:updatePromptButtonVis()
	return f2_arg0.mainElement
end
local function f0_local1_j_i_v_a_g_n_x(f3_arg0)
	if f3_arg0.mainElement ~= nil then
		f3_arg0:removeElement(f3_arg0.mainElement)
	end
	if createNew == true or f3_arg0.homeElement == nil then
		f3_arg0.homeElement = CoD.TextMessageHome.CreateHomeElement(f3_arg0)
	end
	f3_arg0.mainElement = f3_arg0.homeElement
	f3_arg0:addElement(f3_arg0.homeElement)
	f3_arg0:updatePromptButtonVis()
	return f3_arg0.mainElement
end
local function f0_local2_L_a_i_m_w_r_(f4_arg0, f4_arg1)
	if f4_arg0.homeElement ~= nil then
		f4_arg0.homeElement:updateMessages()
	end
end
function CoD.TextMessage.CreateRootTextMessageElement(f5_arg0, f5_arg1)
	local f5_local0 = LUI.UIElement.new()
	f5_local0:setLeftRight(true, true, 0, 0)
	f5_local0:setTopBottom(true, true, 30, -30)
	f5_local0.parentMenu = f5_arg0
	f5_local0.updatePromptButtonVis = CoD.TextMessage.UpdatePromptButtonVis
	f5_local0.switchToHomeElement = f0_local1_j_i_v_a_g_n_x
	f5_local0.switchToEditElement = f0_local0_L_a_K_b_c_f_n
	f5_local0:registerEventHandler("text_messages_changed", f0_local2_L_a_i_m_w_r_)
	f5_local0:switchToHomeElement()
	return f5_local0
end
