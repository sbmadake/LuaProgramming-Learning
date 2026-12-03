local t = { 5, 2, 8 }
table.insert(t, 9)               -- append
table.insert(t, 1, 0)            -- insert at position
print(table.concat(t, " "))
print(table.remove(t), table.remove(t, 1), table.concat(t, " "))

table.sort(t)
print(table.concat(t, " "))
table.sort(t, function(a, b) return a > b end)
print(table.concat(t, " "))

local people = { { name = "Cy", age = 25 }, { name = "Ana", age = 31 }, { name = "Bo", age = 25 } }
table.sort(people, function(a, b)
  if a.age ~= b.age then return a.age < b.age end
  return a.name < b.name
end)
for _, p in ipairs(people) do io.write(p.name, "(", p.age, ") ") end print()

local words = { "pear", "Apple", "fig" }
table.sort(words, function(a, b) return a:lower() < b:lower() end)
print(table.concat(words, ","))

print(table.unpack({ 1, 2, 3 }))
print(table.unpack({ 1, 2, 3 }, 2))
local packed = table.pack("a", nil, "c")
print(packed.n, packed[1], packed[2], packed[3])

local moved = table.move({ 1, 2, 3 }, 1, 3, 2, { 0 })     -- copy into a new table starting at 2
print(table.concat(moved, ","))
print(table.concat({}, ","), table.concat({ 1, 2, 3 }, "-", 2, 3))
print(next({}), next({ 10 }))
print(select("#", table.unpack({}, 1, 3)))
