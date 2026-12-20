"""AA7 implementation evidence: capture inputs, then compare two W4 runs.

This checks preservation, not the independent mathematical specification.
Run from the Formal root. See README.md beside this file for commands.
"""
import argparse
import csv
import hashlib
import os
from pathlib import Path
import re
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


def normalized_trace(data, roots):
    """Only process IDs and the two explicit run roots are incidental."""
    for root in sorted(roots, key=lambda p: len(str(p)), reverse=True):
        data = data.replace(os.fsencode(root.resolve()) + b"/", b"<RUN>/")
    return re.sub(rb"\bprocess [0-9]+\b", b"process <PID>", data)


def selection_record(folder, row):
    """Require a complete GDB selection record on each side, before comparison."""
    label = row["case"]
    command = ("break mizar_kernel::checker::definitions::assertion\n"
               "commands\nsilent\necho SELECTED\\n\ncontinue\nend\n"
               f"run tests.parsing.subsettrans.terms {row['start']} "
               f"> ../{label}.out 2> ../{label}.err\n").encode()
    require((folder / f"{label}.gdb").read_bytes() == command,
            f"Missing/wrong GDB selection command: {label}")
    lines = (folder / f"{label}.trace").read_bytes().splitlines()
    require(lines and re.fullmatch(rb"Breakpoint [0-9]+ at 0x[0-9a-fA-F]+", lines[0]),
            f"Missing trace breakpoint: {label}")
    terminals = [m for line in lines if (m := re.fullmatch(
        rb"\[Inferior [0-9]+ \(process [0-9]+\) exited (normally|with code ([0-7]+))\]", line))]
    require(len(terminals) == 1 and terminals[0][0] == lines[-1],
            f"Missing/invalid trace terminal: {label}")
    # GDB prints nonzero exit codes in octal (e.g. 01), unlike .status.
    terminal_status = int(terminals[0][2], 8) if terminals[0][2] else 0
    require((folder / f"{label}.status").read_text() == f"{terminal_status}\n",
            f"Trace terminal/status contradiction: {label}")
    require(lines.count(b"SELECTED") == int(row["collected"] == "yes"), "Wrong stage reached")


def proof_inventory(output, label, stage, count):
    lines = output.splitlines()
    final = ("PilotHitRead", "PilotHitTag", "PilotHitState", "PilotHitBinding")[stage - 1]
    if label == "flat":
        require(lines[:2] == [f"collected {count}".encode(), f"checked {count}".encode()],
                "Missing local check result")
        entries = lines[2:]
        indices = [int(m[1]) for line in entries
                   if (m := re.match(rb"contribution=0:namespace=sample:owner=(?:definition-block|theorem)#([0-9]+)[:/]", line))]
    else:
        require(lines[:2] == [b"loaded tests.parsing.subsettrans.staged", f"collected {count}".encode()]
                and len(lines) > 2 and lines[2].startswith(b"kernel 1 Hash([")
                and b"registration views 0" in lines, "Missing linked check result")
        entries = [line for line in lines if re.match(rb"[0-9]+ ", line)]
        indices = [int(line.split(b" ", 1)[0]) for line in entries]
    require(len(entries) == count and indices == list(range(count))
            and len(set(entries)) == count, "Incomplete proof inventory")
    require(all(b":kind=" in line and b":name=" in line for line in entries)
            and f":kind=theorem:name={final}:".encode() in entries[-1],
            "Missing theorem inventory")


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
    with (HERE / "prefix-stdout.tsv").open() as stream:
        prefixes = list(csv.DictReader(stream, delimiter="\t"))
    require([(r["stage"], r["case"]) for r in prefixes] ==
            [(str(s), label) for s in range(1, 5) for label in ("flat", "linked")],
            "Incomplete prefix baseline")
    compared = 0
    traces = 0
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
            for suffix in ("trace", "gdb"):
                require({p.stem for p in folder.glob(f"*.{suffix}")} ==
                        {r["case"] for r in cases}, f"Missing/extra {suffix} record")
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
                selection_record(folder, row)
                require(stdout.startswith(f"tests.parsing.subsettrans.terms {start}..{end} ".encode()
                                          + client[start:end] + b"\nreferences Ok("), "Wrong observed assertion")
                if row["collected"] == "yes":
                    producer = re.findall(rb"^producer [\w.]+ [0-9]+\.\.[0-9]+ items ([0-9]+) slot ([0-9]+)$",
                                          stdout, re.M)
                    require(producer == [(row["items"].encode(), row["slot"].encode())]
                            and len(re.findall(rb"^candidate .+$", stdout, re.M)) == 1,
                            "Missing/wrong producer or candidate payload")
                else:
                    require(stdout.endswith(f'collection {row["result"]}\n'.encode()),
                            "Missing collection refusal")
                require(hashlib.sha256(stdout).hexdigest() == row["stdout_sha256"],
                        "Changed material selection output")
                if row["result"] == "pass":
                    require(stdout.endswith(b"release accepted\n"), "No release acceptance")
            for label in ("flat", "linked"):
                output = (folder / f"{label}.out").read_bytes()
                count = (606, 611, 613, 615)[stage - 1]
                proof_inventory(output, label, stage, count)
                baseline = next(r for r in prefixes if r["stage"] == str(stage) and r["case"] == label)
                require(hashlib.sha256(output).hexdigest() == baseline["stdout_sha256"],
                        "Changed material prefix output")
                require((folder / f"{label}.status").read_bytes() == b"0\n" and
                        (folder / f"{label}.err").read_bytes() == b"", "Proof prefix failed")
        for rel in sorted(old_files):
            if rel.suffix in (".trace", ".gdb"):
                require(normalized_trace(old_files[rel].read_bytes(), (before, after)) ==
                        normalized_trace(new_files[rel].read_bytes(), (before, after)),
                        f"Material trace/command differs: {rel}")
                traces += 1
            else:
                same_bytes(old_files[rel], new_files[rel])
                compared += 1
        expected = b"".join(lines[:16] + (lines[73:145] if stage >= 2 else []))
        for folder in (old, new):
            require((folder / "comparison/src" / P / "classified.miz").read_bytes() == expected,
                    "Generated classified.miz differs from old extraction")
        print(f"stage {stage}: identical inputs and {expected_count + 2} judgments; "
              f"classified.miz {len(expected)} bytes {hashlib.sha256(expected).hexdigest()}")
    print(f"Compared {compared} file pairs by actual bytes; 8 proof prefixes and 31 selections per run")
    print(f"Compared {traces} trace/command pairs with only process-ID/run-root normalization")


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
