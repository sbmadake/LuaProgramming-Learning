-- closure iterator
local function range(a, b, step)
  step = step or 1
  local i = a - step
  return function()
    i = i + step
    if (step > 0 and i <= b) or (step < 0 and i >= b) then return i end
  end
end
for i in range(1, 5) do io.write(i, " ") end print()
for i in range(10, 0, -5) do io.write(i, " ") end print()

-- stateless iterator (state + control passed by the for loop)
local function iterReverse(t, i)
  i = i - 1
  if i > 0 then return i, t[i] end
end
local function reverseIpairs(t) return iterReverse, t, #t + 1 end
for i, v in reverseIpairs({ "a", "b", "c" }) do io.write(i, v, " ") end print()

-- characters
local function chars(s)
  local i = 0
  return function()
    i = i + 1
    if i <= #s then return i, s:sub(i, i) end
  end
end
for i, c in chars("lua") do io.write(i, ":", c, " ") end print()

-- zip
local function zip(a, b)
  local i = 0
  return function()
    i = i + 1
    if a[i] ~= nil and b[i] ~= nil then return a[i], b[i] end
  end
end
for x, y in zip({ 1, 2, 3 }, { "one", "two" }) do io.write(x, "=", y, " ") end print()

-- what the generic for really does
local f, s, c = ipairs({ "x", "y" })
local i, v = f(s, c)
print(i, v)
i, v = f(s, i)
print(i, v)
print(f(s, i))

-- using next directly
local t = { a = 1 }
print(next(t))
print(next({}))
-- lines of a string
for line in ("one\ntwo\nthree"):gmatch("[^\n]+") do io.write("[", line, "]") end print()

-- __pairs metamethod
local proxy = setmetatable({}, { __pairs = function() return next, { x = 1, y = 2 }, nil end })
local keys = {}
for k in pairs(proxy) do keys[#keys + 1] = k end
table.sort(keys)
print(table.concat(keys, ","))
