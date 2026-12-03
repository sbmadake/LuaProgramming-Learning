-- to-be-closed variables (Lua 5.4)
local function resource(name, log)
  return setmetatable({ name = name }, {
    __close = function(self, err)
      log[#log + 1] = "close " .. self.name .. (err and (" (error: " .. tostring(err):gsub("^.-:%d+: ", "") .. ")") or "")
    end,
  })
end

local log = {}
do
  local a <close> = resource("A", log)
  local b <close> = resource("B", log)
  log[#log + 1] = "using A and B"
end                                                 -- closed in reverse order: B then A
print(table.concat(log, " | "))

-- closed on error too
log = {}
local ok, err = pcall(function()
  local r <close> = resource("R", log)
  error("failure inside")
end)
print(ok, table.concat(log, " | "))

-- closed on break / return
log = {}
for i = 1, 3 do
  local r <close> = resource("loop" .. i, log)
  if i == 2 then break end
end
print(table.concat(log, " | "))

-- files are closeable
local path = os.tmpname()
do
  local f <close> = assert(io.open(path, "w"))
  f:write("auto-closed\n")
end
print(io.open(path):read("l"))
os.remove(path)

-- a withFile helper
local function openFile(p, mode)
  local f = assert(io.open(p, mode))
  return setmetatable({ f = f }, {
    __index = function(_, k) return function(self, ...) return f[k](f, ...) end end,
    __close = function() f:close(); print("file closed by __close") end,
  })
end
do
  local h <close> = openFile(path, "w")
  h:write("hello")
end
os.remove(path)

-- nil and false are allowed
do local x <close> = nil; local y <close> = false end

-- <const>
local LIMIT <const> = 10
print(LIMIT * 2)
print(load("local x <const> = 1; x = 2"))
-- generic for with a closing value (4th value)
local function iter()
  local i = 0
  return function() i = i + 1; if i <= 2 then return i end end, nil, nil,
    setmetatable({}, { __close = function() print("iterator closed") end })
end
for v in iter() do io.write(v, " ") end
print()
