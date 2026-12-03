-- strict mode: catch typos in global names
local declared = {}
setmetatable(_G, {
  __newindex = function(t, k, v)
    local info = debug.getinfo(2, "S")
    if info and info.what ~= "main" and info.what ~= "C" then
      error("assign to undeclared variable '" .. tostring(k) .. "'", 2)
    end
    declared[k] = true
    rawset(t, k, v)
  end,
  __index = function(_, k)
    if not declared[k] then error("variable '" .. tostring(k) .. "' is not declared", 2) end
    return nil
  end,
})

counter = 0                                           -- allowed: assigned at the main chunk level
print(counter)
print(pcall(function() return countr + 1 end))        -- typo is caught
print(pcall(function() newGlobal = 5 end))            -- assignment inside a function is caught

-- a safe lookup without triggering the error
print(rawget(_G, "doesNotExist"))
