-- default values via __index
local function withDefault(t, d) return setmetatable(t, { __index = function() return d end }) end
local counts = withDefault({ a = 1 }, 0)
print(counts.a, counts.zzz)
counts.zzz = counts.zzz + 1
print(counts.zzz)

-- __index as a table = inheritance-like fallback chain
local defaults = { colour = "blue", size = 10 }
local obj = setmetatable({ size = 20 }, { __index = defaults })
print(obj.colour, obj.size, rawget(obj, "colour"))

-- read-only table
local function readOnly(t)
  return setmetatable({}, {
    __index = t,
    __newindex = function(_, k) error("attempt to modify read-only field '" .. tostring(k) .. "'", 2) end,
    __len = function() return #t end,
    __pairs = function() return pairs(t) end,
    __metatable = "locked",
  })
end
local days = readOnly({ "Mon", "Tue", "Wed" })
print(days[1], #days)
print(pcall(function() days[1] = "Sun" end))
print(getmetatable(days), pcall(setmetatable, days, {}))

-- tracking proxy
local function track(t, log)
  return setmetatable({}, {
    __index = function(_, k) log[#log + 1] = "read " .. tostring(k); return t[k] end,
    __newindex = function(_, k, v) log[#log + 1] = "write " .. tostring(k) .. "=" .. tostring(v); t[k] = v end,
  })
end
local log = {}
local p = track({ x = 1 }, log)
p.y = p.x + 1
print(table.concat(log, "; "))

-- __call and __tostring
local Greeter = setmetatable({}, {
  __call = function(self, name) return "Hello, " .. name end,
  __tostring = function() return "<Greeter>" end,
})
print(Greeter("Lua"), tostring(Greeter))

-- strings really have a metatable
print(getmetatable("").__index == string)

-- rawset / rawget bypass metamethods
local guarded = setmetatable({}, { __newindex = function() error("no!") end })
rawset(guarded, "ok", 1)
print(guarded.ok)
