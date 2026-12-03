# Lesson 06 – Strings & Patterns

## Theory
- Strings are **immutable byte sequences** (any bytes, including `\0`). Literals: `"..."`, `'...'`, long form `[[...]]` / `[==[...]==]` (no escapes, spans lines).
- Escapes: `\n \t \\ \" \xXX \ddd \u{XXXX} \z`.
- **Methods**: strings share a metatable with `__index = string`, so `s:upper()` ≡ `string.upper(s)`. Core functions: `len`, `sub`, `upper`, `lower`, `rep`, `reverse`, `byte`, `char`, `format`, `find`, `match`, `gmatch`, `gsub`.
- **Indexing** is 1-based and negative indexes count from the end: `("hello"):sub(-3)` → `"llo"`.
- **`string.format`**: `%d %i %u %f %g %e %s %q %x %X %o %c %%` with width/precision/flags.
- **Lua patterns** (not regex!):
  | Class | Matches | | Quantifier | Meaning |
  |---|---|---|---|---|
  | `.` | any char | | `*` | 0 or more (greedy) |
  | `%a` | letters | | `+` | 1 or more |
  | `%d` | digits | | `-` | 0 or more (lazy) |
  | `%l` `%u` | lower/upper | | `?` | 0 or 1 |
  | `%s` | whitespace | | `^` `$` | anchors |
  | `%w` | alphanumeric | | `( )` | captures |
  | `%p` | punctuation | | `%b()` | balanced pair |
  | `[set]` `[^set]` | sets | | `%f[set]` | frontier |
  Uppercase class = complement (`%D` non-digit). `%` escapes magic characters: `%.`
- `find` → start, end, captures; `match` → captures (or whole match); `gmatch` → iterator; `gsub(s, pattern, repl [, n])` → new string, count; `repl` may be a string (`%1`), table, or function.
- **Concatenating in loops is O(n²)**: collect pieces in a table and `table.concat`.
- **`utf8` library** (5.3+): `utf8.len`, `utf8.char`, `utf8.codepoint`, `utf8.codes`, `utf8.offset`. `#s` counts **bytes**.

## Practical
`string_basics.lua`, `patterns.lua`, `text_tools.lua`, `utf8_demo.lua`.

## Exercises
1. Check if a string is a palindrome (ignore case/punctuation).
2. Split `"a,b,,c"` on commas keeping empty fields.
3. Count word frequencies in a paragraph.
4. Validate an email address with a pattern (a simple one).
5. Write `trim`, `startswith`, `endswith`.

## Quiz
1. Is `-` in a pattern a range or a quantifier? *(lazy quantifier outside a set; range inside `[a-z]`)*
2. What does `#"héllo"` return? *(6 – bytes, not characters)*
3. Why use `table.concat`? *(avoids quadratic string building)*

## Summary
Strings are immutable bytes; Lua patterns are small but powerful; use `utf8` for characters.
