-- 1. closure-based object: state is truly private
local function Counter(start)
  local count = start or 0                          -- private upvalue
  local self = {}
  function self.inc() count = count + 1; return self end
  function self.get() return count end
  return self
end
local c = Counter(5)
c.inc().inc()
print(c.get(), c.count)

-- 2. private table keyed by the object (weak keys so objects can be collected)
local private = setmetatable({}, { __mode = "k" })
local Person = {}
Person.__index = Person
function Person.new(name, ssn)
  local self = setmetatable({ name = name }, Person)
  private[self] = { ssn = ssn }
  return self
end
function Person:lastDigits() return private[self].ssn:sub(-4) end
local p = Person.new("Ana", "123-45-6789")
print(p.name, p.ssn, p:lastDigits())

-- 3. convention: leading underscore = "please don't touch"
local Config = { _cache = {} }
function Config.get(k) return Config._cache[k] end
print(Config.get("x"))

-- 4. proxy with __index/__newindex to validate writes
local function Typed(schema)
  local data = {}
  return setmetatable({}, {
    __index = data,
    __newindex = function(_, k, v)
      if type(v) ~= schema[k] then error(("field %s must be %s"):format(k, tostring(schema[k])), 2) end
      data[k] = v
    end,
  })
end
local u = Typed { name = "string", age = "number" }
u.name, u.age = "Ana", 30
print(u.name, u.age, pcall(function() u.age = "old" end))
