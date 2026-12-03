print(tonumber("42"), tonumber("3.5"), tonumber("0x10"), tonumber("abc"), tonumber("  7  "))
print(tonumber("101", 2), tonumber("ff", 16), tonumber("zz", 36))
print(tostring(42), tostring(nil), tostring(true))
print(math.tointeger(3.0), math.tointeger(3.5))

print("10" + 5, "3" * "4", 10 .. 20)      -- automatic coercion
print("10" == 10, tonumber("10") == 10)   -- no coercion for ==
print(#tostring(12345))

print(string.format("%d %5.2f %s %q %x %05d", 42, 3.14159, "hi", "quote\"d", 255, 42))
print(7 // 2, -7 // 2, 7 % -3, 7.5 // 2)  -- floor division and modulo follow the floor rule
print(1 / 0, -1 / 0, 0 / 0)               -- inf, -inf, nan (may print as -nan on some platforms)
print(math.floor(3.7), math.ceil(3.2), math.abs(-4), math.max(1, 9, 3), math.min(4, 2))
print(string.format("%.3f", math.pi), math.sqrt(16), math.huge)
