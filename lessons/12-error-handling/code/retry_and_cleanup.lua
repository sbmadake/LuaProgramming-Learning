-- retry with a flaky function
local attempts = 0
local function flaky()
  attempts = attempts + 1
  if attempts < 3 then error("temporary failure #" .. attempts, 0) end
  return "success after " .. attempts .. " attempts"
end

local function retry(f, times)
  local lastErr
  for i = 1, times do
    local ok, res = pcall(f)
    if ok then return res end
    lastErr = res
    print("  attempt " .. i .. " failed: " .. res)
  end
  return nil, "gave up: " .. lastErr
end
print(retry(flaky, 5))
attempts = -10
print(retry(flaky, 2))

-- manual cleanup with pcall
local function withResource(name, body)
  local res = { name = name, open = true }
  print("open " .. name)
  local ok, err = pcall(body, res)
  res.open = false
  print("close " .. name)                           -- always runs
  if not ok then error(err, 0) end
end
print(pcall(withResource, "db", function(r) error("query failed") end))
withResource("file", function(r) print("using " .. r.name) end)

-- nil, err convention
local function parsePort(s)
  local n = tonumber(s)
  if not n then return nil, "not a number: " .. tostring(s) end
  if n < 1 or n > 65535 then return nil, "out of range: " .. n end
  return math.tointeger(n)
end
for _, s in ipairs { "8080", "abc", "70000" } do
  local port, err = parsePort(s)
  print(s, port or err)
end
