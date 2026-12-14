"""HOST-01 byte transport. No language semantics or runtime payload codec."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import selectors
import signal
import subprocess
import tempfile
import time

SPEC = "22d63fd0673b9b00e589ef4c363f67ca350277ec"
LIMIT = 8 * 1024 * 1024


class BoundaryError(ValueError):
    pass


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def json_bytes(value) -> bytes:
    return json.dumps(value, ensure_ascii=True, separators=(",", ":")).encode("ascii")


def strict_json(data: bytes):
    def pairs(entries):
        result = {}
        for key, value in entries:
            if key in result:
                raise BoundaryError("duplicate JSON key: " + key)
            result[key] = value
        return result

    try:
        return json.loads(data.decode("utf-8"), object_pairs_hook=pairs,
                          parse_constant=lambda _: (_ for _ in ()).throw(BoundaryError("JSON constant")))
    except (UnicodeError, ValueError, RecursionError) as exc:
        raise BoundaryError("invalid JSON: " + str(exc)) from exc


def read_exact(path: Path, limit: int = LIMIT) -> bytes:
    with path.open("rb") as stream:
        data = stream.read(limit + 1)
    if len(data) > limit:
        raise BoundaryError("input byte limit exceeded: " + str(path))
    return data


def atomic_write(path: Path, data: bytes):
    """A failed write leaves any previously published artifact intact."""
    fd, temporary = tempfile.mkstemp(prefix=".host01-", dir=path.parent)
    try:
        with os.fdopen(fd, "wb") as stream:
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def capture(paths: list[Path], limit: int = LIMIT) -> dict:
    """Explicit ordered files only; no dependency search or interpretation."""
    entries = []
    total = 0
    for path in paths:
        data = read_exact(path, limit - total)
        total += len(data)
        entries.append({"path": str(path), "sha256": digest(data), "bytes_hex": data.hex()})
    return {"format": "host01/capture-v1", "files": entries}


def inspect_wire(data: bytes, kind: str):
    """Check framing and refuse payloads without a reviewed TR-01 codec.

    See ../README.md#transport-parsing-and-tests for runtime and codec status.
    """
    value = strict_json(data)
    if not isinstance(value, dict) or set(value) != {"wire", "kind", "codec", "payload_hex"}:
        raise BoundaryError("wire requires exactly four fields")
    if not all(isinstance(x, str) for x in value.values()):
        raise BoundaryError("wire fields must be strings")
    if value["wire"] != "tr01/v1" or kind not in {"translate", "translation-result", "check-translation", "check-result"} or value["kind"] != kind:
        raise BoundaryError("wire version/kind mismatch")
    if not re.fullmatch(r"(?:[0-9a-f]{2})*", value["payload_hex"]):
        raise BoundaryError("malformed payload_hex")
    raise BoundaryError("unknown codec: no reviewed runtime codec is available")


def observe(command: list[str], data: bytes, *, timeout: float = 10, limit: int = LIMIT, cwd: Path | None = None) -> dict:
    """Bounded POSIX byte pipes. 'completed' means OS exit zero only.

    Used for the syntax launcher and OS transport tests, never as evidence of
    Algorithm normal return. Raw stdout/stderr remain observations on failure.
    """
    if timeout <= 0 or limit <= 0:
        raise BoundaryError("positive timeout and byte limit required")
    result = {"command": command, "input_sha256": digest(data), "timeout_seconds": timeout,
              "cwd": str(cwd) if cwd else None, "byte_limit": limit, "observation": "unavailable", "returncode": None,
              "stdout_hex": "", "stderr_hex": ""}
    if len(data) > limit:
        return {**result, "observation": "incomplete", "reason": "input byte limit"}
    try:
        process = subprocess.Popen(command, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                                   stderr=subprocess.PIPE, start_new_session=True, cwd=cwd)
    except OSError as exc:
        return {**result, "reason": str(exc)}
    output = {"stdout": bytearray(), "stderr": bytearray()}
    position = 0
    reason = None
    deadline = time.monotonic() + timeout
    try:
        with selectors.DefaultSelector() as selector:
            for stream, name in ((process.stdout, "stdout"), (process.stderr, "stderr")):
                os.set_blocking(stream.fileno(), False)
                selector.register(stream, selectors.EVENT_READ, name)
            if data:
                os.set_blocking(process.stdin.fileno(), False)
                selector.register(process.stdin, selectors.EVENT_WRITE, "stdin")
            else:
                process.stdin.close()
            while selector.get_map() or process.poll() is None:
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    reason = "timeout"
                    break
                for key, _ in selector.select(min(remaining, 0.05)):
                    stream, name = key.fileobj, key.data
                    if name == "stdin":
                        try:
                            position += os.write(stream.fileno(), data[position:position + 65536])
                        except BrokenPipeError:
                            selector.unregister(stream)
                            stream.close()
                            continue
                        if position == len(data):
                            selector.unregister(stream)
                            stream.close()
                    else:
                        chunk = os.read(stream.fileno(), 65536)
                        room = limit - sum(map(len, output.values()))
                        output[name].extend(chunk[:room])
                        if len(chunk) > room:
                            reason = "output byte limit"
                            break
                        if not chunk:
                            selector.unregister(stream)
                            stream.close()
                if reason:
                    break
    finally:
        # Also stop descendants retaining pipes after their parent exits.
        try:
            os.killpg(process.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        process.wait()
        for stream in (process.stdin, process.stdout, process.stderr):
            stream.close()
    result.update(returncode=process.returncode, stdout_hex=output["stdout"].hex(),
                  stderr_hex=output["stderr"].hex())
    if reason:
        result.update(observation="incomplete", reason=reason)
    elif process.returncode != 0:
        result.update(observation="failed", reason="nonzero exit or signal")
    elif position != len(data):
        result.update(observation="failed", reason="input pipe closed early")
    else:
        result["observation"] = "completed"
    return result


def unavailable(route: str, inputs: dict) -> dict:
    reasons = {
        "translate": "no reviewed Algorithm runtime or lossless payload codec",
        "check-translation": "no reviewed Checker runtime, comparison schema or payload codec",
        "production-export": "no suitable pinned production verification-boundary export",
    }
    return {"format": "host01/observation-v1", "route": route, "observation": "unavailable",
            "reason": reasons[route], "specification": SPEC, "inputs": inputs}


def parse_source(data: bytes, launcher: Path, expected_sha256: str, *, timeout=10, limit=LIMIT):
    """Observe syntax with exact executed binary identity.

    launcher_source_sha256 identifies the local parser/main.rs file read at
    observation time only. It does not identify the binary's build inputs;
    relating source to executed bytes requires separate build provenance.
    """
    # Import separately: parser-free routes do not require an adapter or parser.
    from host.syntax_adapter import adapt
    binary = read_exact(launcher, 128 * 1024 * 1024)
    if digest(binary) != expected_sha256:
        raise BoundaryError("launcher content identity mismatch")
    # The pinned loader requires a real URI even for OpenBuffer input. This
    # private empty placeholder supplies a path only; source comes from stdin.
    with tempfile.TemporaryDirectory(prefix="host01-parser-") as directory:
        root = Path(directory)
        (root / "src").mkdir()
        (root / "src/input.miz").write_bytes(b"")
        # Execute the exact bytes hashed above, even if the caller's path changes.
        pinned_launcher = root / "syntax-launcher"
        pinned_launcher.write_bytes(binary)
        pinned_launcher.chmod(0o700)
        observation = observe([str(pinned_launcher)], data, timeout=timeout, limit=limit, cwd=root)
    observation.update(format="host01/observation-v1", route="syntax", specification=SPEC,
                       launcher_sha256=expected_sha256,
                       launcher_source_sha256=digest(Path(__file__).with_name("parser").joinpath("main.rs").read_bytes()),
                       adapter_sha256=digest(Path(__file__).with_name("syntax_adapter.py").read_bytes()))
    if observation["observation"] == "completed":
        try:
            observation["syntax"] = adapt(bytes.fromhex(observation["stdout_hex"]), data,
                                          {k: observation[k] for k in ("launcher_sha256", "launcher_source_sha256", "adapter_sha256")})
        except RecursionError:
            observation.update(observation="incomplete", reason="syntax adapter recursion limit")
        except BoundaryError as exc:
            observation.update(observation="protocol-error", reason=str(exc))
    return observation


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("route", choices=["copy", "capture", "syntax", "translate", "check-translation", "production-export"])
    parser.add_argument("inputs", type=Path, nargs="+")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--launcher", type=Path)
    parser.add_argument("--launcher-sha256")
    args = parser.parse_args()
    try:
        if args.route == "copy":
            if len(args.inputs) != 1:
                raise BoundaryError("copy needs one file")
            result = read_exact(args.inputs[0])
            code = 0
        elif args.route == "syntax":
            if len(args.inputs) != 1 or not args.launcher or not args.launcher_sha256:
                raise BoundaryError("syntax needs one source and explicit launcher/hash")
            observation = parse_source(read_exact(args.inputs[0]), args.launcher, args.launcher_sha256)
            result = json_bytes(observation)
            code = 0 if observation.get("syntax", {}).get("disposition") == "adapted" else 2
        elif args.route == "capture":
            result = json_bytes(capture(args.inputs))
            code = 0
        else:
            result = json_bytes(unavailable(args.route, capture(args.inputs)))
            code = 2
        atomic_write(args.output, result)
        return code
    except (OSError, BoundaryError) as exc:
        parser.exit(2, str(exc) + "\n")


if __name__ == "__main__":
    raise SystemExit(main())
