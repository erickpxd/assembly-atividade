# B.5 Week 5 Lab

This project contains a Python arithmetic interpreter and a Python-to-JavaScript
toy-language transpiler. The commands below run from this folder. The programs
use the Python 3 standard library, and Node.js runs the generated JavaScript.

## Activity 1 — Mini Expression Interpreter

```bash
python3 interpreter.py "3 + 5 - 2" "10 - 3 + 1" "3 + 5 * 2" "20 / 4 + 1"
python3 interpreter.py -- "(3+5)*2" " -3 + 5 * -2 " "4 / 0"
```

The first command prints each expression, its tokens, and its result
(`6`, `8`, `13`, and `6.0`). Quote each expression. Use `--` before an
expression that starts with a minus sign so it is read as an argument.
The interpreter accepts integer literals, binary `+`, `-`, `*`, and `/`,
unary minus, parentheses, and whitespace. Division uses Python true division.
Invalid expressions print an error and cause the command to exit with status 1.

## Activity 2 — Mini Syntax Transpiler

```bash
python3 transpiler.py
node output.js
```

The transpiler reads `program.txt` and writes `output.js`. To use different
paths, run `python3 transpiler.py input.txt generated.js`.
Blank lines are skipped. Each other line must contain one uppercase instruction.

| Source statement | Meaning |
| --- | --- |
| `PRINT "Hello!"` | Print a double-quoted JSON string. |
| `ADD 3, 7` | Print the sum of two signed decimal integers. |
| `SUBTRACT 10, 4` | Print their difference in the given order. |

Operands and results must be within JavaScript’s safe integer range. Unknown
instructions and invalid operands produce a line-numbered error before the
destination is written. The included sample prints `Hello, world!`, `10`, `6`,
`She said: "Hello!"`, `-3`, and `14`, each on its own line.

The technical report and the PNG files in `evidence/` show the source code and
recorded execution for both activities.
