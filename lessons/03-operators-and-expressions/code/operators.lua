print(7 + 2, 7 - 2, 7 * 2, 7 / 2, 7 // 2, 7 % 2, 7 ^ 2)
print(-7 // 2, -7 % 3, 7.0 // 2)
print(2 ^ 3 ^ 2, -2 ^ 2, (-2) ^ 2)         -- right associative, unary minus lower than ^

print(1 == 1.0, "a" == "a", {} == {}, 1 ~= 2)
print("a" < "b", "Z" < "a", "10" < "9")    -- string comparison is alphabetical

print("con" .. "cat" .. 1 .. 2.5)
print(#"hello", #{ 10, 20, 30 })

print("bitwise:")
print(5 & 3, 5 | 3, 5 ~ 3, ~5, 1 << 4, 256 >> 4)
-- binary representation helper
local function bin(n)
  local s = ""
  for i = 7, 0, -1 do s = s .. ((n >> i) & 1) end
  return s
end
print(bin(5), bin(255))

-- integer division by zero is an error, float is not
print(pcall(function() return 1 // 0 end))
print(1 / 0, 1.0 // 0)
