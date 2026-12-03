# What to learn after core Lua
1. **Pick a platform** – each has its own API on top of the language:
   - Games: **LÖVE** (2-D), **Defold**, **Solar2D**, **Roblox (Luau)**, game modding (WoW, Factorio, Garry's Mod)
   - Editor: **Neovim** plugins (`vim.api`, `vim.keymap`)
   - Web/back end: **OpenResty / Nginx**, **Kong** plugins
   - Data: **Redis** scripting, **Tarantool**
   - Embedded: **NodeMCU / ESP32**
2. **LuaJIT & FFI** – call C libraries directly, with maximum speed.
3. **LuaRocks** – publish your own library.
4. **Testing & CI** – busted, luacheck, GitHub Actions.
5. **Embedding Lua** in your own C/C++/Rust/Go application.
6. **Type annotations** – LuaLS annotations or **Luau**/**Teal** for static typing.
