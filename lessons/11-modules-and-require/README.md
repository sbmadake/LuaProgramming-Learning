# Lesson 11 – Modules & `require`

## Theory
A **module** is just a Lua file that returns a value (usually a table of functions).

```lua
-- mathx.lua
local M = {}
function M.square(x) return x * x end
return M

-- main.lua
local mathx = require("mathx")
print(mathx.square(5))
```
- `require("name")` searches `package.path` (templates like `./?.lua;./?/init.lua`), loads and runs the file **once**, caches the returned value in `package.loaded["name"]`, and returns it. Dots become directory separators: `require("util.strings")` → `util/strings.lua`.
- **Always declare module-level things `local`** and expose a table – no globals leak.
- A directory module uses `init.lua`.
- `package.path`, `package.cpath` (C libraries), `package.loaded`, `package.preload`, `package.searchers`.
- **Circular dependencies** – avoid, or require lazily inside functions.
- **Reloading** during development: `package.loaded["name"] = nil; require("name")`.
- **Passing the module name**: a module receives its name and file path as `...`.
- **Packaging**: **LuaRocks** is the package manager (`luarocks install <pkg>`); a rockspec describes a package (lesson 18).
- Namespacing: group related modules under a folder; return a table so users can alias: `local S = require("util.strings")`.

## Practical
`code/` is a mini project: `mathx.lua`, `util/strings.lua`, `util/init.lua`, `main.lua` (the entry point, run it from `code/`).
```bash
cd lessons/11-modules-and-require/code
lua main.lua
```

## Exercises
1. Create a `stack.lua` module and use it from two other files.
2. Build `shapes/init.lua` that re-exports `shapes/circle.lua` and `shapes/rect.lua`.
3. Write a module with private state (a counter) exposed through functions.

## Quiz
1. How many times does `require` run a module? *(once; cached in `package.loaded`)*
2. What should a module return? *(a table – its public API)*
3. How does `require("a.b")` locate the file? *(`a/b.lua` via `package.path`)*

## Summary
A module = a file returning a table; `require` caches it. Keep everything local.
