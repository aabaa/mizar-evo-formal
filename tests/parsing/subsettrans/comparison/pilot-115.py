"""Replay the integrated #108 assertion census from #60 comment 7850566142."""
import csv
import hashlib
import re
import shutil
import subprocess
import sys
from collections import Counter
from pathlib import Path

P = Path("tests/parsing/subsettrans")
MODULE = "tests.parsing.subsettrans.terms"
PROCESSOR = "53d49bb51143d03f3f692177904b2c00d81f3b2e"
PACKAGE = "7febb48779a34832314bc9a8ca9c877ac878717d3ddfeb4fa2b4557bccffb7f9"
TRACKED = {11838, 18210, 31790, 32207}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def package(work):
    unit = shutil.copytree(work / "unit", work / "integrated")
    modules = ("fol/syntax foundation/integers foundation/collections foundation/data "
               "source/syntax source/parsing")
    pilot = ("head group words cursor restricted whole terms reference check leaves readings "
             "positions rows tables occurrences spellings scan walk append coverage bytes "
             "projections reach binding singleton")
    files = [Path(name + ".miz") for name in modules.split()]
    files.extend(P / (name + ".miz") for name in pilot.split())
    for path in files:
        dest = unit / "src" / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path if P in path.parents else "formal" / path, dest)
    manifest = "".join(f"{sha(f.read_bytes())}  ./{f.relative_to(unit)}\n"
                       for f in sorted(unit.rglob("*")) if f.is_file()).encode()
    (work / "integrated.files").write_bytes(manifest)
    if sha(manifest) != PACKAGE:
        sys.exit("Integrated package differs from the signed #125 audit. See integrated.files")
    return unit


def inventory(source):
    with Path(__file__).with_suffix(".tsv").open() as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    sites = list(re.finditer(rb"^ +(assert [^;]+;)", source, re.M))
    if len(rows) != 115 or len(sites) != 115:
        sys.exit(f"Expected 115 assertions, found {len(rows)} rows and {len(sites)} sites")
    for row, site in zip(rows, sites):
        start, end = site.span(1)
        algorithm = source[:start].rsplit(b"algorithm ", 1)[1].split(b"(", 1)[0].decode()
        if (algorithm, str(start), str(end), sha(site[1])) != (
                row["algorithm"], row["start"], row["end"], row["assertion_sha256"]):
            sys.exit(f"Wrong assertion inventory at {algorithm} {start}..{end}")
    return rows


def check(row, result):
    # The audited stdout includes the complete span, source, reference count,
    # then either the collection stop or the producer, candidate and release status.
    if sha(result.stdout) != row["stdout_sha256"]:
        return False
    stage, reason = row["stage"], row["result"]
    if stage == "accepted":
        return (reason == "pass" and result.returncode == 0 and not result.stderr
                and result.stdout.endswith(b"release accepted\n"))
    if result.returncode != 1 or result.stderr != f'Error: "{reason}"\n'.encode():
        return False
    if stage == "unreached":
        return result.stdout.endswith(f"collection {reason}\n".encode())
    return (stage == "rejected" and reason == "kernel.theorem.unproved"
            and b"\ncandidate " in result.stdout and b"release accepted" not in result.stdout)


def main(work):
    if (work / "processor.rev").read_text().strip() != PROCESSOR:
        sys.exit("Expected comparison processor #183")
    unit = package(work)
    rows = inventory((unit / "src" / P / "terms.miz").read_bytes())
    logs = work / "sites"
    logs.mkdir()
    counts = Counter()
    tracked = 0
    for row in rows:
        start = row["start"]
        result = subprocess.run([work / "target/debug/application", MODULE, start],
                                cwd=unit, capture_output=True)
        (logs / f"{start}.out").write_bytes(result.stdout)
        (logs / f"{start}.err").write_bytes(result.stderr)
        (logs / f"{start}.status").write_text(f"{result.returncode}\n")
        if not check(row, result):
            sys.exit(f"{row['algorithm']} {start}..{row['end']} expected {row['stage']} "
                     f"{row['result']}, got exit {result.returncode}, stderr {result.stderr!r}, "
                     f"stdout SHA-256 {sha(result.stdout)}. See {logs}")
        counts[row["stage"]] += 1
        if int(start) in TRACKED and row["stage"] == "accepted":
            tracked += 1
        print(start, row["stage"], row["result"], flush=True)
    print(f"{counts.total()} matched, {counts['accepted']} accepted, "
          f"{counts['rejected']} rejected at assertion, {counts['unreached']} unreached, "
          f"tracked {tracked}/{len(TRACKED)} accepted")


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
