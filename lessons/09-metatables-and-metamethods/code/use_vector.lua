local Vector = require("vector")
local a, b = Vector.new(3, 4), Vector.new(1, 2)
print(a + b, a - b, a * 2, 2 * a, a * b)
print(a:length(), a:normalized(), a == Vector.new(3, 4), #a)
