"""AA7 implementation evidence: capture inputs, then compare two W4 runs.

This checks preservation, not the independent mathematical specification.
Run from the Formal root. See README.md beside this file for commands.
"""
import argparse
import csv
import hashlib
import os
from pathlib import Path
import runpy
import subprocess
import sys

HERE = Path(__file__).resolve().parent
P = Path("tests/parsing/subsettrans")
SOURCE = "5f06db67552db963bf3ba885d66ccd163360a4a7"
TREE = "051aae41e190f817dd96aa1bb0575ae11a6b5fba"
PARTS = (("read.miz", 0, 16), ("projection.miz", 73, 145))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args])


def capture(driver, work, stage):
    """Save each actual selected client before the driver overwrites it."""
    original_run = subprocess.run

    def run(args, **kwargs):
        if str(args[0]) == "gdb":
            trace = Path(args[args.index("-x") + 1])
            target = trace.with_suffix(".input.miz")
            # Exclusive creation also refuses a symlink/hardlink destination.
            with target.open("xb") as stream:
                stream.write((Path(kwargs["cwd"]) / "src" / P / "terms.miz").read_bytes())
        return original_run(args, **kwargs)

    subprocess.run = run
    sys.argv = [str(driver), str(work), str(stage)]
    try:
        runpy.run_path(str(driver), run_name="__main__")
    finally:
        subprocess.run = original_run


def same_bytes(a, b):
    require(not os.path.samefile(a, b), f"Aliased evidence: {a}, {b}")
    require(a.read_bytes() == b.read_bytes(), f"Bytes differ: {a}, {b}")


def inventory(root):
    return {p.relative_to(root): p for p in root.rglob("*") if p.is_file()}


def compare(before, after, source_repo, clean_repo):
    require(git(source_repo, "rev-parse", SOURCE + "^{tree}").decode().strip() == TREE,
            "Wrong source tree")
    source = git(source_repo, "show", f"{SOURCE}:{P}/comparison/classified.miz")
    require(hashlib.sha256(source).hexdigest() ==
            "e7f287fed99456a67ebc1925ae502b22ef62504625ab918de4000822b5f8345e", "Wrong source bytes")
    for revision in (SOURCE, SOURCE[:8], TREE):
        result = subprocess.run(["git", "-C", str(clean_repo), "cat-file", "-e", revision],
                                capture_output=True)
        require(result.returncode != 0, f"Frozen object present in clean repo: {revision}")
    require(not (clean_repo / ".git/objects/info/alternates").exists(), "Clean repo has alternates")
    require(not os.environ.get("GIT_ALTERNATE_OBJECT_DIRECTORIES"), "Environment has alternates")
    lines = source.splitlines(keepends=True)
    for name, start, end in PARTS:
        require((HERE / name).read_bytes() == b"".join(lines[start:end]), f"Changed slice: {name}")

    with (HERE.parents[4] / "docs/pilot-w4.tsv").open() as stream:
        rows = list(csv.DictReader(stream, delimiter="\t"))
    require(len(rows) == 31, "Expected all 31 selections")
    compared = 0
    for stage, expected_count in enumerate((7, 6, 9, 9), 1):
        old, new = before / f"stage{stage}", after / f"stage{stage}"
        cases = [r for r in rows if int(r["stage"]) == stage]
        require(len(cases) == expected_count, f"Incomplete stage {stage} inventory")
        labels = {r["case"] for r in cases} | {"flat", "linked"}
        require(len(labels) == expected_count + 2, "Duplicate case label")
        old_files, new_files = inventory(old), inventory(new)
        require(old_files.keys() == new_files.keys() and old_files, "Different/empty file inventories")
        # Reject overlap across *all* records, including differently named hardlinks.
        old_ids = {(p.stat().st_dev, p.stat().st_ino) for p in old_files.values()}
        new_ids = {(p.stat().st_dev, p.stat().st_ino) for p in new_files.values()}
        require(old_ids.isdisjoint(new_ids), "Runs share an evidence inode")
        for folder in (old, new):
            require({p.stem for p in folder.glob("*.status")} == labels, "Missing/extra invocation")
            require({p.name.removesuffix(".input.miz") for p in folder.glob("*.input.miz")} ==
                    {r["case"] for r in cases}, "Missing/extra client input")
            require((folder / "passed").is_file(), f"Stage {stage} did not complete")
            for row in cases:
                label = row["case"]
                stdout = (folder / f"{label}.out").read_bytes()
                stderr = (folder / f"{label}.err").read_bytes()
                client = (folder / f"{label}.input.miz").read_bytes()
                start, end = int(row["start"]), int(row["end"])
                require(hashlib.sha256(client).hexdigest() == row["terms_sha256"], "Changed client")
                require(hashlib.sha256(client[start:end]).hexdigest() == row["assertion_sha256"],
                        "Changed assertion")
                require((folder / f"{label}.status").read_text() == row["exit"] + "\n", "Wrong exit")
                expected_error = b"" if row["result"] == "pass" else f'Error: "{row["result"]}"\n'.encode()
                require(stderr == expected_error, "Wrong diagnostic")
                entries = (folder / f"{label}.trace").read_bytes().splitlines().count(b"SELECTED")
                require(entries == int(row["collected"] == "yes"), "Wrong stage reached")
                require(stdout.startswith(f"tests.parsing.subsettrans.terms {start}..{end} ".encode()
                                          + client[start:end] + b"\nreferences Ok("), "Wrong observed assertion")
                if row["result"] == "pass":
                    require(stdout.endswith(b"release accepted\n"), "No release acceptance")
            for label in ("flat", "linked"):
                output = (folder / f"{label}.out").read_bytes()
                count = (606, 611, 613, 615)[stage - 1]
                require(f"collected {count}\n".encode() in output, "Wrong proof prefix")
                require((folder / f"{label}.status").read_bytes() == b"0\n" and
                        (folder / f"{label}.err").read_bytes() == b"", "Proof prefix failed")
        for rel in sorted(old_files):
            # GDB traces contain process IDs and absolute paths; compare their
            # observed selected-entry counts above, not those incidental bytes.
            if rel.suffix not in (".trace", ".gdb"):
                same_bytes(old_files[rel], new_files[rel])
                compared += 1
        expected = b"".join(lines[:16] + (lines[73:145] if stage >= 2 else []))
        for folder in (old, new):
            require((folder / "comparison/src" / P / "classified.miz").read_bytes() == expected,
                    "Generated classified.miz differs from old extraction")
        print(f"stage {stage}: identical inputs and {expected_count + 2} judgments; "
              f"classified.miz {len(expected)} bytes {hashlib.sha256(expected).hexdigest()}")
    print(f"Compared {compared} file pairs by actual bytes; 8 proof prefixes and 31 selections per run")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    run = commands.add_parser("capture")
    run.add_argument("driver", type=Path)
    run.add_argument("work", type=Path)
    run.add_argument("stage", type=int, choices=range(1, 5))
    check = commands.add_parser("compare")
    for name in ("before", "after", "source_repo", "clean_repo"):
        check.add_argument(name, type=Path)
    args = parser.parse_args()
    if args.command == "capture":
        capture(args.driver, args.work, args.stage)
    else:
        compare(args.before, args.after, args.source_repo, args.clean_repo)


if __name__ == "__main__":
    main()
