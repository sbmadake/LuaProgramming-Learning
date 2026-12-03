# Common pitfalls (read before debugging!)

1. **Arrays start at 1**, not 0. `t[0]` works but `#t`, `ipairs` and `table.*` ignore it.
2. **`~=` is "not equal"** (not `!=`).
3. **Only `nil` and `false` are falsy** – `0` and `""` are truthy.
4. **Forgetting `local`** creates a global: slow and a source of bugs. Use luacheck or strict mode (lesson 17).
5. **`.` vs `:`** – `obj:method()` passes `self`; `obj.method()` does not.
6. **`#t` with holes** (`{1, nil, 3}`) is unreliable. Keep arrays as proper sequences; use `table.pack(...).n`.
7. **`and/or` ternary breaks when the middle value is falsy**: `cond and false or "x"` always gives `"x"`.
8. **Multiple returns are truncated** in the middle of expression lists and by parentheses: `print((f()))`.
9. **`string.gsub` returns two values** (string, count) – wrap in parentheses when you need only the string.
10. **Strings are immutable**; building one in a loop with `..` is O(n²) – use `table.concat`.
11. **`pairs` order is unspecified** – sort the keys if order matters.
12. **Don't add keys while traversing** with `pairs`; assigning `nil` to existing keys is OK.
13. **Integer vs float**: `/` always returns a float (`4 / 2 == 2.0`); use `//` for floor division. `3 == 3.0` is true but `math.type` differs.
14. **Comparing different types** with `<` raises an error; `==` just returns `false`.
15. **Shared mutable state in class tables** (e.g. `Class.items = {}`) is shared by all instances – create per-instance tables in `new`.
16. **Closures capture variables, not values** – but each loop iteration gets a fresh local.
17. **`require` caches modules** – edit a module and re-run the program, or clear `package.loaded[name]` while developing.
18. **Patterns are not regular expressions**: no alternation `|`, no `{n,m}`, `-` is a lazy quantifier, `%` is the escape character. Quantifiers cannot be applied to a back-reference.
19. **`os.clock()` is CPU time**, `os.time()` is wall-clock seconds.
20. **Comments**: `--[[ ... ]]` block comments end at the first `]]`; use `--[==[ ... ]==]` for text containing `]]`.
