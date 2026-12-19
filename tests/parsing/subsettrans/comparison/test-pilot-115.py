"""Exercise the verdict checks against a completed --pilot-115 run, without rewriting logs."""
import runpy
import sys
from collections import Counter
from pathlib import Path
from subprocess import CompletedProcess

if sys.flags.optimize:
    sys.exit("Run without -O to enforce test assertions")

here = Path(__file__).parent
probe = runpy.run_path(str(here / "pilot-115.py"))
rows = probe["inventory"]((here.parent / "terms.miz").read_bytes())
check = probe["check"]
logs = Path(sys.argv[1]) / "sites"
assert Counter(row["stage"] for row in rows) == {"accepted": 11, "rejected": 10, "unreached": 94}
assert (logs / "12247.out").read_bytes() == (here / "original-stop.txt").read_bytes()

# Exchange two refusal reasons without changing the totals or either exit code.
swapped = {"11378": "checker.operand-type", "13460": "subset.source.unsupported_or_inconsistent"}
for row in rows:
    start = row["start"]
    rc = int((logs / f"{start}.status").read_text())
    out = (logs / f"{start}.out").read_bytes()
    err = (logs / f"{start}.err").read_bytes()
    assert check(row, CompletedProcess([], rc, out, err)), start
    assert not check(row, CompletedProcess([], 1 - rc, out, err)), start
    assert not check(row, CompletedProcess([], rc, out[:-1], err)), start
    # A different refusal with the same exit code must fail too.
    wrong = b'Error: "kernel.definition.existence"\n'
    assert not check(row, CompletedProcess([], rc, out, wrong)), start
    if start in swapped:
        assert not check(dict(row, result=swapped[start]), CompletedProcess([], rc, out, err)), start
    if rc:
        assert not check(row, CompletedProcess([], 0, out + b"release accepted\n", b"")), start

print("115 recorded results matched, altered exits, streams and unexpected releases refused")
