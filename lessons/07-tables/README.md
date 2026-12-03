# Lesson 07 – Tables

## Theory
The **table** is Lua's only data structure: an associative array that serves as array, dictionary, set, record, object, module and namespace.

- **Constructors**: `{}`, `{10, 20, 30}` (array part), `{name = "Ana", age = 30}` (hash part), mixed, `{[1+1] = "x", ["a key"] = 1}`.
- **Access**: `t[k]` and `t.name` (sugar for `t["name"]`). Missing keys give `nil`. Assigning `nil` deletes a key. Any value except `nil` and NaN can be a key.
- **Arrays** use integer keys starting at **1**. `#t` returns a *border* – reliable only for **sequences** (no holes). Don't put `nil` into arrays; use `table.pack` / explicit `n`.
- **Reference semantics**: `a = b` copies the reference. Copy with a loop (shallow) or recursion (deep).
- **table library**: `insert(t, [pos,] v)`, `remove(t [, pos])`, `concat(t, sep)`, `sort(t [, cmp])` (not stable; comparator must be a strict ordering), `unpack`, `pack`, `move`.
- **Iteration**: `ipairs` (1..n until first nil, in order), `pairs` (all keys, **unspecified order**), numeric `for i = 1, #t`.
- **Modifying during traversal**: assigning `nil` to existing fields is allowed; adding new keys is not.
- **Patterns**: stack (`insert`/`remove` at end), queue (two indexes), set (`set[x] = true`), 2-D grids (`grid[r][c]`), records, sparse arrays, **multi-dimensional**, string-keyed counters.
- **Performance**: appending with `t[#t + 1] = v` is fast; `table.insert(t, 1, v)` and `table.remove(t, 1)` are O(n).

## Practical
`tables_basics.lua`, `table_library.lua`, `table_patterns.lua`, `copy_and_compare.lua`.

## Exercises
1. Reverse an array in place.
2. Remove duplicates from an array (keeping order).
3. Merge two dictionaries (second wins).
4. Group a list of words by their first letter.
5. Transpose a 2-D matrix.

## Quiz
1. What is `#{1, 2, nil, 4}`? *(unreliable: 4 or 2 – don't rely on it)*
2. How do you delete a key? *(assign nil)*
3. Is `pairs` ordered? *(no)*

## Summary
Tables do everything; keep arrays as proper sequences and remember reference semantics.
