-- iterate a dictionary in key order
local function sortedPairs(t, cmp)
  local keys = {}
  for k in pairs(t) do keys[#keys + 1] = k end
  table.sort(keys, cmp)
  local i = 0
  return function()
    i = i + 1
    local k = keys[i]
    if k ~= nil then return k, t[k] end
  end
end

local scores = { zoe = 90, adam = 70, mia = 82 }
for name, score in sortedPairs(scores) do print(name, score) end
print("-- by score descending")
for name, score in sortedPairs(scores, function(a, b) return scores[a] > scores[b] end) do print(name, score) end
