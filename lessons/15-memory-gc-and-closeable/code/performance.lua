local function time(label, f)
  local t = os.clock()
  f()
  return os.clock() - t
end

-- 1. string building
local slow = time("concat", function() local s = "" for i = 1, 20000 do s = s .. i end end)
local fast = time("table.concat", function() local t = {} for i = 1, 20000 do t[#t + 1] = i end table.concat(t) end)
print("table.concat faster than ..:", fast < slow)

-- 2. locals vs globals
gcounter = 0
local globalTime = time("global", function() for i = 1, 3e6 do gcounter = gcounter + 1 end end)
local localTime = time("local", function() local c = 0 for i = 1, 3e6 do c = c + 1 end end)
print("locals faster than globals:", localTime < globalTime)

-- 3. caching library functions
local floor = math.floor
local viaGlobal = time("math.floor", function() for i = 1, 2e6 do local _ = math.floor(i / 3) end end)
local viaLocal = time("local floor", function() for i = 1, 2e6 do local _ = floor(i / 3) end end)
print("cached function not slower:", viaLocal <= viaGlobal * 1.2)

-- 4. append idioms
local a = time("t[#t+1]", function() local t = {} for i = 1, 5e5 do t[#t + 1] = i end end)
local b = time("table.insert", function() local t = {} for i = 1, 5e5 do table.insert(t, i) end end)
local c = time("t[i]", function() local t = {} for i = 1, 5e5 do t[i] = i end end)
print("t[i] is the cheapest append:", c <= a * 1.5 and c <= b * 1.5)

-- 5. removing from the front is O(n)
local front = time("remove(t,1)", function() local t = {} for i = 1, 3e4 do t[i] = i end for _ = 1, 3e4 do table.remove(t, 1) end end)
local back = time("remove(t)", function() local t = {} for i = 1, 3e4 do t[i] = i end for _ = 1, 3e4 do table.remove(t) end end)
print("removing at the end is faster:", back < front)

-- 6. memoisation
local function fib(n) if n < 2 then return n end return fib(n - 1) + fib(n - 2) end
local cache = {}
local function fibm(n) if n < 2 then return n end local v = cache[n] if v then return v end v = fibm(n - 1) + fibm(n - 2) cache[n] = v return v end
print(time("fib(27)", function() fib(27) end) > time("fibm(27)", function() fibm(27) end))
