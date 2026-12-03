-- @module
local S = {}
function S.trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
function S.capitalize(s) return (s:gsub("^%l", string.upper)) end
function S.split(s, sep)
  local out = {}
  for piece in (s .. sep):gmatch("(.-)" .. sep:gsub("%p", "%%%0")) do out[#out + 1] = piece end
  return out
end
return S
