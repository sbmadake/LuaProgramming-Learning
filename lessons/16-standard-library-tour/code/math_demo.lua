print(math.floor(3.7), math.ceil(3.2), math.floor(-3.5), math.ceil(-3.5))
print(math.abs(-5), math.max(3, 9, 4), math.min(3, 9, 4), math.sqrt(2), math.exp(1))
print(math.log(8, 2), math.log(100, 10), math.log(math.exp(2)))
print(math.sin(math.pi / 2), math.cos(0), math.atan(1, 1) * 4 == math.pi)
print(math.fmod(7, 3), math.fmod(-7, 3), -7 % 3)           -- truncating vs flooring remainder
print(math.modf(3.75), math.modf(-3.75))
print(math.tointeger(8.0), math.tointeger(8.5), math.type(1), math.type(1.0), math.type("1"))
print(math.ult(1, -1), math.maxinteger // 2, math.huge > math.maxinteger)

-- reproducible randomness
math.randomseed(42)
local a = { math.random(100), math.random(100), math.random(100) }
math.randomseed(42)
local b = { math.random(100), math.random(100), math.random(100) }
print(a[1] == b[1] and a[2] == b[2] and a[3] == b[3])
local r = math.random()
print(r >= 0 and r < 1, math.random(5) <= 5, math.random(10, 20) >= 10)

-- shuffle (Fisher-Yates)
local function shuffle(t)
  for i = #t, 2, -1 do
    local j = math.random(i)
    t[i], t[j] = t[j], t[i]
  end
  return t
end
math.randomseed(7)
local deck = shuffle { 1, 2, 3, 4, 5, 6 }
table.sort(deck)
print(table.concat(deck, ","))                              -- still the same elements

-- rounding helper
local function round(x, n) local m = 10 ^ (n or 0); return math.floor(x * m + 0.5) / m end
print(round(3.14159, 2), round(2.5), round(-2.5))

-- float comparison
print(0.1 + 0.2 == 0.3, math.abs(0.1 + 0.2 - 0.3) < 1e-9)
print(string.format("%.17g", 0.1))
print(7 // 0.0, -7 // 0.0, 0.0 / 0.0 ~= 0.0 / 0.0)          -- nan is not equal to itself
