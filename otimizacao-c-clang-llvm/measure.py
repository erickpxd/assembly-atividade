"""Compare binary sizes and CPU time."""

import argparse
from pathlib import Path
import resource
from statistics import median
import subprocess


LEVELS = ("O0", "O1", "O2", "O3", "Os", "Oz")
EVIDENCE_DIR = Path(__file__).resolve().parent / "evidence"


def binary(program, level):
    return EVIDENCE_DIR / program / f"{program}_{level}"


def run_binary(program, level, arguments, expected):
    path = binary(program, level)
    before = resource.getrusage(resource.RUSAGE_CHILDREN).ru_utime
    output = subprocess.check_output([path, *arguments], text=True).strip()
    after = resource.getrusage(resource.RUSAGE_CHILDREN).ru_utime
    if output != expected:
        raise SystemExit(f"{path.name}: expected {expected!r}, got {output!r}")
    return (after - before) * 1000


def size(program, level):
    path = binary(program, level)
    sections = subprocess.check_output(["size", str(path)], text=True)
    return path.stat().st_size, int(sections.splitlines()[1].split()[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repetitions", type=int, default=7)
    args = parser.parse_args()
    if args.repetitions < 1:
        parser.error("--repetitions must be positive")

    limit = "100000000"
    # Each aligned block of 256 indices produces each value from 0 to 255 once.
    expected = f"Sum: {int(limit) // 256 * sum(range(256))}"
    timings = {level: [] for level in LEVELS}

    for level in LEVELS:
        run_binary("arithmetic", level, [], "Result: 24")
        run_binary("arithmetic", level, ["17", "5"], "Result: 39")
        run_binary("loop", level, ["0"], "Sum: 0")
        run_binary("loop", level, ["9"], "Sum: 37")
        run_binary("loop", level, [limit], expected)

    for repetition in range(args.repetitions):
        start = repetition % len(LEVELS)
        for level in LEVELS[start:] + LEVELS[:start]:
            timings[level].append(run_binary("loop", level, [limit], expected))

    print(f"Loop: {limit} iterations, {args.repetitions} measurements per level, {expected}")
    print("Level  Arithmetic ELF/text (B)  Loop ELF/text (B)  Loop median CPU (ms)")
    for level in LEVELS:
        calc_elf, calc_text = size("arithmetic", level)
        loop_elf, loop_text = size("loop", level)
        print(f"-{level:<5} {calc_elf:>10} / {calc_text:<9}  "
              f"{loop_elf:>8} / {loop_text:<9}  {median(timings[level]):>9.2f}")


if __name__ == "__main__":
    main()
