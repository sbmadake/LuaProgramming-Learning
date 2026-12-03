local s = "Hello, Lua"
print(#s, s:len(), s:upper(), s:lower(), s:reverse())
print(s:sub(1, 5), s:sub(-3), s:sub(8), s:sub(3, -3))
print(("ab"):rep(3, "-"), ("x"):byte(), string.char(72, 105))
print(s:find("Lua"), s:find("l", 1, true), s:find("xyz"))

local long = [[
first line
second "quoted" line]]
print(long)
print("tab:\t| newline escape:\\n | unicode: \u{263A} | hex: \x41")

-- format
print(string.format("%5d|%-5d|%05d", 42, 42, 42))
print(string.format("%.2f %10.3f %e %g", 3.14159, 2.5, 12345.678, 0.0001))
print(string.format("%s %q %x %X %o %c %%", "text", "a\nb", 255, 255, 8, 65))
print(string.format("%-10s|%10s|", "left", "right"))

-- comparison and sorting are by bytes
print("apple" < "banana", "Zebra" < "apple")

-- building strings efficiently
local parts = {}
for i = 1, 5 do parts[#parts + 1] = "item" .. i end
print(table.concat(parts, ", "))

-- strings are immutable
local t = "abc"
local u = t:upper()
print(t, u)
