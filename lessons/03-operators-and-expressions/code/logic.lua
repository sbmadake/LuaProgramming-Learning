-- and / or return one of their operands
print(nil or "default", false or nil, 0 or "zero is truthy", "a" and "b", nil and "never")

-- the ternary idiom
local age = 20
print(age >= 18 and "adult" or "minor")

-- default values for missing arguments
local function greet(name)
  name = name or "stranger"
  return "Hello, " .. name
end
print(greet(), greet("Ana"))

-- the ternary pitfall: x is false, so we fall through to y
print(true and false or "oops")

-- short-circuit protects against nil access
local config = nil
print(config and config.debug)       -- nil, no error
print(not nil, not 0, not not "x")

-- max using only and/or
local function max(a, b) return a > b and a or b end
print(max(3, 9), max(10, 2))
