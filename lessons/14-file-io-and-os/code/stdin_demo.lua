-- @skip-ci (interactive: reads from the keyboard)
io.write("What is your name? ")
local name = io.read("l") or "friend"
io.write("How old are you? ")
local age = io.read("n") or 0
print(("Hello %s, next year you will be %d."):format(name, age + 1))

print("Type lines (Ctrl-D / Ctrl-Z to stop):")
local count = 0
for line in io.lines() do count = count + 1; print(count, line:upper()) end
