local function fact(n) if n <= 1 then return 1 end return n * fact(n - 1) end
print(fact(10), fact(20))

-- NOTE: a local function can call itself because `local function f` declares f first.
-- `local f = function() return f() end` would NOT see itself.

local function fib(n) if n < 2 then return n end return fib(n - 1) + fib(n - 2) end
local memo = {}
local function fibm(n)
  if n < 2 then return n end
  if memo[n] then return memo[n] end
  local v = fibm(n - 1) + fibm(n - 2)
  memo[n] = v
  return v
end
local t0 = os.clock()
local slow = fib(27)
local t1 = os.clock()
local fast = fibm(80)
print(slow, fast, t1 - t0 > (os.clock() - t1))

-- proper tail call: does not overflow the stack
local function loop(n, acc)
  if n == 0 then return acc end
  return loop(n - 1, acc + 1)          -- tail call
end
print(loop(1000000, 0))

-- non-tail recursion overflows
local function depth(n) return 1 + depth(n + 1) end
local ok, err = pcall(depth, 1)
print(ok, (tostring(err):gsub("^.-:%d+: ", "")))

-- Towers of Hanoi
local moves = 0
local function hanoi(n, from, to, via)
  if n == 0 then return end
  hanoi(n - 1, from, via, to)
  moves = moves + 1
  hanoi(n - 1, via, to, from)
end
hanoi(10, "A", "C", "B")
print("hanoi(10) moves:", moves)
