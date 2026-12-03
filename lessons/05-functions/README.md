# Lesson 05 – Functions

## Theory
- **Definition**: `local function add(a, b) return a + b end` (preferred) or `local add = function(a, b) ... end`. `function name()` without `local` creates a global.
- Functions are **first-class values**: store in variables/tables, pass as arguments, return from functions.
- **Multiple return values**: `return a, b`. A call in the *middle* of an expression list is truncated to one value; at the *end* it expands. Wrap in parentheses `(f())` to force one value.
- **Varargs**: `function f(...)`; use `select("#", ...)` for the count, `select(i, ...)` for the i-th and after, `table.pack(...)` / `{...}` to collect (beware `nil` holes), `table.unpack(t)` to expand.
- **Missing arguments are `nil`**, extra ones are ignored. Defaults: `x = x or 10` (or `if x == nil` when `false` is valid).
- **Named arguments**: pass a table: `connect{host = "a", port = 80}` (call syntax sugar: parentheses can be omitted for a single table or string literal argument).
- **Closures**: a function remembers the local variables of the scope where it was created (**upvalues**). Each call to the factory creates independent state.
- **Recursion**; **proper tail calls**: `return f(x)` does not grow the stack, so deep tail recursion is safe.
- **Method syntax**: `obj:method(a)` is sugar for `obj.method(obj, a)`.

## Practical
`basics.lua`, `varargs.lua`, `closures.lua`, `recursion.lua`.

## Exercises
1. Write `sum(...)` that adds any number of arguments.
2. Write `makeCounter(step)` returning a counter function.
3. Write `compose(f, g)`.
4. Compute `fib(30)` naively, then with memoisation – compare time with `os.clock()`.

## Quiz
1. What does `print((f()))` do if `f` returns 3 values? *(prints only the first)*
2. Why can tail recursion go very deep? *(tail calls reuse the stack frame)*
3. What is an upvalue? *(a local variable captured by a closure)*

## Summary
Functions are values; closures give you private state; varargs and multiple returns are built in.
