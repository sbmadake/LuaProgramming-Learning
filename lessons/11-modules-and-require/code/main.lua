local mathx = require("mathx")
local again = require("mathx")                -- cached: the module body does not run twice
print(mathx == again, mathx.square(5), mathx.cube(3), mathx.gcd(48, 18), mathx.calls())

local util = require("util")                  -- loads util/init.lua
print(util.strings.capitalize("lua"), "[" .. util.strings.trim("  hi  ") .. "]")
print(table.concat(util.strings.split("a,b,c", ","), "|"))

print(package.loaded["mathx"] == mathx)
print(type(package.path), package.path:find("?.lua", 1, true) ~= nil)

-- force a reload during development
package.loaded["mathx"] = nil
local fresh = require("mathx")
print(fresh == mathx, fresh.calls())

-- pcall(require, ...) for optional dependencies
local ok, err = pcall(require, "does_not_exist")
print(ok, (tostring(err):match("module 'does_not_exist' not found")))

-- package.preload: register a module without a file
package.preload["virtual"] = function() return { hello = function() return "from memory" end } end
print(require("virtual").hello())
