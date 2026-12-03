local samples = { 42, 3.14, "text", true, nil, print, {}, coroutine.create(function() end) }
for i = 1, 8 do
  print(i, type(samples[i]), tostring(samples[i]):sub(1, 20))
end

print("integer vs float:")
print(math.type(10), math.type(10.0), math.type("10"))
print(10 / 2, 10 // 2, 10 % 3, 2 ^ 3)       -- / and ^ always give floats
print(math.maxinteger, math.mininteger)
print(math.maxinteger + 1 == math.mininteger)  -- integers wrap around

print("truthiness:")
for _, v in ipairs({ 0, "", false, true }) do
  print(string.format("%-6s -> %s", tostring(v), v and "truthy" or "falsy"))
end
print(nil and "x" or "nil is falsy")

-- multiple assignment
local a, b = 1, 2
a, b = b, a
print(a, b)
local x, y, z = 1, 2
print(x, y, z)    -- z is nil
