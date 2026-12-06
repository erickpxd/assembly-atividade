from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from tinyc import Compiler

ROOT = Path(__file__).resolve().parent
VALID = {
    "sample": ((ROOT / "examples/sample.tiny").read_text(encoding="utf-8"), 0),
    "precedence": ("var x = 2 + 3 * 4;", 14),
    "parentheses_and_association": ("var x = (2 + 3) * 4 - 3 - 2;", 15),
    "nested_loops": (
        "var a=2; var b=0; var c=0; while(a>0){b=2;"
        "while(b>0){c=c+1; b=b-1;} a=a-1;}", 4
    ),
    "signed_wraparound_and_zero_iterations": (
        "var x=2147483647+1; var y=42; while(x>0){y=0; x=x-1;}", 42
    ),
    "expression_condition": ("var x=7; while(x-2 > 1+2){x=x-1;}", 5),
}
INVALID = {
    "undeclared": ("var x=y;", "undeclared variable"),
    "duplicate": ("var x=1; var x=2;", "duplicate declaration"),
    "out_of_range": ("var x=2147483648;", "integer literal out of range"),
    "missing_brace": ("var x=1; while(x>0){x=x-1;", "expected token"),
    "invalid_character": ("var x=²;", "unexpected character"),
    "declaration_in_loop": ("var x=1; while(x>0){var y=2;}", "expected identifier"),
}


def main():
    with TemporaryDirectory(prefix="capstone-") as directory:
        build = Path(directory)
        for name, (source, expected) in VALID.items():
            asm = build / f"{name}.s"
            executable = build / name
            asm.write_text(Compiler(source).compile() + "\n", encoding="utf-8")
            subprocess.run(["gcc", str(asm), "-o", str(executable)], check=True)
            status = subprocess.run([str(executable)], timeout=3).returncode
            if status != expected:
                raise AssertionError(f"{name}: expected {expected}, got {status}")
            print(f"{name}: {status}")

    for name, (source, expected_message) in INVALID.items():
        try:
            Compiler(source).compile()
        except ValueError as error:
            if expected_message not in str(error):
                raise AssertionError(f"{name}: unexpected diagnostic: {error}") from error
            print(f"{name}: {error}")
        else:
            raise AssertionError(f"{name}: invalid source was accepted")

    print(f"\nPASS: {len(VALID)} programs assembled and ran; "
          f"{len(INVALID)} invalid programs rejected.")


if __name__ == "__main__":
    main()
