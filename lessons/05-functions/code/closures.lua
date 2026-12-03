local function makeCounter(step)
  local count = 0                      -- upvalue: private state
  return function()
    count = count + (step or 1)
    return count
  end
end
local a, b = makeCounter(), makeCounter(10)
print(a(), a(), a(), b(), b())         -- independent state

-- a closure shared by two functions
local function makeAccount(balance)
  local function deposit(n) balance = balance + n; return balance end
  local function get() return balance end
  return { deposit = deposit, balance = get }
end
local acc = makeAccount(100)
acc.deposit(50)
print(acc.balance())                   -- 150; `balance` cannot be touched directly

-- each loop iteration creates a fresh local, so closures capture different values
local fns = {}
for i = 1, 3 do fns[i] = function() return i * i end end
print(fns[1](), fns[2](), fns[3]())

-- function composition and currying
local function compose(f, g) return function(...) return f(g(...)) end end
local inc = function(x) return x + 1 end
local dbl = function(x) return x * 2 end
print(compose(inc, dbl)(5), compose(dbl, inc)(5))

local function curry(f, a) return function(...) return f(a, ...) end end
print(curry(math.max, 10)(3, 99))

-- memoize
local function memoize(f)
  local cache = {}
  return function(n)
    local v = cache[n]
    if v == nil then v = f(n); cache[n] = v end
    return v
  end
end
local calls = 0
local slowSquare = memoize(function(n) calls = calls + 1; return n * n end)
slowSquare(4); slowSquare(4); slowSquare(4)
print("computed only", calls, "time")
