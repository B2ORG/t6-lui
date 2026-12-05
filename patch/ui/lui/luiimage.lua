LUI.UIImage = InheritFrom(LUI.UIElement)
function LUI.UIImage.addElement(f1_arg0, f1_arg1)
	DebugPrint("WARNING: An element is being added to a UIImage element. This will cause undesired behavior!")
	LUI.UIElement.addElement(f1_arg0, f1_arg1)
end
function LUI.UIImage.addElementBefore(f2_arg0, f2_arg1)
	DebugPrint("WARNING: An element is being added to a UIImage element. This will cause undesired behavior!")
	LUI.UIElement.addElementBefore(f2_arg0, f2_arg1)
end
function LUI.UIImage.addElementAfter(f3_arg0, f3_arg1)
	DebugPrint("WARNING: An element is being added to a UIImage element. This will cause undesired behavior!")
	LUI.UIElement.addElementAfter(f3_arg0, f3_arg1)
end
function LUI.UIImage.new(f4_arg0)
	local f4_local0 = LUI.UIElement.new(f4_arg0)
	f4_local0:setClass(LUI.UIImage)
	f4_local0:setupUIImage()
	return f4_local0
end
LUI.UIImage.id = "LUIImage"
