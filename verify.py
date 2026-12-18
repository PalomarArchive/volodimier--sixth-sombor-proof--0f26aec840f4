"""Build the Lean project, check statements and audit axioms, then replay."""
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
EXPECTED = {"Sixth." + x for x in (
    "SO6_eq value_formula best_iff unique_best maximum attained maximizer_iff "
    "unique_maximizer minimum attained_minimum small_order"
).split()}


TARGETS = {"SixthSombor." + x for x in (
    "unique_hub_count maximum attained unique_maximizer minimum attained_minimum small_order"
).split()}


def check_configuration():
    config = json.loads((ROOT / "comparator.json").read_text())
    if (config["challenge_module"] != "Challenge" or config["solution_module"] != "Solution"
            or set(config["theorem_names"]) != TARGETS or len(config["theorem_names"]) != len(TARGETS)
            or config["definition_names"] or set(config["permitted_axioms"]) != STANDARD):
        raise SystemExit("Comparator configuration differs from the seven audited statements")
    sources = [*ROOT.glob("*.lean"), *ROOT.glob("Sixth/*.lean")]
    for path in sources:
        text = path.read_text()
        if text.splitlines()[0] != "module" or len(text.splitlines()) > 10000:
            raise SystemExit(f"Unexpected module header or length in {path.name}")
        if path.name != "Challenge.lean" and re.search(r"\b(sorry|admit|native_decide|sorryAx)\b", text):
            raise SystemExit(f"Unexpected proof shortcut in {path.name}")
    print(f"Checked {len(sources)} Lean files and {len(TARGETS)} Comparator targets.", flush=True)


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
    check_configuration()
    run("lean", "--version")
    run("lake", "build")
    run("lake", "build", "Challenge")  # This specification has intentional holes.
    audit("Audit.lean", EXPECTED | TARGETS)
    audit("StatementCheck.lean", {"StatementCheck.connected_problem"})
    output = run("lake", "env", "lean", "-DwarningAsError=true", "--run", "Replay.lean")
    if "Kernel replay passed." not in output or any("OK  " + n not in output for n in EXPECTED | TARGETS):
        raise SystemExit("Missing replay result")
    print("Local Lean checks passed. Run Comparator separately.")
