# Lua interview questions (with short answers)

## Basics
1. **What is Lua?** A lightweight, embeddable, dynamically typed scripting language with a tiny C implementation.
2. **Lua's data types?** nil, boolean, number, string, function, table, userdata, thread.
3. **What is falsy in Lua?** Only `nil` and `false`.
4. **Index base?** 1 for arrays by convention and library functions.
5. **Integer vs float in 5.3+?** Numbers have two subtypes; `/` always yields a float, `//` is floor division.
6. **Local vs global?** `local` is lexically scoped and faster; globals live in `_G` (`_ENV`).
7. **How do you write not-equal?** `~=`.
8. **Is there a `continue`?** No; use `goto continue`.
9. **Is there `switch`?** No; use if/elseif or a table of functions.
10. **What does `#` return for tables with holes?** Any valid border - unreliable.

## Functions & closures
11. **Multiple return values?** Yes; truncated in the middle of lists and by parentheses.
12. **What is an upvalue / closure?** A captured outer local; the function + its upvalues is a closure.
13. **Varargs?** `...`, `select("#", ...)`, `table.pack`, `table.unpack`.
14. **Tail calls?** `return f(x)` reuses the stack frame - no stack growth.

## Tables & metatables
15. **Why are tables special?** They are the only data structure: arrays, maps, objects, modules.
16. **What is a metatable?** A table that customises another table's behaviour via metamethods.
17. **`__index` vs `__newindex`?** Read of absent key vs write to absent key.
18. **`rawget`/`rawset`?** Bypass metamethods.
19. **How do you implement classes?** `Class.__index = Class` + `setmetatable(obj, Class)`; inheritance via a metatable chain.
20. **Weak tables?** `__mode = "k"/"v"/"kv"` - entries do not keep objects alive.
21. **What does `__gc` do?** Finaliser called when an object is collected.
22. **What does `__close` do?** Called when a `<close>` variable goes out of scope.

## Strings
23. **Are strings mutable?** No - immutable byte sequences.
24. **Patterns vs regex?** Lua patterns are simpler: no alternation or counted repetition; `-` is lazy; `%` escapes.
25. **Efficient string building?** Collect parts in a table and `table.concat`.
26. **Length of a UTF-8 string?** `#s` counts bytes; use `utf8.len`.

## Errors & coroutines
27. **How do you handle errors?** `pcall`/`xpcall`, `error`, `assert`; return `nil, err` for expected failures.
28. **`pcall` vs `xpcall`?** xpcall takes a message handler (e.g. `debug.traceback`).
29. **What is a coroutine?** A function that can suspend (`yield`) and resume with its state - cooperative multitasking.
30. **Are coroutines threads?** No, they run one at a time inside a single OS thread.
31. **Use cases?** Generators, pipelines, schedulers, state machines.

## Modules, memory, performance
32. **How does `require` work?** Searches `package.path`, runs the file once, caches the result in `package.loaded`.
33. **Garbage collector?** Incremental mark-and-sweep (generational mode available in 5.4).
34. **Performance tips?** Use locals, avoid creating garbage in hot loops, `table.concat`, cache library functions.
35. **Lua vs LuaJIT vs Luau?** Reference implementation vs fast 5.1-based JIT with FFI vs Roblox's typed, sandboxed dialect.
36. **Embedding?** Host creates `lua_State`, pushes values/functions on the stack, calls `lua_pcall`.
37. **Sandboxing?** Run code with `load(code, name, "t", env)` and a restricted env table, plus an instruction hook.
