local function add(a, b) return a + b end
local square = function(x) return x * x end
print(add(2, 3), square(7))

-- multiple returns
local function minmax(t)
  local lo, hi = math.huge, -math.huge
  for _, v in ipairs(t) do
    if v < lo then lo = v end
    if v > hi then hi = v end
  end
  return lo, hi
end
local lo, hi = minmax({ 4, 9, 1, 7 })
print(lo, hi)
print(minmax({ 5, 6 }), "end")       -- truncated to the first value in the middle
print("start", minmax({ 5, 6 }))     -- expanded at the end
print((minmax({ 5, 6 })))            -- parentheses force one value

-- missing / extra arguments
local function show(a, b) print(a, b) end
show(1)
show(1, 2, 3)

-- defaults
local function greet(name, greeting)
  greeting = greeting or "Hello"
  return greeting .. ", " .. (name or "world")
end
print(greet(), greet("Ana"), greet("Ana", "Hi"))

-- named arguments via a table; call sugar drops the parentheses
local function connect(opts)
  return string.format("%s:%d", opts.host or "localhost", opts.port or 80)
end
print(connect { host = "example.com", port = 8080 })
print(connect {})

-- functions as values
local ops = { add = add, square = square }
print(ops.add(1, 1), ops["square"](4))
local function apply(f, ...) return f(...) end
print(apply(math.max, 3, 8, 5))

-- method syntax sugar
local obj = { n = 10 }
function obj:inc(by) self.n = self.n + (by or 1); return self end
obj:inc():inc(5)
print(obj.n)
