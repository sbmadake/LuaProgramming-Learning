print(("hello world 2026"):match("%d+"))                       -- first number
print(("key = value"):match("^(%w+)%s*=%s*(%w+)$"))           -- two captures
print(("2026-12-03"):match("(%d+)-(%d+)-(%d+)"))
print(("  padded  "):match("^%s*(.-)%s*$") .. "|")             -- trim

-- gmatch iterates over all matches
for word in ("the quick brown fox"):gmatch("%a+") do io.write(word, ";") end print()
for k, v in ("a=1, b=2, c=3"):gmatch("(%w+)=(%w+)") do io.write(k, "->", v, " ") end print()

-- gsub: string, table and function replacements
print(("hello world"):gsub("o", "0"))
print(("hello world"):gsub("(%w+)", "<%1>"))
print(("$name is $age"):gsub("%$(%w+)", { name = "Ana", age = 30 }))
print(("1 2 3"):gsub("%d", function(d) return tonumber(d) * 2 end))
print(("abc"):gsub("", "-"))

-- anchors, lazy vs greedy
print(("<b>bold</b><i>it</i>"):match("<(.-)>"))                -- lazy: b
print(("<b>bold</b><i>it</i>"):match("<(.*)>"))                -- greedy
print(("f(a(b)c) d"):match("%b()"))                           -- balanced
print(("THE (quick) fox"):find("%((%a+)%)"))                  -- positions + capture
print(("hello"):find("l+"))
print(("a.b"):find(".", 1, true), ("a.b"):find("%."))         -- plain vs escaped

-- character sets
print(("a1b22c333"):gsub("[^%d]", ""))
print(("Hello World"):gsub("%u", string.lower))
print(("x=10;y=20"):match("y=(%d+)"))
-- frontier pattern: whole-word replace
print(("cat concat cat"):gsub("%f[%a]cat%f[%A]", "dog"))
