-- hello.lua : your first Lua program
print("Hello, Lua!")
print(_VERSION)                -- the interpreter version string

--[[
  Block comment:
  everything in here is ignored.
]]

local name = "World"
print("Hello, " .. name .. "!")   -- .. concatenates strings
print(("Lua has %d letters"):format(3))
