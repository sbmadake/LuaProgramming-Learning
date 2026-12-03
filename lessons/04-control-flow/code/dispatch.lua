-- Lua has no switch: use a table of functions
local ops = {
  ["+"] = function(a, b) return a + b end,
  ["-"] = function(a, b) return a - b end,
  ["*"] = function(a, b) return a * b end,
  ["/"] = function(a, b)
    if b == 0 then error("division by zero") end
    return a / b
  end,
}

local function calc(a, op, b)
  local f = ops[op]
  if not f then return nil, "unknown operator " .. tostring(op) end
  return f(a, b)
end

print(calc(6, "+", 3), calc(6, "*", 3), calc(6, "/", 4))
print(calc(1, "^", 2))
print(pcall(calc, 1, "/", 0))
