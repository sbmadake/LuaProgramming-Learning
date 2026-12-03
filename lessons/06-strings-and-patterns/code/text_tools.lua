local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
local function startswith(s, p) return s:sub(1, #p) == p end
local function endswith(s, p) return p == "" or s:sub(-#p) == p end

local function split(s, sep)
  local out, pos = {}, 1
  while true do
    local i, j = s:find(sep, pos, true)
    if not i then out[#out + 1] = s:sub(pos); break end
    out[#out + 1] = s:sub(pos, i - 1)
    pos = j + 1
  end
  return out
end

local function isPalindrome(s)
  s = s:lower():gsub("[^%w]", "")
  return s == s:reverse()
end

local function wordFreq(text)
  local freq = {}
  for w in text:lower():gmatch("%a+") do freq[w] = (freq[w] or 0) + 1 end
  local keys = {}
  for k in pairs(freq) do keys[#keys + 1] = k end
  table.sort(keys, function(a, b) if freq[a] ~= freq[b] then return freq[a] > freq[b] end return a < b end)
  return keys, freq
end

print("[" .. trim("  hi there \n") .. "]", startswith("lua", "lu"), endswith("lua", "ua"))
print(#split("a,b,,c", ","), table.concat(split("a,b,,c", ","), "|"))
print(isPalindrome("A man, a plan, a canal: Panama"), isPalindrome("hello"))

local keys, freq = wordFreq("the cat and the hat and the bat")
for i = 1, 3 do print(keys[i], freq[keys[i]]) end

print(("hello world"):gsub("(%w)(%w*)", function(a, b) return a:upper() .. b end))   -- Title Case
print(("camelCaseString"):gsub("(%u)", function(c) return "_" .. c:lower() end))
print(("%d items"):format(3), ("x"):rep(0) == "")
local email = "user@example.com"
print(email:match("^[%w._-]+@[%w-]+%.[%a.]+$") ~= nil, ("bad@@mail"):match("^[%w._-]+@[%w-]+%.[%a.]+$") ~= nil)
