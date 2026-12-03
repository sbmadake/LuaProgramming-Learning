local Account = {}
Account.__index = Account
Account.count = 0                                  -- class-level data

function Account.new(owner, balance)
  local self = setmetatable({}, Account)
  self.owner = owner
  self.balance = balance or 0
  self.history = {}                                -- per-instance mutable state
  Account.count = Account.count + 1
  return self
end

function Account:deposit(n)
  if n <= 0 then error("deposit must be positive", 2) end
  self.balance = self.balance + n
  self.history[#self.history + 1] = "+" .. n
  return self
end

function Account:withdraw(n)
  if n > self.balance then return nil, "insufficient funds" end
  self.balance = self.balance - n
  self.history[#self.history + 1] = "-" .. n
  return self
end

Account.__tostring = function(a) return a.owner .. ": " .. a.balance end

local a = Account.new("Ana", 100)
local b = Account.new("Bo")
a:deposit(50):withdraw(30)
print(a, b, Account.count)
print(a:withdraw(1000))
print(table.concat(a.history, " "), #b.history)
print(pcall(a.deposit, a, -5))

-- the colon is sugar
print(a.deposit(a, 10).balance, a:deposit(10).balance)
-- common mistake: forgetting self
print(pcall(function() return a.deposit(10) end))
