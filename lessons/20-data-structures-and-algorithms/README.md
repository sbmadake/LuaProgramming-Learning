# Lesson 20 – Data Structures & Algorithms in Lua

## Theory
Lua has one data structure (the table) – everything else is built on top of it.

| Structure | Built from | Key operations |
|---|---|---|
| Stack | array | push `t[#t+1]=v`, pop `table.remove(t)` – O(1) |
| Queue | two indices | enqueue/dequeue O(1) (never `table.remove(t,1)`) |
| Linked list | nodes `{value, next}` | insert at head O(1), search O(n) |
| Set | `t[x] = true` | add/contains O(1) average |
| Binary heap / priority queue | array | push/pop O(log n) |
| Binary search tree | nodes `{key, left, right}` | insert/search O(log n) average |
| Graph | adjacency lists `g[u] = {v1, v2}` | BFS/DFS O(V+E) |
| LRU cache | hash + doubly linked list | get/put O(1) |

### Algorithms covered
- **Searching**: linear, binary search (needs sorted data, O(log n)).
- **Sorting**: bubble, insertion, merge, quick (own implementations) vs `table.sort` (quicksort-based, **not stable**).
- **Recursion & DP**: memoised Fibonacci, longest common subsequence, coin change, knapsack.
- **Graph**: BFS (shortest path in unweighted graphs), DFS, Dijkstra with a heap.
- **Strings**: palindromes, anagrams, run-length encoding.
- **Big-O** cheat sheet: O(1) < O(log n) < O(n) < O(n log n) < O(n²) < O(2ⁿ).

## Practical
`structures.lua`, `sorting_searching.lua`, `graphs.lua`, `dynamic_programming.lua`.

## Exercises
1. Implement a doubly linked list with `reverse()`.
2. Add `remove(key)` to the BST.
3. Implement heap sort using the heap.
4. Solve "number of islands" on a 2-D grid with BFS.
5. Implement the 0/1 knapsack.

## Quiz
1. Why avoid `table.remove(t, 1)` for queues? *(shifts all elements, O(n))*
2. Complexity of binary search? *(O(log n))*
3. Is `table.sort` stable? *(no)*

## Summary
Tables + closures + metatables are enough to implement every classic structure.
