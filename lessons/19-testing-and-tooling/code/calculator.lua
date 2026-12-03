-- @module : the code under test
local Calculator = {}
function Calculator.add(a, b) return a + b end
function Calculator.divide(a, b)
  if b == 0 then error("division by zero", 2) end
  return a / b
end
function Calculator.isPrime(n)
  if n < 2 then return false end
  for i = 2, math.floor(math.sqrt(n)) do if n % i == 0 then return false end end
  return true
end
function Calculator.fizzbuzz(n)
  if n % 15 == 0 then return "FizzBuzz" elseif n % 3 == 0 then return "Fizz" elseif n % 5 == 0 then return "Buzz" end
  return tostring(n)
end
return Calculator
