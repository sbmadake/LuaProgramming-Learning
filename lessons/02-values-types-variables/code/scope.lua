x = 10                   -- global (lives in _G)
local y = 20             -- local to this file (chunk)

do
  local x = 99           -- shadows the global x inside this block
  print("inner x", x)
end
print("outer x", x, _G.x)

local function counter()
  local n = 0            -- local to the function
  n = n + 1
  return n
end
print(counter(), counter())

for i = 1, 2 do
  local tmp = i * 10     -- new local on each iteration
  print(i, tmp)
end
print("i after loop:", i)     -- nil: the loop variable is local to the loop

local limit <const> = 5      -- Lua 5.4 constant
print("limit", limit)
-- limit = 6  --> compile error: attempt to assign to const variable

print("undefined global:", undefined_name)   -- nil, no error
