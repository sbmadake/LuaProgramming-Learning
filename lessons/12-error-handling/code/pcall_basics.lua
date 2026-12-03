local function risky(n)
  if n < 0 then error("negative input") end
  if n == 0 then error("zero input", 2) end            -- blame the caller
  if n > 100 then error({ code = 413, msg = "too big" }) end
  return math.sqrt(n)
end

print(pcall(risky, 16))
print(pcall(risky, -1))
print(pcall(function() risky(0) end))
local ok, err = pcall(risky, 500)
print(ok, type(err), err.code, err.msg)

-- error with level 0: message untouched
print(pcall(error, "plain message", 0))
print(pcall(error))                                    -- nil error value

-- common runtime errors
print(pcall(function() local t = nil; return t.x end))
print(pcall(function() return 1 + {} end))
print(pcall(function() return #5 end))
print(pcall(function() return "a" < 1 end))
print(pcall(function() undefinedFunction() end))
print(pcall(string.rep))

-- assert
print(pcall(assert, false))
print(pcall(assert, nil, "custom assertion message"))
print(select("#", assert(1, 2, 3)))
local f, msg = io.open("/definitely/not/here.txt")
print(f, msg)
print(pcall(assert, io.open("/definitely/not/here.txt")))

-- xpcall with traceback
local function inner() error("deep failure") end
local function outer() inner() end
local ok2, trace = xpcall(outer, debug.traceback)
print(ok2, (trace:match("^[^\n]+")))
print(trace:find("inner", 1, true) ~= nil)
print(xpcall(function(a, b) return a + b end, print, 3, 4))

-- error() called directly by pcall has no Lua caller, so no position is added
local _, e = pcall(error, "oops")
print(e)
