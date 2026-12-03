-- _ENV: free names are fields of _ENV
x = "global x"
print(_ENV.x, _G.x, _ENV == _G)

local function withEnv()
  local _ENV = { print = print, x = "inner x" }    -- a new scope for free names
  print(x)
  y = "stored in the local env"
  return _ENV
end
local e = withEnv()
print(e.y, y)

-- sandboxing with load
local safe = {
  print = print, math = math, string = string, tostring = tostring, pairs = pairs, ipairs = ipairs,
}
local function run(code, instructionLimit)
  local fn, err = load(code, "sandboxed", "t", safe)
  if not fn then return false, err end
  local co = coroutine.create(fn)
  if instructionLimit then
    debug.sethook(co, function() error("instruction limit exceeded", 0) end, "", instructionLimit)
  end
  local ok, res = coroutine.resume(co)
  return ok, res
end
print(run("return math.sqrt(16) + #string.rep('a', 3)"))
print(run("return os.time()"))                       -- os is not in the sandbox
print(run("io.open('/etc/passwd')"))
print(run("while true do end", 100000))
print(run("return (", nil))

-- the sandbox is just a table, so you can pre-load variables into it
safe.config = { debug = true }
print(run("return config.debug"))

-- templates using load + gsub
local function render(template, vars)
  return (template:gsub("%${(%w+)}", function(name) return tostring(vars[name]) end))
end
print(render("Hello ${name}, you are ${age}", { name = "Ana", age = 30 }))

-- code generation: build a specialised function from a string
local function makePower(n)
  local body = "return function(x) return " .. string.rep("x", n, " * ") .. " end"
  return load(body)()
end
print(makePower(3)(4), makePower(5)(2))
