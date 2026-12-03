-- generator using wrap
local function fibonacci(n)
  return coroutine.wrap(function()
    local a, b = 0, 1
    for _ = 1, n do
      coroutine.yield(a)
      a, b = b, a + b
    end
  end)
end
local out = {}
for v in fibonacci(10) do out[#out + 1] = v end
print(table.concat(out, " "))

-- permutations
local function permgen(a, n)
  n = n or #a
  if n <= 1 then coroutine.yield(a)
  else
    for i = 1, n do
      a[n], a[i] = a[i], a[n]
      permgen(a, n - 1)
      a[n], a[i] = a[i], a[n]
    end
  end
end
local function permutations(a) return coroutine.wrap(function() permgen(a) end) end
local count = 0
for p in permutations { "a", "b", "c" } do count = count + 1; io.write(table.concat(p), " ") end
print("(" .. count .. ")")

-- in-order tree traversal
local function insert(tree, v)
  if not tree then return { v = v } end
  if v < tree.v then tree.l = insert(tree.l, v) else tree.r = insert(tree.r, v) end
  return tree
end
local function inorder(t)
  if t then inorder(t.l); coroutine.yield(t.v); inorder(t.r) end
end
local tree
for _, v in ipairs { 5, 3, 8, 1, 4, 9, 7 } do tree = insert(tree, v) end
local sorted = {}
for v in coroutine.wrap(function() inorder(tree) end) do sorted[#sorted + 1] = v end
print(table.concat(sorted, ","))

-- producer -> filter -> consumer pipeline
local function producer()
  return coroutine.create(function() for i = 1, 10 do coroutine.yield(i) end end)
end
local function receive(p) local _, v = coroutine.resume(p); return v end
local function filter(src, pred)
  return coroutine.create(function()
    while true do
      local v = receive(src)
      if v == nil then return end
      if pred(v) then coroutine.yield(v) end
    end
  end)
end
local evens = filter(producer(), function(x) return x % 2 == 0 end)
local result = {}
while true do
  local v = receive(evens)
  if v == nil then break end
  result[#result + 1] = v
end
print(table.concat(result, ","))
