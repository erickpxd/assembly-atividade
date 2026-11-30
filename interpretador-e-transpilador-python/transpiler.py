"""Translate a line-oriented toy language into runnable JavaScript."""

import argparse
import json
from pathlib import Path
import re


OPERATORS = {"ADD": "+", "SUBTRACT": "-"}
OPERANDS = re.compile(r"([+-]?[0-9]+)\s*,\s*([+-]?[0-9]+)")
MAX_SAFE_INTEGER = 2**53 - 1


def transpile_line(line):
    """Validate a statement and emit the corresponding console.log call."""
    line = line.strip()
    if not line:
        return None

    parts = line.split(maxsplit=1)
    command = parts[0]
    arguments = parts[1] if len(parts) == 2 else ""

    if command == "PRINT":
        try:
            message = json.loads(arguments)
        except ValueError as error:
            raise ValueError("PRINT expects a double-quoted JSON string") from error
        if not isinstance(message, str):
            raise ValueError("PRINT expects a double-quoted JSON string")
        return f"console.log({json.dumps(message)});"

    if command in OPERATORS:
        match = OPERANDS.fullmatch(arguments)
        if match is None:
            raise ValueError(f"{command} expects two comma-separated integers")
        left, right = map(int, match.groups())
        result = left + right if command == "ADD" else left - right
        if max(abs(left), abs(right), abs(result)) > MAX_SAFE_INTEGER:
            raise ValueError("Operands and result must fit the JavaScript safe integer range")
        return f"console.log(({left}) {OPERATORS[command]} ({right}));"

    raise ValueError(f"Unknown instruction {command!r}")


def transpile_file(source, destination):
    """Translate each source line, reporting its number if validation fails."""
    statements = []
    with source.open(encoding="utf-8") as program:
        for number, line in enumerate(program, start=1):
            try:
                statement = transpile_line(line)
            except ValueError as error:
                raise ValueError(f"{source.name}:{number}: {error}") from error
            if statement is not None:
                statements.append(statement)

    destination.write_text("".join(f"{statement}\n" for statement in statements), encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", nargs="?", type=Path, default=Path("program.txt"))
    parser.add_argument("destination", nargs="?", type=Path, default=Path("output.js"))
    arguments = parser.parse_args()

    try:
        transpile_file(arguments.source, arguments.destination)
    except (OSError, ValueError) as error:
        parser.exit(1, f"Error: {error}\n")

    print(f"Generated {arguments.destination.name}")


if __name__ == "__main__":
    main()
