# Lua 5.4 cheat sheet

```lua
-- comments
--[[ block comment ]]
local x, y = 1, "text"          -- locals (always prefer)
local PI <const> = 3.14159      -- constant (5.4)

-- types: nil boolean number string function table userdata thread
-- falsy: only nil and false

-- operators:  + - * / // % ^   == ~= < > <= >=   and or not   ..   #   & | ~ << >> ~x

-- control
if a then ... elseif b then ... else ... end
while cond do ... end
repeat ... until cond
for i = 1, 10, 2 do ... end
for k, v in pairs(t) do ... end        for i, v in ipairs(arr) do ... end
goto continue ... ::continue::

-- functions
local function f(a, b, ...) return a + b, select("#", ...) end
local a, b = f(1, 2)
obj:method(x)                           -- obj.method(obj, x)

-- tables
local t = { 1, 2, 3, name = "Ana" }     t[#t + 1] = 4       t.name = nil
table.insert(t, v)  table.remove(t)  table.sort(t, cmp)  table.concat(t, ",")  table.unpack(t)

-- strings
s:upper() s:sub(i, j) s:find(p) s:match(p) s:gsub(p, r) s:format(...) s:rep(n) #s
for w in s:gmatch("%a+") do ... end

-- metatables
setmetatable(t, { __index = base, __newindex = f, __call = f, __tostring = f, __add = f, __eq = f, __lt = f, __len = f })

-- OOP
local C = {}; C.__index = C
function C.new(x) return setmetatable({ x = x }, C) end
function C:get() return self.x end

-- errors
local ok, err = pcall(f, ...)     error("msg")   error({code = 1})   assert(cond, "msg")
xpcall(f, debug.traceback)

-- coroutines
local co = coroutine.create(f)  coroutine.resume(co, ...)  coroutine.yield(...)  coroutine.wrap(f)

-- modules
local M = {}  function M.f() end  return M          -- file mod.lua
local mod = require("mod")

-- cleanup (5.4)
local f <close> = assert(io.open("x.txt"))
```
| Pattern | Meaning | | Pattern | Meaning |
|---|---|---|---|---|
| `.` | any char | | `%a` | letters |
| `%d` | digits | | `%s` | whitespace |
| `%w` | alphanumerics | | `%p` | punctuation |
| `*` `+` `-` `?` | repeat 0+/1+/lazy/0-1 | | `[abc]` `[^abc]` | set / negated set |
| `^` `$` | anchors | | `(...)` | capture |
| `%b()` | balanced | | `%f[%w]` | frontier |

| Command | Meaning |
|---|---|
| `lua file.lua args` | run a script |
| `lua -i file.lua` | run then open the REPL |
| `lua -e "print(1)"` | run a one-liner |
| `luac -o out.luac file.lua` | compile to bytecode |
| `luarocks install name` | install a package |
