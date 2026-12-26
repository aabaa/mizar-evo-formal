"""#60 T6. From the Formal root, pass a fresh probe build as in docs/pilot-t6.md."""
import hashlib
import re
import shutil
import subprocess
import sys
from pathlib import Path

if not __debug__:
    sys.exit("Run without -O")
W = Path(sys.argv[1]).resolve()
P = Path("tests/parsing/subsettrans")
M = "tests.parsing.subsettrans."
B = W / "target/debug"
assert (W / "processor.rev").read_text().strip() == "9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07"
out = W / "t6"
out.mkdir()
base = shutil.copytree(W / "unit", out / "original")
deps = "fol/syntax foundation/integers foundation/collections foundation/data source/syntax source/parsing"
pilot = ("head group words cursor restricted whole terms reference check leaves readings positions "
         "rows tables occurrences spellings scan walk append coverage bytes projections reach binding singleton")
for name in deps.split() + [str(P / m) for m in pilot.split()]:
    path = Path(name + ".miz")
    dest = base / "src" / path
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(path if P in path.parents else "formal" / path, dest)


def sha(data):
    return hashlib.sha256(data).hexdigest()


manifest = "".join(f"{sha(f.read_bytes())}  ./{f.relative_to(base)}\n"
                   for f in sorted(base.rglob("*")) if f.is_file()).encode()
(out / "original.files").write_bytes(manifest)
assert sha(manifest) == "f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e"
terms = Path("src") / P / "terms.miz"
original = (base / terms).read_bytes()
case = shutil.copytree(base, out / "comparison")
helper = case / "src" / P / "classified.miz"
shutil.copyfile(P / "comparison/classified.miz", helper)
local = shutil.copytree(W / "unit", out / "local")
order = "leaves rows tables occurrences append projections singleton spellings readings coverage reach binding classified"
files = deps.split() + [str(P / m) for m in order.split()]
flat = b"".join((case / "src" / (f + ".miz")).read_bytes() for f in files)
(local / "src/sample.miz").write_bytes(re.sub(rb"^import .*;\n", b"", flat, flags=re.M))


def run(label, cwd, *args):
    r = subprocess.run(args, cwd=cwd, capture_output=True)
    for suffix, data in [(".out", r.stdout), (".err", r.stderr), (".status", f"{r.returncode}\n".encode())]:
        (out / (label + suffix)).write_bytes(data)
    return r


for label, cwd, binary, module in [("flat", local, "direct", "sample"),
                                   ("linked", case, "imported", M + "classified")]:
    r = run(label, cwd, B / binary, module, "indexed")
    assert r.returncode == 0 and not r.stderr and b"collected 612\n" in r.stdout
    assert b"PilotReadBinding" in r.stdout.splitlines()[-1]
    print(label, sha(r.stdout), flush=True)

# Retain byte offsets by replacing the second header comment with the scratch import.
header = original.splitlines()[1]
client = original.replace(header, b"import .classified;".ljust(len(header)), 1)
assert client[32207:] == original[32207:]
k = "pc_tag(pc_get(I.nodes, t))"
data = "(pilot_type_data I.nodes, t, b, v, site, S)"
basis = f"(fol_sequence I.nodes, count) & t in count & (pilot_no_conflict I.nodes, t) & {data}"
allowed = f"{k} = src_object or {k} = src_notation"
state = (f"tag = {k} & p0 = s & ((tag = src_object & p = o) or (tag <> src_object & p = p0)) & "
         "row = pilot_open_row(g, a, t, p)")
goal = f"(pilot_binding g, a, t, {k}, o, s, row)"
full = f"for b, v, site, S, p0 being set st {basis} & {state} holds {goal} by PilotReadBinding"
direct = (f"for b, v, site, S being set st {data} & (pilot_type_read I.nodes, count, t, pc_get(I.nodes, t)) & "
          f"(pilot_type_projection pc_get(I.nodes, t), b, v, S, {k}) & tag = {k} & "
          f"p in pilot_selection(tag, o, s) & row in pilot_writes(g, a, t, p, row) holds {goal} by PilotMatchedBinding")
variants = {
    "classify": f"for b, v, site, S being set st {basis} holds {allowed} by PilotClassifyRead",
    "join": f"for p0 being set st ({allowed}) & {state} holds {goal} by PilotClassifiedWrite",
    "full": full,
    "direct": direct,
    "unguarded": goal + " by PilotReadBinding",
    "key": full.replace(data, data.replace(", t,", ", g,")),
    "field": full.replace(data, data.replace("I.nodes", "I.tokens")),
    "serial": full.replace("a, t, p)", "a, t, p0)"),
    "identity": full.replace(f"tag = {k} & ", ""),
    "missing": full.replace("(pilot_no_conflict I.nodes, t) & ", ""),
}
assert len(set(variants.values())) == len(variants)
collection = {
    30101: "algorithms.unsupported_source_types",
    30247: "subset.source.unsupported_or_inconsistent",
    30403: "checker.definition.citation",
    30921: "subset.source.unsupported_or_inconsistent",
}
for pos in [30101, 30247, 30403, 30921, 31118, 31249, 31609, 31790, 32207, *variants]:
    label = str(pos)
    start = pos if isinstance(pos, int) else 32207
    cwd = base if isinstance(pos, int) else case
    if pos in variants:
        source = client[:32207] + f"assert {variants[pos]};".encode() + client[32316:]
        (cwd / terms).write_bytes(source)
    src = (cwd / terms).read_bytes()
    end = src.index(b";", start) + 1
    args = [B / "application", M + "terms", str(start)]
    r = run(label, cwd, *args)
    assert r.stdout.startswith(f"{M}terms {start}..{end} ".encode() + src[start:end] + b"\nreferences Ok(")
    print(label, start, end, sha(src), sha(src[start:end]), sha(r.stdout),
          r.returncode, r.stderr.decode().strip() or "pass", flush=True)
    if pos in collection:
        reason = collection[pos]
        assert r.returncode == 1 and r.stderr == f'Error: "{reason}"\n'.encode()
        assert r.stdout.endswith(f"collection {reason}\n".encode())
        continue
    assert b"\ncandidate " in r.stdout
    if pos in (31118, 31249, 31609, 31790, "classify", "join", "full", "direct"):
        assert r.returncode == 0 and not r.stderr and r.stdout.endswith(b"release accepted\n")
        continue
    # The same error can come from a producer. Observe actual entry into
    # the selected check after the declaration loop on this exact binary.
    assert r.returncode == 1 and r.stderr == b'Error: "kernel.theorem.unproved"\n'
    trace = run(label + "-trace", cwd, "gdb", "-nx", "-q", "-batch", "-return-child-result",
                "-iex", "set debuginfod enabled off", "-ex", "break mizar_kernel::checker::definitions::assertion",
                "-ex", "run", "-ex", "continue", "--args", *args)
    assert trace.returncode == 1 and trace.stderr == r.stderr and r.stdout in trace.stdout
    assert trace.stdout.count(b"Breakpoint 1, ") == 1
