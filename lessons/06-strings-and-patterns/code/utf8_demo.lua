local s = "héllo wörld ☺"
print(#s, utf8.len(s))                       -- bytes vs characters
print(utf8.char(72, 233, 9786))
print(utf8.codepoint("é"), utf8.codepoint("☺"))
for pos, code in utf8.codes("aé☺") do
  print(pos, code, utf8.char(code))
end
-- reverse by characters (s:reverse() would break multibyte chars)
local chars = {}
for _, c in utf8.codes("añb") do table.insert(chars, 1, utf8.char(c)) end
print(table.concat(chars))
print(utf8.offset("aé☺", 3))                 -- byte position of the 3rd character
print(("aé☺"):match(utf8.charpattern))
print(utf8.len("\xff"))                      -- nil, position of the invalid byte
