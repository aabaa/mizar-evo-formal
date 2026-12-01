# Host Wrapper: HOST-01/v1

Issue [#18](https://github.com/aabaa/mizar-evo-formal/issues/18), based on merged #17 at `49531b61f375012857aa080e0d337b9be4da9e03`. Python 3.12 standard library handles exact byte I/O and bounded POSIX process transport; a small external Rust launcher invokes the upstream frontend/parser. [syntax_adapter.py](syntax_adapter.py) is a separately identified syntax-only conversion to an inspectable SRC-01 field view. Specification **and parser source pin** remain [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md). See the [self-review and owner capability findings](review.md).

**Implemented and tested:** byte acquisition/publication, failure observations and import-free S0 syntax conversion. **Unavailable:** Algorithm runtime, lossless set-value payload codec, runnable Tracer/Checker and suitable actual production FOL export. No `Generated`, `Validated`, accepted theorem, Algorithm normal return or proof is produced. Building/executing the parser is separate from checking the mathematical drafts and source correspondence.

## Use from the repository root

```sh
python3 -m host.wrapper copy source.bin --output exact-copy.bin
python3 -m host.wrapper capture source.bin dependency.bin --output captured.json
python3 -m host.wrapper syntax tests/source/s0.miz \
  --launcher /absolute/path/to/host01-syntax \
  --launcher-sha256 EXACT_BINARY_SHA256 --output syntax-observation.json
python3 -m host.wrapper translate hand-request.bin --output unavailable.json
python3 -m host.wrapper check-translation P.hand R.hand alignment.hand --output unavailable.json
python3 -m host.wrapper production-export source.bin dependency.bin --output unavailable.json
```

Files are explicit and ordered; no dependency search, default semantic core or repaired missing inputs. `copy` writes exactly one file's bytes. `capture` records paths, SHA-256 and lowercase `bytes_hex` for each complete file, including arbitrary non-UTF-8/NUL bytes. It interprets none of them. Hand-authored ASTs and paired mathematical designs in [tests/tracer-boundary.md](../tests/tracer-boundary.md) remain available without any parser installation; arbitrary fixture bytes are transportable without selecting a semantic serialization.

`syntax` requires one UTF-8 source and the explicitly supplied launcher hash. The wrapper reads and hashes the binary, executes a private copy of those exact binary bytes, and supplies exact source bytes on stdin. An empty private `src/input.miz` placeholder supplies the real URI required by the upstream OpenBuffer loader; its contents are never source input. The upstream loader/lexer owns preprocessing, lexical decisions and original-coordinate maps. Its full internal source/preprocess/token storage is retained for inspection. No resolver/checker/Core library is a launcher dependency. Import stubs receive no summaries or filesystem lookup; missing imports diagnose. Local notation and all non-S0 syntax refuse conversion.

Every parser invocation records command, limits, input hash, specification pin, launcher binary hash, observed local launcher-source hash, adapter source hash, actual return code and exact stdout/stderr in hex. `completed` means OS exit zero only. Syntax disposition is separately `adapted`, `syntax-error` (diagnostics/recovery/missing AST), or `unsupported`. Only `adapted` carries a field view; malformed/mismatched exporter output gives `protocol-error`. Invalid UTF-8, a crash or nonzero exit gives a failed process observation. Captured error bytes remain inspectable and never become semantic input.

`launcher_sha256` identifies the exact binary bytes copied for execution. `launcher_source_sha256` identifies only the local `host/parser/main.rs` bytes read at observation time; those bytes need not be the executed binary's build input. The observation and snapshot retain both values without asserting a matching build. Correspondence to build inputs requires separate build provenance. These hashes do not authenticate a compiler/build, dynamic libraries or source correspondence. This clarifies the existing v1 fields; their names, values and formats are unchanged.

`translate`, `check-translation` and `production-export` capture the supplied bytes and return an explicit `unavailable` observation. They do not start a runtime/exporter or invent output. There is no working runtime codec ID or successful TR-01 envelope. `inspect_wire` rejects malformed framing and every unadopted codec, including otherwise well-framed inputs. Runtime request/result binding, codec round trips for LIB/FOL/set values and #19's semantic comparison/export schema remain deferred. The capture, syntax-view and observation JSON formats below are **tool observations, not TR-01 payload codecs or semantic endpoints**.

CLI exit 0 means successful copy/capture or syntax adaptation only. Refusal/unavailability exits 2; read/write/configuration errors exit 2 with stderr and preserve any previous output. Completed observation files are published with an atomic same-directory replacement. Input and combined process stdout/stderr are limited to 8 MiB; process timeout is 10 seconds. The library allows explicit smaller/larger bounds. On timeout or output overflow, it kills the process group and retains captured bytes as `incomplete`; this is a transport refusal, not a logical counterexample or proof of non-return. These are pipe/capture bounds, not a sandbox or hard CPU/memory quota. POSIX is the demonstrated platform.

## External launcher build

No upstream changes are needed or authorized. Use a separate archive of the pin and a build directory under `/tmp`. With a local upstream Git repository available, obtain an unmodified review archive:

```sh
mkdir /tmp/host01-upstream-pin
# Read-only operation on the upstream repository:
git -C /path/to/mizar-evo archive 22d63fd0673b9b00e589ef4c363f67ca350277ec \
  | tar -x -C /tmp/host01-upstream-pin
```

From this repository root, generate a small external build manifest and seed the pinned lock. This Python writes configuration only:

```sh
python3 - <<'PY'
from pathlib import Path
repo = Path.cwd()
upstream = Path('/tmp/host01-upstream-pin')
build = Path('/tmp/host01-parser-build')
build.mkdir()
deps = '\n'.join(f'{name} = {{ path = "{upstream}/crates/{name}" }}'
                 for name in ('mizar-frontend', 'mizar-session'))
(build / 'Cargo.toml').write_text(f'''[package]
name = "host01-syntax"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "host01-syntax"
path = "{repo}/host/parser/main.rs"
[dependencies]
{deps}
serde_json = "=1.0.150"
''')
(build / 'Cargo.lock').write_bytes((upstream / 'Cargo.lock').read_bytes())
PY
CARGO_TARGET_DIR=/tmp/host01-parser-build/target \
  cargo build --offline --manifest-path /tmp/host01-parser-build/Cargo.toml
CARGO_TARGET_DIR=/tmp/host01-parser-build/target \
  cargo build --offline --locked --manifest-path /tmp/host01-parser-build/Cargo.toml
sha256sum /tmp/host01-parser-build/target/debug/host01-syntax
```

The first build adds only the launcher package to the lock; dependency name/version/source/checksum identities must remain in the pinned lock. Subsequent builds use `--locked`. Missing cached dependencies are a build blocker. Do not update dependencies or a pin silently. The actual run used the existing verified archive `/tmp/issue-3-upstream-pin`, build directory `/tmp/issue-18-parser-build`, and target `/tmp/issue-3-upstream-pin/target`; [review.md](review.md) records exact tool versions/results. No repo Cargo workspace, third-party vendoring or CI service was added.

## Syntax export, snapshot and SRC-01 view

`host01/syntax-export-v2` freezes this project's launcher export at the pin, **not an upstream stable schema**. Exactly these fields are required: `format`, `upstream`, `edition`, `source_hex`, `ast`, `comments`, `diagnostics`, `imports`, `local_symbols`, `storage`. `ast` is null or `{nodes,root,token_nodes}`. Nodes contain `{kind,range,children,recovered}` through public SurfaceAst accessors; kinds use the pinned upstream serde representation. Child references are export-local indices only. `comments` contains `{kind,range}` rows: upstream `SingleLine`, `MultiLine`, or `Documentation` with original-coordinate ranges. The launcher retains the upstream classification; the adapter maps these to SRC-01 `LineComment`, `BlockComment`, or `DocComment` without re-lexing. Unknown kinds refuse conversion. The old range-only `syntax-export-v1` is rejected; rebuild the launcher and supply its new binary hash. The field-view and snapshot carriers remain v1; diagnostic strings are inspection evidence with no semantic interpretation. `imports`/`local_symbols` are counts used to refuse the unsupported lexical profile. `storage` retains exact hex of upstream source, preprocessing and token storage under `source_hex`, `preprocessed_hex`, `tokens_hex`; these are internal inspection artifacts, never independent ASTs or FOL. All view ranges use original UTF-8 byte offsets, including BOM and CRLF mapping.

`host01/syntax-snapshot-v1` records the full upstream pin, edition 2026, fixed reserved-syntax profile, empty imported provider/fixity tables, upstream position-sensitive string policy, complete retained coordinate/lexical storage and launcher/adapter content identities. Its `provenance.launcher_source_sha256` has the same observed-local-file meaning described above; the export itself carries no build-provenance assertion. This narrowly freezes import-free S0 syntax. It supplies no authenticated semantic core, dependency acceptance, general lexical summaries, operator environments or claim about lost alternatives. Non-S0 cases are refused with their exact export retained. The source map's temporary URI is capture provenance; fresh captures may have different snapshot/source identities for the same source bytes.

`host01/src01-view-v1` is a **human-inspectable representation conversion** of SRC-01/v1.1 fields, not executable Algorithm input and not a new language grammar. It requires a future reviewed lossless codec before runtime use. Expand it to the mathematical record as follows:

- `version=1`, `recovered=0` and integer offsets/indices denote finite ordinals. Lists of tokens/nodes/anchors/children denote ordered zero-based sequence graphs, never sets or deduplicated references.
- `source_id=[bundle,0]` expands to `fol_pair(ASCII(bundle),0)`; the bundle binds exact source and snapshot bytes. `source_bytes_hex` and other `*_hex` fields expand to exact byte sequences.
- `environment=[identity,snapshot_hex]` expands to the pair of the ASCII identity and exact snapshot bytes. `origin=[External,[parser,adapter]]` expands to `fol_pair(src_external,fol_pair(ASCII(parser),ASCII(adapter)))`; parser identity contains pin and executed binary digest, with the observed local launcher-source digest in the snapshot.
- Token rows give original `range`, `class` and exact `bytes_hex`. Classes expand to SRC-01 `Code`, `Space`, `LineComment`, `BlockComment`, `DocComment`, or `Bom` as named; no generic `Comment` tag exists. Every token/node range `[l,h]` expands to `src_span(source_id,l,h)` using the shared full identity.
- Node fields `sort`, `kind`, `anchors`, `children`, `detail_hex` expand to the corresponding SRC-01 constructors/tags. They retain unresolved variable/citation spelling through code anchors; there are no semantic declaration IDs or accepted statuses. Empty diagnostics/detail bytes denote the empty byte sequence.

The adapter follows parser-assigned grouping and preserves explicit binder segments, parentheses, proof order, omitted justification and repeated citations. It converts all selected S0 constructor families. Root children must be items. Empty or trivia-only units remain representable. Item justifications are `Missing` or `Proof`; assertion/conclusion justifications are `Missing` or `By`, so nested step proofs refuse the whole conversion. It does not tokenize source again, resolve any name/type, select an overload, translate FOL, deduplicate citations, check proof truth or supply implicit typing. Missing/error/recovered ASTs cannot produce a view. Unsupported `is`/dotted/generic notation, alternatives, restricted/multiple/implicit binders, annotations, imports, theorem statuses and nonlocal citations refuse the entire conversion; no first-alternative or elaborated fallback exists. Unknown schema/graph/byte binding errors refuse too. S0's parenthesized `iff` restriction is deliberate and narrower than upstream grammar.

Each selected syntax path consumes exact export-local code-token IDs, including colons, semicolons and commas that are intentionally absent from SRC-01 anchors. Every code-token ID must be consumed exactly once before a view is returned; omitted items/children, unused punctuation and repeated syntactic use refuse. No node range is marked consumed. Selected child shapes, sort roles, separator parity and ordered contained spans are checked; unknown/unrepresentable shapes refuse. The token inventory must list every Token row, in export order, and tokens must be leaves. At this pin, [`grammar.rs::add_root`](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/crates/mizar-parser/src/grammar.rs) repeats that inventory before the CompilationUnit root. These management edges are checked but never consumed. The selected S0 paths need no other syntactic sharing: each binder and repeated citation spelling has its own source occurrence/ID. This is a bounded representation completeness guard, not an exhaustive parser verifier, SRC-01 validator execution or source-faithfulness proof (#15). No missing syntax is inferred; raw refusals remain inspectable.

Authority: pinned [Chapter 2](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md), [Chapter 14](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md), [Chapters 15](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md)/[16](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md), [Appendix A](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md) and the independent [SRC-01 correspondence](../formal/source/README.md). The [pure host contract](boundary.md) and [parser trust boundary](../docs/parser-boundary.md) remain governing. Source-to-AST fidelity and upstream frontend lexing remain trusted until #15; byte consistency and table comparisons do not prove fidelity. SRC-01 structural/subset validation, authentication, resolution and typing remain Tracer work in Mizar-evo.

## Tests

```sh
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests/host -v
HOST01_LAUNCHER=/absolute/path/to/host01-syntax \
HOST01_LAUNCHER_SHA256=EXACT_BINARY_SHA256 PYTHONDONTWRITEBYTECODE=1 \
  python3 -m unittest discover -s tests/host -v
```

Without a launcher, seven byte/process tests execute and eighteen real parser tests are explicitly skipped. With the actual pinned launcher, all 25 tests execute. They include the independent SRC-01 fixture tables, all selected constructor families, byte partition/original maps, all three comment classes, root item/empty-unit restrictions, nested step proof exclusions, CLI success/refusal exit codes, unknown export revisions/fields/bindings, invalid/diagnosed/recovered/missing trees and unsupported syntax. Real two-item exports check exact order and original spans; mutations remove an item edge with full inventory retained, omit/duplicate selected child edges (including punctuation), and corrupt inventory/leaf/unknown shapes. Fault injection checks raw corrupted-export retention. A separate control varies only the observed local source-file read while executing the same real parser binary; both observation and snapshot retain the distinct identities. OS subprocess fixtures test transport only; they never stand in for an Algorithm runtime. The source-unavailable and paired-fixture paths remain useful independently of the parser. Runtime codec/refinement, semantic Tracer/Checker execution, production export completeness and all mathematical proofs remain deferred.

Issue #15's [HOST-01 source correspondence development](../formal/source/parsing.md#host-01-source-correspondence-b1n1) now states both source-to-export and export-to-independent-AST completeness, including occurrence paths, all written children/alternatives, punctuation and justified bookkeeping/sharing. Its bounded P0 Algorithm checker is drafted and unexecuted. The existing consumption gate, snapshots and binary/local-source identities retain exactly their limited observation meaning; no parser trust hypothesis is discharged.
