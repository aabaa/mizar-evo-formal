# Public theorem imports for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1 at Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4`. Only the [public split](public/)
is a passing fixture. Check its six files here with `sha256sum -c SHA256SUMS`.

| Comparison on 2026-12-26 | UTC start–end | Wall | Exit | Result |
| --- | --- | ---: | ---: | --- |
| Public minimum, prior run preserved without replay | 03:54:08.247838–03:54:09.585121 | 1.337 s | 0 | PASS |
| Owner-side append bridge, one new attempt | 04:01:49.916628–04:01:53.595621 | 3.678 s | 1 | FAIL |

## Public minimum

The [owner](public/src/foundation/natural_extrema.miz) is lines 1–37 of
`formal/foundation/natural_extrema.miz` at #193
`002eee9c3eb36565c5fd97983bd76acdce6e29cb`, including the final blank line.
The [caller](public/src/foundation/successor_monotone.miz) adds direct imports
of syntax and the owner before unchanged lines 5–41 of #202
`97ccc1832ad08119cf3efb27e66540755130b25d`. The complete
[syntax module](public/src/fol/syntax.miz), manifest, lock and empty Rust
stub belong to the same recorded package. All 25 prior manifest entries matched.

For a natural q and a nonempty subset A of q, `PlanNaturalSubsetMinimum`
obtains both extrema and projects a minimum in A. It cites
`LibNaturalExtremaClause`, `LibApplyExtremaClause`, `LibExtremaMinimum` and
`LibHasExtremaDef` across the split. The earlier #202 general comparison put
these declarations in one module (row 65 of 66, zero-based).

## Append bridge remains unproved

The attempt kept #212 lines 1–699 of `sequence_append.miz` through `PilotPush`.
The draft `PlanAppendCommonLength` asks for one successor length m for any
sequence R of length n. For every set x there must be a graph T satisfying
both `lib_append(R,n,x,T)` and `fol_sequence(T,m)`. The private construction
adds (n,x). The [append law](../../../formal/foundation/collections.miz#L47-L55)
preserves old rows in both directions. The original `PlanAppendExistsUnique`
leaves m inside that law and was outside the slice.

The caller imported `..fol.syntax, .collections, .sequence_append` directly.
`PlanAppendCommonDomain` cited the bridge, `FolSuccessorDef` and
`FolSequenceDef` to expose the exact domain and graph. The Kernel returned
`theorem.unproved` while checking the caller's linked sequence. The event
identifies no failing row or step. No retry. The attempted package and raw
records remain separate audit evidence.

| Read-only comparison | Formal revision | Prior final row / count |
| --- | --- | --- |
| #212 append | `78d67bfd0284a0e296c9dea963bf0f72a7982cb9` | 112 / 113 |
| #215 finite adjoin | `5e2f0c6353645a4f20504cfc69c5f256a5348996` | 118 / 119 |
| #216 map put | `dafff4973e197a1d7206656768884482082cc28b` | 134 / 135 |

These indexed results and the #202 general result used processor
`6a41df21970ca98c7549e5c134069dd03f91e567`. #215 used private successor,
push and singleton constructions. #216 named #215's private `prod_adjoin`.
Neither downstream proof was split here. No prior proof gains credit.

## Direct CLI evidence

Both packages used processor `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`, cargo-mizar SHA-256
`d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d`.
Each invocation ran from its package root on CPU 4 with a 55 s CPU limit,
2 GiB address-space limit, fresh target directory and one worker
(`CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1`).

```sh
/usr/bin/timeout --signal=TERM --kill-after=1s 59s "$CARGO_MIZAR" mizar verify --locked --offline --message-format json
```

The two stdout records follow in table order. Both stderr streams were empty. Input and
tool hashes matched before and after each run.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: foundation.append_domain: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

The [specification pin](../../../docs/upstream-spec.md) (English §§11.4,
12.3–12.6 and 16) and [notation limits](../../../formal/foundation/README.md#authority-and-reuse)
remain unchanged. These are same-package source checks only. No per-theorem
receipt, independent certification, local-only run, pilot execution, R generation
or P ⇒ R validation. The official pin, whole repository and newer processor
main `b0012f8e` were untested. Draft #254 was absent. No definition, visibility,
checker, Kernel, TCB, axiom or specification change.
