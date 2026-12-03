-- run with:  busted .   (luarocks install busted)
package.path = "../?.lua;" .. package.path
local calc = require("calculator")

describe("Calculator", function()
  it("adds numbers", function()
    assert.are.equal(5, calc.add(2, 3))
  end)

  it("raises on division by zero", function()
    assert.has_error(function() calc.divide(1, 0) end)
  end)

  describe("isPrime", function()
    for _, n in ipairs({ 2, 3, 5, 13, 97 }) do
      it("accepts " .. n, function() assert.is_true(calc.isPrime(n)) end)
    end
  end)

  it("can spy on a function", function()
    local logger = { log = function() end }
    spy.on(logger, "log")
    logger.log("hello")
    assert.spy(logger.log).was.called_with("hello")
  end)
end)
