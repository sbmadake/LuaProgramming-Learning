-- a small reusable class() helper
local function class(parent)
  local c = {}
  c.__index = c
  if parent then setmetatable(c, { __index = parent }) end
  c.super = parent
  c.new = function(...)
    local obj = setmetatable({}, c)
    if obj.init then obj:init(...) end
    return obj
  end
  return c
end

local Person = class()
function Person:init(name) self.name = name end
function Person:greet() return "Hi, I'm " .. self.name end
Person.__tostring = function(p) return "Person(" .. p.name .. ")" end

local Student = class(Person)
function Student:init(name, school)
  Person.init(self, name)                          -- or self.super.init(self, name)
  self.school = school
end
function Student:greet() return Person.greet(self) .. " from " .. self.school end
Student.__tostring = Person.__tostring

local s = Student.new("Ana", "MIT")
print(s:greet(), tostring(s), s.super == Person)

-- instance counting
local Widget = class()
Widget.instances = 0
function Widget:init() Widget.instances = Widget.instances + 1 end
Widget.new(); Widget.new(); Widget.new()
print("widgets created:", Widget.instances)

-- pitfall: a table in the class is SHARED by all instances
local Bad = class()
Bad.items = {}
function Bad:add(x) table.insert(self.items, x) end
local b1, b2 = Bad.new(), Bad.new()
b1:add("x")
print("shared by mistake:", #b2.items)
