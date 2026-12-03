-- @module : a tiny test framework (describe / it / assertions)
local M = { passed = 0, failed = 0, skipped = 0, failures = {} }
local depth, path = 0, {}

local function fullName(name) return table.concat(path, " > ") .. (#path > 0 and " > " or "") .. name end

function M.describe(name, body)
  path[#path + 1] = name
  print(string.rep("  ", #path - 1) .. name)
  body()
  path[#path] = nil
end

function M.it(name, body)
  local ok, err = xpcall(body, function(e) return debug.traceback(tostring(e), 2) end)
  local indent = string.rep("  ", #path)
  if ok then
    M.passed = M.passed + 1
    print(indent .. "PASS " .. name)
  else
    M.failed = M.failed + 1
    M.failures[#M.failures + 1] = fullName(name) .. ": " .. tostring(err):match("^[^\n]+")
    print(indent .. "FAIL " .. name .. "\n" .. indent .. "     " .. tostring(err):match("^[^\n]+"))
  end
end

function M.pending(name)
  M.skipped = M.skipped + 1
  print(string.rep("  ", #path) .. "SKIP " .. name)
end

local function show(v) return type(v) == "string" and string.format("%q", v) or tostring(v) end

function M.eq(actual, expected, msg)
  if actual ~= expected then
    error((msg and msg .. ": " or "") .. "expected " .. show(expected) .. " but got " .. show(actual), 2)
  end
end

function M.truthy(v, msg) if not v then error(msg or "expected a truthy value", 2) end end

function M.close(a, b, eps, msg)
  eps = eps or 1e-9
  if math.abs(a - b) > eps then error((msg or "values differ") .. ": " .. a .. " vs " .. b, 2) end
end

function M.throws(f, pattern)
  local ok, err = pcall(f)
  if ok then error("expected an error but none was raised", 2) end
  if pattern and not tostring(err):find(pattern) then
    error("error message " .. show(tostring(err)) .. " does not match " .. show(pattern), 2)
  end
end

function M.deepEq(a, b, msg)
  local function eq(x, y)
    if x == y then return true end
    if type(x) ~= "table" or type(y) ~= "table" then return false end
    for k, v in pairs(x) do if not eq(v, y[k]) then return false end end
    for k in pairs(y) do if x[k] == nil then return false end end
    return true
  end
  if not eq(a, b) then error((msg or "tables differ"), 2) end
end

function M.summary()
  print(("\n%d passed, %d failed, %d skipped"):format(M.passed, M.failed, M.skipped))
  return M.failed == 0
end

return M
