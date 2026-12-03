-- Text Adventure Engine: the capstone for the Lua course.
-- Run:  lua adventure.lua        (scripted demo)
--       lua adventure.lua play   (interactive)

------------------------------------------------------------------------
-- 1. World data (pure data: easy to edit, serialise, or load from a file)
------------------------------------------------------------------------
local function newWorld()
  return {
    rooms = {
      cellar = {
        name = "Cellar", dark = true,
        desc = "A damp cellar. Stone steps lead up.",
        darkDesc = "It is pitch dark. You can't see a thing.",
        exits = { up = "kitchen" },
        items = { "key" },
      },
      kitchen = {
        name = "Kitchen",
        desc = "A tidy kitchen. A trapdoor leads down; a heavy door leads east.",
        exits = { down = "cellar", east = "hall" },
        items = { "lamp", "bread" },
      },
      hall = {
        name = "Great Hall",
        desc = "A grand hall. A treasure chest glows by the fireplace. A door leads north to the garden.",
        exits = { west = "kitchen", north = "garden" },
        locked = { north = "key" },               -- needs the key to go north
        items = { "chest" },
      },
      garden = {
        name = "Garden", desc = "Sunlight and flowers. You have escaped the house!",
        exits = { south = "hall" }, items = {}, final = true,
      },
    },
    items = {
      key = { name = "rusty key", desc = "An old iron key." },
      lamp = { name = "brass lamp", desc = "A lamp that lights dark places." },
      bread = { name = "bread", desc = "A fresh loaf.", edible = true },
      chest = { name = "chest", desc = "A heavy chest.", fixed = true },
    },
    player = { at = "kitchen", inventory = {}, moves = 0, score = 0 },
  }
end

------------------------------------------------------------------------
-- 2. Game class
------------------------------------------------------------------------
local Game = {}
Game.__index = Game

function Game.new(out)
  return setmetatable({ world = newWorld(), out = out or print, over = false }, Game)
end

function Game:say(...) self.out(string.format(...)) end
function Game:room() return self.world.rooms[self.world.player.at] end
function Game:has(item) for _, i in ipairs(self.world.player.inventory) do if i == item then return true end end return false end
function Game:visible()                                    -- can the player see in this room?
  return not self:room().dark or self:has("lamp")
end

local function remove(list, value)
  for i, v in ipairs(list) do if v == value then table.remove(list, i); return true end end
  return false
end

------------------------------------------------------------------------
-- 3. Commands (dispatch table): each returns true on success or nil, message
------------------------------------------------------------------------
local commands = {}

function commands.look(g)
  local r = g:room()
  if not g:visible() then g:say("%s: %s", r.name, r.darkDesc); return true end
  g:say("== %s ==\n%s", r.name, r.desc)
  if #r.items > 0 then
    local names = {}
    for _, i in ipairs(r.items) do names[#names + 1] = g.world.items[i].name end
    g:say("You see: %s", table.concat(names, ", "))
  end
  return true
end

function commands.go(g, dir)
  if dir == "" then return nil, "Go where?" end
  local r, p = g:room(), g.world.player
  local dest = r.exits[dir]
  if not dest then return nil, "You can't go " .. dir .. "." end
  local need = r.locked and r.locked[dir]
  if need then return nil, "The door is locked. Maybe the " .. g.world.items[need].name .. " would help." end
  p.at, p.moves = dest, p.moves + 1
  commands.look(g)
  if g:room().final then g.over = true; g:say("*** You win in %d moves with %d points! ***", p.moves, p.score) end
  return true
end

function commands.take(g, name)
  if name == "" then return nil, "Take what?" end
  if not g:visible() then return nil, "It's too dark to find anything." end
  local r = g:room()
  for _, id in ipairs(r.items) do
    local item = g.world.items[id]
    if id == name or item.name == name then
      if item.fixed then return nil, "The " .. item.name .. " is too heavy to carry." end
      remove(r.items, id)
      table.insert(g.world.player.inventory, id)
      g.world.player.score = g.world.player.score + 10
      g:say("Taken: %s.", item.name)
      return true
    end
  end
  return nil, "There is no '" .. name .. "' here."
end

function commands.drop(g, name)
  local inv = g.world.player.inventory
  for _, id in ipairs(inv) do
    if id == name then remove(inv, id); table.insert(g:room().items, id); g:say("Dropped."); return true end
  end
  return nil, "You don't have '" .. name .. "'."
end

function commands.inventory(g)
  local inv = g.world.player.inventory
  if #inv == 0 then g:say("You carry nothing."); return true end
  local names = {}
  for _, id in ipairs(inv) do names[#names + 1] = g.world.items[id].name end
  g:say("You carry: %s", table.concat(names, ", "))
  return true
end

function commands.use(g, name)
  if not g:has(name) then return nil, "You don't have '" .. name .. "'." end
  local r = g:room()
  if name == "key" and r.locked then
    for dir, need in pairs(r.locked) do
      if need == "key" then r.locked[dir] = nil; g:say("Click! The %s door is unlocked.", dir); return true end
    end
  elseif name == "lamp" then
    g:say("The lamp glows warmly."); return true
  elseif name == "bread" then
    remove(g.world.player.inventory, "bread"); g:say("Delicious. You feel better."); return true
  end
  return nil, "Nothing happens."
end

function commands.open(g, name)
  if name ~= "chest" or g:room().items[1] ~= "chest" then return nil, "There is nothing to open." end
  if not g:has("key") then return nil, "The chest is locked." end
  g.world.player.score = g.world.player.score + 50
  g:say("Inside the chest you find 100 gold coins! (+50 points)")
  return true
end

------------------------------------------------------------------------
-- 4. Save / load (serialise the world to Lua source, read it back with load)
------------------------------------------------------------------------
local function serialize(v)
  if type(v) == "table" then
    local keys = {}
    for k in pairs(v) do keys[#keys + 1] = k end
    table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
    local parts = {}
    for _, k in ipairs(keys) do parts[#parts + 1] = "[" .. serialize(k) .. "]=" .. serialize(v[k]) end
    return "{" .. table.concat(parts, ",") .. "}"
  end
  return type(v) == "string" and string.format("%q", v) or tostring(v)
end

function commands.save(g, path)
  path = path ~= "" and path or "savegame.lua"
  local f, err = io.open(path, "w")
  if not f then return nil, "Cannot save: " .. err end
  f:write("return ", serialize(g.world))
  f:close()
  g:say("Game saved to %s.", path)
  return true
end

function commands.load(g, path)
  path = path ~= "" and path or "savegame.lua"
  local chunk, err = loadfile(path, "t", {})                -- empty environment: save files cannot run code
  if not chunk then return nil, "Cannot load: " .. tostring(err) end
  local ok, world = pcall(chunk)
  if not ok or type(world) ~= "table" then return nil, "Corrupt save file." end
  g.world = world
  g:say("Game loaded.")
  return true
end

function commands.help(g)
  g:say("Commands: look, go <dir>, take <item>, drop <item>, use <item>, open chest, inventory, save, load, help, quit")
  return true
end

function commands.quit(g) g.over = true; g:say("Goodbye!"); return true end

------------------------------------------------------------------------
-- 5. Parser
------------------------------------------------------------------------
local aliases = { n = "go north", s = "go south", e = "go east", w = "go west", u = "go up", d = "go down",
  l = "look", i = "inventory", get = "take" }

function Game:execute(line)
  line = line:lower():gsub("^%s+", ""):gsub("%s+$", "")
  if line == "" then return nil, "Say something." end
  line = aliases[line] or line                              -- "n" -> "go north"
  local verb, rest = line:match("^(%a+)%s*(.*)$")
  if not verb then return nil, "I don't understand '" .. line .. "'." end
  if not commands[verb] and aliases[verb] then verb = aliases[verb] end   -- "get" -> "take"
  local cmd = commands[verb]
  if not cmd then return nil, "I don't know how to '" .. verb .. "'." end
  rest = rest:gsub("^the%s+", ""):gsub("^a%s+", ""):gsub("^rusty ", ""):gsub("^brass ", "")
  local ok, res, msg = pcall(cmd, self, rest)               -- a bug in a command must not crash the game
  if not ok then return nil, "Internal error: " .. tostring(res) end
  if res then return true end
  return nil, msg
end

------------------------------------------------------------------------
-- 6. Main: scripted demo or interactive loop
------------------------------------------------------------------------
local function main(mode)
  local game = Game.new()
  game:say("Welcome to the Lua Adventure! Type 'help' for commands.")
  game:execute("look")

  if mode == "play" then
    while not game.over do
      io.write("\n> ")
      local line = io.read("l")
      if not line then break end
      local ok, err = game:execute(line)
      if ok == nil then game:say("%s", err) end
    end
    return
  end

  local script = {
    "go down", "look", "take key",                         -- the cellar is dark without the lamp
    "go up", "take lamp", "go east", "take chest", "go north",   -- the chest is fixed, the door is locked
    "go west", "go down", "take key", "i", "save",
    "go up", "load",                                        -- loading puts us back in the cellar
    "go up", "go east", "open chest", "use key", "go north",
  }
  local savePath = os.tmpname()
  for _, line in ipairs(script) do
    game:say("\n> %s", line)
    local cmdLine = line == "save" and ("save " .. savePath) or line == "load" and ("load " .. savePath) or line
    local ok, err = game:execute(cmdLine)
    if ok == nil then game:say("%s", err) end
    if game.over then break end
  end
  os.remove(savePath)
  -- errors are values: show a few
  for _, bad in ipairs { "dance", "go sideways", "take unicorn", "" } do
    local ok, err = game:execute(bad)
    print("[" .. bad .. "] ->", ok, err)
  end
end

main(arg and arg[1])
