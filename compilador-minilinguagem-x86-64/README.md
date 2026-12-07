# Capstone LP — Mini-Language to Assembly

This capstone implements a compiler in Python for a small imperative language. It supports signed 32-bit integer variables, assignment, addition, subtraction, multiplication, and `while` loops with a signed greater-than comparison. The compiler reads source code from standard input and emits GNU x86-64 assembly in Intel syntax.

## Build and run

Use x86-64 Linux with Python 3 and GCC. The compiler has no third-party Python dependencies.

```sh
mkdir -p build
python3 tinyc.py < examples/sample.tiny > build/sample.s
gcc build/sample.s -o build/sample
./build/sample
echo $?
```

The sample computes `3 + 5`, decrements the result eight times, and exits with status `0`. The generated `main` returns the last declared variable. The shell exposes its low eight bits as the exit status.

To see the value of `c` at every loop test, run GDB on the generated sample. The script uses instruction offsets for the sample assembly in this repository.

```sh
gdb --batch -x examples/trace.gdb ./build/sample
```

## Verify

```sh
python3 verify.py
```

The verification script assembles and runs six valid programs and checks the diagnostics for six invalid inputs. It keeps build artifacts in a temporary directory.

The functional example is in [examples/Countdown.hs](examples/Countdown.hs). With GHC installed, run `runghc examples/Countdown.hs` to print `0`.

## Repository contents

| Path | Purpose |
| --- | --- |
| `tinyc.py` | Lexer, recursive-descent compiler, and assembly emitter |
| `verify.py` | Checks for valid programs and compiler diagnostics |
| `examples/sample.tiny` | Mini-language program from the assignment |
| `examples/sample.s` | Generated x86-64 assembly for the sample |
| `examples/trace.gdb` | Debugger commands for the sample countdown |
| `examples/Countdown.hs` | Functional version of the countdown |

## GitLab

The target repository is [Erickpxd/capstone-lp](https://gitlab.com/Erickpxd/capstone-lp). Its SSH URL is `git@gitlab.com:Erickpxd/capstone-lp.git`.
