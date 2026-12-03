local function copy(t) return { table.unpack(t) } end

local function bubble(t)
  t = copy(t)
  for i = #t, 2, -1 do
    local swapped = false
    for j = 1, i - 1 do if t[j] > t[j + 1] then t[j], t[j + 1] = t[j + 1], t[j]; swapped = true end end
    if not swapped then break end
  end
  return t
end

local function insertion(t)
  t = copy(t)
  for i = 2, #t do
    local v, j = t[i], i - 1
    while j >= 1 and t[j] > v do t[j + 1] = t[j]; j = j - 1 end
    t[j + 1] = v
  end
  return t
end

local function mergeSort(t)
  if #t <= 1 then return t end
  local mid = #t // 2
  local l, r = mergeSort({ table.unpack(t, 1, mid) }), mergeSort({ table.unpack(t, mid + 1) })
  local out, i, j = {}, 1, 1
  while i <= #l and j <= #r do
    if l[i] <= r[j] then out[#out + 1] = l[i]; i = i + 1 else out[#out + 1] = r[j]; j = j + 1 end
  end
  for k = i, #l do out[#out + 1] = l[k] end
  for k = j, #r do out[#out + 1] = r[k] end
  return out
end

local function quick(t)
  if #t <= 1 then return t end
  local pivot, less, equal, more = t[#t // 2 + 1], {}, {}, {}
  for _, v in ipairs(t) do
    if v < pivot then less[#less + 1] = v elseif v > pivot then more[#more + 1] = v else equal[#equal + 1] = v end
  end
  local out = quick(less)
  for _, v in ipairs(equal) do out[#out + 1] = v end
  for _, v in ipairs(quick(more)) do out[#out + 1] = v end
  return out
end

local data = { 38, 27, 43, 3, 9, 82, 10, 3 }
for name, f in pairs { bubble = bubble, insertion = insertion, merge = mergeSort, quick = quick } do
  local sorted = f(data)
  local expected = copy(data); table.sort(expected)
  assert(table.concat(sorted, ",") == table.concat(expected, ","), name .. " is wrong")
end
print(table.concat(mergeSort(data), " "))
print(table.concat(data, " "), "(original untouched)")

-- searching
local function binarySearch(t, target)
  local lo, hi = 1, #t
  while lo <= hi do
    local mid = (lo + hi) // 2
    if t[mid] == target then return mid elseif t[mid] < target then lo = mid + 1 else hi = mid - 1 end
  end
  return nil
end
local sorted = quick(data)
print(binarySearch(sorted, 43), binarySearch(sorted, 5))

-- performance comparison: O(n^2) vs O(n log n)
local big = {}
math.randomseed(1)
for i = 1, 2000 do big[i] = math.random(100000) end
local t0 = os.clock(); bubble(big); local tb = os.clock() - t0
t0 = os.clock(); mergeSort(big); local tm = os.clock() - t0
print("merge sort faster than bubble sort on 2000 items:", tm < tb)

-- table.sort is not stable: sort by one key and see ties
local people = { { "Ana", 30 }, { "Bo", 25 }, { "Cy", 30 }, { "Di", 25 } }
table.sort(people, function(a, b) return a[2] < b[2] end)
print(people[1][2], people[2][2], people[3][2], people[4][2])     -- ages sorted; tie order is unspecified
