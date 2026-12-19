"""S6. Rebuild the frozen pilot packages separately from the integrated entries."""
import hashlib
import os
import re
import shutil
import subprocess as sp
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory

if sys.flags.optimize:
    sys.exit("Run without -O to enforce the evidence checks")
W = Path(sys.argv[1]).resolve()
P = Path("tests/parsing/subsettrans")
MOD = "tests.parsing.subsettrans."
FROZEN = "ee847da5223de616b3cf008236d0e5589ee7c085"
PARSING = Path("source/parsing.miz")
TERMS = P / "terms.miz"
BIN = W / "target/debug"
OUT = W / "clients"
OUT.mkdir()
os.environ["LC_ALL"] = "C"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def old(rev, path):
    return sp.check_output(["git", "show", f"{rev}:{path}"])


def save(case, unit, *args):
    r = sp.run([BIN / args[0], *args[1:]], cwd=unit, capture_output=True)
    (OUT / (case + ".out")).write_bytes(r.stdout)
    (OUT / (case + ".err")).write_bytes(r.stderr)
    (OUT / (case + ".status")).write_text(f"{r.returncode}\n")
    with (OUT / "commands.tsv").open("a") as f:
        print(case, *args, sep="\t", file=f)
    assert r.returncode in (0, 1) and bool(r.returncode) == bool(r.stderr), case
    return r


def package(gen, rev, checksum):
    unit = shutil.copytree(W / "strict", W / str(gen))
    src = unit / "src"
    (src / P / "binding.miz").touch()
    if gen != 106:
        (src / P / "singleton.miz").touch()
    for file in src.rglob("*.miz"):
        path = file.relative_to(src)
        file.write_bytes(old(rev, path if P in path.parents else Path("formal") / path))
    manifest = "".join(f"{sha(p.read_bytes())}  ./{p.relative_to(unit)}\n"
                       for p in sorted(unit.rglob("*")) if p.is_file())
    (OUT / f"{gen}.files").write_text(manifest)
    assert sha(manifest.encode()) == checksum, gen
    return unit


def map_declarations():
    """The 45 original declaration IDs and exact bytes before their closing end."""
    before = old(FROZEN, Path("formal") / PARSING)
    after = (Path("formal") / PARSING).read_bytes()
    spans = []
    for m in re.finditer(rb"^definition\n(.*?)^end;", before, re.M | re.S):
        label = re.search(rb"^  (?:func|pred) (\w+):", m[1], re.M)[1]
        block = m[0][:-4]
        assert after.count(block) == 1
        at = after.index(block)
        spans.append(at)
        with (OUT / "source.tsv").open("a") as f:
            print("source.parsing", label.decode(), m.start(), at, len(block), sha(block),
                  sep="\t", file=f)
    assert len(spans) == 45 and spans == sorted(spans)


map_declarations()
packages = {
    106: package(106, "58de8b751b66fa52e276261871373667543d0661",
                 "7d880c5f1b53591eb7f781f4817b2408ed1b596ec158b1f543dbe1d07a0aea7d"),
    107: package(107, "28eeb8c20c666a2ede8099c2ada5d26ded3ab613",
                 "df853b9ad9406be12a6d002decc6f2f8680a3869fe84c6f5f23264cee48d5e98"),
    108: package(108, "8c8a752f3a54ebe78d6c2cfd46e4b9b2ac8c69bf",
                 "a09dbc0b63176da1df62116e34a497809074f483d7aa6bb846c02816abb2e59f"),
}
strict = shutil.copytree(packages[108], W / "integrated")
for file in (strict / "src").rglob("*.miz"):
    path = file.relative_to(strict / "src")
    actual = path if P in path.parents else Path("formal") / path
    if path == PARSING:
        file.write_bytes(actual.read_bytes())
    else:
        assert file.read_bytes() == actual.read_bytes(), path

def cases(gen, script):
    # Use only the fixed constructors. Preserve original arguments and the
    # historical pre-#163 expectation separately from the D3 pass set.
    raw = old(FROZEN, P / "comparison" / (script + ".sh")).decode()
    calls = raw[raw.index("\nsite_check "):].splitlines()
    instructions = [s for s in calls if re.match(
        r"^(site_check |change |(?:reset|swap|later|again|old|nested|flat|fixed)=)", s)]
    header = r"""
set -euo pipefail
unsupported=subset.source.unsupported_or_inconsistent
unproved=kernel.theorem.unproved
site_check() { printf '%s\t%s\t%s\t\n' "$1" "$2" "$3"; }
change() { test "$4" = terms; printf '%s\t%s\t%s\t%s\n' "$1" "$2" "$3" "$5"; }
"""
    rows = sp.check_output(["bash", "-c", header + "\n".join(instructions)]).splitlines()
    assert len(rows) == {106: 38, 107: 66, 108: 72}[gen]
    assert len(set(row.split(b"\t")[0] for row in rows)) == len(rows)
    for row in rows:
        case, at, expected, edit = row.decode().split("\t")
        d3 = expected == "success" or (gen == 107 and case == "exact") or (
            gen == 108 and case in ("object-flat", "object-false-equality"))
        yield gen, case, int(at), edit, d3


def replay(lane, gen, case, at, edit, d3):
    key = f"{lane}-{gen}-{case}"
    with TemporaryDirectory(dir=W) as d:
        unit = shutil.copytree(packages[gen], Path(d) / "pkg")
        path = unit / "src" / TERMS
        src = path.read_bytes()
        if edit:
            altered = sp.check_output(["sed", edit], input=src)
            assert altered != src
            src = altered
        # Historical byte positions apply only to the corresponding frozen
        # input. Locate the whole statement anew inside the named Algorithm.
        statement = src[at:src.index(b";", at)+1]
        assert statement.startswith(b"assert ")
        if lane == "integrated":
            (unit / "src" / PARSING).write_bytes((Path("formal") / PARSING).read_bytes())
            if gen == 108:
                assert path.read_bytes() == TERMS.read_bytes()
        if edit:
            path.write_bytes(src)
        current = path.read_bytes()
        start = current.index(b"algorithm pilot_terms(")
        end = current.index(b"\nend;", start)
        ordinal = src[start:at].count(statement)
        sites = list(re.finditer(re.escape(statement), current[start:end]))
        mapped = start + sites[ordinal].start()
        assert mapped == at and current[mapped:mapped + len(statement)] == statement
        r = save(key, unit, "application", MOD + "terms", str(mapped))
        assert r.stdout.startswith(f"{MOD}terms {mapped}..{mapped+len(statement)} ".encode() + statement + b"\n")
        assert b"references Ok(" in r.stdout, key
        ok = r.returncode == 0
        reason = "pass" if ok else r.stderr.decode().strip()
        assert ok == r.stdout.endswith(b"release accepted\n")
        # #110 isolated the immutable alias. Its initializer supplies the
        # equality once its parsing prerequisites are admitted.
        want = d3 or (lane == "integrated" and case == "alias")
        with (OUT / "sites.tsv").open("a") as f:
            print(lane, gen, case, "control" if edit else "original", "pilot_terms",
                  at, mapped, sha(statement), sha(current), int(d3), int(want), reason,
                  sha(r.stdout), sha(r.stderr), sep="\t", file=f)
        assert not ok or want, ("unexpected acceptance", key)
        assert not want or ok, ("positive blocked", key, reason)
        return reason


inputs = [row for n, script in enumerate(["binding", "groups", "classification"], 106)
          for row in cases(n, script)]
assert len(inputs) == 176 and sum(row[-1] for row in inputs) == 55
for lane in ("frozen", "integrated"):
    with ThreadPoolExecutor(6) as pool:
        jobs = [pool.submit(replay, lane, *row) for row in inputs]
        print(lane, Counter(job.result() for job in jobs), flush=True)


# #106-108 deliberately omit the open collection file. Test the real read
# route separately, without truncating or replacing its import.
read = shutil.copytree(W / "unit", W / "read-only")
for path in (strict / "src").rglob("*.miz"):
    if path.parent.name == "subsettrans" and path.stem not in (
            "leaves", "rows", "tables", "occurrences", "append", "projections", "singleton"):
        continue
    dest = read / path.relative_to(strict)
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(path, dest)
for path in (P / "read.miz", Path("foundation/collection_lemmas.miz")):
    src = path if P in path.parents else Path("formal") / path
    shutil.copyfile(src, read / "src" / path)


def inspect(unit, binary, module):
    result = save(binary + "-" + module, unit, binary, module, "indexed")
    print(binary, module, result.stdout[:100], result.stderr[:130], flush=True)
    if module.startswith(MOD) and binary == "imported":
        assert result.stderr == b'Error: "subset.source.unsupported_or_inconsistent"\n'
    elif binary == "selected" and module != MOD + "read":
        assert result.stderr == b'Error: "algorithms.unsupported_source_types"\n'
    else:
        assert not result.returncode, module
    if not result.returncode and binary == "imported":
        assert b"\nkernel 1 " in result.stdout and b"\nregistration views 0\n" in result.stdout
    return result


def verify_package(unit):
    # No lowering or execution implied by a source or reference check.
    r = save("verify-" + unit.name, unit, "cargo-mizar", "mizar", "verify", "--locked", "--offline")
    print(unit.name, r.returncode, r.stderr[:240], flush=True)
    reason = ("tests.parsing.subsettrans.head: algorithms.unsupported_source_types"
              if unit == strict else "foundation.collection_lemmas: subset.source.unsupported_or_inconsistent")
    assert r.returncode == 1 and r.stderr == f"cargo mizar: formal: {reason}\n".encode()


with ThreadPoolExecutor(5) as pool:
    jobs = []
    for name in ["terms", "read", "reference", "check"]:
        unit = read if name == "read" else strict
        for binary in ("refs", "selected", "imported"):
            jobs.append(pool.submit(inspect, unit, binary, MOD + name))
    for name in ["fol.syntax", "foundation.integers", "foundation.collections",
                 "foundation.data", "source.syntax"]:
        jobs.append(pool.submit(inspect, strict, "imported", name))
    for job in jobs:
        job.result()
for unit in [strict, read]:
    verify_package(unit)

# Recheck the 18 historical in-place theorem statements. Cut only the
# entry before its first open theorem. Retain full dependency files.
common = ["fol/syntax", "foundation/integers", "foundation/collections"]
data = common + ["foundation/data"]
syntax = data + ["source/syntax"]
pilot = syntax + [str(P / f) for f in ("leaves", "rows", "tables", "occurrences",
                                      "append", "projections")]
theorems = [
    ("foundation/collection_lemmas", common,
     "PlanSequencePrefix PlanPairInjective PlanGraphLookup PlanBoundaryDomain"),
    ("foundation/examples", data,
     "ReplaceOutOfRangeInvalid OptionAndResult NaturalIntegerInclusion JunkMapInvalid "
     "ExtraMapEntryInvalid MissingMapEntryInvalid EmptySequence AbsentIsNone RepeatedEnumerationInvalid"),
    ("source/examples", syntax,
     "SrcNonnaturalEmptySliceInvalid SrcReversedSliceInvalid SrcExtraDetailInvalid SrcMissingTokenInvalid"),
    (str(P / "singleton"), pilot, "PilotZeroGraph"),
]
assert len(set(" ".join(row[2] for row in theorems).split())) == 18
for entry, dependencies, names in theorems:
    mod = entry.replace("/", ".")
    unit = shutil.copytree(read, W / ("proof-" + mod))
    path = Path(entry + ".miz")
    src = path if P in path.parents else Path("formal") / path
    body = re.split(rb"^open theorem ", src.read_bytes(), 1, flags=re.M)[0]
    assert old(FROZEN, src).startswith(body)
    (unit / "src" / path).write_bytes(body)
    parts = [(unit / f"src/{f}.miz").read_bytes() for f in dependencies]
    flat = re.sub(rb"^import .*;\n", b"", b"".join(parts) + body, flags=re.M)
    (unit / "src/sample.miz").write_bytes(flat)
    for binary, module in (("direct", "sample"), ("imported", mod)):
        r = save(binary + "-" + mod + "-proofs", unit, binary, module, "indexed")
        print(mod, binary, r.stdout[:75], r.stderr[:100], flush=True)
        if entry == "foundation/examples" and binary == "imported":
            assert r.stderr == b'Error: "subset.source.unsupported_or_inconsistent"\n'
            # Separate closure control, with only the checked dependency prefix.
            dep = unit / "src/foundation/collection_lemmas.miz"
            dep.write_bytes(dep.read_bytes().split(b"open theorem PlanGraphExtensional:")[0])
            r = save("closed-collection-examples", unit, binary, module, "indexed")
            print("closed-collection-examples", r.stdout[:80], r.stderr[:100], flush=True)
        assert not r.returncode
        n = int(re.search(rb"^collected (\d+)$", r.stdout, re.M)[1])
        if binary == "direct":
            assert f"checked {n}\n".encode() in r.stdout
        else:
            assert b"\nkernel 1 " in r.stdout and b"\nregistration views 0\n" in r.stdout
        for label in names.split():
            assert b"theorem " + label.encode() + b":" in body
            assert r.stdout.count(b"name=" + label.encode() + b":") == 1

# Additional controls on unchanged #108 imports, outside the 176.
for case, path, before, after, assertion in [
    ("bad-alias", TERMS, b"assert tag = pc_tag(pc_get(I.nodes, t));",
     b"assert tag <> pc_tag(pc_get(I.nodes, t));", b"assert tag <> pc_tag(pc_get(I.nodes, t));"),
    ("wrong-tag", TERMS, b"assert tag = pc_tag(pc_get(I.nodes, t));",
     b"assert tag = src_object;", b"assert tag = src_object;"),
    ("bad-producer", P / "tables.miz", b"thus thesis by Triple, PilotOpenRowDef;",
     b"thus thesis by Triple;", b"assert pilot_open_row(g, a, t, p) <> fol_zero by PilotOpenRowNonzero;"),
]:
    unit = shutil.copytree(strict, W / case)
    file = unit / "src" / path
    data = file.read_bytes()
    assert data.count(before) == 1
    file.write_bytes(data.replace(before, after))
    text = (unit / "src" / TERMS).read_bytes()
    assert text.count(assertion) == 1
    result = save(case, unit, "application", MOD + "terms", str(text.index(assertion)))
    print(case, result.stderr, flush=True)
    if case == "bad-alias":
        assert result.stderr == b'Error: "subset.source.unsupported_or_inconsistent"\n'
        continue
    assert b"\ncandidate " in result.stdout
    assert result.stderr == b'Error: "kernel.theorem.unproved"\n', case

# Current entry census. Reuse only unmodified #108 sites. The caller
# pilot_reference_terms has three additional assertions in the same file.
current = (strict / "src" / TERMS).read_bytes()
assert current == old(FROZEN, TERMS)
chosen = {at for gen, _, at, edit, _ in inputs if gen == 108 and not edit}
assert len(chosen) == 36
sites = list(re.finditer(rb"^ +(assert [^;]*;)", current, re.M))
assert len(sites) == 115 and chosen <= {m.start(1) for m in sites}


def additional_site(m):
    at, text = m.start(1), m[1]
    algo = current[:at].rsplit(b"algorithm ", 1)[1].split(b"(", 1)[0].decode()
    assert algo in ("pilot_terms", "pilot_reference_terms")
    r = save("other-" + str(at), strict, "application", MOD + "terms", str(at))
    assert r.stdout.startswith(f"{MOD}terms {at}..{m.end(1)} ".encode() + text + b"\n")
    assert b"references Ok(1245)" in r.stdout
    with (OUT / "additional.tsv").open("a") as f:
        print(algo, at, sha(text), r.stderr.decode().strip() or "pass", sep="\t", file=f)
    # Same exact-domain law as #107. An unanticipated pass needs review.
    expected = text == b"assert for S being set holds (pilot_exact S) by PilotExactDomain;"
    if not r.returncode and not expected:
        sys.exit(f"S6 STOP: unanticipated release at {algo} {at}..{m.end(1)} {text!r}")
    assert (r.returncode == 0) == expected, (at, text)
    assert r.stdout.endswith(b"release accepted\n") == expected


# Reproduce only through the stop in source order. Do not queue further sites.
for site in sites:
    if site.start(1) in chosen:
        continue
    additional_site(site)
    if site.start(1) == 12247:
        sys.exit("S6 STOP: recorded release at 12247 not reproduced. Review required.")
