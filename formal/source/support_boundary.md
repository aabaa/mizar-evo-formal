# One introduction tuple and both event bounds

[TrSupportBoundary](support_boundary.miz) passed an isolated linked comparison
for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), SRC-06/v1.
It proves a **set-only implication**. Each direct static key precedes
declaration, has the empty context and has a recorded row at that very key.
Every key in the full edge support precedes extension.

The [original typed theorem](translation_lemmas.miz#L139-L145) remains open.
Its connection to this implication is a **hand proof**. No definition,
original theorem, import graph or pin changed.

## From the typed premise to one set instance by hand

Fix the original binders in order. These are `S, N` (FolSignature), `V`
(TypVocabulary), `D` (DefDeclaration), `F` (TrOriginData), `L`
(TrDeclarationSite), then the sets `U, O, failed, goals, ids, J, static_keys, K, a`.
Assume only the original premise. In [TrDefinitionIntroductionDef][intro]
the first four binders are `S, N, V, D` and the application starts
`S, V, D, N`. The full instance in written order is

```text
tr_definition_introduction(S, V, D, N, F, L, U, O, failed, goals, ids, J, static_keys, K, a)
```

Unfold with `M = goals` under these guards. Keep the receipt, declaration
context and old signature at extension (175–177). Eliminate the **one**
existential at 178, choosing fresh sets `intro, param, result, mode_keys, stat`
together for the entire conjunction. The [full witness body](translation.md#declaration-and-extension-bounds)
keeps the candidate at 179 with `goals, ids, intro, a` and the types at
184 with `param, result, mode_keys`. Neither is reconstructed from sets.

Project the following conjuncts from that same body. Instantiate the first
eight set parameters of the [comparison statement](support_boundary.miz#L5-L23)
by `O, ids, static_keys, K, F.contexts, F.side_direct, L.declaration_event, L.extension_event`
in order, then its last five by the chosen tuple in order. The four selectors
are declared as sets in [F](staged_origins.miz#L41-L51) and
[L](staged_origins.miz#L11-L17).

| Original lines | Set lines | Fact at this instance |
| --- | --- | --- |
| 180 | 8 | `tr_support(O, static_keys, stat)` |
| 181 | 9 | Every member of that `stat` precedes declaration |
| 182–183 | 10–11 | Empty context at every direct static key |
| 185–188 | 12–15 | For each goal ID the same side table supplies a direct set with exactly the four listed components |
| 189 | 16 | Finiteness of the original `K` |
| 190 | 17 | Exact membership in `K` by the five components in order |
| 191 | 18 | Every member of that `K` precedes extension |

Write `P(w)` for these seven conjuncts and `B` for lines 20–23.
The set proof establishes `∀w (P(w) → B)`. Line 8 takes the first
conjunct as a guard and lines 9–18 form the remaining antecedent.
Apply this implication at the selected tuple. Since no component of `w` is
free in `B`, existential elimination discharges the choice. For each
direct key project the first part of its result, and keep the entire
second bound. This gives exactly lines 144–145 of the open target,
including the case of no direct keys. The projection is one-way.
There is no claim that `P` suffices for introduction or authenticates a receipt.

## Why the bounds follow

For an arbitrary direct set key `k`, instantiate [TrSupportDef][support]
with `(O, static_keys, stat)`. Lines 69–70 supply a row at `k`.
Lines 71–73 give the full membership equivalence at `k`, with the row's
`L` renamed `deps`. Its right side holds by the first disjunct alone.
Thus `k in stat` even for a row with no dependencies. In
[Rows](support_boundary.miz#L28-L46), take `d = k` to retain both
membership and the row at the identical key. Apply 181 to this membership
and 182–183 to the direct key. Independently, 191 gives the bound on
all of `K`. The proof requires no inference from order transitivity,
ledger validity or the separate type-support helper.

Lines 185–190 stay in the hypothesis. They are unnecessary for these two
bounds. In particular, one can also infer by hand from 190 that this same
`k` is in `K` via `stat`. The converse passage from `K` to `stat` is
unjustified. An introduction goal can occur at declaration.

The logical steps use pinned [§§9.9.3–5][pred], [§§14.7.3–5][logic],
[§15.3.4][choice] and [§§16.3.3, 16.5.1][proof]. The comparator's
[proof block reader][block] has no `consider` case. Its [locus check][loci]
requires positional agreement, and the [Structure arguments to set slots](structure-set.md)
remain unresolved, including the [declaration stamp](staged_origins.miz#L80-L87).
The comparison checks the arbitrary-tuple implication only. Typed unfolding,
witness extraction and application in the original graph still need mechanical
checking. The reasoning above stands independently of the comparison
outcome. Neither [#354](support_direct.md) nor any processor observation
supplied a premise.

## Comparison evidence

Formal `c692b9f14545272ac4b1764acfef238fc75c4cb2`. The five relevant
original files match `fd43b57bd2edc065faa20dad4195af9913a0a914`.
The read-only binary matched the [#354 identity and lock](support_direct.md#sha-256)
for [b909a5fa][cli], tree `44340024bf08b11641e3910adcd7c2e1be615690`,
ELF build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.
The [driver][stage] uses [staged checking][check] under development policy.

I ran two fresh packages, `tuple` then `early`, under `/tmp/eo-boundary.TPwGeSNh`.
Each used the [manifest, lock, empty lib.rs and two definition slices][inputs]
at the Formal base above. Both share any errors in that input selection.
The sole entry was `src/source/support_boundary.miz`, copied from
[the new source](support_boundary.miz) for `tuple`, or obtained with
`sed '23s/extension_event/declaration_event/' formal/source/support_boundary.miz`
for `early`. Each package contained three Mizar modules, twelve definitions
and one theorem by source count. No open items or prior theorems were included.
From each package directory the sole verifier command was

```sh
B=/data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 CARGO_PROFILE_DEV_DEBUG=0 CARGO_INCREMENTAL=0 CARGO_TARGET_DIR="$PWD/target" CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- /usr/bin/timeout --signal=KILL 59s "$B" mizar verify --offline --locked </dev/null >stdout 2>stderr
```

| Input | Exit | stdout | stderr |
| --- | ---: | --- | --- |
| tuple | 0 | empty | empty |
| early | 1 | empty | The following line with final LF |

```text
cargo mizar: formal: source.support_boundary: kernel.theorem.unproved
```

The control changes only the second conclusion. A hand counterexample
to that set implication uses ordinal sets 0 and 1. Take declaration 0,
extension 1, `intro = K = {0}` and every other set parameter empty.
`static_keys` and `stat` are empty and finite, the row and context requirements
are vacuous, and there are no goal IDs. The union is exactly `K`, finite
with its only key in 1 but outside 0. This example concerns the projected
clauses alone.

SHA-256 values for the common manifest, lock, empty file and definition
slices match the [recorded digests](support_direct.md#sha-256). Other
source ranges below include their final LF.

```text
d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d  cargo-mizar
90c02acda0e11ac1922445dedddbbeabccb81179639ac4b324b33c2d3df3cf8f  conditional_obligations.miz 167–192
7dfa03655e763c8d6d0db1ea90ec798715751b882c036a065e7de5345ea4fea0  translation_lemmas.miz 139–145
9639e6736e637050669ebd95a693633bbaad82b0e849a9a23721532eacb2535c  tuple entry
e02e316996b993b1ee5cb0102a64482219206bd8b11d94655a668b9dc0bb8751  early entry
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  empty stream
5821437a7806d4894cb775d92ac4a85ba37658f495c71876f9ae9a7e7ba6d3bc  early stderr
```

Both first attempts and streams are retained. The CLI supplies package
status without a per-item receipt. No official or full-module check,
standalone local check, pilot execution, R generation or P ⇒ R validation ran.

[intro]: conditional_obligations.miz#L167-L192
[support]: proof_obligations.miz#L65-L74
[inputs]: support_direct.md#inputs-and-prior-evidence
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[logic]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[choice]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[cli]: https://github.com/aabaa/mizar-evo/commit/b909a5faba5cb31877c17e0d6f6359db3972eb55
[stage]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1618-L1625
[check]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L103-L139
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3543-L3631
[loci]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L4024-L4031
