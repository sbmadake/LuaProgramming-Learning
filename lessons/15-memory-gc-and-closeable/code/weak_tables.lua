-- weak values: a cache that never keeps objects alive by itself
local cache = setmetatable({}, { __mode = "v" })
local function load(name)
  local obj = cache[name]
  if not obj then obj = { name = name }; cache[name] = obj end
  return obj
end

local keep = load("keep-me")
load("temporary")                                  -- nobody holds it
collectgarbage()
print(cache["keep-me"] ~= nil, cache["temporary"] == nil)
keep = nil
collectgarbage()
print(cache["keep-me"] == nil)

-- weak keys: attach private data to objects without preventing their collection
local meta = setmetatable({}, { __mode = "k" })
local obj = {}
meta[obj] = "secret"
print(meta[obj])
obj = nil
collectgarbage()
local n = 0
for _ in pairs(meta) do n = n + 1 end
print("entries left:", n)

-- numbers and strings are values, not collectable objects, so they stay in weak tables
local w = setmetatable({}, { __mode = "v" })
w[1], w[2], w[3] = "string", 42, {}
collectgarbage()
print(w[1], w[2], w[3])

-- ephemeron-friendly memoize
local function memoizeWeak(f)
  local c = setmetatable({}, { __mode = "k" })
  return function(t)
    local v = c[t]
    if v == nil then v = f(t); c[t] = v end
    return v
  end
end
local size = memoizeWeak(function(t) local n = 0 for _ in pairs(t) do n = n + 1 end return n end)
print(size({ 1, 2, 3 }))
