# Lesson 21 – Capstone: Text Adventure Engine

Build a small, **data-driven text adventure**. It uses nearly everything from the course: tables, closures, metatable-based OOP, string patterns, dispatch tables, error handling, coroutines, file I/O and serialisation.

## What the game does
- A world described as **data** (rooms, exits, items, locked doors)
- A **command parser** (`go north`, `take lamp`, `use key`, `inventory`, `look`, `save`, `load`, `quit`)
- A **Player** class with an inventory and a move counter
- **Events** implemented as closures (e.g. the lamp lights a dark room)
- **Save/load** the game state to a file (a Lua table serialised as source code)
- A **scripted playthrough** so it runs without typing, plus an interactive mode

## Run
```bash
cd lessons/21-capstone-text-adventure/code
lua adventure.lua            # scripted demo playthrough
lua adventure.lua play       # interactive (type commands, "quit" to leave)
```

## Step by step – build it yourself first
1. Model `Room` and `Item` as tables; create the world in a `rooms` table with `exits = { north = "hall" }`.
2. Write `Player` (location, inventory) with methods `go`, `take`, `drop`, `has`.
3. Write the parser: split input with `match("^(%a+)%s*(.*)$")` and dispatch via a table of functions.
4. Return `nil, "message"` for expected problems ("You can't go that way"); use `error` for bugs.
5. Add locked doors that need an item, and a dark room that needs the lamp (closure/event).
6. Add `save` and `load` using a `serialize` function and `load()`.
7. Add a scripted mode that feeds commands from a list, then compare with `adventure.lua`.

## Stretch goals
- Add NPCs with dialogue trees (tables) and a `talk` command
- Add a timed event using a **coroutine scheduler** (lesson 13)
- Add a `score` and a win/lose condition
- Replace the world table by a `world.lua` data file loaded with `dofile`/`load` in a sandbox
- Write tests for the parser with `minitest.lua` (lesson 19)
- Port the engine to LÖVE or a Neovim plugin command

## Summary
You have built a complete program with the full Lua toolbox – you are ready for real projects.
