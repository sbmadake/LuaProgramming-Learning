# Lesson 09 – Metatables & Metamethods

## Theory
A **metatable** is an ordinary table attached to another table (`setmetatable(t, mt)`, `getmetatable(t)`) that defines how `t` behaves for operations it doesn't normally support. Behaviour is customised through **metamethods** – fields whose names start with two underscores.

| Metamethod | Triggered by |
|---|---|
| `__index` | reading a missing key (table **or** function) |
| `__newindex` | assigning to a missing key |
| `__call` | `t(...)` |
| `__tostring` | `tostring(t)` / `print(t)` |
| `__len` | `#t` |
| `__eq` `__lt` `__le` | `==`, `<`, `<=` |
| `__add` `__sub` `__mul` `__div` `__mod` `__pow` `__unm` `__idiv` | arithmetic |
| `__concat` | `..` |
| `__band` `__bor` `__bxor` `__shl` `__shr` `__bnot` | bitwise |
| `__close` | leaving scope of a `<close>` variable |
| `__gc` | garbage collection (finaliser) |
| `__mode` | weak tables (`"k"`, `"v"`, `"kv"`) |
| `__pairs` | `pairs(t)` |
| `__metatable` | protects the metatable from `getmetatable/setmetatable` |

- **`__index` chain**: lookup `t.k` → raw table → metatable's `__index` (table: continue the lookup there; function: call it).
- **`rawget`, `rawset`, `rawequal`, `rawlen`** bypass metamethods.
- Typical uses: default values, read-only tables, proxies/tracking, operator overloading (vectors, fractions), objects/classes (lesson 10), sandboxing.
- `__eq` is only tried when both operands are tables (or both userdata) and not already raw-equal.
- Strings have a metatable whose `__index` is the `string` library – that's why `("x"):upper()` works.

## Practical
`defaults_and_proxies.lua`, `operators_overloading.lua`, `vector.lua` (a module used later).

## Exercises
1. Make a table that returns `0` for any missing numeric key.
2. Make a table that logs every assignment.
3. Implement a `Fraction` type with `+`, `*`, `==`, `<`, `tostring`.
4. Make a constant table that errors on modification.

## Quiz
1. `__index` vs `__newindex`? *(read of missing key vs write to missing key)*
2. How do you read a field without triggering `__index`? *(`rawget`)*
3. Can `__index` be a function? *(yes: `function(t, k)`)*

## Summary
Metatables let you change the meaning of operators and lookups – the basis for OOP in Lua.
