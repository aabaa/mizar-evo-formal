"""#60 T5. Stage isolated inputs for the existing #183 probes. See docs/limits-t5.md."""
import hashlib
import shutil
import subprocess
import sys
from pathlib import Path

P = Path("tests/parsing/subsettrans")
W = Path(sys.argv[1]).resolve()
BIN = W / "target/debug"
MODULE = "tests.parsing.subsettrans."
OUT = W / "t5"
if sys.flags.optimize or (W / "processor.rev").read_text().strip() != "53d49bb51143d03f3f692177904b2c00d81f3b2e":
    sys.exit("Use #183 and Python without -O")
OUT.mkdir()


def sha(data):
    return hashlib.sha256(data).hexdigest()


def run(name, unit, args):
    r = subprocess.run(args, cwd=unit, capture_output=True)
    for suffix, data in [("out", r.stdout), ("err", r.stderr), ("status", f"{r.returncode}\n".encode())]:
        (OUT / f"{name}.{suffix}").write_bytes(data)
    print(name, r.returncode, r.stderr.strip()[:100], flush=True)
    return r


base = shutil.copytree(W / "unit", OUT / "base")
deps = "fol/syntax foundation/integers foundation/collections foundation/data source/syntax source/parsing"
pilot = ("head group words cursor restricted whole terms reference check leaves readings positions rows "
         "tables occurrences spellings scan walk append coverage bytes projections reach binding singleton")
for paths, src, dest in [(deps, Path("formal"), base / "src"), (pilot, P, base / "src" / P)]:
    for stem in paths.split():
        path = Path(stem + ".miz")
        (dest / path).parent.mkdir(exist_ok=True, parents=True)
        shutil.copyfile(src / path, dest / path)
manifest = "".join(f"{sha(f.read_bytes())}  ./{f.relative_to(base)}\n"
                   for f in sorted(base.rglob("*")) if f.is_file()).encode()
assert sha(manifest) == "f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e"
(OUT / "base.files").write_bytes(manifest)
entry = Path("src") / P / "terms.miz"
producer = entry.with_name("singleton.miz")
original = (base / entry).read_bytes()
fragment = Path(__file__).with_suffix(".miz").read_bytes()


def change(data, old, new):
    assert data.count(old) == 1
    return data.replace(old, new)


def proofs(name, body):
    unit = shutil.copytree(base, OUT / name)
    single = unit / producer
    imports = b"import .leaves, .projections, .append;"
    single.write_bytes(change(single.read_bytes(), imports, imports + b"\nimport formal.source.parsing, .scan;") + body)
    files = [unit / "src" / (s + ".miz") for s in deps.split()]
    files += [single.with_name(s + ".miz") for s in "rows tables occurrences append leaves projections scan singleton".split()]
    flat = b"".join(line for f in files for line in f.read_bytes().splitlines(True) if not line.startswith(b"import "))
    (unit / "src/sample.miz").write_bytes(flat)
    for route, args in [("local", [BIN / "direct", "sample"]), ("linked", [BIN / "imported", MODULE + "singleton", "indexed"])]:
        r = run(name + "-" + route, unit, args)
        assert r.returncode == 0 and not r.stderr and b"collected 598\n" in r.stdout
        assert b"name=LimitsSums:" in r.stdout.splitlines()[-1]
        assert b"name=LimitsAtInit:" in r.stdout and b"name=LimitsFromInit:" in r.stdout
        assert (b"checked 598\n" if route == "local" else b"registration views 0\n") in r.stdout
    return unit


fixed = proofs("scaled", fragment)
proofs("cuts", change(fragment, b"by PilotScaledLimits;", b"by LimitsByCuts;"))
# A standalone literal needs no pilot declarations.
for name, statement in [
    ("intro", "x = a or x = b or x = c holds x in {a,b,c}"),
    ("elim", "x in {a,b,c} holds x = a or x = b or x = c"),
]:
    unit = shutil.copytree(W / "unit", OUT / name)
    (unit / "src/sample.miz").write_text(f"theorem Listed: for a,b,c,x being object st {statement};\n")
    r = run(name, unit, [BIN / "direct", "sample"])
    assert r.stdout.startswith(b"collected 1\n")
    if name == "intro":
        assert r.returncode == 0 and not r.stderr and b"checked 1\n" in r.stdout
    else:
        assert r.returncode == 1 and r.stderr == b'Error: "kernel.theorem.unproved"\n'

# Isolate the last step with no arithmetic or application context.
scan = (base / "src/fol/syntax.miz").read_bytes() + (P / "scan.miz").read_bytes()
prefix = b"".join(line for line in scan.splitlines(True) if not line.startswith(b"import "))
cuts = fragment[fragment.index(b"theorem LimitsByCuts:"):fragment.index(b"theorem LimitsAtInit:")]
for name, claim in [
    ("endpoint", cuts),
    ("wrong-endpoint", change(cuts, b"take six;", b"take five;")),
    ("equality-only", b"""theorem NoWitness:
  for f, v, s being set st pilot_scaled(f, v, s) = pilot_limited(f, v, s)
  holds s in pilot_limited(f, v, s) by PilotScaledDef, PilotLimitedDef;
"""),
]:
    unit = shutil.copytree(W / "unit", OUT / name)
    (unit / "src/sample.miz").write_bytes(prefix + claim)
    r = run(name, unit, [BIN / "direct", "sample"])
    assert r.stdout.startswith(b"collected 95\n")
    if name == "endpoint":
        assert r.returncode == 0 and not r.stderr and b"checked 95\n" in r.stdout
    else:
        assert r.returncode == 1 and r.stderr == b'Error: "kernel.theorem.unproved"\n'


def site(name, source, data, want, at=18210):
    unit = shutil.copytree(source, OUT / name)
    (unit / entry).write_bytes(data)
    args = [BIN / "application", MODULE + "terms", str(at)]
    r = run(name, unit, args)
    end = data.index(b";", at) + 1
    assert r.stdout.startswith(f"{MODULE}terms {at}..{end} ".encode() + data[at:end] + b"\nreferences Ok(")
    if want == "stop":
        assert r.returncode == 1 and r.stderr == b'Error: "subset.source.unsupported_or_inconsistent"\n'
        assert r.stdout.endswith(b"collection subset.source.unsupported_or_inconsistent\n")
        return
    assert b"\ncandidate " in r.stdout
    if name in ("ghost", "const", "visible", "no-prior"):
        assert r.stdout.count(b"Implies(Eq(") == {"ghost": 0, "const": 1, "visible": 3, "no-prior": 3}[name]
    if want == "pass":
        assert r.returncode == 0 and not r.stderr and r.stdout.endswith(b"release accepted\n")
        return
    assert want == "reject" and r.returncode == 1 and r.stderr == b'Error: "kernel.theorem.unproved"\n'
    # Attribute the refusal only after observing entry past the Kernel prefix loop.
    marker = "mizar_kernel::checker::definitions::assertion"
    g = run(name + "-trace", unit, ["gdb", "-nx", "-q", "-batch", "-iex", "set debuginfod enabled off",
                                    "-ex", "break " + marker, "-ex", "run", "-ex", "continue", "--args", *args])
    assert g.returncode == 0 and b"Breakpoint 1," in g.stdout and b"exited with code 01" in g.stdout
    assert marker.encode() in g.stdout and r.stdout in g.stdout
    assert r.stderr in g.stderr


for pos, outcome in [(17741, "stop"), (17865, "stop"), (18048, "stop"), (18115, "pass"),
                     (18210, "reject"), (31790, "pass")]:
    site(str(pos), base, original, outcome, pos)

# Preserve the byte position of the selection across all edited inputs.
goal = original[18210:18258]
direct = change(original, goal, goal.replace(b"PilotCuts", b"LimitsFromInit"))
site("ghost", fixed, direct, "reject")
ordinary = direct
for var in (b"five", b"six", b"four"):
    ordinary = change(ordinary, b"ghost const " + var, b"      const " + var)
site("const", fixed, ordinary, "reject")
visible = ordinary
for var in (b"six", b"four"):
    visible = change(visible, b"const " + var, b"  var " + var)
site("visible", fixed, visible, "pass")
site("conditional", fixed, change(visible, b"LimitsFromInit", b"LimitsAtInit"), "reject")
site("scale", fixed, change(visible, b"(pilot_limits pc_four, six) by LimitsFromInit",
                            b"(pilot_scale four, five, six) by LimitsScale"), "reject")
blank = bytearray(visible)
for start, end in [(17741, 17860), (17865, 18010), (18048, 18110), (18115, 18205)]:
    blank[start:end] = b" " * (end - start)
site("no-prior", fixed, blank, "pass")
for name, old, new in [
    ("wrong-four", b"var four := pc_four;", b"var four := fol_two;"),
    ("wrong-five", b"five := pc_add(pc_four, fol_one)", b"five := pc_add(pc_four, fol_two)"),
    ("wrong-six", b"six := pc_add(pc_four, fol_two)", b"six := pc_add(pc_four, fol_one)"),
]:
    site(name, fixed, change(visible, old, new), "reject")
