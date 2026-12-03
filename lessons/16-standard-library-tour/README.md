# Lesson 16 – Standard Library Tour

## Theory
| Library | Highlights |
|---|---|
| **base** | `print`, `type`, `tostring`, `tonumber`, `pairs/ipairs/next`, `select`, `rawget/rawset/rawequal/rawlen`, `getmetatable/setmetatable`, `pcall/xpcall/error/assert`, `load`, `dofile`, `loadfile`, `collectgarbage`, `warn`, `_G`, `_VERSION` |
| **math** | `floor ceil abs max min sqrt exp log sin cos tan asin acos atan fmod modf tointeger type ult random randomseed pi huge maxinteger mininteger` |
| **string** | lesson 06 + `string.pack/unpack/packsize` for binary data |
| **table** | lesson 07 |
| **utf8** | lesson 06 |
| **io / os** | lesson 14 |
| **coroutine** | lesson 13 |
| **debug** | `traceback`, `getinfo`, `sethook`, `getlocal`, `getupvalue`, `setupvalue` – introspection; not for everyday logic |
| **package** | lesson 11 |

### Notes
- **Random numbers**: `math.random()` → float in [0,1); `math.random(m)` → 1..m; `math.random(m, n)`. In 5.4 the generator is seeded randomly at start-up; call `math.randomseed(42)` for **reproducible** sequences.
- **`math.floor` returns an integer** when representable. `math.fmod` follows C semantics (truncation), `%` follows floor semantics.
- **`load(chunk [, chunkname, mode, env])`** compiles a string/function into a function – the basis of metaprogramming (lesson 17).
- **`select("#", ...)`**, **`rawequal`**, **`next`** – small but important primitives.
- **`string.pack`** converts numbers to bytes (`"<I4"` = little-endian 4-byte unsigned): handy for binary protocols.
- **`debug.getinfo(f or level, "nSl")`** gives name, source and line – useful for logging and test frameworks.
- `os.exit(true)` closes the state when passed `true` as 2nd arg.

## Practical
`math_demo.lua`, `base_and_debug.lua`, `pack_demo.lua`.

## Exercises
1. Shuffle an array (Fisher–Yates) with a fixed seed.
2. Round a number to *n* decimals.
3. Write `getCallerInfo()` using `debug.getinfo`.
4. Encode/decode a 16-bit integer with `string.pack`.

## Quiz
1. How do you get reproducible random numbers? *(`math.randomseed(n)`)*
2. What does `math.floor(3.7)` return? *(3, an integer)*
3. Which library inspects the call stack? *(`debug`)*

## Summary
The standard library is small; knowing it well means you rarely need extra dependencies.
