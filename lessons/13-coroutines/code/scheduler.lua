-- a tiny cooperative scheduler with simulated time
local tasks, now = {}, 0

local function spawn(name, f) tasks[#tasks + 1] = { name = name, co = coroutine.create(f), wakeAt = 0 } end
local function wait(seconds) coroutine.yield(seconds) end      -- called from inside tasks

local log = {}
local function say(...) log[#log + 1] = string.format("[t=%d] ", now) .. table.concat({ ... }, " ") end

spawn("walker", function()
  for step = 1, 3 do say("walker step", step); wait(2) end
  say("walker done")
end)
spawn("blinker", function()
  for i = 1, 4 do say("blink", i); wait(1) end
end)
spawn("greeter", function() say("hello"); wait(5); say("goodbye") end)

while #tasks > 0 do
  for i = #tasks, 1, -1 do
    local t = tasks[i]
    if t.wakeAt <= now then
      local ok, delay = coroutine.resume(t.co)
      if not ok then print("task error:", delay); table.remove(tasks, i)
      elseif coroutine.status(t.co) == "dead" then table.remove(tasks, i)
      else t.wakeAt = now + (delay or 0) end
    end
  end
  now = now + 1
end
for _, line in ipairs(log) do print(line) end
