# Lesson 01 – Introduction & Setup

## Goals
Know what Lua is, install it, run code in the REPL and from files.

## Theory
- **Lua** (Portuguese for "moon") is a small, fast, embeddable scripting language created in 1993 at PUC-Rio, Brazil. The whole interpreter is ~300 KB of portable C.
- **Where it is used**: game scripting (Roblox's Luau, LÖVE, World of Warcraft add-ons, Defold, Solar2D), editors (Neovim), web servers (OpenResty/Nginx), databases (Redis scripting), networking (Wireshark), embedded devices (NodeMCU), config files.
- **Design ideas**: tiny core, **one data structure (the table)**, first-class functions, metatables to customise behaviour, coroutines, automatic memory management.
- **Versions**: this course targets **Lua 5.4** (5.3 and 5.5 are very close). **LuaJIT** is a 5.1-compatible, very fast implementation; **Luau** (Roblox) is a typed derivative. Differences are listed in lesson 18.
- **Basics of syntax**: no semicolons needed, blocks end with `end`, comments are `--` and `--[[ ... ]]`, case-sensitive, **indexes start at 1**.

## Practical
1. Install Lua (see [docs/SETUP.md](../../docs/SETUP.md)) and check `lua -v`.
2. REPL: type `lua`, then `print("hi")`, `= 2 + 3`, `os.exit()`.
3. Run files from inside the code folder:
   ```bash
   cd lessons/01-introduction-and-setup/code
   lua hello.lua
   lua args.lua one two three
   ```
4. One-liners: `lua -e "print(_VERSION)"`.

## Exercises
1. Print your name and favourite colour on separate lines.
2. Print the result of `7 / 2`, `7 // 2` and `7 % 2`.
3. Write a script that prints all command-line arguments in reverse order.

## Quiz
1. What does `--[[ ]]` do? *(block comment)*
2. What is the first index of a Lua list? *(1)*
3. What is Lua's only data-structuring mechanism? *(the table)*

## Summary
Lua is small, fast and embeddable; you can run code via the REPL or `lua file.lua`.
