for i = 1, 5 do io.write(i, " ") end print()
for i = 10, 1, -3 do io.write(i, " ") end print()
for x = 0, 1, 0.25 do io.write(x, " ") end print()

local n = 3
while n > 0 do io.write(n, " "); n = n - 1 end print("liftoff")

local tries = 0
repeat
  tries = tries + 1
  local done = tries >= 3          -- visible in the `until` expression
until done
print("tries", tries)

-- break and continue (goto)
for i = 1, 10 do
  if i % 2 == 0 then goto continue end
  if i > 7 then break end
  io.write(i, " ")
  ::continue::
end
print()

-- FizzBuzz
for i = 1, 15 do
  io.write((i % 15 == 0 and "FizzBuzz") or (i % 3 == 0 and "Fizz") or (i % 5 == 0 and "Buzz") or i, " ")
end
print()

-- primes below 30
local primes = {}
for i = 2, 30 do
  local isPrime = true
  for d = 2, math.floor(math.sqrt(i)) do
    if i % d == 0 then isPrime = false; break end
  end
  if isPrime then primes[#primes + 1] = i end
end
print(table.concat(primes, ","))

-- nested loops: multiplication table
for r = 1, 3 do
  local row = {}
  for c = 1, 5 do row[#row + 1] = string.format("%3d", r * c) end
  print(table.concat(row))
end
