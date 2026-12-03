local Fraction = {}
Fraction.__index = Fraction

local function gcd(a, b) while b ~= 0 do a, b = b, a % b end return math.abs(a) end

function Fraction.new(n, d)
  d = d or 1
  assert(d ~= 0, "denominator cannot be zero")
  if d < 0 then n, d = -n, -d end
  local g = gcd(n, d)
  return setmetatable({ n = n // g, d = d // g }, Fraction)
end

Fraction.__add = function(a, b) return Fraction.new(a.n * b.d + b.n * a.d, a.d * b.d) end
Fraction.__sub = function(a, b) return Fraction.new(a.n * b.d - b.n * a.d, a.d * b.d) end
Fraction.__mul = function(a, b) return Fraction.new(a.n * b.n, a.d * b.d) end
Fraction.__div = function(a, b) return Fraction.new(a.n * b.d, a.d * b.n) end
Fraction.__unm = function(a) return Fraction.new(-a.n, a.d) end
Fraction.__eq = function(a, b) return a.n == b.n and a.d == b.d end
Fraction.__lt = function(a, b) return a.n * b.d < b.n * a.d end
Fraction.__le = function(a, b) return a.n * b.d <= b.n * a.d end
Fraction.__tostring = function(a) return a.d == 1 and tostring(a.n) or (a.n .. "/" .. a.d) end
Fraction.__concat = function(a, b) return tostring(a) .. tostring(b) end
Fraction.__call = function(a) return a.n / a.d end

local half, third = Fraction.new(1, 2), Fraction.new(1, 3)
print(half + third, half - third, half * third, half / third, -half)
print(half == Fraction.new(2, 4), half < third, half >= third, half ~= third)
print("value: " .. half, half(), Fraction.new(6, 3))

-- sorting with __lt
local list = { Fraction.new(3, 4), Fraction.new(1, 8), Fraction.new(1, 2) }
table.sort(list)
local out = {}
for _, f in ipairs(list) do out[#out + 1] = tostring(f) end
print(table.concat(out, " < "))

-- mixing a table and a number: the metamethod of EITHER operand is used
local Money = {}
Money.__index = Money
local function money(v) return setmetatable({ v = v }, Money) end
Money.__add = function(a, b)
  local av = type(a) == "table" and a.v or a
  local bv = type(b) == "table" and b.v or b
  return money(av + bv)
end
Money.__tostring = function(m) return "$" .. m.v end
print(money(5) + 10, 10 + money(5), money(1) + money(2))
