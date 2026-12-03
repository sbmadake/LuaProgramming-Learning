# Lesson 10 – Object-Oriented Programming

## Theory
Lua has no `class` keyword, but tables + metatables + closures give you every OOP style.

### Classes with `__index`
```lua
local Account = {}
Account.__index = Account                       -- objects fall back to the class table
function Account.new(b) return setmetatable({ balance = b }, Account) end
function Account:deposit(n) self.balance = self.balance + n end   -- colon = hidden `self`
```
- `obj:method(x)` ≡ `obj.method(obj, x)`. Method lookup: object → metatable's `__index` (the class).
- **Inheritance**: set the *subclass* table's metatable to `{ __index = Base }`; call the parent with `Base.method(self, ...)`.
- **Polymorphism**: same method name, different class implementation.
- **Encapsulation**: Lua doesn't enforce privacy; options are a naming convention (`_private`), **closures** (state kept in upvalues), or a separate private table keyed by object.
- **Multiple inheritance**: `__index` as a function searching a list of parents.
- **Mixins**: copy functions from a table into a class.
- **Class helper**: a tiny `class(parent)` function removes boilerplate (see `class_helper.lua`).
- **Common mistakes**: using `.` instead of `:` for methods; forgetting `Class.__index = Class`; sharing a mutable table in the class (all instances see it!) – initialise per-instance state in `new`.
- Compare approaches: metatable classes are memory-efficient (methods shared); closure objects give true privacy but allocate functions per object.

## Practical
`classes.lua`, `inheritance.lua`, `privacy.lua`, `class_helper.lua`, `mixins_multiple.lua`.

## Exercises
1. `Stack` class with `push`, `pop`, `peek`, `size`.
2. `Shape` → `Circle`, `Rectangle` with `area()` and `__tostring`.
3. `Animal` → `Dog`, `Cat` with overridden `speak()` that calls the parent first.
4. Count instances with a class-level counter.

## Quiz
1. What does `obj:method()` expand to? *(`obj.method(obj)`)*
2. How do you call a parent method? *(`Parent.method(self, ...)`)*
3. How can you get private state? *(closures/upvalues)*

## Summary
OOP in Lua = tables for data, metatables for shared behaviour, closures for privacy.
