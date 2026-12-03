local t = os.time { year = 2026, month = 12, day = 3, hour = 14, min = 30, sec = 0 }
print(os.date("!%Y-%m-%d %H:%M:%S", 0))                 -- the Unix epoch in UTC
print(type(t), os.date("%Y-%m-%d %H:%M", t))
local d = os.date("*t", t)
print(d.year, d.month, d.day, d.hour, d.min, d.wday, d.yday)

-- date arithmetic: os.time normalises out-of-range fields
local nextMonth = os.time { year = 2026, month = 12 + 1, day = 3 }
print(os.date("%Y-%m-%d", nextMonth))
local plus30 = os.time { year = 2026, month = 12, day = 3 + 30 }
print(os.date("%Y-%m-%d", plus30))
print(os.difftime(plus30, os.time { year = 2026, month = 12, day = 3 }) / 86400, "days")

-- leap years
local function isLeap(y) return y % 4 == 0 and (y % 100 ~= 0 or y % 400 == 0) end
print(isLeap(2024), isLeap(1900), isLeap(2000))
local function daysIn(y, m) return os.date("*t", os.time { year = y, month = m + 1, day = 0 }).day end
print(daysIn(2024, 2), daysIn(2026, 2), daysIn(2026, 12))

-- timing code with os.clock
local start = os.clock()
local s = 0
for i = 1, 1e6 do s = s + i end
print(s, os.clock() - start >= 0)

print(os.getenv("HOME") ~= nil or os.getenv("USERPROFILE") ~= nil, os.getenv("SURELY_NOT_SET_12345"))
print(type(os.tmpname()), os.date("%A %B", os.time { year = 2026, month = 1, day = 1 }))
