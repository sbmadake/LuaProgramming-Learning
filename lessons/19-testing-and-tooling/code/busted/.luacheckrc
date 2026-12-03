-- luacheck configuration (luarocks install luacheck)
std = "lua54"
max_line_length = 120
ignore = { "212" }                 -- unused argument
globals = {}
read_globals = { "describe", "it", "assert", "spy", "stub", "before_each", "after_each" }
exclude_files = { "lua_modules/" }
