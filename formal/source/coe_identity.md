# Term identity for same-radix qua

The [bounded linked comparison](coe_identity.miz#L38-L138) for
[#39](https://github.com/aabaa/mizar-evo-formal/issues/39) passed on the
first attempt. [CoeIdentity](elaboration_lemmas.miz#L64-L66) stays open
in its original file. As in [#367](inventory_unique.md), nested universals
replace the mixed binder segment. The order S, V, R, T, U, G, t, u, both
Structure types, the sole premise and the equality are unchanged.

## Selection and proof

[Prior field results](https://github.com/aabaa/mizar-evo-formal/pull/270)
used supplied decompositions and closures. [#322](https://github.com/aabaa/mizar-evo-formal/pull/322)
records a stopped path argument. Neither checks the typed implication.
A search of Git refs, GitHub issues and PRs and available saved cases
found no earlier typed verdict or equivalent stop. No earlier theorem
was included. The opaque-token alternative would expose the guard,
call and five [S0 clauses](syntax.miz#L580-L593) in a direct Boolean step.
It was left untested.

[CoeQuaDef](coercions.miz#L19-L26) gives the implicit call at the very
same arguments and a shared radix. [CoeImplicitDef](coercions.miz#L9-L15)
requires formation, u = t and the widening comparison. Symmetry gives
t = u. The proof needs neither a closure construction nor a claim about
the result of dispatch. The scope is [cluster-based widening](elaboration.md#coercions-retain-the-term-and-change-dispatch)
under the [pinned §13.8.7][qua]. Inheritance views are outside it.

* [View and Term](coe_identity.miz#L70-L82) apply one guarded definition
  each. View has two type guards, two calls and the radix existential.
  Term has the same guards, the implicit call, formation, equality and
  comparison. Both fit the [six-atom limit][limit].
* [Views through Laws](coe_identity.miz#L84-L108) keep the whole vocabulary
  universal inside each private predicate. Matching the entire signature
  implication at X leaves the guard to discharge from Call. The same
  vocabulary Y then specializes both laws in [AtVocabulary](coe_identity.miz#L110-L126).
  The typed witnesses equal X and Y respectively throughout. The last
  application uses both guards, both calls and equality.
* [Typed](coe_identity.miz#L128-L138) uses the [membership rule][join]
  to select S, V, R, T, U and G in order, then [guarded equality][equal]
  at t and u. Each membership follows from reflexivity by
  [LibMembersDef](../foundation/collection_lemmas.miz#L118-L122).
  Three private predicates abbreviate the guarded call and laws. No
  Structure is supplied to a set parameter.

This is a reading of the proof and checker rules. The CLI emits no leaf
trace. See [predicate guards][pred], [typed quantification][quant],
[proof scope][proof] and the [notation caveat](types.miz#L1-L4).

## Reproduction and audit

Formal `e54cedd4bc76bfc0fd81b41583aef2d94b564099`, SRC-05/v1, SRC-03/v1
and FOL-01/v1. Specification `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Comparison `b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`, development policy.
The existing Rust 1.99.1 [binary and lock](support_direct.md#sha-256)
matched their digests and the recorded build directory. Build ID
`70ab2d00e6d30c48ab3fd6327c20e947309faa63`.

Use the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence)
in a fresh isolated formal/ package per case. Map repository formal/ to
package src/. Take these inclusive lines from the fixed files in order,
preserving LF. The 88 dependency blocks contain no theorem.

| File | Lines |
| --- | --- |
| fol/syntax.miz | 1–342 |
| source/types.miz | 1–5, 9–123, 150–157 |
| source/registrations.miz | 1–4, 6–66, 154–176, 189–238 |
| source/specificity.miz | 1–41 |
| source/coercions.miz | 1–26 |
| source/coe_identity.miz | Entire [entry](coe_identity.miz) with at most one edit below |

Each case directory D had separate home, cargo, target and tmp directories.
Only target/.rustc_info.json was prepopulated, with existing tool metadata
of SHA-256 `f2a346f845cb861d6d2b46a9a7f7eb558aff75a502aa24454520563d0d8f66d5`.
Ran from D/formal with D absolute and B the [existing executable](resolution_witness.md#fixed-comparison-evidence).

```sh
env -i HOME="$D/home" CARGO_HOME="$D/cargo" CARGO_TARGET_DIR="$D/target" TMPDIR="$D/tmp" \
  PATH=/home/nakasho/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin \
  LC_ALL=C CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 \
  RUST_TEST_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= \
  /usr/bin/time -v -o ../usage /usr/bin/taskset -c 4 /usr/bin/timeout --signal=KILL 59s \
  /usr/bin/prlimit --core=0:0 --cpu=55:55 --as=2147483648:2147483648 -- \
  "$B" mizar verify --locked --offline --message-format json </dev/null >../stdout 2>../stderr
```

| Independent edit | UTC on 2026-12-29 | Exit | Reason |
| --- | --- | ---: | --- |
| None | 13:49:30.474–33.702 | 0 | Same term |
| `41s/G, t, u/G, t, t/` | 13:49:40.107–43.331 | 1 | u is unconstrained |
| `75s/ by CoeQuaDef//` | 13:49:44.054–47.269 | 1 | Missing implicit call projection |
| `81s/ by CoeImplicitDef//` | 13:49:47.993–51.219 | 1 | Missing term equality projection |

Stderr was empty. The two exact LF-terminated stdout forms were

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.coe_identity: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

The reasons are predictions. Refusal supplies no countermodel. File-open
monitoring observed cargo-mizar and Cargo for [metadata][metadata], with
no rustc open. All four target directories retained only unchanged metadata.

A separate read-only reconstruction matched the statement, owner and term
arguments, six membership patterns, all 36 package files, four manifests
and 32 raw captures. Preflight caught an omitted definition opener before
verification. Audit drafts were corrected to check the internal equality,
honor manifest order and distinguish the set witness from Structure owners.
All nine preflight text mutations were detected. Entry SHA-256
`8eff61a2230d72f62e6d9fc28a3b2b6761ac4fb78191ea2ecfb2faaea8c16416`.
Local archive `coe-identity.0KmzH7D5.tar.gz` has 131 checked manifest entries
and SHA-256 `3707d013325f46b1f3a1c74ed4d2115ec4a00a3fada6c178e4791745c74ca782`.

The audit shares the binary and captures. Fresh reviewer reproduction and
signed approval remain pending. No standalone local check, formal admission,
pilot execution, R generation or P ⇒ R validation. No pin or trust changes.

[qua]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md#L750-L761
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7113-L7155
[equal]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6972-L6993
[metadata]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-build/src/planner.rs#L949-L957
