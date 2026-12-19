"""Z4 bounded reproduction. Every measurement is explicit and refuses overwrite."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import tarfile
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
REVISIONS = {
    "pin": "22d63fd0673b9b00e589ef4c363f67ca350277ec",
    "main": "d2d73c48823bb6488324bc766ad1077112ff2cd3",
}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def inputs():
    identity = (ROOT / "tests/capabilities/identity.miz").read_bytes()
    row = (HERE / "row.miz").read_bytes()
    template = (HERE / "template.miz").read_bytes()
    return {
        "identity": identity,
        "setid": identity.replace(b"object", b"set"),
        "row": row,
        "rowarg": row.replace(b"lib02_row_goal", b"lib02_row_argument")
            .replace(b"-> set\n    ensures", b"-> object\n    ensures")
            .replace(b"r.goal", b"r"),
        "typearg": template.replace(b"-> T\n", b"-> object\n"),
        "typereturn": template.replace(b"let x be T;", b"let x be object;")
            .replace(b"    ensures", b"    requires x is T\n    ensures"),
        "template": template,
        "template_nobrackets_t": template.replace(b"[T]", b""),
        "template_brackets_set": template.replace(b"-> T\n", b"-> set\n"),
        "template_nobrackets_set": template.replace(b"[T]", b"")
            .replace(b"-> T\n", b"-> set\n"),
        "duplicate": row.replace(b"field origin", b"field support"),
        "invalid_return": (ROOT / "tests/capabilities/invalid_return.miz").read_bytes(),
    }


def capture(work, key, command, cwd, env=None, **metadata):
    path = work / "records" / (key + ".json")
    if path.exists():
        raise RuntimeError(f"NO-RETEST: existing record {path}")
    start = datetime.now(timezone.utc).isoformat()
    try:
        result = subprocess.run(command, cwd=cwd, env=env, capture_output=True, timeout=180)
        status, out, err = result.returncode, result.stdout, result.stderr
    except subprocess.TimeoutExpired as e:
        status, out, err = "timeout", e.stdout or b"", e.stderr or b""
    record = dict(key=key, command=list(map(str, command)), cwd=str(cwd),
                  start=start, end=datetime.now(timezone.utc).isoformat(), exit=status,
                  stdout=out.decode(), stderr=err.decode(),
                  stdout_sha256=sha(out), stderr_sha256=sha(err), **metadata)
    path.write_text(json.dumps(record, ensure_ascii=False) + "\n")
    print(key, status, record["stdout"].strip(), record["stderr"].strip()[-600:])
    return status


def prepare(work, upstream):
    work.mkdir(parents=True, exist_ok=False)
    (work / "records").mkdir()
    (work / "input/src").mkdir(parents=True)
    for name, data in inputs().items():
        (work / "input/src" / (name + ".miz")).write_bytes(data)
    for side, revision in REVISIONS.items():
        source = work / side
        source.mkdir()
        archive = work / (side + ".tar")
        with archive.open("wb") as out:
            subprocess.run(["git", "-C", str(upstream), "archive", revision], stdout=out, check=True)
        with tarfile.open(archive) as tar:
            tar.extractall(source, members=(m for m in tar if m.name != "target"), filter="data")
        archive.unlink()
        probe = work / ("probe_" + side)
        probe.mkdir()
        # Preserve the prior syntax/type launcher bytes and their bounded route.
        bins = [("syntax", ROOT / "tests/capabilities/parse.rs"),
                ("types", ROOT / "tests/parsing/subsettrans/types.rs")]
        vc = (ROOT / "tests/parsing/subsettrans/types.rs").read_text()
        vc = vc.replace('include!("../../capabilities/parse.rs");',
                        f'include!("{ROOT}/tests/capabilities/parse.rs");')
        tail = '''    let vcs = mizar_vc::generator::generate_source_algorithm_postconditions(
        &core,
        BuildSnapshotId::from_published_schema_str(&format!(
            "mizar-session-build-snapshot-v1:{:064x}", 3)).unwrap(),
        &mizar_vc::vc_ir::GenerationSchemaVersion::new(
            "mizar-vc-generation-step5c14-assert-failure-v1"),
        &mizar_vc::vc_ir::VcSchemaVersion::new(
            "mizar-vc-vcset-step5c14-assert-failure-v1"),
    )?;
    for vc in vcs.vcs() { println!("vc {:?} {:?}", vc.kind, vc.status); }
    Ok(())
}
'''
        assert vc.endswith("    Ok(())\n}\n")
        (probe / "vc.rs").write_text(vc[:-len("    Ok(())\n}\n")] + tail)
        bins.append(("vc", probe / "vc.rs"))
        proof_tail = '''    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{:064x}", 3)).unwrap();
    let policy = mizar_proof::policy::VerifierPolicy::release();
    for id in [0, 999] {
        let result = mizar_proof::status::check_source_algorithm_return_reflexivity(
            &source, &view, symbols.env(), snapshot,
            mizar_vc::vc_ir::VcId::new(id), &policy);
        println!("proof vc={id} {result:?}");
    }
    Ok(())
}
'''
        (probe / "proof.rs").write_text(vc[:-len("    Ok(())\n}\n")] + proof_tail)
        bins.append(("proof", probe / "proof.rs"))
        if side == "main":
            bins.append(("collect", HERE / "collect.rs"))
        manifest = '[package]\nname="z4-probe"\nversion="0.0.0"\nedition="2024"\n'
        for name, path in bins:
            manifest += f'[[bin]]\nname="{name}"\npath="{path}"\n'
        manifest += "[dependencies]\n"
        for dep in ("frontend", "lexer", "session", "resolve", "checker", "core", "vc", "proof"):
            manifest += f'mizar-{dep}={{path="{source}/crates/mizar-{dep}"}}\n'
        (probe / "Cargo.toml").write_text(manifest)
        shutil.copyfile(source / "Cargo.lock", probe / "Cargo.lock")
    metadata = dict(revisions=REVISIONS, platform=platform.platform(),
                    inputs={n: sha(b) for n, b in inputs().items()},
                    launchers={str(p.relative_to(ROOT)): sha(p.read_bytes()) for p in (
                        ROOT / "tests/capabilities/parse.rs",
                        ROOT / "tests/parsing/subsettrans/types.rs", HERE / "collect.rs", HERE / "reproduce.py")})
    for side, revision in REVISIONS.items():
        metadata[side + "_tree"] = subprocess.check_output(
            ["git", "-C", str(upstream), "rev-parse", revision + "^{tree}"]).decode().strip()
    (work / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["prepare", "build", "measure"])
    parser.add_argument("work", type=Path)
    parser.add_argument("--upstream", type=Path, default=Path.home() / "mizar-evo")
    parser.add_argument("--side", choices=REVISIONS)
    parser.add_argument("--case", choices=inputs())
    parser.add_argument("--route", choices=["syntax", "types", "collect", "vc", "proof"])
    args = parser.parse_args()
    work = args.work.resolve()
    if args.action == "prepare":
        prepare(work, args.upstream)
        return
    assert args.side
    env = dict(os.environ, CARGO_TARGET_DIR=str(work / ("target_" + args.side)),
               CARGO_BUILD_JOBS="2", CARGO_INCREMENTAL="0", CARGO_PROFILE_DEV_DEBUG="0")
    if args.action == "build":
        probe = work / ("probe_" + args.side)
        for mode, switches in [("offline", ["--offline"]), ("locked", ["--offline", "--locked"])]:
            status = capture(work, args.side + "_build_" + mode,
                ["cargo", "build", *switches, "--manifest-path", str(probe / "Cargo.toml")],
                ROOT, env=env, processor=REVISIONS[args.side])
            if status != 0:
                raise SystemExit(1)
        return
    assert args.case and args.route
    if args.side == "pin" and args.route == "collect":
        parser.error("pin lacks source_sequent: no semantic collection API to invoke")
    binary = work / ("target_" + args.side) / "debug" / args.route
    filename = args.case + ".miz"
    command = [str(binary), filename]
    if args.route == "syntax":
        command = [str(binary), str(work / "input"), "observe", filename]
    capture(work, f"{args.side}_{args.case}_{args.route}", command, work / "input",
            processor=REVISIONS[args.side], case=args.case, route=args.route,
            input_sha256=sha((work / "input/src" / filename).read_bytes()))


if __name__ == "__main__":
    main()
