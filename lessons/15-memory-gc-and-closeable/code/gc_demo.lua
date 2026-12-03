local function kb() return collectgarbage("count") end

collectgarbage()                               -- start from a clean state
local before = kb()
local big = {}
for i = 1, 100000 do big[i] = { i } end        -- lots of small tables
local during = kb()
big = nil                                      -- drop the only reference
collectgarbage()
local after = kb()
print("grew:", during > before + 1000, "shrank:", after < during - 1000)

print(collectgarbage("isrunning"))
collectgarbage("stop"); print(collectgarbage("isrunning"))
collectgarbage("restart"); print(collectgarbage("isrunning"))

-- switch collector modes (returns the previous mode)
print(collectgarbage("generational"))
print(collectgarbage("incremental"))

-- a finaliser
local log = {}
do
  local obj = setmetatable({}, { __gc = function() log[#log + 1] = "finalised" end })
end
collectgarbage(); collectgarbage()
print(log[1])

-- cycles are no problem for a tracing GC
do
  local a, b = {}, {}
  a.other, b.other = b, a
end
collectgarbage()
print("cycle collected without leaking")
