local function sum(...)
  local total = 0
  for i = 1, select("#", ...) do
    total = total + (select(i, ...))
  end
  return total
end
print(sum(), sum(1, 2, 3), sum(10, 20))

local function describe(...)
  local args = table.pack(...)          -- keeps n, even with nils
  print("count:", args.n)
  for i = 1, args.n do io.write(tostring(args[i]), " ") end
  print()
end
describe(1, nil, 3, nil)

print(#{ 1, nil, 3 })                   -- length with holes is unreliable!
print(select("#", 1, nil, 3, nil))      -- 4: reliable

local t = { 10, 20, 30 }
print(table.unpack(t))
print(select(2, "a", "b", "c"))         -- b c
print(math.max(table.unpack(t)))

-- forwarding arguments
local function logged(f)
  return function(...)
    print("calling with", select("#", ...), "args")
    return f(...)
  end
end
print(logged(math.min)(5, 2, 8))
