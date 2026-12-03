-- stack
local stack = {}
stack[#stack + 1] = 1; stack[#stack + 1] = 2; stack[#stack + 1] = 3
print(table.remove(stack), table.remove(stack), #stack)

-- queue with two indices (O(1) for both ends)
local Queue = {}
Queue.__index = Queue
function Queue.new() return setmetatable({ first = 1, last = 0, items = {} }, Queue) end
function Queue:push(v) self.last = self.last + 1; self.items[self.last] = v end
function Queue:pop()
  if self.first > self.last then return nil end
  local v = self.items[self.first]
  self.items[self.first] = nil
  self.first = self.first + 1
  return v
end
local q = Queue.new()
q:push("a"); q:push("b"); q:push("c")
print(q:pop(), q:pop(), q:pop(), q:pop())

-- set
local function Set(list) local s = {} for _, v in ipairs(list) do s[v] = true end return s end
local s = Set { "red", "green", "blue" }
print(s.red, s.pink)
local function union(a, b) local r = {} for k in pairs(a) do r[k] = true end for k in pairs(b) do r[k] = true end return r end
local u = union(s, Set { "pink" })
local keys = {}
for k in pairs(u) do keys[#keys + 1] = k end
table.sort(keys)
print(table.concat(keys, ","))

-- 2-D grid and transpose
local grid = {}
for r = 1, 2 do grid[r] = {} for c = 1, 3 do grid[r][c] = r * 10 + c end end
local tr = {}
for c = 1, 3 do tr[c] = {} for r = 1, 2 do tr[c][r] = grid[r][c] end end
for _, row in ipairs(tr) do print(table.concat(row, " ")) end

-- group by first letter
local groups = {}
for _, w in ipairs { "apple", "avocado", "banana", "blueberry", "cherry" } do
  local k = w:sub(1, 1)
  groups[k] = groups[k] or {}
  table.insert(groups[k], w)
end
for _, k in ipairs { "a", "b", "c" } do print(k, table.concat(groups[k], ",")) end

-- reverse in place, dedupe preserving order
local arr = { 1, 2, 3, 4, 5 }
for i = 1, #arr // 2 do arr[i], arr[#arr - i + 1] = arr[#arr - i + 1], arr[i] end
print(table.concat(arr, ","))
local seen, out = {}, {}
for _, v in ipairs { 3, 1, 3, 2, 1 } do if not seen[v] then seen[v] = true; out[#out + 1] = v end end
print(table.concat(out, ","))

-- counting
local counts = {}
for ch in ("mississippi"):gmatch(".") do counts[ch] = (counts[ch] or 0) + 1 end
print(counts.s, counts.i, counts.p, counts.m)
