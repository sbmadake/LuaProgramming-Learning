-- Fibonacci: memoised
local memo = {}
local function fib(n) if n <= 2 then return 1 end memo[n] = memo[n] or fib(n - 1) + fib(n - 2) return memo[n] end
print(fib(10), fib(50), fib(90))

-- Coin change: minimum number of coins
local function minCoins(coins, amount)
  local dp = { [0] = 0 }
  for a = 1, amount do
    dp[a] = math.huge
    for _, c in ipairs(coins) do if c <= a and dp[a - c] + 1 < dp[a] then dp[a] = dp[a - c] + 1 end end
  end
  return dp[amount] == math.huge and -1 or dp[amount]
end
print(minCoins({ 1, 5, 10, 25 }, 63), minCoins({ 2 }, 3), minCoins({ 1, 3, 4 }, 6))

-- Longest common subsequence
local function lcs(a, b)
  local dp = {}
  for i = 0, #a do dp[i] = {} for j = 0, #b do dp[i][j] = 0 end end
  for i = 1, #a do for j = 1, #b do
    if a:sub(i, i) == b:sub(j, j) then dp[i][j] = dp[i - 1][j - 1] + 1
    else dp[i][j] = math.max(dp[i - 1][j], dp[i][j - 1]) end
  end end
  local i, j, out = #a, #b, {}
  while i > 0 and j > 0 do
    if a:sub(i, i) == b:sub(j, j) then table.insert(out, 1, a:sub(i, i)); i, j = i - 1, j - 1
    elseif dp[i - 1][j] >= dp[i][j - 1] then i = i - 1 else j = j - 1 end
  end
  return dp[#a][#b], table.concat(out)
end
print(lcs("AGGTAB", "GXTXAYB"))

-- 0/1 knapsack
local function knapsack(items, capacity)
  local dp = {}
  for w = 0, capacity do dp[w] = 0 end
  for _, it in ipairs(items) do
    for w = capacity, it.weight, -1 do dp[w] = math.max(dp[w], dp[w - it.weight] + it.value) end
  end
  return dp[capacity]
end
print(knapsack({ { weight = 1, value = 1 }, { weight = 3, value = 4 }, { weight = 4, value = 5 }, { weight = 5, value = 7 } }, 7))

-- Edit distance
local function editDistance(a, b)
  local prev = {}
  for j = 0, #b do prev[j] = j end
  for i = 1, #a do
    local cur = { [0] = i }
    for j = 1, #b do
      local cost = a:sub(i, i) == b:sub(j, j) and 0 or 1
      cur[j] = math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
    end
    prev = cur
  end
  return prev[#b]
end
print(editDistance("kitten", "sitting"), editDistance("lua", "lua"))

-- run-length encoding and anagrams
-- (Lua patterns cannot repeat a back-reference like (.)%1*, so we scan manually)
local function rle(s)
  local out, i = {}, 1
  while i <= #s do
    local c, j = s:sub(i, i), i
    while s:sub(j + 1, j + 1) == c do j = j + 1 end
    out[#out + 1] = c .. (j - i + 1)
    i = j + 1
  end
  return table.concat(out)
end
print(rle("aaabccdddd"))
local function isAnagram(a, b)
  local function sig(s) local t = {} for ch in s:lower():gmatch("%a") do t[#t + 1] = ch end table.sort(t) return table.concat(t) end
  return sig(a) == sig(b)
end
print(isAnagram("Listen", "Silent"), isAnagram("abc", "abd"))
