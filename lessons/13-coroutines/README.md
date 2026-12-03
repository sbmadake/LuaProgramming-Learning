# Lesson 13 – Coroutines

## Theory
A **coroutine** is a function that can **suspend** itself (`yield`) and be **resumed** later, keeping its local state. Coroutines give cooperative multitasking inside a single OS thread – no locks, no data races, but they must yield voluntarily.

| Function | Purpose |
|---|---|
| `coroutine.create(f)` | create a suspended coroutine (type `thread`) |
| `coroutine.resume(co, ...)` | start/continue; returns `true, yielded/returned values…` or `false, err` |
| `coroutine.yield(...)` | suspend; the values go to `resume`; the next `resume`'s arguments become `yield`'s return values |
| `coroutine.status(co)` | `"suspended"`, `"running"`, `"normal"`, `"dead"` |
| `coroutine.wrap(f)` | returns a function that resumes the coroutine; errors propagate |
| `coroutine.isyieldable()` | can the current code yield? |
| `coroutine.running()` | current coroutine + is-main flag |
| `coroutine.close(co)` | kill a suspended coroutine and close its `<close>` variables (5.4) |

- **Generators**: `coroutine.wrap` + `yield` inside a loop = easy iterators (recursive tree traversal, permutations).
- **Producer/consumer** pipelines, **state machines**, **schedulers** for game objects/async tasks, **pause-able scripts** in games (`wait(2)`).
- Data passes both ways through `resume` / `yield`.
- You can yield across `pcall` in 5.2+; you cannot yield across a C-call boundary (e.g. inside `table.sort` comparator) – you get "attempt to yield across a C-call boundary".
- A dead coroutine cannot be resumed ("cannot resume dead coroutine").

## Practical
`basics.lua`, `generators.lua`, `scheduler.lua`.

## Exercises
1. Generator of the first N Fibonacci numbers.
2. Producer → filter → consumer pipeline.
3. A scheduler that runs 3 tasks round-robin.
4. Traverse a binary tree in-order with a coroutine iterator.

## Quiz
1. Do coroutines run in parallel? *(no – cooperative, one at a time)*
2. What does `resume` return when the coroutine yields? *(`true` plus the yielded values)*
3. Difference between `create` and `wrap`? *(wrap returns a function and propagates errors)*

## Summary
Coroutines let you write "pausable" code in a straight line: generators, pipelines and schedulers.
