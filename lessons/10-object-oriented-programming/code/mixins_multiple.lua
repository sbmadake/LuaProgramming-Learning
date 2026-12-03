-- mixins: copy behaviour into a class
local Serializable = {
  serialize = function(self)
    local keys = {}
    for k in pairs(self) do keys[#keys + 1] = k end
    table.sort(keys)
    local parts = {}
    for _, k in ipairs(keys) do parts[#parts + 1] = k .. "=" .. tostring(self[k]) end
    return "{" .. table.concat(parts, ",") .. "}"
  end,
}
local Comparable = {
  equals = function(a, b) return a:serialize() == b:serialize() end,
}
local function include(class, ...)
  for _, mixin in ipairs { ... } do for k, v in pairs(mixin) do class[k] = v end end
end

local Point = {}; Point.__index = Point
include(Point, Serializable, Comparable)
function Point.new(x, y) return setmetatable({ x = x, y = y }, Point) end
print(Point.new(1, 2):serialize(), Point.new(1, 2):equals(Point.new(1, 2)), Point.new(1, 2):equals(Point.new(2, 1)))

-- multiple inheritance via an __index function
local function createClass(...)
  local parents = { ... }
  local c = {}
  setmetatable(c, { __index = function(_, k)
    for _, p in ipairs(parents) do
      local v = p[k]
      if v ~= nil then return v end
    end
  end })
  c.__index = c
  function c:new(o) o = o or {}; setmetatable(o, c); return o end
  return c
end
local Named = { getName = function(self) return self.name end }
local Aged = { getAge = function(self) return self.age end }
local NamedAged = createClass(Named, Aged)
local obj = NamedAged:new { name = "Ana", age = 30 }
print(obj:getName(), obj:getAge())
