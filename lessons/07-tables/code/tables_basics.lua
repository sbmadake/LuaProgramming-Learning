local arr = { "a", "b", "c" }
print(arr[1], arr[3], arr[4], #arr)
arr[#arr + 1] = "d"
print(#arr, table.concat(arr, ","))

local person = { name = "Ana", age = 30, ["favourite colour"] = "teal" }
print(person.name, person["age"], person["favourite colour"])
person.age = person.age + 1
person.email = "ana@example.com"
person.name = nil                      -- deletes the key
print(person.name, person.age, person.email)

-- mixed table and computed keys
local mixed = { 10, 20, x = 1, [3] = 30, [1 + 3] = 40 }
print(#mixed, mixed.x, mixed[4])

-- nested tables
local company = {
  name = "Acme",
  employees = { { name = "Bo", skills = { "lua", "c" } }, { name = "Cy", skills = {} } },
}
print(company.employees[1].skills[2], #company.employees[2].skills)

-- reference semantics
local a = { 1, 2 }
local b = a
b[1] = 99
print(a[1], a == b, { 1 } == { 1 })

-- any value can be a key
local k = {}
local weird = { [k] = "table key", [true] = "bool key", [1.5] = "float key" }
print(weird[k], weird[true], weird[1.5])
print(pcall(function() local t = {}; t[nil] = 1 end))
-- 1 and 1.0 are the same key
local t = {}
t[1.0] = "one"
print(t[1])

-- traversal
for i, v in ipairs({ "x", "y", nil, "z" }) do io.write(i, "=", v, " ") end print()
local count = 0
for _ in pairs({ a = 1, b = 2, 3, 4 }) do count = count + 1 end
print("pairs visited", count)
