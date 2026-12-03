-- Stack ---------------------------------------------------------------
local Stack = {}; Stack.__index = Stack
function Stack.new() return setmetatable({ n = 0 }, Stack) end
function Stack:push(v) self.n = self.n + 1; self[self.n] = v end
function Stack:pop() if self.n == 0 then return nil end local v = self[self.n]; self[self.n] = nil; self.n = self.n - 1; return v end
function Stack:peek() return self[self.n] end
local s = Stack.new(); s:push(1); s:push(2); s:push(3)
print(s:pop(), s:peek(), s.n)

-- Linked list ---------------------------------------------------------
local List = {}; List.__index = List
function List.new() return setmetatable({ head = nil, size = 0 }, List) end
function List:prepend(v) self.head = { value = v, next = self.head }; self.size = self.size + 1 end
function List:iter() local node = self.head return function() if node then local v = node.value; node = node.next; return v end end end
function List:reverse() local prev; local cur = self.head; while cur do cur.next, prev, cur = prev, cur, cur.next end self.head = prev end
function List:toTable() local t = {} for v in self:iter() do t[#t + 1] = v end return t end
local l = List.new(); for i = 1, 5 do l:prepend(i) end
print(table.concat(l:toTable(), " "))
l:reverse()
print(table.concat(l:toTable(), " "))

-- Binary heap (min-heap) / priority queue -----------------------------
local Heap = {}; Heap.__index = Heap
function Heap.new(cmp) return setmetatable({ items = {}, cmp = cmp or function(a, b) return a < b end }, Heap) end
function Heap:push(v)
  local items, i = self.items, #self.items + 1
  items[i] = v
  while i > 1 do
    local p = i // 2
    if self.cmp(items[i], items[p]) then items[i], items[p] = items[p], items[i]; i = p else break end
  end
end
function Heap:pop()
  local items = self.items
  local top = items[1]
  if top == nil then return nil end
  items[1] = items[#items]; items[#items] = nil
  local i, n = 1, #items
  while true do
    local l, r, m = 2 * i, 2 * i + 1, i
    if l <= n and self.cmp(items[l], items[m]) then m = l end
    if r <= n and self.cmp(items[r], items[m]) then m = r end
    if m == i then break end
    items[i], items[m] = items[m], items[i]; i = m
  end
  return top
end
local h = Heap.new()
for _, v in ipairs { 5, 3, 8, 1, 9, 2 } do h:push(v) end
local out = {}
for v in function() return h:pop() end do out[#out + 1] = v end
print(table.concat(out, " "))

-- Binary search tree --------------------------------------------------
local BST = {}; BST.__index = BST
function BST.new() return setmetatable({ root = nil, size = 0 }, BST) end
function BST:insert(k)
  local function ins(node)
    if not node then self.size = self.size + 1; return { key = k } end
    if k < node.key then node.left = ins(node.left) elseif k > node.key then node.right = ins(node.right) end
    return node
  end
  self.root = ins(self.root)
end
function BST:contains(k) local n = self.root while n do if k == n.key then return true end n = k < n.key and n.left or n.right end return false end
function BST:height() local function h(n) return n and 1 + math.max(h(n.left), h(n.right)) or 0 end return h(self.root) end
function BST:inorder() local r = {} local function walk(n) if n then walk(n.left); r[#r + 1] = n.key; walk(n.right) end end walk(self.root) return r end
local t = BST.new(); for _, v in ipairs { 50, 30, 70, 20, 40, 60, 80, 30 } do t:insert(v) end
print(table.concat(t:inorder(), " "), t.size, t.height(t), t:contains(60), t:contains(65))

-- LRU cache (hash + doubly linked list) -------------------------------
local LRU = {}; LRU.__index = LRU
function LRU.new(cap)
  local head, tail = {}, {}
  head.next, tail.prev = tail, head
  return setmetatable({ cap = cap, map = {}, size = 0, head = head, tail = tail }, LRU)
end
local function unlink(n) n.prev.next, n.next.prev = n.next, n.prev end
function LRU:_front(n) n.next, n.prev = self.head.next, self.head; self.head.next.prev = n; self.head.next = n end
function LRU:get(k) local n = self.map[k]; if not n then return nil end unlink(n); self:_front(n); return n.v end
function LRU:put(k, v)
  local n = self.map[k]
  if n then n.v = v; unlink(n); self:_front(n); return end
  n = { k = k, v = v }; self.map[k] = n; self:_front(n); self.size = self.size + 1
  if self.size > self.cap then local last = self.tail.prev; unlink(last); self.map[last.k] = nil; self.size = self.size - 1 end
end
local c = LRU.new(2)
c:put("a", 1); c:put("b", 2); c:get("a"); c:put("c", 3)
print(c:get("a"), c:get("b"), c:get("c"))

-- Set operations ------------------------------------------------------
local function set(list) local r = {} for _, v in ipairs(list) do r[v] = true end return r end
local function keys(s) local r = {} for k in pairs(s) do r[#r + 1] = k end table.sort(r) return r end
local A, B = set { 1, 2, 3, 4 }, set { 3, 4, 5 }
local inter = {} for k in pairs(A) do if B[k] then inter[k] = true end end
print(table.concat(keys(inter), ","))
