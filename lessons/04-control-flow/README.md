# Lesson 04 – Control Flow

## Theory
```lua
if cond then ... elseif cond2 then ... else ... end

while cond do ... end
repeat ... until cond            -- body runs at least once; cond can see the body's locals
for i = start, stop, step do ... end   -- numeric for (stop and step evaluated once)
for k, v in pairs(t) do ... end        -- generic for (lesson 08)
```
- **Numeric for**: the loop variable is a fresh local copy – modifying it does not change iteration. Float steps are allowed but beware rounding.
- `break` leaves the innermost loop. Lua has **no `continue`**; use `goto continue` with a `::continue::` label at the end of the loop body.
- `goto` can jump to any visible label in the same function (not into a local's scope).
- There is **no `switch`**: use if/elseif chains or a **table of functions** (dispatch table).
- Conditions accept any value (truthy/falsy rules from lesson 02).

## Practical
`conditions.lua`, `loops.lua`, `dispatch.lua`.

## Exercises
1. FizzBuzz 1–30.
2. Print all primes below 50.
3. Print a multiplication table using nested loops.
4. Implement a mini calculator with a dispatch table.

## Quiz
1. Does `repeat ... until` always run once? *(yes)*
2. How do you emulate `continue`? *(`goto continue` + label)*
3. Does Lua have `switch`? *(no – use tables)*

## Summary
`if`, `while`, `repeat`, two kinds of `for`; use `goto` for continue and tables for switch.
