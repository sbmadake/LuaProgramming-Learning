# Lesson 08 – Iterators & the Generic `for`

## Theory
```lua
for var1, var2 in explist do body end
```
`explist` evaluates to **three values**: an iterator function `f`, a state `s`, and an initial control value `c`. Each step calls `f(s, c)`; the first result becomes the new control value; the loop stops when it is `nil`.

- **`ipairs(t)`** → iterates `1, 2, 3, …` until `t[i] == nil`.
- **`pairs(t)`** → uses `next`; visits every key in unspecified order; honours the `__pairs` metamethod.
- **`next(t, k)`** → raw traversal primitive; `next(t) == nil` tests emptiness.
- **Stateless iterators**: all state in `(s, c)` (like `ipairs`) – cheap, no closure.
- **Closure iterators**: the iterator keeps state in upvalues (`io.lines`, `string.gmatch`).
- **Coroutine iterators**: use `coroutine.wrap` for recursive traversals (lesson 13).
- **Sorted traversal**: collect keys, sort, iterate.
- 5.4 adds a **fourth value** (closing value) in the generic for – used for to-be-closed resources.

## Practical
`custom_iterators.lua`, `sorted_pairs.lua`.

## Exercises
1. Write `range(a, b, step)` as a closure iterator.
2. Write `chars(s)` that iterates over characters.
3. Write `reverseIpairs(t)` as a stateless iterator.
4. Write `zip(a, b)` iterating two arrays together.

## Quiz
1. When does a generic `for` stop? *(when the first value returned is nil)*
2. Which iterator style needs no closure? *(stateless)*
3. Does `pairs` guarantee order? *(no)*

## Summary
A generic `for` is just a protocol of three values; you can build any iterator you need.
