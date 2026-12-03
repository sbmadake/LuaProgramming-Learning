-- structured errors
local ValidationError = {}
ValidationError.__index = ValidationError
ValidationError.__tostring = function(e) return "ValidationError(" .. e.field .. "): " .. e.message end
local function newValidationError(field, message)
  return setmetatable({ field = field, message = message }, ValidationError)
end

local function validateUser(u)
  if type(u.name) ~= "string" or #u.name == 0 then error(newValidationError("name", "required")) end
  if type(u.age) ~= "number" or u.age < 0 then error(newValidationError("age", "must be a non-negative number")) end
  return true
end

local function try(f, catch, finally)
  local ok, err = pcall(f)
  if not ok and catch then catch(err) end
  if finally then finally() end
  return ok
end

for _, user in ipairs { { name = "Ana", age = 30 }, { name = "", age = 5 }, { name = "Bo", age = -1 } } do
  try(function() validateUser(user); print("valid:", user.name) end,
    function(e)
      if getmetatable(e) == ValidationError then print("invalid ->", tostring(e)) else error(e, 0) end
    end,
    function() io.write("(checked) ") end)
  print()
end

-- rethrowing unknown errors unchanged
print(pcall(function()
  local ok, e = pcall(error, "disk exploded", 0)
  if not ok then error(e, 0) end
end))

-- errors inside xpcall handlers receive the original error value
print(xpcall(function() error({ code = 7 }) end, function(e) return "handled code " .. e.code end))

-- warnings (5.4)
warn("@on")
warn("this goes to stderr")
warn("@off")
