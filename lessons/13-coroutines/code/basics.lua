local co = coroutine.create(function(a, b)
  print("start", a, b)
  local c = coroutine.yield(a + b)               -- suspends, hands a+b to resume
  print("got", c)
  local d, e = coroutine.yield(c * 2)
  print("got", d, e)
  return "finished", 99
end)

print(coroutine.status(co))
print(coroutine.resume(co, 1, 2))                -- true  3
print(coroutine.status(co))
print(coroutine.resume(co, 10))                  -- true  20
print(coroutine.resume(co, "x", "y"))            -- true  finished  99
print(coroutine.status(co))
print(coroutine.resume(co))                      -- false cannot resume dead coroutine

-- errors inside a coroutine are returned by resume
local bad = coroutine.create(function() error("boom") end)
print(coroutine.resume(bad))

-- wrap: errors propagate
local w = coroutine.wrap(function() coroutine.yield(1); coroutine.yield(2) end)
print(w(), w(), w())                             -- 1 2 nothing(returns no values when finished)
print(pcall(w))

-- running / isyieldable
print(coroutine.isyieldable(), select(2, coroutine.running()))
coroutine.wrap(function() print(coroutine.isyieldable(), select(2, coroutine.running())) end)()

-- status "normal": a coroutine that resumed another
local outer
outer = coroutine.create(function()
  local inner = coroutine.create(function() print("outer is", coroutine.status(outer)) end)
  coroutine.resume(inner)
end)
coroutine.resume(outer)

-- closing a suspended coroutine
local c2 = coroutine.create(function() coroutine.yield() end)
coroutine.resume(c2)
print(coroutine.close(c2), coroutine.status(c2))

-- can't yield across a C boundary such as table.sort's comparator
local c3 = coroutine.create(function() table.sort({ 3, 2, 1 }, function(a, b) coroutine.yield(); return a < b end) end)
print(coroutine.resume(c3))
