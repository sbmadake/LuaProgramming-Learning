local F = {}
function F.map(t, f) local r = {} for i, v in ipairs(t) do r[i] = f(v, i) end return r end
function F.filter(t, p) local r = {} for _, v in ipairs(t) do if p(v) then r[#r + 1] = v end end return r end
function F.reduce(t, f, acc) for _, v in ipairs(t) do acc = f(acc, v) end return acc end
function F.range(a, b, s) local r = {} for i = a, b, s or 1 do r[#r + 1] = i end return r end
function F.zip(a, b) local r = {} for i = 1, math.min(#a, #b) do r[i] = { a[i], b[i] } end return r end
function F.flatten(t) local r = {} for _, v in ipairs(t) do if type(v) == "table" then for _, x in ipairs(F.flatten(v)) do r[#r + 1] = x end else r[#r + 1] = v end end return r end
function F.groupBy(t, key) local r = {} for _, v in ipairs(t) do local k = key(v); r[k] = r[k] or {}; table.insert(r[k], v) end return r end
function F.partial(f, ...) local a = table.pack(...) return function(...) local b = table.pack(...) local all = {} for i = 1, a.n do all[i] = a[i] end for i = 1, b.n do all[a.n + i] = b[i] end return f(table.unpack(all, 1, a.n + b.n)) end end
function F.compose(...) local fs = { ... } return function(...) local r = table.pack(...) for i = #fs, 1, -1 do r = table.pack(fs[i](table.unpack(r, 1, r.n))) end return table.unpack(r, 1, r.n) end end

local nums = F.range(1, 10)
local squares = F.map(nums, function(x) return x * x end)
local evens = F.filter(squares, function(x) return x % 2 == 0 end)
print(table.concat(evens, ","), F.reduce(evens, function(a, b) return a + b end, 0))
print(#F.zip({ 1, 2, 3 }, { "a", "b" }), table.concat(F.flatten { 1, { 2, { 3, { 4 } } }, 5 }, ","))
local g = F.groupBy({ "apple", "avocado", "blueberry" }, function(w) return w:sub(1, 1) end)
print(#g.a, #g.b)

local add3 = F.partial(function(a, b, c) return a + b + c end, 1, 2)
print(add3(10))
local inc = function(x) return x + 1 end
local dbl = function(x) return x * 2 end
print(F.compose(inc, dbl)(5), F.compose(dbl, inc)(5))

-- a pipeline object with method chaining
local Pipeline = {}
Pipeline.__index = Pipeline
local function from(t) return setmetatable({ t = t }, Pipeline) end
function Pipeline:map(f) return from(F.map(self.t, f)) end
function Pipeline:filter(p) return from(F.filter(self.t, p)) end
function Pipeline:reduce(f, a) return F.reduce(self.t, f, a) end
function Pipeline:get() return self.t end
print(from(F.range(1, 20)):filter(function(x) return x % 3 == 0 end):map(function(x) return x * 10 end):reduce(function(a, b) return a + b end, 0))

-- currying
local function curry(f, n)
  n = n or 2
  local function helper(args, k)
    return function(x)
      local a = { table.unpack(args) }
      a[#a + 1] = x
      if k == 1 then return f(table.unpack(a)) end
      return helper(a, k - 1)
    end
  end
  return helper({}, n)
end
print(curry(function(a, b, c) return a + b * c end, 3)(1)(2)(3))

-- immutability by convention: return new tables instead of mutating
local function with(t, k, v) local c = {} for kk, vv in pairs(t) do c[kk] = vv end c[k] = v return c end
local p1 = { x = 1 }
local p2 = with(p1, "x", 2)
print(p1.x, p2.x)
