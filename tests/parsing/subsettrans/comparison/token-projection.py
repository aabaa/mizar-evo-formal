"""#60 T4. Run from the Formal root with the scratch build in docs/token-projection.md."""
import hashlib
import re
import shutil
import subprocess
import sys
from pathlib import Path

if not __debug__:
    sys.exit("Run without -O")
work = Path(sys.argv[1]).resolve()
assert (work / "processor.rev").read_text().strip() in {
    "53d49bb51143d03f3f692177904b2c00d81f3b2e", "9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07"}
out = work / "t4"
out.mkdir()
pilot = Path("tests/parsing/subsettrans")
module = "tests.parsing.subsettrans."
formal = "fol/syntax foundation/integers foundation/collections foundation/data source/syntax source/parsing"
deps = "leaves projections rows tables occurrences append singleton"
others = "head group words cursor restricted whole terms reference check readings positions spellings scan walk coverage bytes reach binding"
aux = pilot / "token_projection.miz"
proof = aux.read_bytes()
terms = (pilot / "terms.miz").read_bytes()
goal = terms[11838:11958]


def sha(data):
    return hashlib.sha256(data).hexdigest()


def edit(data, old, new):
    assert data.count(old) == 1
    return data.replace(old, new)


def run(label, unit, args, success):
    files = sorted(p for p in unit.rglob("*") if p.is_file())
    manifest = "".join(f"{sha(p.read_bytes())}  ./{p.relative_to(unit)}\n" for p in files).encode()
    (out / (label + ".files")).write_bytes(manifest)
    r = subprocess.run([work / "target/debug" / args[0], *args[1:]], cwd=unit, capture_output=True)
    for suffix, data in [("out", r.stdout), ("err", r.stderr), ("status", f"{r.returncode}\n".encode())]:
        (out / f"{label}.{suffix}").write_bytes(data)
    print(label, sha(manifest), r.returncode, sha(r.stdout), flush=True)
    if success:
        assert r.returncode == 0 and not r.stderr, label
    else:
        assert r.returncode == 1 and r.stderr == b'Error: "kernel.theorem.unproved"\n', label
    return r.stdout


base = shutil.copytree(work / "unit", out / "base")
paths = [Path(n + ".miz") for n in formal.split()]
paths += [pilot / (n + ".miz") for n in deps.split()]
closure = paths.copy()
paths += [pilot / (n + ".miz") for n in others.split()]
for path in paths:
    dest = base / "src" / path
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(path if pilot in path.parents else "formal" / path, dest)
assert sha((base / "src/source/parsing.miz").read_bytes()) == "80303d50d7b220f485ea0fe1249edf715c32b60f26638cefe497ac706daf2176"
assert sha(terms) == "5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384"
assert sha(goal) == "c52f6bced03d6b446bc9c5fc0d9e2a26414d7f0b537b9c78c560e5543053ee6f"

# The complete dependency bodies are shared. The local route removes imports.
flat = b"".join((base / "src" / p).read_bytes() for p in closure)
broken = edit(proof, b"by Code, Step;", b"by Code;")
for label, body in [("proof", proof), ("broken", broken)]:
    local = shutil.copytree(work / "unit", out / (label + "-local"))
    linked = shutil.copytree(base, out / (label + "-linked"))
    (local / "src/sample.miz").write_bytes(re.sub(rb"^import .*;\n", b"", flat + body, flags=re.M))
    (linked / "src" / aux).write_bytes(body)
    ok = label == "proof"
    a = run(label + "-local", local, ["direct", "sample", "indexed"], ok)
    b = run(label + "-linked", linked, ["imported", module + "token_projection", "indexed"], ok)
    assert a.startswith(b"collected 563\n") and b"\ncollected 563\n" in b
    if ok:
        assert b"checked 563\n" in a and b"\nkernel 1 " in b and b"\nregistration views 0\n" in b
        assert all(b"name=PilotTokenWordResult:" in log.splitlines()[-1] for log in [a, b])


def site(label, statement, success, body=None, start=11838):
    # The absolute package path is part of every collected symbol ID.
    unit = shutil.copytree(base, out / "input")
    text = terms
    if body is not None:
        (unit / "src" / aux).write_bytes(body)
        # Keep the statement offset by removing spaces after import commas.
        extra = b", .token_projection"
        header, imports = text.split(b"import ", 1)
        text = header + b"import " + imports.replace(b", ", b",", len(extra))
        text = edit(text, b".singleton;", b".singleton" + extra + b";")
        assert text[11838:] == terms[11838:]
    if start == 11838:
        text = edit(text, goal, statement)
    assert text[start:].startswith(statement)
    (unit / "src" / pilot / "terms.miz").write_bytes(text)
    log = run(label, unit, ["checkpoint", module + "terms", str(start)], success)
    unit.rename(out / label)
    span = f"{start}..{start + len(statement)} ".encode()
    assert span + statement + b"\nreferences Ok(" in log and b"\ncandidate " in log
    assert log.endswith(b"release accepted\n") == success
    rows = [line for line in log.splitlines(True) if line.startswith(b"prefix ")]
    if start == 31790:
        producer, slot, count = "tables", 201, 224
    elif b"by PilotTokenWordResult;" in statement:
        producer, slot, count = "token_projection", 562, 563
    else:
        producer, slot, count = "projections", 425, 433
    assert len(rows) == count
    assert f"producer {module}{producer} ".encode() in log
    assert f" items {count} slot {slot}\n".encode() in log
    if start == 11838:
        assert b"\nlocal Some([])\n" in log
    return sha(b"".join(rows))


site("write", terms[31790:31813], True, start=31790)
# Reuse the full specialization verbatim. Vary only the selected assertion.
full = b"assert " + b" ".join(proof.split(b"theorem TokenSpecialization:\n")[1].split(b";")[0].split()) + b";"
prefix = site("full", full, True)
assert site("original", goal, False) == prefix
guards, outputs = full.split(b" holds ")
last = outputs.split(b" & ")[-1]
assert site("last", guards + b" holds " + last, False) == prefix
for label, guard in zip(["outer-coord", "inner-coord", "outer-split", "inner-split"],
                        guards.split(b" & ")[1:], strict=True):
    assert site(label, edit(full, b" & " + guard, b""), False) == prefix
assert site("wrong-full", edit(full, b"= B by", b"= k by"), False) == prefix

cited = edit(goal, b"PilotTokenProjection", b"PilotTokenWordResult")
assert len(cited) == len(goal)
assert site("import-only", goal, False, proof) == prefix
ready = site("auxiliary", cited, True, proof)
assert site("wrong-word", edit(cited, b"= B by", b"= k by"), False, proof) == ready
assert site("no-token", edit(cited, b" st z = src_token(s, k, B)", b""), False, proof) == ready
assert site("bad-producer", cited, False, broken) != ready
print("Checked prefixes", prefix, ready)
