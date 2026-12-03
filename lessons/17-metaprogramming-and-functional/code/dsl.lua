-- 1. HTML builder DSL using __index to create tag functions on demand
local function render(tag, attrs, children)
  local a = {}
  local keys = {}
  for k in pairs(attrs) do keys[#keys + 1] = k end
  table.sort(keys)
  for _, k in ipairs(keys) do a[#a + 1] = (" %s=%q"):format(k, attrs[k]) end
  return ("<%s%s>%s</%s>"):format(tag, table.concat(a), table.concat(children), tag)
end
local html = setmetatable({}, {
  __index = function(_, tag)
    return function(arg)
      if type(arg) == "string" then return render(tag, {}, { arg }) end
      local attrs, children = {}, {}
      for k, v in pairs(arg) do if type(k) == "string" then attrs[k] = v end end
      for _, c in ipairs(arg) do children[#children + 1] = c end
      return render(tag, attrs, children)
    end
  end,
})
print(html.div { class = "box", html.h1 "Title", html.p { id = "intro", "Hello ", html.b "world" } })

-- 2. fluent query builder
local Query = {}
Query.__index = Query
local function select(...) return setmetatable({ cols = { ... }, conds = {} }, Query) end
function Query:from(t) self.table = t; return self end
function Query:where(c) self.conds[#self.conds + 1] = c; return self end
function Query:limit(n) self.n = n; return self end
function Query:build()
  local sql = "SELECT " .. table.concat(self.cols, ", ") .. " FROM " .. self.table
  if #self.conds > 0 then sql = sql .. " WHERE " .. table.concat(self.conds, " AND ") end
  if self.n then sql = sql .. " LIMIT " .. self.n end
  return sql
end
print(select("id", "name"):from("users"):where("age > 18"):where("active = 1"):limit(10):build())

-- 3. config DSL evaluated in a restricted environment
local config = {}
local env = setmetatable({}, {
  __index = function(_, name)
    return function(value) config[name] = value end      -- every unknown name becomes a setter
  end,
})
local chunk = load([[
  window_title "My App"
  width(800)
  fullscreen(false)
]], "config", "t", env)
chunk()
print(config.window_title, config.width, config.fullscreen)

-- 4. operator-based DSL: pipelines with | via __bor
local Fn = {}
Fn.__index = Fn
Fn.__bor = function(a, b) return setmetatable({ f = function(x) return b.f(a.f(x)) end }, Fn) end
Fn.__call = function(self, x) return self.f(x) end
local function fn(f) return setmetatable({ f = f }, Fn) end
local trim = fn(function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end)
local upper = fn(string.upper)
local exclaim = fn(function(s) return s .. "!" end)
print((trim | upper | exclaim)("   hello dsl  "))
