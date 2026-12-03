local t = require("minitest")
local calc = require("calculator")
local describe, it = t.describe, t.it

describe("Calculator", function()
  describe("add", function()
    it("adds integers", function() t.eq(calc.add(2, 3), 5) end)
    it("adds floats", function() t.close(calc.add(0.1, 0.2), 0.3) end)
  end)

  describe("divide", function()
    it("divides", function() t.eq(calc.divide(9, 3), 3.0) end)
    it("raises on zero", function() t.throws(function() calc.divide(1, 0) end, "division by zero") end)
  end)

  describe("isPrime", function()
    local cases = { [1] = false, [2] = true, [9] = false, [13] = true, [25] = false, [97] = true }
    local ns = {}
    for n in pairs(cases) do ns[#ns + 1] = n end
    table.sort(ns)                                    -- pairs() order is unspecified; sort for stable output
    for _, n in ipairs(ns) do
      local expected = cases[n]
      it("isPrime(" .. n .. ") == " .. tostring(expected), function() t.eq(calc.isPrime(n), expected) end)
    end
  end)

  describe("fizzbuzz", function()
    it("handles multiples", function()
      t.eq(calc.fizzbuzz(3), "Fizz"); t.eq(calc.fizzbuzz(5), "Buzz"); t.eq(calc.fizzbuzz(15), "FizzBuzz"); t.eq(calc.fizzbuzz(7), "7")
    end)
    t.pending("negative numbers (not decided yet)")
  end)
end)

local ok = t.summary()
if not ok then os.exit(1) end
