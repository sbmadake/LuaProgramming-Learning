# Lesson 02 – Values, Types & Variables

## Theory
Lua is **dynamically typed**: values have types, variables do not. There are 8 basic types:

| Type | Example | Notes |
|---|---|---|
| `nil` | `nil` | "no value"; also what unset variables hold |
| `boolean` | `true`, `false` | **only `nil` and `false` are falsy** – `0` and `""` are truthy! |
| `number` | `42`, `3.14`, `0xFF`, `1e3` | 5.3+ has two subtypes: **integer** and **float** (`math.type`) |
| `string` | `"text"`, `'text'`, `[[long]]` | immutable byte sequences |
| `function` | `function() end` | first-class values |
| `table` | `{1, 2, x = 3}` | the only compound type |
| `userdata` | file handles | host (C) data |
| `thread` | coroutine | lesson 13 |

- `type(x)` returns the type name as a string.
- **Variables**: `local x = 5` (scoped to the block) vs global `x = 5` (stored in `_G`). **Always prefer `local`** – faster and avoids accidental sharing.
- **Multiple assignment**: `a, b = 1, 2`, swap with `a, b = b, a`; extra values are dropped, missing become `nil`.
- **Attributes** (5.4): `local x <const> = 10`, `local f <close> = ...`.
- **Conversions**: `tonumber("42")`, `tostring(42)`, `math.tointeger(3.0)`. Strings convert to numbers automatically in arithmetic (`"10" + 5 == 15`), but not the other way in comparisons (`"10" == 10` is `false`).
- **Scope**: blocks are `do ... end`, function bodies, loops, `if` branches.

## Practical
`types.lua`, `scope.lua`, `conversions.lua`.

## Exercises
1. Show that `0` is truthy by using it in an `if`.
2. Swap two variables without a temporary.
3. Print the type of every value in `{1, 1.5, "a", true, nil, print, {}}`.

## Quiz
1. Which values are falsy? *(`nil` and `false` only)*
2. Result of `type(nil)`? *(`"nil"` - a string)*
3. `math.type(10 / 2)`? *(`"float"` - `/` always gives a float)*

## Summary
8 types, only `nil`/`false` are falsy, use `local` by default.
