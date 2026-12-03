# Lesson 17 – Metaprogramming & Functional Programming

## Theory
### Functional style
Functions are values, so Lua supports map/filter/reduce, composition, currying, partial application, memoisation, immutability-by-convention and pipelines. Use closures to build small reusable pieces.

### Metaprogramming tools
- **`load`**: compile code at runtime (code generation, templates, config files, DSLs). `load(code, name, "t", env)` runs it in a custom environment.
- **`_ENV`** (5.2+): every free name `x` means `_ENV.x`. `_ENV` is an ordinary upvalue, so you can **sandbox** by giving code a restricted environment or create **scopes** with `local _ENV = {...}`.
- **Strict mode**: a metatable on `_G` that raises on undeclared global access/assignment catches typos.
- **Proxies & metatables**: intercept reads/writes (lesson 09) for validation, observables, lazy loading.
- **Method chaining / builders / DSLs**: return `self`, use call sugar `f{...}` and `f"..."`, and `__index` with function fallbacks to create fluent APIs (e.g. HTML builder, query builder).
- **Introspection**: `debug`, `pairs(_G)`, `getmetatable`.
- **Security**: never `load` untrusted code without a sandbox, instruction limits (`debug.sethook`) and no access to `os`/`io`/`load`/`debug`.

## Practical
`functional.lua`, `env_and_sandbox.lua`, `dsl.lua`, `strict_mode.lua`.

## Exercises
1. Implement `map`, `filter`, `reduce`, `zip`, `flatten`, `groupBy`, `range` and chain them with a pipeline.
2. Build a sandbox that allows `math` and `string` but blocks `os`/`io`; add an instruction limit.
3. Make a mini template engine: `"Hello ${name}"` → value.
4. Write a fluent query builder `select("a","b"):from("t"):where("x > 1")`.

## Quiz
1. What is `_ENV`? *(the table that holds free names – globals)*
2. How do you limit what `load`-ed code can access? *(pass a custom env table)*
3. What is currying? *(turning f(a,b) into f(a)(b))*

## Summary
Closures give functional power; `load` and `_ENV` give you code generation and sandboxes.
