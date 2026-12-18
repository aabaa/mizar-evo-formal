"""#60 TR-02/P0. Check source identity and run the release probes on actual prefixes."""
import csv
import gzip
import hashlib
import re
import shutil
import subprocess
import sys
from pathlib import Path

P = Path("tests/parsing/subsettrans")
F = Path("formal/source/parsing.miz")
FIXED = "ee847da5223de616b3cf008236d0e5589ee7c085"
BASE = "5cf772304bf5f58153b8389f906139a5cc044fca"
DEPS = ["fol/syntax", "foundation/integers", "foundation/collections",
        "foundation/data", "source/syntax"]
W = Path(sys.argv[1]).resolve()
assert (W / "processor.rev").read_text().strip() == "53d49bb51143d03f3f692177904b2c00d81f3b2e"
assert not sys.flags.optimize  # Assertions below check the evidence.


def digest(data):
    return hashlib.sha256(data).hexdigest()


def historical(rev, path):
    return subprocess.check_output(["git", "show", f"{rev}:{path}"]).decode()


def identity():
    """Account for every added declaration and preserve every original byte."""
    original = historical(FIXED, F)
    assert digest(original.encode()) == "45823befaa72780024711708e72e27cc784eb895317453f9ba6c54eb48af4a22"
    assert historical(BASE, F) == original
    inputs = {}
    seen = set()
    groups = {}
    with Path(__file__).with_suffix(".tsv").open() as table:
        for row in csv.DictReader(table, delimiter="\t"):
            path, span = row["source"].split(":")
            if path not in inputs:
                inputs[path] = historical(BASE, P / path).splitlines(True)
            a, b = map(int, span.split("-"))
            old = "".join(inputs[path][a - 1:b])
            assert row["original"] + ":" in old and row["original"] not in seen
            if row["uses_support"] != "-":
                assert set(row["uses_support"].split(",")) <= seen
            seen.add(row["original"])
            block = old.replace("Pilot", "PcSupport").replace("pilot_", "pc_support_")
            block = re.sub(r"^  (func|pred) ", r"  private \1 ", block, flags=re.M)
            assert row["integrated"] + ":" in block
            assert row["visibility"] == ("theorem" if block.startswith("theorem") else "private")
            label = row["target"]
            if label not in groups:
                match = re.search(r"^definition\n  let [^\n]+;\n  func " + label +
                                  r": (pc_\w+)\(([^)]*)\) -> set means\n(.*?;)\nend;",
                                  original, re.M | re.S)
                assert digest(match[3].encode()) == row["means_sha256"]
                groups[label] = match, []
            groups[label][1].append(block)
    assert len(seen) == 153 and len(groups) == 7
    for dep in DEPS:
        path = Path("formal") / (dep + ".miz")
        assert path.read_bytes() == historical(FIXED, path).encode()
    return original, groups



def flatten(text):
    return re.sub(r"^import .*;\n", "", text, flags=re.M)


def probe(case, text, want, last="", damage=False):
    """Keep exact files and streams. Check each path before proceeding."""
    for route, binary, module, entry in [
        ("local", "direct", "sample", "sample"),
        ("linked", "imported", "source.parsing", "source/parsing"),
    ]:
        unit = W / "unit"
        prefix = out / (case + "-" + route)
        parts = []
        for dep in DEPS:
            data = Path(f"formal/{dep}.miz").read_text()
            if damage and dep == "source/syntax":
                data = change(data, "by SrcTokensDef, LibByteSequenceDef, FolSequenceDef, FolGraphDef;",
                              "by FolGraphDef;")
            dest = unit / f"src/{dep}.miz"
            dest.parent.mkdir(exist_ok=True)
            dest.write_text(data)
            parts.append(data)
        source = flatten("".join(parts) + text) if route == "local" else text
        (unit / f"src/{entry}.miz").write_text(source)
        argv = [binary, module, "indexed"]
        r = subprocess.run([W / "target/debug" / binary, *argv[1:]], cwd=unit, capture_output=True)
        for ext, data in [("miz", source.encode()), ("out", r.stdout), ("err", r.stderr)]:
            prefix.with_suffix(f".{ext}.gz").write_bytes(gzip.compress(data, mtime=0))
        prefix.with_suffix(".status").write_text(f"{r.returncode}\n")
        stdout = r.stdout.decode()
        count = re.search(r"^collected (\d+)$", stdout, re.M)
        n = int(count[1]) if count else 0
        diagnostic = r.stderr.decode().strip() or "pass"
        print(case, route, n, diagnostic[:150], flush=True)
        with (out / "cases.tsv").open("a") as table:
            print(case, route, " ".join(argv), digest(source.encode()), want, r.returncode, n,
                  diagnostic, digest(r.stdout), digest(r.stderr), sep="\t", file=table)
        assert n and (route == "local" or stdout.startswith(f"loaded {module}\n"))
        if want != "pass":
            assert r.returncode == 1 and r.stderr == f'Error: "{want}"\n'.encode(), case
            continue
        assert r.returncode == 0 and not r.stderr and last, case
        if route == "local":
            assert stdout.startswith(f"collected {n}\nchecked {n}\n")
            assert len(stdout.splitlines()) == n + 2
        else:
            assert "\nkernel 1 " in stdout and "\nregistration views 0\n" in stdout
            assert [int(i) for i in re.findall(r"^(\d+) \S+ contribution=", stdout, re.M)] == list(range(n))
            assert stdout.splitlines()[-1].startswith(f"{n-1} {module} ")
        assert "name=" + last in stdout.splitlines()[-1], stdout.splitlines()[-1]


def change(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old, new)


E = "kernel.definition.existence"
U = "kernel.definition.uniqueness"
T = "kernel.theorem.unproved"
original, groups = identity()
assert F.read_bytes() == original.encode()
out = W / "S0"
out.mkdir()
probe("first", original[:groups["PcAddDef"][0].end()] + "\n", E)
probe("frozen", original, E)
