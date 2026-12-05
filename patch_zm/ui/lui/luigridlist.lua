LUI.UIGridList = {}
LUI.UIGridList.RowHeight = 70
LUI.UIGridList.Spacing = 10
local function f0_local0__K_b_y_n_Z_i(f1_arg0)
	for f1_local3 = 1, f1_arg0.numRows do
		f1_arg0.data[f1_local3] = LUI.UIHorizontalList.new()
		f1_arg0.data[f1_local3]:setLeftRight(true, true, 0, 0)
		f1_arg0.data[f1_local3]:setTopBottom(true, false, (f1_arg0.rowHeight + f1_arg0.spacing) * (f1_local3 - 1), (f1_arg0.rowHeight + f1_arg0.spacing) * (f1_local3 - 1) + f1_arg0.rowHeight)
		f1_arg0.data[f1_local3]:setSpacing(LUI.UIGridList.Spacing)
		f1_arg0.data:addElement(f1_arg0.data[f1_local3])
	end
	f1_arg0.data[1]:processEvent({
		name = "gain_focus"
	})
end
function LUI.UIGridList.new(f2_arg0, f2_arg1, f2_arg2)
	local f2_local0 = LUI.UIElement.new(f2_arg0)
	f2_local0.id = "UIGridList"
	f2_local0.numRows = f2_arg1
	f2_local0.numCols = f2_arg2
	f2_local0.setNumRows = LUI.UIGridList.SetNumRows
	f2_local0.setNumCols = LUI.UIGridList.SetNumCols
	f2_local0.spacing = LUI.UIGridList.Spacing
	f2_local0.rowHeight = LUI.UIGridList.RowHeight
	f2_local0.addElementToRow = LUI.UIGridList.AddElementToRow
	f2_local0.setSpacing = LUI.UIGridList.SetSpacing
	f2_local0.setGridRowHeight = LUI.UIGridList.SetGridRowHeight
	f2_local0:registerEventHandler("gain_focus", LUI.UIGridList.gainFocus)
	f2_local0.data = LUI.UIContainer.new()
	f2_local0:addElement(f2_local0.data)
	if f2_arg1 ~= nil then
		f0_local0__K_b_y_n_Z_i(f2_local0)
	end
	return f2_local0
end
function LUI.UIGridList.SetNumRows(f3_arg0, f3_arg1)
	f3_arg0.numRows = f3_arg1
	f0_local0__K_b_y_n_Z_i(f3_arg0)
end
function LUI.UIGridList.SetNumCols(f4_arg0, f4_arg1)
	f4_arg0.numCols = f4_arg1
end
local function f0_local1__b_r_k_a_S_y_j(f5_arg0)
	for f5_local3 = 1, f5_arg0.numRows do
		f5_arg0.data[f5_local3]:setTopBottom(true, false, (f5_arg0.rowHeight + f5_arg0.spacing) * (f5_local3 - 1), (f5_arg0.rowHeight + f5_arg0.spacing) * (f5_local3 - 1) + f5_arg0.rowHeight)
		f5_arg0.data[f5_local3]:setSpacing(f5_arg0.spacing)
	end
end
function LUI.UIGridList.SetSpacing(f6_arg0, f6_arg1)
	f6_arg0.spacing = f6_arg1
	f0_local1__b_r_k_a_S_y_j(f6_arg0)
end
function LUI.UIGridList.SetGridRowHeight(f7_arg0, f7_arg1)
	f7_arg0.rowHeight = f7_arg1
	f0_local1__b_r_k_a_S_y_j(f7_arg0)
end
function LUI.UIGridList.AddElementToRow(f8_arg0, f8_arg1, f8_arg2)
	if f8_arg0.numRows < f8_arg2 or f8_arg2 < 1 then
		error("LUI Error: Invalid value for rowIndex")
	end
	local f8_local0 = f8_arg0.data[f8_arg2]:getNumChildren()
	if f8_arg0.numCols < f8_local0 then
		error("LUI Error: Trying to add more children to the row than maximum.")
	end
	f8_arg0.data[f8_arg2][f8_local0 + 1] = f8_arg1
	f8_arg0.data[f8_arg2]:addElement(f8_arg1)
	LUI.UIGridList.UpdateNavigation(f8_arg0)
end
function LUI.UIGridList.UpdateNavigation(f9_arg0)
	local f9_local0
	local f9_local1
	local f9_local2
	local f9_local3
	local f9_local4
	local f9_local5
	for f9_local9 = 1, f9_arg0.numRows do
		f9_local4 = f9_arg0.data[f9_local9]
		f9_local5 = f9_local4:getNumChildren()
		if f9_arg0.chainRows and f9_local5 ~= 0 then
			f9_local4[1].navigation.left = nil
			f9_local4[f9_local5].navigation.right = nil
		end
		if f9_local9 == 1 then
			f9_local0 = nil
			f9_local1 = 0
		else
			f9_local0 = f9_arg0.data[f9_local9 - 1]
			f9_local1 = f9_local0:getNumChildren()
		end
		if f9_local9 == f9_arg0.numRows then
			f9_local2 = nil
			f9_local3 = 0
		else
			f9_local2 = f9_arg0.data[f9_local9 + 1]
			f9_local3 = f9_local2:getNumChildren()
		end
		for f9_local13 = 1, f9_arg0.numCols do
			if f9_local13 <= f9_local5 then
				if f9_local0 == nil or f9_local1 < f9_local13 or not f9_local0[f9_local13].m_focusable then
					f9_local4[f9_local13].navigation.up = nil
				else
					f9_local4[f9_local13].navigation.up = f9_local0[f9_local13]
				end
				if f9_local2 == nil or f9_local3 < f9_local13 or not f9_local2[f9_local13].m_focusable then
					f9_local4[f9_local13].navigation.down = nil
				else
					f9_local4[f9_local13].navigation.down = f9_local2[f9_local13]
				end
			end
		end
		if f9_arg0.chainRows then
			if f9_local0 ~= nil and f9_local5 ~= 0 then
				f9_local4[1].navigation.left = f9_local0[f9_local1]
			end
			if f9_local2 ~= nil and f9_local5 ~= 0 then
				f9_local4[f9_local5].navigation.right = f9_local2[1]
			end
		end
	end
end
function LUI.UIGridList.gainFocus(f10_arg0)
	f10_arg0.data[1]:processEvent({
		name = "gain_focus"
	})
end
