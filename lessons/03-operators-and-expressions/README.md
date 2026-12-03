# Lesson 03 – Operators & Expressions

## Theory
| Category | Operators |
|---|---|
| Arithmetic | `+ - * / // % ^` and unary `-` (`//` floor division, `^` power, `/` always float) |
| Comparison | `== ~= < > <= >=` (note **`~=` means not-equal**) |
| Logical | `and or not` – short-circuit, return one of their operands |
| String | `..` concatenation, `#` length |
| Bitwise (5.3+) | `& | ~ << >>` and unary `~` (bitwise NOT), `~` binary = XOR |
| Table | `#t` length, `t[k]`, `t.k` |

- **`and` / `or` return operands, not booleans**: `a or b` = "a, or b if a is falsy"; `cond and x or y` is Lua's ternary (careful if `x` can be falsy).
- **Precedence** (high → low): `^`, unary (`not # - ~`), `* / // %`, `+ -`, `..` (right associative), `<< >>`, `&`, `~`, `|`, comparisons, `and`, `or`. Use parentheses when unsure.
- **Equality**: values of different types are never equal; tables, functions compare by **reference**.
- **Comparing**: only numbers with numbers, strings with strings (alphabetical, byte order). Mixed → error.
- **Integer overflow** wraps; float division by zero gives `inf`/`nan` while integer `//` or `%` by zero is an error.

## Practical
`operators.lua`, `logic.lua`.

## Exercises
1. Write `max(a, b)` using only `and`/`or`.
2. Check whether a number is even using `%` and again using `&`.
3. Predict, then verify: `2 ^ 3 ^ 2` and `-2 ^ 2`.

## Quiz
1. How do you write "not equal"? *(`~=`)*
2. What does `nil or "default"` return? *(`"default"`)*
3. Is `..` left or right associative? *(right)*

## Summary
Use `and`/`or` for defaults, parenthesise when in doubt, remember `~=`.
