"""Build the Lean project, check statements and audit axioms, then replay."""
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
EXPECTED = {"Sixth." + x for x in (
    "SO6_eq value_formula best_iff unique_best maximum attained maximizer_iff "
    "unique_maximizer minimum attained_minimum small_order"
).split()}


def run(*cmd):
    print("$", " ".join(cmd), flush=True)
    p = subprocess.run(cmd, cwd=ROOT, text=True, stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT)
    print(p.stdout, end="", flush=True)
    p.check_returncode()
    return p.stdout


def audit(file, expected):
    out = run("lake", "env", "lean", "-DwarningAsError=true", file)
    seen = set()
    for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", out):
        seen.add(name)
        extra = {a.strip() for a in raw.split(",")} - STANDARD
        if extra:
            raise SystemExit(f"Unexpected axioms for {name}: {extra}")
    if seen != expected:
        raise SystemExit(f"Mismatch in audited theorems: {seen ^ expected}")


if __name__ == "__main__":
    run("lean", "--version")
    run("lake", "build")
    audit("Audit.lean", EXPECTED)
    audit("StatementCheck.lean", {"StatementCheck.connected_problem"})
    output = run("lake", "env", "lean", "-DwarningAsError=true", "--run", "Replay.lean")
    if "Kernel replay passed." not in output or any("OK  " + n not in output for n in EXPECTED):
        raise SystemExit("Missing replay result")
    print("All checks passed.")
