local path = os.tmpname()
local f = assert(io.open(path, "w"))
f:write("name,score,city\nAsha,91,Pune\nBen,72,Delhi\nCara,85,\"New York, NY\"\nDev,64,Mumbai\n")
f:close()

-- a CSV line parser that supports quoted fields
local function parseLine(line)
  local fields, pos = {}, 1
  while pos <= #line + 1 do
    local c = line:sub(pos, pos)
    if c == '"' then
      local txt, i = "", pos + 1
      while true do
        local a, b = line:find('"', i, true)
        txt = txt .. line:sub(i, a - 1)
        if line:sub(b + 1, b + 1) == '"' then txt = txt .. '"'; i = b + 2
        else pos = b + 2; break end
      end
      fields[#fields + 1] = txt
    else
      local a = line:find(",", pos, true)
      if a then fields[#fields + 1] = line:sub(pos, a - 1); pos = a + 1
      else fields[#fields + 1] = line:sub(pos); break end
    end
  end
  return fields
end

local rows, header = {}, nil
for line in io.lines(path) do
  local fields = parseLine(line)
  if not header then header = fields
  else
    local row = {}
    for i, name in ipairs(header) do row[name] = fields[i] end
    row.score = tonumber(row.score)
    rows[#rows + 1] = row
  end
end

local total = 0
for _, r in ipairs(rows) do total = total + r.score end
local avg = total / #rows
print(("%d students, average %.1f"):format(#rows, avg))
table.sort(rows, function(a, b) return a.score > b.score end)
for i = 1, 2 do print(i, rows[i].name, rows[i].score, rows[i].city) end

-- write the top scorers to a new file
local outPath = os.tmpname()
local out = assert(io.open(outPath, "w"))
for _, r in ipairs(rows) do if r.score > avg then out:write(r.name, ";", r.score, "\n") end end
out:close()
print(io.open(outPath):read("a"))
os.remove(path); os.remove(outPath)
