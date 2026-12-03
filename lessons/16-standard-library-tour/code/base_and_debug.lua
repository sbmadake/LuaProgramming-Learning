print(_VERSION, type(_G), _G._G == _G)
print(select("#"), select("#", nil), select(-1, "a", "b", "c"))
print(rawequal("a", "a"), rawlen({ 1, 2 }), rawlen("abc"), rawget(_G, "print") == print)
print(tostring(nil), tostring(12.0), tostring("x"), tonumber("0b1"), tonumber(" 0x1p4 "))
print(next({}), type(next))
print(#arg, type(os.time()), type(os.clock()))

-- load: compile code from strings
local f = load("return 1 + 2")
print(f())
local g = load("local a, b = ...; return a * b")
print(g(6, 7))
print(load("return +"))                                       -- nil + error message
local env = { x = 10 }
print(load("return x * 2", "chunk", "t", env)())
local parts = { "return ", "'built'", " .. ' in pieces'" }
local i = 0
print(load(function() i = i + 1; return parts[i] end)())

-- dofile / loadfile
local path = os.tmpname()
local fh = io.open(path, "w"); fh:write("return { answer = 42 }"); fh:close()
print(dofile(path).answer, loadfile(path)().answer)
os.remove(path)

-- debug library
local function whoCalledMe()
  local info = debug.getinfo(2, "nSl")
  return info.short_src:match("[^/]+$"), info.currentline
end
local file, line = whoCalledMe()
print(file, line)
local fi = debug.getinfo(print)
print(fi.what, fi.short_src)
print((debug.traceback("trace", 1):match("^[^\n]+")))

-- inspecting upvalues and locals
local secret = 123
local function peek() return secret end
print(debug.getupvalue(peek, 1))
debug.setupvalue(peek, 1, 456)
print(peek())
local function locals() local a, b = 1, 2; return debug.getlocal(1, 1), debug.getlocal(1, 2) end
print(locals())

-- a call counter using hooks
local calls = 0
debug.sethook(function() calls = calls + 1 end, "c")
local function noop() end
for _ = 1, 5 do noop() end
debug.sethook()
print("calls counted:", calls >= 5)
