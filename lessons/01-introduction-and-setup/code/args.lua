-- args.lua : command-line arguments live in the global table `arg`
-- run:  lua args.lua one two three
print("script name:", arg[0])
print("argument count:", #arg)
for i = 1, #arg do
  print(i, arg[i])
end
if #arg == 0 then
  print("(no arguments given - try: lua args.lua hello world)")
end
