"""#60 W4. Invoke once per stage in order, as in docs/pilot-w4.md."""
import hashlib
import re
import shutil
import subprocess
import sys
from pathlib import Path

if not __debug__:
    sys.exit("Run without -O")
W = Path(sys.argv[1]).resolve()
stage = int(sys.argv[2])
if stage not in range(1, 5):
    sys.exit("Use stages 1 through 4")
if stage > 1 and not (W / f"stage{stage - 1}/passed").exists():
    sys.exit("Previous stage incomplete")
P = Path("tests/parsing/subsettrans")
C = P / "comparison"
M = "tests.parsing.subsettrans."
B = W / "target/debug"
assert (W / "processor.rev").read_text().strip() == "feccac0b3b0517176e1755004126e71c564f3b9f"
out = W / f"stage{stage}"
out.mkdir()


def sha(data):
    return hashlib.sha256(data).hexdigest()


# Same 31-file package as T6, with #126's parsing input from this branch.
deps = "fol/syntax foundation/integers foundation/collections foundation/data source/syntax source/parsing"
pilot = ("head group words cursor restricted whole terms reference check leaves readings positions "
         "rows tables occurrences spellings scan walk append coverage bytes projections reach binding singleton")
base = shutil.copytree(W / "unit", out / "original")
for name in deps.split() + [str(P / m) for m in pilot.split()]:
    path = Path(name + ".miz")
    dest = base / "src" / path
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(path if P in path.parents else "formal" / path, dest)
manifest = "".join(f"{sha(f.read_bytes())}  ./{f.relative_to(base)}\n"
                   for f in sorted(base.rglob("*")) if f.is_file()).encode()
(out / "original.files").write_bytes(manifest)
assert sha(manifest) == "f4648c90438dc1d79007a20aa5e6a97cfa489dabe59553688276a28dd197d67e"
terms = Path("src") / P / "terms.miz"
original = (base / terms).read_bytes()
assert sha(original[32207:32316]) == "b1b01fd7d5c80918e30727b755a6818756eddf2b16b4576d849d6e6a5bba2a9a"
case = shutil.copytree(base, out / "comparison")
src = case / "src" / P
# Exact T6 slices; source ranges and hashes are in classified/README.md.
read = (C / "classified/read.miz").read_bytes()
assert sha(read) == "02f23302bf5dd7bc80010f95f3ad5f8bf9969a86ca5da1829d33d1de6b51b860"
reuse = read
if stage >= 2:
    projection = (C / "classified/projection.miz").read_bytes()
    assert sha(projection) == "8a93e4523ee3ddf2b0d767abb755f4081968935d63609d4b2d34b341f961665f"
    reuse += projection
(src / "classified.miz").write_bytes(reuse)
helper = (C / "staged.miz").read_bytes().split(f"\n:: Stage {stage + 1}.".encode())[0]
(src / "staged.miz").write_bytes(helper)
order = ("leaves rows tables occurrences append projections singleton spellings readings "
         "coverage reach binding classified staged")
files = deps.split() + [str(P / m) for m in order.split()]
flat = b"".join((case / "src" / (f + ".miz")).read_bytes() for f in files)
local = shutil.copytree(W / "unit", out / "local")
(local / "src/sample.miz").write_bytes(re.sub(rb"^import .*;\n", b"", flat, flags=re.M))


def proof(label, cwd, binary, module):
    r = subprocess.run([B / binary, module, "indexed"], cwd=cwd, capture_output=True)
    (out / f"{label}.out").write_bytes(r.stdout)
    (out / f"{label}.err").write_bytes(r.stderr)
    (out / f"{label}.status").write_text(f"{r.returncode}\n")
    print(label, sha(helper), sha(r.stdout), r.returncode, r.stderr.decode().strip(), flush=True)
    assert r.returncode == 0 and not r.stderr
    size = (606, 611, 613, 615)[stage - 1]
    assert f"collected {size}\n".encode() in r.stdout
    assert re.findall(rb"^theorem (\w+):", helper, re.M)[-1] in r.stdout.splitlines()[-1]


proof("flat", local, "direct", "sample")
proof("linked", case, "imported", M + "staged")


def select(label, start, reason="pass", replacement=None, edit=None):
    cwd = base
    source = original
    if replacement is not None:
        cwd = case
        header = original.splitlines()[1]
        source = original.replace(header, b"import .classified, .staged;".ljust(len(header)), 1)
        if edit:
            old, new = edit
            assert source.count(old) == 1 and len(old) == len(new)
            source = source.replace(old, new)
        assert source[32207:] == original[32207:]
        source = source[:32207] + f"assert {replacement};".encode() + source[32316:]
        (cwd / terms).write_bytes(source)
    end = source.index(b";", start) + 1
    # One launch. Observe entry after *all* declarations, even for a refusal.
    trace = out / f"{label}.gdb"
    trace.write_text("break mizar_kernel::checker::definitions::assertion\n"
                     "commands\nsilent\necho SELECTED\\n\ncontinue\nend\n"
                     f"run {M}terms {start} > ../{label}.out 2> ../{label}.err\n")
    r = subprocess.run(["gdb", "-nx", "-q", "-batch", "-return-child-result", "-iex",
                        "set debuginfod enabled off", "-x", trace, B / "application"],
                       cwd=cwd, capture_output=True)
    (out / f"{label}.trace").write_bytes(r.stdout + r.stderr)
    (out / f"{label}.status").write_text(f"{r.returncode}\n")
    stdout = (out / f"{label}.out").read_bytes()
    stderr = (out / f"{label}.err").read_bytes()
    entries = r.stdout.splitlines().count(b"SELECTED")
    span = source[start:end]
    print(label, start, end, sha(source), sha(span), sha(stdout), entries,
          r.returncode, stderr.decode().strip() or "pass", flush=True)
    assert stdout.startswith(f"{M}terms {start}..{end} ".encode() + span + b"\nreferences Ok(")
    if reason == "pass":
        assert entries == 1 and b"\ncandidate " in stdout
        assert r.returncode == 0 and not stderr and stdout.endswith(b"release accepted\n")
    else:
        assert r.returncode == 1 and stderr == f'Error: "{reason}"\n'.encode()
        if reason == unproved:
            assert entries == 1 and b"\ncandidate " in stdout
        else:
            assert entries == 0 and stdout.endswith(f"collection {reason}\n".encode())


unproved = "kernel.theorem.unproved"
unsupported = "subset.source.unsupported_or_inconsistent"
get = "pc_get(I.nodes, t)"
data = "(pilot_type_data I.nodes, t, b, v, site, S)"
safe = "(pilot_no_conflict I.nodes, t)"
guard = f"for b, v, site, S being set st {safe} & {data}"
if stage == 1:
    select("30101", 30101, "algorithms.unsupported_source_types")
    select("30247", 30247, unsupported)
    select("lookup", 32207, "pass", f"(pilot_lookup_cases I.nodes, t, {get}) by PilotHitLookup")
    read = (f"{guard} holds "
            f"(site = fol_one & {get} = src_node(src_type, b, src_object, src_seq1(v), fol_zero, fol_zero)) or "
            f"(site <> fol_one & {get} = src_node(src_type, b, src_notation, src_seq1(v), fol_zero, S)) "
            "by PilotHitRead")
    select("read", 32207, "pass", read)
    select("wrong-key", 32207, unproved, read.replace(data, data.replace(", t,", ", g,")))
    select("wrong-field", 32207, unproved, read.replace(data, data.replace("I.nodes", "I.tokens")))
    select("no-conflict-omitted", 32207, unproved, read.replace(safe + " & ", ""))

k = f"pc_tag({get})"
if stage == 2:
    select("30403", 30403, "checker.definition.citation")
    select("30921", 30921, unsupported)
    select("projection", 32207, "pass", "for b, v, S being set holds "
           f"(pilot_type_projection {get}, b, v, S, {k}) by PilotReadProjection")
    tag = (f"{guard} holds (site = fol_one implies {k} = src_object) & "
           f"(site <> fol_one implies {k} = src_notation) & "
           f"({k} = src_object or {k} = src_notation) by PilotHitTag")
    select("tag", 32207, "pass", tag)
    select("fixed-object", 32207, unproved, tag.replace("src_notation", "src_object"))
    select("no-data", 32207, unproved, tag.replace(" & " + data, ""))

suffix = original[31063:32207]
erased, count = re.subn(rb"assert [^;]+;", lambda m: b" " * len(m[0]), suffix)
assert count == 9
write = b"row := pilot_open_row(g, a, t, p);"
late = b"assert src_object <> src_notation;"
if stage == 3:
    for at in [31118, 31249, 31609, 31790]:
        select(str(at), at)
    state = f"(pilot_hit_state g, a, t, {k}, o, s, p, row) by PilotHitState"
    select("state", 32207, "pass", state)
    select("state-alone", 32207, "pass", state, (suffix, erased))
    select("old-serial", 32207, unproved, state, (write, write.replace(b"t, p)", b"t, s)")))
    select("late-serial", 32207, unproved, state, (late, b"p := s;".ljust(len(late))))
    select("late-row", 32207, unproved, state, (late, b"row := fol_zero;".ljust(len(late))))

if stage == 4:
    binding = "(pilot_binding_if_matched I.nodes, g, a, t, o, s, row) by PilotHitBinding"
    select("binding", 32207, "pass", binding)
    select("binding-alone", 32207, "pass", binding, (suffix, erased))
    select("32207", 32207, unproved)
    capture = b"const tag := pc_tag(pc_get(I.nodes, t));"
    select("other-capture", 32207, unproved, binding, (capture, capture.replace(b", t)", b", g)")))
    branch = b"if tag = src_object do p := o; end;"
    select("wrong-branch", 32207, unproved, binding, (branch, branch.replace(b":= o", b":= s")))
    select("reset", 32207, unproved, binding, (late, b"row := fol_zero;".ljust(len(late))))
    goal = original[32207:32316].decode().removeprefix("assert ").removesuffix(";")
    select("citation-only", 32207, unproved, goal.replace("PilotMatchedBinding", "PilotHitBinding"))
    # Keep the final assertion byte for byte. Supply just the checked
    # conditional in place of the last erased assertion, without its guards.
    before = f"assert {binding};".encode()
    offset = 32057 - 31063
    carried = erased[:offset] + before + erased[offset + len(before):]
    assert len(carried) == len(suffix) and b"assert " in carried
    select("carry", 32057, "pass", goal, (suffix, carried))
    select("after-carry", 32207, unproved, goal, (suffix, carried))
    assert (case / terms).read_bytes()[32207:] == original[32207:]

(out / "passed").touch()
