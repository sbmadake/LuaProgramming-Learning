-- @module : required by main.lua
local M = {}

local callCount = 0                       -- private module state

function M.square(x) callCount = callCount + 1; return x * x end
function M.cube(x) callCount = callCount + 1; return x * x * x end
function M.calls() return callCount end

function M.gcd(a, b)
  while b ~= 0 do a, b = b, a % b end
  return a
end

M.PI2 = math.pi * 2
print("[mathx loaded as '" .. tostring(...) .. "']")   -- runs only once, on first require
return M
