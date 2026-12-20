"""Author regressions for B2-R1; retained records only, no processor launch.

Usage: python3 check-records.py RECORDS SOURCE_REPO CLEAN_REPO FRESH_OUTPUT
RECORDS contains with/ and without/ from the fix-round-1 evidence archive.
"""
import contextlib
from datetime import datetime
import hashlib
import io
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import tarfile

HERE = Path(__file__).resolve().parent


def digest(data):
    return hashlib.sha256(data).hexdigest()


def snapshot(root):
    return {str(p.relative_to(root)): digest(p.read_bytes())
            for p in root.rglob("*") if p.is_file()}


def now():
    return datetime.now().astimezone().isoformat()


def main():
    records, source, clean, output = (Path(p).resolve() for p in sys.argv[1:])
    output.mkdir()  # Refuse to overwrite a prior result.
    original = snapshot(records)
    archive = HERE / "fix-round-1-evidence.tar.xz"
    assert digest(archive.read_bytes()) == "c11d3f28d2f526d8771bd50c4afbc9751e3d164c796bd14ff640079ec2954f78"
    with tarfile.open(archive) as stream:
        archived = {m.name.removeprefix("b1/"): digest(stream.extractfile(m).read())
                    for m in stream if m.isfile() and
                    m.name.startswith(("b1/with/stage", "b1/without/stage"))}
    assert original == archived, "Records differ from genuine archived bytes"
    (output / "source-records.json").write_text(json.dumps(original, indent=2) + "\n")
    ns = runpy.run_path(str(HERE / "check.py"))
    original_run = subprocess.run
    launches = []

    def readonly_git(args, **kwargs):
        assert str(args[0]) == "git" and args[1] == "-C"
        assert args[3] in ("rev-parse", "show", "cat-file"), args
        launches.append(list(map(str, args)))
        return original_run(args, **kwargs)

    subprocess.run = readonly_git
    controls = (
        ("genuine", ""),
        ("both-trace-contradict-status", "Trace terminal/status contradiction: binding"),
        ("both-negative-empty-trace", "Missing trace breakpoint: 30101"),
        ("both-selected-trace-only-marker", "Missing trace breakpoint: binding"),
        ("both-empty-gdb-command", "Missing/wrong GDB selection command: binding"),
        ("both-missing-payload", "Missing/wrong producer or candidate payload"),
        ("both-summary-prefix", "Missing local check result"),
        ("one-trace-exit", "Trace terminal/status contradiction: binding"),
        ("benign-pid", ""),
    )
    results = []
    try:
        for name, expected in controls:
            work = output / name
            start = now()
            for side in ("with", "without"):
                shutil.copytree(records / side, work / side)
            mutations = []

            def mutate(side, rel, transform):
                p = work / side / rel
                before = p.read_bytes()
                after = transform(before)
                assert before != after, f"Mutation did not change bytes: {name}"
                p.write_bytes(after)
                retained = work / "mutations" / side / rel
                retained.parent.mkdir(parents=True, exist_ok=True)
                retained.write_bytes(after)
                mutations.append({"side": side, "path": rel,
                                  "before_sha256": digest(before), "after_sha256": digest(after)})

            sides = ("without",) if name in ("one-trace-exit", "benign-pid") else ("with", "without")
            for side in sides:
                if name in ("both-trace-contradict-status", "one-trace-exit"):
                    mutate(side, "stage4/binding.trace",
                           lambda b: b.replace(b"exited normally", b"exited with code 01"))
                elif name == "both-negative-empty-trace":
                    mutate(side, "stage1/30101.trace", lambda b: b"")
                elif name == "both-selected-trace-only-marker":
                    mutate(side, "stage4/binding.trace", lambda b: b"SELECTED\n")
                elif name == "both-empty-gdb-command":
                    mutate(side, "stage4/binding.gdb", lambda b: b"")
                elif name == "both-missing-payload":
                    mutate(side, "stage4/32207.out", lambda b: b[:b.index(b"\nproducer ")] + b"\n")
                elif name == "both-summary-prefix":
                    for label in ("flat", "linked"):
                        mutate(side, f"stage4/{label}.out", lambda b: b"collected 615\n")
                elif name == "benign-pid":
                    mutate(side, "stage4/binding.trace", lambda b: b.replace(b"process 29", b"process 99999"))
            # Reconcile actual bytes of every test input, not just mutation names/statuses.
            changed = {f"{m['side']}/{m['path']}": m["after_sha256"] for m in mutations}
            assert snapshot(work / "with") == {
                n.removeprefix("with/"): changed.get(n, h)
                for n, h in original.items() if n.startswith("with/")}
            assert snapshot(work / "without") == {
                n.removeprefix("without/"): changed.get(n, h)
                for n, h in original.items() if n.startswith("without/")}
            diagnostic = ""
            captured = io.StringIO()
            with contextlib.redirect_stdout(captured):
                try:
                    ns["compare"](work / "with", work / "without", source, clean)
                except ValueError as error:
                    diagnostic = str(error)
            text = captured.getvalue()
            (work / "compare.out").write_text(text)
            result = {"control": name, "start": start, "end": now(),
                      "expected_diagnostic": expected, "diagnostic": diagnostic,
                      "expectation_met": diagnostic == expected, "mutations": mutations}
            if not expected:
                result["expectation_met"] &= (
                    len(text.splitlines()) == 6 and
                    "Compared 452 file pairs by actual bytes; 8 proof prefixes and 31 selections per run\n" in text and
                    "Compared 62 trace/command pairs with only process-ID/run-root normalization\n" in text)
            results.append(result)
            (output / "results.json").write_text(json.dumps(results, indent=2) + "\n")
            print(name, "REJECT" if diagnostic else "ACCEPT", diagnostic, flush=True)
            assert result["expectation_met"], result
            for side in ("with", "without"):
                shutil.rmtree(work / side)
    finally:
        subprocess.run = original_run
        (output / "subprocesses.json").write_text(json.dumps(launches, indent=2) + "\n")
        assert original == snapshot(records), "Original evidence changed"
    assert len(results) == 9 and sum(bool(r["diagnostic"]) for r in results) == 7
    (output / "complete.json").write_text(json.dumps({
        "completed": now(), "controls": len(results), "expected_rejections": 7,
        "source_record_files": len(original), "source_records_unchanged": True,
        "checker_sha256": digest((HERE / "check.py").read_bytes()),
        "processor_executions": 0, "proof_executions": 0,
    }, indent=2) + "\n")


if __name__ == "__main__":
    main()
