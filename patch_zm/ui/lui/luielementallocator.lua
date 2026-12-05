LUI.LUIElementAllocator = {}
function LUI.LUIElementAllocator.alloc(f1_arg0)
	if f1_arg0 ~= nil and f1_arg0.m_pool ~= nil then
		for f1_local3 = 1, #f1_arg0.m_pool do
			if f1_arg0.m_pool[f1_local3].m_allocated == false then
				f1_arg0.m_pool[f1_local3].m_allocated = true
				return f1_arg0.m_pool[f1_local3]
			end
		end
	end
	error("LUI Element Allocator: No more free elements in the pool. Allocation failed.")
	return nil
end
function LUI.LUIElementAllocator.free(f2_arg0, f2_arg1)
	if f2_arg0 ~= nil and f2_arg0.m_pool ~= nil then
		for f2_local3 = 1, #f2_arg0.m_pool do
			if f2_arg0.m_pool[f2_local3] == f2_arg1 then
				f2_arg0.m_pool[f2_local3].m_allocated = false
				f2_arg1 = nil
				return
			end
		end
	end
	error("LUI Element Allocator: Tried to free an element that does not exist in the pool.")
end
function LUI.LUIElementAllocator.freeAll(f3_arg0)
	if f3_arg0 ~= nil and f3_arg0.m_pool ~= nil then
		for f3_local3 = 1, #f3_arg0.m_pool do
			f3_arg0.m_pool[f3_local3].m_allocated = false
		end
	end
end
function LUI.LUIElementAllocator.addToPool(f4_arg0, f4_arg1)
	local f4_local0 = #f4_arg0.m_pool
	f4_arg0.m_pool[f4_local0 + 1] = f4_arg1
	f4_arg0.m_pool[f4_local0 + 1].m_allocated = false
end
function LUI.LUIElementAllocator.new()
	local f5_local0 = {}
	f5_local0.m_pool = {}
	f5_local0.alloc = LUI.LUIElementAllocator.alloc
	f5_local0.free = LUI.LUIElementAllocator.free
	f5_local0.freeAll = LUI.LUIElementAllocator.freeAll
	f5_local0.addToPool = LUI.LUIElementAllocator.addToPool
	return f5_local0
end
