local path = os.tmpname()

-- write
local f = assert(io.open(path, "w"))
f:write("line one\n", "line two\n", 3, " ", 4.5, "\n")
f:close()

-- read everything
local fh = assert(io.open(path, "r"))
local all = fh:read("a")
fh:close()
print(#all, select(2, all:gsub("\n", "")))

-- read line by line
for line in io.lines(path) do io.write("[", line, "]") end print()

-- explicit read formats
fh = assert(io.open(path))
print(fh:read("l"))                              -- first line
print(fh:read("L") == "line two\n")              -- keeps the newline
print(fh:read("n", "n"))                         -- two numbers: 3 4.5
print(fh:read("l"), fh:read("l"))                -- rest of that line (empty), then nil at EOF
fh:close()

-- append
f = assert(io.open(path, "a"))
f:write("appended\n")
f:close()
local n = 0
for _ in io.lines(path) do n = n + 1 end
print("lines now:", n)

-- seek: size and random access
f = assert(io.open(path, "rb"))
local size = f:seek("end")
f:seek("set", 5)
print(size, f:read(3), f:seek("cur"))
f:close()

-- errors are values
print(io.open("/no/such/file", "r"))
print(pcall(io.lines, "/no/such/file"))

-- chained writes and a custom default output
local out = assert(io.open(path, "w"))
out:write("a"):write("b"):write("c\n")
out:close()
io.output(io.stdout)
io.write("default output ok\n")
print(io.type(out), io.type(io.stdout), io.type(42))

-- copy a file in blocks
local dst = os.tmpname()
local src, d = assert(io.open(path, "rb")), assert(io.open(dst, "wb"))
while true do
  local block = src:read(4096)
  if not block then break end
  d:write(block)
end
src:close(); d:close()
print(io.open(dst):read("a") == "abc\n")

print(os.rename(dst, dst .. ".bak"), os.remove(dst .. ".bak"), os.remove(path))
print(os.remove(path))                           -- nil + message
