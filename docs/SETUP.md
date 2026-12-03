# Installing Lua & tools

## 1. Install Lua 5.4
| OS | Command |
|---|---|
| Ubuntu / Debian | `sudo apt install lua5.4` (run with `lua5.4`, or add `alias lua=lua5.4`) |
| Fedora | `sudo dnf install lua` |
| macOS (Homebrew) | `brew install lua` |
| Windows | `winget install DEVCOM.Lua` or `scoop install lua` or use <https://luabinaries.sourceforge.net> |
| From source | download from <https://www.lua.org/download.html>, then `make linux` / `make macosx` / `make mingw` and `sudo make install` |
| No install | try the online demo at <https://www.lua.org/demo.html> |

Verify: `lua -v` → `Lua 5.4.x`.

## 2. Pick an editor
- **VS Code** + the *Lua* extension (sumneko / LuaLS) – autocomplete, diagnostics
- **ZeroBrane Studio** – a Lua IDE with a debugger
- **Neovim** with `lua-language-server`
- Any text editor works

## 3. Optional tools
- **LuaRocks** (package manager): <https://luarocks.org>  → `luarocks install busted luacheck`
- **StyLua** (formatter), **luacheck** (linter) – see lesson 19
- **LuaJIT** (fast JIT): `sudo apt install luajit`
- **LÖVE** for games: <https://love2d.org>

## 4. Run an example
```bash
cd lessons/01-introduction-and-setup/code
lua hello.lua
```
> If your system installs the interpreter as `lua5.4`, edit `scripts/run.sh` and `scripts/run-all.sh` or create an alias/symlink named `lua`.
