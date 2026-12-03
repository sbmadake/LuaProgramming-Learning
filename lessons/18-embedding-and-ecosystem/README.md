# Lesson 18 – Embedding, C API & the Lua Ecosystem

## Theory
### Why Lua is "embeddable"
Lua is a **library** (`liblua`) with a small C API. A host program (game engine, database, router) creates a Lua state, exposes functions, and runs user scripts. Communication happens through a **virtual stack**: push values, call functions, pop results.

Key C API ideas (see `code/c-embedding/host.c`):
- `luaL_newstate()`, `luaL_openlibs(L)`, `lua_close(L)`
- `luaL_dostring`, `luaL_loadfile` + `lua_pcall`
- `lua_pushnumber / lua_pushstring / lua_pushcfunction`, `lua_setglobal(L, "name")`
- `lua_getglobal`, `lua_tonumber`, `lua_tostring`, `lua_gettop`, `lua_pop`
- A C function has the signature `int f(lua_State *L)` and returns the **number of results** it pushed.
- Userdata + metatables wrap C structs as Lua objects; the registry stores references.

### Ecosystem map
| Name | What it is |
|---|---|
| **LuaRocks** | package manager – `luarocks install busted` |
| **LuaJIT** | very fast JIT for Lua 5.1 (+ some 5.2 features) and a built-in **FFI** to call C directly |
| **Luau** | Roblox's typed, sandboxed Lua dialect (`type` annotations, `continue`, string interpolation) |
| **LÖVE (Love2D)** | 2-D game framework in Lua(JIT) |
| **Defold / Solar2D** | game engines with Lua scripting |
| **OpenResty / Kong** | Nginx + Lua web platform / API gateway |
| **Neovim** | Lua is its first-class config & plugin language |
| **Redis** | `EVAL` runs Lua scripts atomically |
| **Wireshark, VLC, Pandoc, NodeMCU, Hammerspoon, WoW add-ons** | all scriptable in Lua |
| **busted / luaunit** | test frameworks · **luacheck** linter · **StyLua** formatter · **LuaLS** language server |

### Version differences (cheat sheet)
| Feature | 5.1 / LuaJIT | 5.2 | 5.3 | 5.4 |
|---|---|---|---|---|
| Integer subtype & `//` | ✗ (all doubles) | ✗ | ✔ | ✔ |
| Bitwise operators | ✗ (`bit` lib) | `bit32` | ✔ native | ✔ |
| `goto` | ✗ (LuaJIT ✔) | ✔ | ✔ | ✔ |
| `_ENV` | `setfenv` | ✔ | ✔ | ✔ |
| `table.unpack` | global `unpack` | ✔ | ✔ | ✔ |
| `utf8` library | ✗ | ✗ | ✔ | ✔ |
| `<const>` / `<close>` | ✗ | ✗ | ✗ | ✔ |
| generational GC | ✗ | ✗ | ✗ | ✔ |

**Portability tips**: use `local unpack = table.unpack or unpack`; avoid `//` and bitwise ops when targeting LuaJIT; check `_VERSION` and `jit` at runtime.

### Creating a package
A **rockspec** describes name, version, dependencies and modules. Build with `luarocks make`, upload with `luarocks upload`.

## Practical
`code/version_check.lua` – detect the running implementation and write portable code.
`code/c-embedding/host.c` and `Makefile` – a tiny C host that exposes a function to Lua *(needs a C compiler and Lua headers; not run in CI)*.
`code/mylib-1.0-1.rockspec` – a sample rockspec.

## Exercises
1. Run `version_check.lua` on Lua 5.4 and (if installed) LuaJIT.
2. Compile the C host, add a second C function `add(a, b)`, call it from Lua.
3. Install a rock with LuaRocks and `require` it.
4. Install Neovim and put one Lua option in `init.lua`.

## Quiz
1. What does a C function called from Lua return? *(the number of results pushed on the stack)*
2. Which Lua flavour is used by Roblox? *(Luau)*
3. What is LuaRocks? *(Lua's package manager)*

## Summary
Lua's small C API makes it the scripting layer of choice; learn which dialect your platform uses.
