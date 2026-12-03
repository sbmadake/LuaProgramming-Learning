# Lesson 15 – Memory, Garbage Collection & To-Be-Closed Variables

## Theory
- Lua uses **automatic memory management**: an **incremental mark-and-sweep** collector (5.4 also offers a **generational** mode). An object is garbage when nothing reachable refers to it.
- **`collectgarbage(opt)`**: `"collect"` (full cycle), `"count"` (KB in use), `"step"`, `"incremental"`, `"generational"`, `"stop"`, `"restart"`, `"isrunning"`.
- **Weak tables** (`setmetatable(t, {__mode = "k" | "v" | "kv"})`): entries whose weak key/value is only referenced from weak tables are collected. Used for caches, "private data per object", memoization without leaks. Strings, numbers and booleans are *values*, never removed from weak tables.
- **Finalisers** `__gc`: called when an object is collected (set the `__gc` field **before** `setmetatable`). Not guaranteed to run promptly; avoid depending on them.
- **To-be-closed variables** (5.4): `local f <close> = open()`; when the variable goes out of scope (normal exit, `break`, `return` **or error**), its value's `__close(value, err)` metamethod is called – deterministic cleanup, Lua's answer to `try/finally`/RAII. The value must be `nil`, `false` or have a `__close` metamethod. `<const>` makes a variable read-only.
- **Memory leaks in Lua** = still-reachable garbage: global caches, closures capturing big tables, event listeners never removed.
- **Performance tips**:
  - use `local` (locals live in registers; globals are table lookups); cache `math.floor` etc. in locals for hot loops;
  - pre-size/avoid rehashing: filling arrays sequentially is fast; `table.concat` for strings;
  - avoid creating tables/closures in hot paths; reuse objects (pools);
  - use `#t` wisely, `ipairs` is fine; avoid `table.insert(t, 1, x)` / `remove(t, 1)` on big arrays;
  - measure with `os.clock()` before optimising; profile, don't guess.

## Practical
`gc_demo.lua`, `weak_tables.lua`, `close_demo.lua`, `performance.lua`.

## Exercises
1. Build a cache with weak values and show entries disappearing after `collectgarbage()`.
2. Write a `withFile(path, mode)` helper returning a closeable file object.
3. Measure string concatenation in a loop vs `table.concat`.

## Quiz
1. When is `__close` called? *(when the variable leaves scope – even on error)*
2. Which weak mode keeps keys alive only while referenced elsewhere? *(`"k"`)*
3. Why are locals faster than globals? *(register access vs table lookup)*

## Summary
Let the GC work, use weak tables for caches, `<close>` for deterministic cleanup, and measure performance.
