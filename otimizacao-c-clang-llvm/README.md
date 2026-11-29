# Task 4.4 — C Code Optimization with Clang and LLVM

This project compares two C programs across six optimization levels.
`arithmetic.c` repeats an addition and contains operations that cancel out.
`loop.c` repeats a calculation inside a loop whose bound is supplied at runtime.

## Build and run

On Linux, install Clang, Bash, Python 3, and GNU `size`. Run these commands from
the project directory.

```bash
bash build.sh
./evidence/arithmetic/arithmetic_O2 17 5
./evidence/loop/loop_O2 9
python3 measure.py
```

The two sample runs print `Result: 39` and `Sum: 37`. Without arguments,
`arithmetic.c` uses 10 and 4, and `loop.c` uses a bound of 1,000,000.
Set the `CLANG` environment variable to use a specific compiler binary.

The build generates an ELF executable, an LLVM IR file (`.ll`), and an assembly
file (`.s`) per program and optimization level. The supplied executables target
Linux x86-64. The measurement script verifies both programs' outputs and reports
the binary file size, GNU `size`'s `text` column, and median user CPU time across
seven runs of the loop with 100,000,000 iterations.

## Evidence

- `evidence/arithmetic/` and `evidence/loop/` contain the 36 build artifacts.
- `evidence/measurements.txt` records the results from Clang 21.1.8 on Linux
  x86-64 with an Intel Core i5-1235U. The command was
  `taskset -c 2 python3 measure.py`. Timings vary by machine and run.
- The PNG screenshots and the DOCX report show source code, LLVM IR, and execution.
