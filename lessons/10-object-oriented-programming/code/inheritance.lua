local Animal = {}
Animal.__index = Animal
function Animal.new(name, sound)
  return setmetatable({ name = name, sound = sound or "..." }, Animal)
end
function Animal:speak() return self.name .. " says " .. self.sound end
function Animal:kind() return "animal" end

local Dog = setmetatable({}, { __index = Animal })     -- Dog inherits from Animal
Dog.__index = Dog
function Dog.new(name)
  local self = Animal.new(name, "woof")                -- call parent constructor
  return setmetatable(self, Dog)                       -- then re-tag with Dog
end
function Dog:kind() return "dog" end                   -- override
function Dog:fetch() return self.name .. " fetches!" end
function Dog:speak()                                   -- extend the parent's behaviour
  return Animal.speak(self) .. " (wags tail)"
end

local Puppy = setmetatable({}, { __index = Dog })
Puppy.__index = Puppy
function Puppy.new(name) return setmetatable(Dog.new(name), Puppy) end
function Puppy:kind() return "puppy" end

local a, d, p = Animal.new("Generic"), Dog.new("Rex"), Puppy.new("Bit")
for _, x in ipairs { a, d, p } do print(x:kind(), "|", x:speak()) end
print(d:fetch(), p:fetch())
print(pcall(function() return a:fetch() end))

-- instanceof helper
local function isInstance(obj, class)
  local mt = getmetatable(obj)
  while mt do
    if mt == class then return true end
    local parent = getmetatable(mt)
    mt = parent and parent.__index
  end
  return false
end
print(isInstance(p, Puppy), isInstance(p, Dog), isInstance(p, Animal), isInstance(d, Puppy))

-- polymorphism with shapes
local Shape = {}; Shape.__index = Shape
function Shape:area() error("abstract method") end
function Shape:describe() return string.format("%s with area %.2f", self.name, self:area()) end
local Circle = setmetatable({}, { __index = Shape }); Circle.__index = Circle
function Circle.new(r) return setmetatable({ name = "circle", r = r }, Circle) end
function Circle:area() return math.pi * self.r ^ 2 end
local Rect = setmetatable({}, { __index = Shape }); Rect.__index = Rect
function Rect.new(w, h) return setmetatable({ name = "rectangle", w = w, h = h }, Rect) end
function Rect:area() return self.w * self.h end
for _, s in ipairs { Circle.new(1), Rect.new(2, 3) } do print(s:describe()) end
print(pcall(function() return setmetatable({ name = "?" }, Shape):describe() end))
