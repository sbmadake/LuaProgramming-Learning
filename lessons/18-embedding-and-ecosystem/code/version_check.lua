-- Detect the Lua implementation and write version-portable code
print("Version string:", _VERSION)
local impl = "PUC-Rio Lua"
if type(jit) == "table" then impl = "LuaJIT " .. (jit.version or "") end
print("Implementation:", impl)

-- feature detection, not version sniffing
local has = {
  integers = math.type ~= nil,
  utf8 = utf8 ~= nil,
  goto_ = load("goto x; ::x::") ~= nil,
  bitops = load("return 1 << 1") ~= nil,
  floordiv = load("return 7 // 2") ~= nil,
  close = load("local x <close> = nil") ~= nil,
  setfenv = setfenv ~= nil,
}
local names = {}
for k in pairs(has) do names[#names + 1] = k end
table.sort(names)
for _, k in ipairs(names) do print(string.format("%-10s %s", k, tostring(has[k]))) end

-- portable shims
local unpack = table.unpack or unpack
local pack = table.pack or function(...) return { n = select("#", ...), ... } end
print(unpack({ 1, 2, 3 }))
print(pack(nil, nil).n)

local function band(a, b)
  if has.bitops then return load("local a, b = ...; return a & b")(a, b) end
  return require("bit").band(a, b)
end
print(band(12, 10))
