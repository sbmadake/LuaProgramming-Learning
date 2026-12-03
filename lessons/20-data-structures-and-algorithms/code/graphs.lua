local graph = {
  A = { "B", "C" }, B = { "D" }, C = { "D", "E" }, D = { "F" }, E = { "F" }, F = {},
}

-- BFS: shortest path in an unweighted graph
local function bfs(g, start, goal)
  local queue, head = { start }, 1
  local prev = { [start] = false }
  while head <= #queue do
    local node = queue[head]; head = head + 1
    if node == goal then
      local path = {}
      while node do table.insert(path, 1, node); node = prev[node] end
      return path
    end
    for _, nb in ipairs(g[node]) do
      if prev[nb] == nil then prev[nb] = node; queue[#queue + 1] = nb end
    end
  end
end
print(table.concat(bfs(graph, "A", "F"), " -> "))

-- DFS (recursive) with visit order
local function dfs(g, node, visited, order)
  visited[node] = true; order[#order + 1] = node
  for _, nb in ipairs(g[node]) do if not visited[nb] then dfs(g, nb, visited, order) end end
  return order
end
print(table.concat(dfs(graph, "A", {}, {}), " "))

-- topological sort (Kahn)
local function topo(g)
  local indeg = {}
  for u, nbs in pairs(g) do indeg[u] = indeg[u] or 0; for _, v in ipairs(nbs) do indeg[v] = (indeg[v] or 0) + 1 end end
  local ready = {}
  for u, d in pairs(indeg) do if d == 0 then ready[#ready + 1] = u end end
  table.sort(ready)
  local order = {}
  while #ready > 0 do
    local u = table.remove(ready, 1)
    order[#order + 1] = u
    local newly = {}
    for _, v in ipairs(g[u]) do indeg[v] = indeg[v] - 1; if indeg[v] == 0 then newly[#newly + 1] = v end end
    table.sort(newly)
    for _, v in ipairs(newly) do ready[#ready + 1] = v end
  end
  return order
end
print(table.concat(topo(graph), " "))

-- Dijkstra with a simple priority list
local weighted = {
  A = { B = 7, C = 9, F = 14 }, B = { A = 7, C = 10, D = 15 }, C = { A = 9, B = 10, D = 11, F = 2 },
  D = { B = 15, C = 11, E = 6 }, E = { D = 6, F = 9 }, F = { A = 14, C = 2, E = 9 },
}
local function dijkstra(g, src)
  local dist, done = {}, {}
  for k in pairs(g) do dist[k] = math.huge end
  dist[src] = 0
  while true do
    local u, best = nil, math.huge
    for k, d in pairs(dist) do if not done[k] and d < best then u, best = k, d end end
    if not u then break end
    done[u] = true
    for v, w in pairs(g[u]) do if dist[u] + w < dist[v] then dist[v] = dist[u] + w end end
  end
  return dist
end
local d = dijkstra(weighted, "A")
print(d.A, d.B, d.C, d.D, d.E, d.F)

-- number of islands on a grid
local grid = { "11000", "11000", "00100", "00011" }
local function islands(rows)
  local seen, count = {}, 0
  local function flood(r, c)
    if r < 1 or r > #rows or c < 1 or c > #rows[1] then return end
    local key = r * 100 + c
    if seen[key] or rows[r]:sub(c, c) ~= "1" then return end
    seen[key] = true
    flood(r + 1, c); flood(r - 1, c); flood(r, c + 1); flood(r, c - 1)
  end
  for r = 1, #rows do for c = 1, #rows[1] do
    if rows[r]:sub(c, c) == "1" and not seen[r * 100 + c] then count = count + 1; flood(r, c) end
  end end
  return count
end
print("islands:", islands(grid))
