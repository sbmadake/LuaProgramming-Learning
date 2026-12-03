-- @module : imported by other lessons with require("vector")
local Vector = {}
Vector.__index = Vector

function Vector.new(x, y) return setmetatable({ x = x, y = y }, Vector) end
function Vector:length() return math.sqrt(self.x ^ 2 + self.y ^ 2) end
function Vector:dot(o) return self.x * o.x + self.y * o.y end
function Vector:normalized() local l = self:length(); return Vector.new(self.x / l, self.y / l) end

Vector.__add = function(a, b) return Vector.new(a.x + b.x, a.y + b.y) end
Vector.__sub = function(a, b) return Vector.new(a.x - b.x, a.y - b.y) end
Vector.__mul = function(a, b)
  if type(a) == "number" then return Vector.new(a * b.x, a * b.y) end
  if type(b) == "number" then return Vector.new(a.x * b, a.y * b) end
  return a:dot(b)
end
Vector.__eq = function(a, b) return a.x == b.x and a.y == b.y end
Vector.__tostring = function(v) return "(" .. v.x .. ", " .. v.y .. ")" end
Vector.__len = function(v) return 2 end

return Vector
