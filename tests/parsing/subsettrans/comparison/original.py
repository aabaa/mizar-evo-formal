"""#60 TR-02/P0. Check source identity and run the release probes on actual prefixes."""
from concurrent.futures import ThreadPoolExecutor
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
if sys.flags.optimize:
    sys.exit("Run without -O to enforce the evidence checks")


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


def probe(out, case, text, want, last="", damage=False):
    """Keep exact files and streams. Check each path before proceeding."""
    for route, binary, module, entry in [
        ("local", "direct", "sample", "sample"),
        ("linked", "imported", "source.parsing", "source/parsing"),
    ]:
        unit = out / case
        if not unit.exists():
            shutil.copytree(W / "unit", unit)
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
        if route == "linked" and case in ("full", "split"):
            assert stdout.splitlines()[-1].endswith(f" [{n-2}]")
        assert "name=" + last in stdout.splitlines()[-1], stdout.splitlines()[-1]


def change(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old, new)


E = "kernel.definition.existence"
U = "kernel.definition.uniqueness"
T = "kernel.theorem.unproved"
original, groups = identity()
proofs = {
    "PcConcat": ("take pc_length(B);", "take pc_length(A);",
                 "lib_concat(A, pc_length(A), B, pc_length(B), pc_concat(A, B))"),
    "PcGetLastIndex": ("take pc_length(S);", "take fol_zero;",
                       "fol_successor(pc_get_last_index(S), pc_length(S))"),
    "PcLength": ("take n;", "take fol_zero;", "fol_sequence(S, pc_length(S))"),
    "PcLeft": ("take z;", "take fol_zero;", "ex b being set st z = fol_pair(pc_left(z), b)"),
    "PcRight": ("take z;", "take fol_zero;", "ex a being set st z = fol_pair(a, pc_right(z))"),
    "PcGet": ("take k;", "take fol_zero;", "for v being set st fol_value(R, k, v) holds v = pc_get(R, k)"),
    "PcAdd": ("take fol_zero;", "take fol_one;", "lib_nat_add(a, b, pc_add(a, b))"),
}
source = F.read_bytes().decode()


def clauses(name, op, args):
    law = name + ("AtLength" if name in ("PcGetLastIndex", "PcConcat") else "")
    e = f"  existence by {law}Existence;\n"
    u = f"  uniqueness by {law}Uniqueness;\n"
    if name in ("PcLeft", "PcRight", "PcGet"):
        u = f"""  uniqueness
  proof
    Law: ({op}_unique({args}))
    proof
      thus thesis by {name}Uniqueness;
    end;
    thus thesis by Law, {name}UniqueDef;
  end;
"""
    return law, e, u


def restore():
    """Remove only the exact mapped insertions. No normalization of original bytes."""
    s = source
    assert set(groups) == {name + "Def" for name in proofs}
    for name in proofs:
        match, blocks = groups[name + "Def"]
        _, e, u = clauses(name, match[1], match[2])
        decl = match[0][:-4] + e + u + "end;"
        added = "\n".join(blocks) + "\n" + decl
        at = s.index(added)
        start = s.rindex("\n:: ", 0, at) + 1
        assert s[start:at].count("\n") == 1
        if name in ("PcRight", "PcGet", "PcLength", "PcGetLastIndex"):
            start -= 1
            assert s[start] == "\n"
        s = change(s, s[start:at] + added, match[0])
    assert s == original, "original declaration, order, imports or other bytes changed"


def declaration(name):
    match, blocks = groups[name + "Def"]
    op, args, body = match.groups()
    law, e, u = clauses(name, op, args)
    before = source[:source.index(match[0][:-4])]
    assert before.endswith(blocks[-2] + "\n" + blocks[-1] + "\n")
    intro = before[:-len(blocks[-1]) - 1]
    bare = before + match[0][:-4]
    admit = bare + e + u + "end;\n"
    assert source.startswith(admit)
    yield "existence", intro, "pass", law + "Existence:"
    yield "uniqueness", before, "pass", law + "Uniqueness:"
    yield "admission", admit, "pass", op + " ("
    yield "omit-e", bare + u + "end;\n", E
    yield "omit-u", bare + e + "end;\n", U
    yield "swap-e", bare + e.replace("Existence", "Uniqueness") + u + "end;\n", E
    yield "swap-u", bare + e + u.replace("Uniqueness", "Existence") + "end;\n", U
    old, new, unguarded = proofs[name]
    yield "witness", change(intro, blocks[-2], change(blocks[-2], old, new)), T
    yield "dependency", admit, T, "", True
    head = f"theorem {name}Use:\n  for {args} being set holds\n"
    cite = f" by {name}Def;\n"
    yield "guard", admit + head + "    " + unguarded + cite, T
    use = head + re.sub(r"\bit\b", f"{op}({args})", body[:-1]) + "\n " + cite
    if name in ("PcLeft", "PcRight", "PcGet"):
        yield "opaque", bare + e + f"  uniqueness by {law}Uniqueness;\nend;\n", U
        yield "full", admit + use, T
        exists = "ex a, b being set st z = fol_pair(a, b)"
        conflict = "(ex v, w being set st fol_value(R, k, v) & fol_value(R, k, w) & v <> w)"
        if name == "PcGet":
            exists = "ex v being set st fol_value(R, k, v)"
        active = f"({exists})" + (" & not " + conflict if name == "PcGet" else "")
        default = f"{op}({args}) = fol_zero"
        split = head + f"    {default} or ({unguarded})"
        yield "split", admit + split + cite, "pass", name + "Use:"
        yield "uncited", admit + split + ";\n", T
        yield "reversed", admit + change(split, "= fol_zero", "<> fol_zero") + cite, T
        branches = [("active", active, unguarded), ("default", f"not ({exists})", default)]
        if name == "PcGet":
            branches.append(("conflict", conflict, default))
        for tag, guard, goal in branches:
            claim = f"theorem {name}Use:\n  for {args} being set st {guard}\n  holds {goal}"
            yield tag, admit + claim + cite, T
        if name == "PcGet":
            yield "next", admit + original[match.end()+1:groups["PcLengthDef"][0].end()] + "\n", E
        return
    yield "full", admit + use, "pass", name + "Use:"
    yield "wrong-default", admit + change(use, "= fol_zero)\n", "= fol_one)\n"), T
    if name == "PcLength":
        check = admit + """theorem PcLengthActual:
  for S, n being set st fol_sequence(S, n) holds pc_length(S) = n
proof
  let S, n be set;
  assume Seq: fol_sequence(S, n);
  Witness: (ex m being set st fol_sequence(S, m))
  proof
    take n;
    thus thesis by Seq;
  end;
  Present: (pc_sequence(S))
  proof
    thus thesis by Witness, PcSequenceDef;
  end;
  Measured: (fol_sequence(S, pc_length(S)))
  proof
    thus thesis by Present, PcLengthDef;
  end;
  Law: (fol_sequence(S, pc_length(S)) & fol_sequence(S, n) implies pc_length(S) = n)
  proof
    thus thesis by PcSequenceLengthUnique;
  end;
  thus thesis by Measured, Seq, Law;
end;
"""
        yield "actual", check, "pass", "PcLengthActual:"
        yield "nonsequence", admit + """theorem PcLengthDefault:
  for S being set st not pc_sequence(S) holds pc_length(S) = fol_zero by PcLengthDef;
""", "pass", "PcLengthDefault:"
        # Carry #113's empty graph and junk set examples only in the client.
        examples = historical(BASE, P / "comparison/pc_length.miz")
        check += examples[examples.index("theorem PcSequenceRowsNonempty:"):].replace(
            "Pilot", "PcSupport").replace("pilot_", "pc_support_")
        yield "empty-junk", check, "pass", "PcLengthZeroCases:"
        yield "wrong-length", change(check, "holds pc_length(S) = n", "holds pc_length(S) = fol_zero"), T
        yield "next", admit + original[match.end()+1:groups["PcGetLastIndexDef"][0].end()] + "\n", E
    if name == "PcGetLastIndex":
        yield "active", admit + """theorem PcGetLastIndexActive:
  for S being set st pc_sequence(S) & S <> fol_zero
  holds fol_successor(pc_get_last_index(S), pc_length(S)) by PcGetLastIndexDef;
""", "pass", "PcGetLastIndexActive:"
        yield "default", admit + """theorem PcGetLastIndexDefault:
  for S being set st not pc_sequence(S) or S = fol_zero
  holds pc_get_last_index(S) = fol_zero by PcGetLastIndexDef;
""", "pass", "PcGetLastIndexDefault:"
        yield "next", admit + original[match.end()+1:groups["PcConcatDef"][0].end()] + "\n", E
    if name == "PcConcat":
        valid = "pc_sequence(A) & pc_sequence(B)"
        bound = "pc_concat(A, B) = fol_zero"
        for tag, guard, goal in [
            ("valid", valid, unguarded),
            ("left-empty", valid + " & A = fol_zero", unguarded),
            ("right-empty", valid + " & B = fol_zero", unguarded),
            ("nonempty", valid + " & A <> fol_zero & B <> fol_zero", unguarded),
            ("bad-left", "not pc_sequence(A)", bound),
            ("bad-right", "not pc_sequence(B)", bound),
            ("bad-both", "not pc_sequence(A) & not pc_sequence(B)", bound),
        ]:
            claim = f"theorem PcConcatUse:\n  for A, B being set st {guard}\n  holds {goal}"
            yield tag, admit + claim + cite, "pass", "PcConcatUse:"
        yield "copy-left", change(admit, "by New, Sum, Cover, Left, Right,",
                                 "by New, Sum, Cover, Right,"), T
        yield "copy-right", change(admit, "by New, Sum, Cover, Left, Right,",
                                  "by New, Sum, Cover, Left,"), T
        yield "wrong-offset", change(admit, "take i, c, pc_support_succ(c);", "take i, c, c;"), T
    if name == "PcAdd":
        through = source.index("\nend;", source.index("func PcEnvironmentDef:")) + 6
        yield "environment", source[:through], "pass", "pc_environment:"
        end = groups["PcLeftDef"][0].end()
        yield "next", source[:through] + original[original.index("\nend;", original.index("func PcEnvironmentDef:")) + 6:end] + "\n", E


def run_stage(stage, cases):
    out = W / stage
    out.mkdir()
    with ThreadPoolExecutor(6) as pool:
        futures = [pool.submit(probe, out, *case) for case in cases]
        for job in futures:
            job.result()


if __name__ == "__main__":
    restore()
    run_stage("S0", [("first", original[:groups["PcAddDef"][0].end()] + "\n", E),
                     ("frozen", original, E)])
    for label in groups:
        target = label.removesuffix("Def")
        run_stage(target, declaration(target))
    run_stage("S6", [("whole", source, "pass", "pc_certificate (")])
