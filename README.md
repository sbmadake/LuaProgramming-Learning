# 🌙 Lua Programming – Step-by-Step Learning Path

A complete, hands-on course covering **all Lua topics**: theory, runnable examples, exercises, quizzes, interview questions and a capstone project.

* **Lua version:** 5.4 (most lessons also run on 5.3; lesson 15 and a few examples need 5.4 features such as `<close>`, `<const>` and `warn`; differences with 5.1/LuaJIT/Luau are explained in lesson 18).
* **No build tools needed:** every example runs with a single command: `lua file.lua`.
* **Style:** read the theory → run the code → do the exercises → answer the quiz → commit your progress.

## 🚀 Quick start
```bash
lua -v                                              # 5.4.x
git clone https://github.com/<you>/lua-learning.git
cd lua-learning
cd lessons/01-introduction-and-setup/code && lua hello.lua
./scripts/run.sh 05 closures                         # shortcut: lesson number + file name (no .lua)
./scripts/run-all.sh                                 # runs every example (also used by CI)
```
New to GitHub? See [docs/GITHUB-SETUP.md](docs/GITHUB-SETUP.md). Need to install Lua? See [docs/SETUP.md](docs/SETUP.md).

## 🗺️ Roadmap (tick as you go)
| # | Lesson | Level | Done |
|---|---|---|---|
| 01 | [Introduction & setup](lessons/01-introduction-and-setup) | Beginner | [ ] |
| 02 | [Values, types & variables](lessons/02-values-types-variables) | Beginner | [ ] |
| 03 | [Operators & expressions](lessons/03-operators-and-expressions) | Beginner | [ ] |
| 04 | [Control flow](lessons/04-control-flow) | Beginner | [ ] |
| 05 | [Functions & closures](lessons/05-functions) | Beginner | [ ] |
| 06 | [Strings & patterns](lessons/06-strings-and-patterns) | Beginner | [ ] |
| 07 | [Tables](lessons/07-tables) | Core | [ ] |
| 08 | [Iterators](lessons/08-iterators) | Core | [ ] |
| 09 | [Metatables & metamethods](lessons/09-metatables-and-metamethods) | Core | [ ] |
| 10 | [Object-oriented programming](lessons/10-object-oriented-programming) | Core | [ ] |
| 11 | [Modules & require](lessons/11-modules-and-require) | Core | [ ] |
| 12 | [Error handling](lessons/12-error-handling) | Intermediate | [ ] |
| 13 | [Coroutines](lessons/13-coroutines) | Intermediate | [ ] |
| 14 | [File I/O & the OS library](lessons/14-file-io-and-os) | Intermediate | [ ] |
| 15 | [Memory, GC & to-be-closed variables](lessons/15-memory-gc-and-closeable) | Intermediate | [ ] |
| 16 | [Standard library tour](lessons/16-standard-library-tour) | Intermediate | [ ] |
| 17 | [Metaprogramming & functional style](lessons/17-metaprogramming-and-functional) | Advanced | [ ] |
| 18 | [Embedding, C API & ecosystem](lessons/18-embedding-and-ecosystem) | Advanced | [ ] |
| 19 | [Testing & tooling](lessons/19-testing-and-tooling) | Advanced | [ ] |
| 20 | [Data structures & algorithms](lessons/20-data-structures-and-algorithms) | Advanced | [ ] |
| 21 | [Capstone: Text adventure engine](lessons/21-capstone-text-adventure) | Project | [ ] |

## 📚 Extras
* [Cheat sheet](docs/CHEATSHEET.md) · [Interview questions](docs/INTERVIEW-QUESTIONS.md) · [Study plan](docs/STUDY-PLAN.md) · [Common pitfalls](docs/PITFALLS.md) · [Resources](docs/RESOURCES.md) · [What to learn next](docs/NEXT-STEPS.md)

## 🧭 Lesson layout
Each lesson folder has a `README.md` (Goals → Theory → Practical → Exercises → Quiz → Summary) and a `code/` folder with runnable `.lua` files. Files tagged `-- @module` are helper modules loaded by other examples; files tagged `-- @skip-ci` are interactive.

## 🤝 Contributing & license
See [CONTRIBUTING.md](CONTRIBUTING.md). Licensed under the [MIT License](LICENSE).
