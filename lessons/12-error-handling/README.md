# Lesson 12 – Error Handling

## Theory
- **Raising**: `error(message [, level])`. `level` decides which function the position info points to (1 = the function calling `error`, 2 = its caller). If the message is not a string (e.g. a table), no position is added – perfect for structured errors.
- **`assert(v [, message])`**: raises if `v` is falsy; returns all its arguments otherwise: `local f = assert(io.open(path))`.
- **Protected calls**: `pcall(f, ...)` → `true, results...` or `false, err`. `xpcall(f, handler, ...)` calls `handler(err)` **at the point of the error**, so `debug.traceback` shows the full stack.
- **Convention**: functions that can fail "normally" return `nil, errmsg` (e.g. `io.open`, `tonumber`); `error` is for programmer mistakes and unexpected conditions.
- **Error objects**: tables with fields (`code`, `message`) + `__tostring` metamethod give rich handling.
- **Rethrow**: `error(err, 0)` to keep the original message without extra position.
- **Cleanup**: Lua has no `finally`; use `pcall` then clean up, or **to-be-closed variables** (`local f <close> = ...`, lesson 15).
- **Runtime errors** you will see: *attempt to index a nil value*, *attempt to call a nil value*, *attempt to perform arithmetic on a nil value*, *attempt to compare number with nil*, *bad argument #1 to ...*, *stack overflow*.
- **Coroutines** have their own error handling: `coroutine.resume` returns `false, err`.
- Warnings: `warn("msg")` (5.4), enabled with `warn("@on")`.

## Practical
`pcall_basics.lua`, `error_objects.lua`, `retry_and_cleanup.lua`.

## Exercises
1. `safeDivide(a, b)` returning `nil, "division by zero"`.
2. A `try(f, catch, finally)` helper.
3. Custom error type `ValidationError` with a `field` property.
4. Retry a flaky function up to 3 times.

## Quiz
1. Difference between `pcall` and `xpcall`? *(xpcall runs a message handler with the stack still intact)*
2. How do you throw a table? *(`error({code = 1})`)*
3. What does `assert(false, "x")` do? *(raises "x")*

## Summary
Return `nil, err` for expected failures, `error` for bugs, catch with `pcall`, trace with `xpcall`.
