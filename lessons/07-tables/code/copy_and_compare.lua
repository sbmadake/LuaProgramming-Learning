local function shallowCopy(t)
  local c = {}
  for k, v in pairs(t) do c[k] = v end
  return c
end

local function deepCopy(v, seen)
  if type(v) ~= "table" then return v end
  seen = seen or {}
  if seen[v] then return seen[v] end             -- handles cycles
  local c = {}
  seen[v] = c
  for k, val in pairs(v) do c[deepCopy(k, seen)] = deepCopy(val, seen) end
  return setmetatable(c, getmetatable(v))
end

local function deepEqual(a, b)
  if a == b then return true end
  if type(a) ~= "table" or type(b) ~= "table" then return false end
  for k, v in pairs(a) do if not deepEqual(v, b[k]) then return false end end
  for k in pairs(b) do if a[k] == nil then return false end end
  return true
end

local original = { 1, { 2, 3 }, name = "x" }
local sh, dp = shallowCopy(original), deepCopy(original)
original[2][1] = 99
print(sh[2][1], dp[2][1])                         -- shallow shares the inner table
print(deepEqual({ 1, { 2 } }, { 1, { 2 } }), deepEqual({ 1 }, { 2 }), deepEqual(dp, original))

local cyc = { name = "loop" }
cyc.self = cyc
local c2 = deepCopy(cyc)
print(c2.self == c2, c2 ~= cyc)

-- serialise a table to Lua source (sorted keys for stable output)
local function serialize(v, indent)
  indent = indent or ""
  if type(v) == "string" then return string.format("%q", v) end
  if type(v) ~= "table" then return tostring(v) end
  local keys = {}
  for k in pairs(v) do keys[#keys + 1] = k end
  table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  local lines = {}
  for _, k in ipairs(keys) do
    local ks = type(k) == "string" and k:match("^[%a_][%w_]*$") and k or "[" .. serialize(k) .. "]"
    lines[#lines + 1] = indent .. "  " .. ks .. " = " .. serialize(v[k], indent .. "  ") .. ","
  end
  return "{\n" .. table.concat(lines, "\n") .. "\n" .. indent .. "}"
end
print(serialize({ name = "Ana", tags = { "a", "b" }, nested = { x = 1.5, ok = true } }))
