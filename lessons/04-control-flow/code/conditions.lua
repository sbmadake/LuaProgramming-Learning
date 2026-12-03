local function grade(score)
  if score >= 90 then return "A"
  elseif score >= 75 then return "B"
  elseif score >= 50 then return "C"
  else return "F" end
end
print(grade(95), grade(80), grade(55), grade(10))

local function sign(n)
  if n > 0 then return 1 elseif n < 0 then return -1 end
  return 0
end
print(sign(-8), sign(0), sign(3))

-- any value works as a condition
local items = {}
if next(items) == nil then print("table is empty") end
if "" then print("empty string is truthy") end
