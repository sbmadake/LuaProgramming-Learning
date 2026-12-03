# Lesson 19 – Testing & Tooling

## Theory
- **Why test**: scripts grow; tests protect behaviour when you refactor. Keep tests **fast, isolated, deterministic**.
- **AAA**: Arrange → Act → Assert. One behaviour per test.
- **Test doubles**: replace collaborators by plain tables/functions – easy in Lua (inject dependencies, e.g. pass a `clock` function or `io` table).
- **Frameworks**: **busted** (BDD: `describe`/`it`, spies, stubs) – `luarocks install busted`; **luaunit** (xUnit style); or a 30-line home-made runner (see `minitest.lua`).
- **Debugging**: `print`/`string.format("%q")`, `debug.traceback`, a REPL (`lua -i script.lua`), ZeroBrane Studio or VS Code with the Lua debugger (LuaLS / local-lua-debugger).
- **Linting**: **luacheck** finds unused variables, accidental globals (`.luacheckrc`). **StyLua** formats code (`stylua.toml`). **LuaLS** (lua-language-server) gives IDE autocomplete and type annotations (`---@param`, `---@return`).
- **Documentation**: LDoc comments (`---`), README per module.
- **CI**: run tests + luacheck in GitHub Actions (see this repo's `.github/workflows/ci.yml`).
- **Benchmarks**: `os.clock()` with many iterations; run several times.

## Practical
`minitest.lua` (module), `test_calculator.lua` (uses it), `failing_demo.lua` (shows failure output), `busted/calculator_spec.lua` (needs busted), `.luacheckrc`, `stylua.toml` samples in `busted/`.
```bash
cd lessons/19-testing-and-tooling/code
lua test_calculator.lua
```

## Exercises
1. Add `assertThrows` tests for a `divide` that errors on zero.
2. Add a test for `isPrime`; use a table of cases.
3. Port the tests to busted syntax and run `busted .`.
4. Configure luacheck and fix the warnings.

## Quiz
1. What does AAA stand for? *(Arrange, Act, Assert)*
2. How do you test code that uses the clock? *(inject the time function)*
3. Which tool finds accidental globals? *(luacheck)*

## Summary
Small automated tests + luacheck + a formatter keep Lua projects healthy.
