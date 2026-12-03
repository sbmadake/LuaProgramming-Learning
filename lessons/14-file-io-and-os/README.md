# Lesson 14 – File I/O & the OS Library

## Theory
### The `io` library
- **Simple model**: `io.read`, `io.write`, `io.lines`, with default input/output files (`io.input`, `io.output`).
- **Complete model**: `local f = assert(io.open(path, mode))`, then `f:read(fmt)`, `f:write(...)`, `f:lines()`, `f:seek(whence, offset)`, `f:close()`.
- **Modes**: `"r"` read, `"w"` truncate/write, `"a"` append, `"r+"`, `"w+"`, `"a+"`; add `"b"` for binary on Windows.
- **Read formats**: `"l"` (line, no newline – default), `"L"` (line with newline), `"n"` (number), `"a"` (whole file), or a number *n* of bytes. (Older `"*l"` style also works.)
- `io.open` returns `nil, message, errno` on failure – always check.
- `io.write` returns the file so calls can be chained: `io.write("a"):write("b")`.
- `io.stdout`, `io.stderr`, `io.stdin`; `io.popen(cmd)` runs a shell command (platform-dependent).
- Use **`<close>`** variables (5.4) to close files automatically (lesson 15). `f:setvbuf("no"|"full"|"line")`, `f:flush()`.

### The `os` library
`os.time([table])`, `os.date(format [, time])`, `os.clock()` (CPU time – for benchmarks), `os.difftime`, `os.getenv`, `os.tmpname`, `os.remove`, `os.rename`, `os.execute`, `os.exit([code])`.
- `os.date("*t")` gives a table (`year, month, day, hour, min, sec, wday, yday, isdst`); formats use C `strftime` (`%Y-%m-%d %H:%M:%S`). Prefix `!` for UTC.

## Practical
`files.lua` (write/read/append/seek), `csv.lua` (parse and report), `dates.lua`, `stdin_demo.lua` (interactive – skipped in CI).

## Exercises
1. Count lines, words and characters in a file.
2. Copy a file in 4 KB blocks.
3. Read a CSV of students and write the top scorers to a new file.
4. Log lines with timestamps to a file.

## Quiz
1. What does `io.open` return on failure? *(nil, message, code)*
2. Which read format reads the whole file? *(`"a"`)*
3. What does `os.clock()` measure? *(CPU time used by the program)*

## Summary
Always check `io.open`, close your files, and use `os` for time and environment.
