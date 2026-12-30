# Guarded domain elimination for resolution

**Two typed lemmas passed an isolated linked comparison.** [PlanResolutionUnique](proof_plan_lemmas.miz#L9-L11)
remains open. Neither lemma cites `EnvResolutionDef` or assumes a previous
comparison result. No definition, original statement, import graph or pin
changed. This is SRC-02/v2 with SRC-01/v1.1, FOL-01/v1 and LIB-01/v1.

## Proof construction

The #630 handoff identifies guarded proof-block intake as the stop.
The [collector][block] requires a trivial guard for a block `let`.
Instead use nested typed universals and a direct justification. The
[formula collector][bind] keeps each Structure guard as an implication
inside its own binder. The [Kernel][prefix] opens that prefix with
the guards in scope. This requires neither aggregate reconstruction nor
a set representation of I or E. Formal #355's [set comparison](support_boundary.md)
provides the comparison environment only.

Write G for [lines 340–341](environments.miz#L335-L346) and W(R,U) for
the **entire** conjunction under the existential at 342–345. Fix I of
[SrcInput](syntax.miz#L547-L559) and E of [SrcEnvironment](environments.miz#L176-L190).
The two applications use the same I, E in that order. Both use I.nodes
for reference lookup. The snapshot equation relates I.environment to
E.syntax_environment without identifying their owners.

* [ResolutionRowGuards](resolution_witness.miz#L5-L25) starts with
  `(G ∧ ∃U W(R,U)) ∧ (G ∧ ∃V W(T,V))`. For arbitrary k, a, b it
  obtains both row-to-selection implications. [Existential elimination][elim]
  opens a fresh local domain when needed. Specialize the last universal
  at (k,a) for R and (k,b) for T, including the corresponding value guard.
  U and V do not occur in the result. Neither row is asserted to exist.
* [ResolutionDomainRow](resolution_witness.miz#L27-L44) is the branch
  lemma for an arbitrary named U with G and W(R,U). The key guard
  `k in U` is exactly the [graph totality guard](../fol/syntax.miz#L219-L229).
  [Join that membership][join] with totality, open its existential and
  use the stored [pair](../fol/syntax.miz#L213-L217) to [supply d][anchor].
  The result has **one** existential containing the row, the implication
  at that very d, the full reference equivalence at k and functionality
  at k. The implication and its premise are both present. Applying modus
  ponens to them below is a hand step.

These are rule-level derivations. The CLI supplied package status without
a per-step trace. Neither result exports a local witness. For U-free C,
`(G ∧ ∃U W) → C` is equivalent to `∀U ((G ∧ W) → C)`. The second
lemma's conclusion mentions U, so its application must stay **inside**
the choice until a U-free result is obtained.
See the [pinned predicate guards][pred], [quantifiers][quant] and
[witness scope][scope]. Predicate parentheses retain the source's L2 caveat.

## Connection to the original statement by hand

Unfold the two original calls under their type guards. This gives exactly
the first lemma's antecedent. Open U for R and V for T separately. Given
any object p in R, graph shape supplies sets k,a with k in U and
p = fol_pair(k,a). Thus R stores a at k. Use the exact equivalence in
W(R,U) to choose a reference role for I.nodes at k. Use **that role**
in W(T,V) to infer k in V. Apply the second lemma inside this scope at
(I,E,T,V,k) and choose its b. T stores b at k. The first lemma's two
implications now give both selections. By [EnvSelectedDef](environments.miz#L307-L314)
b is a candidate, so the universal clause for a gives b = a. Substitution
puts p in T. Exchange the two graphs and their domains for the reverse
inclusion. Extensionality gives R = T, free of all choices. This also
covers empty graphs and never requires a preselected role or U = V.

**Remaining mechanical boundary.** The input repeats the two right sides.
Text comparison does not prove their guarded instantiation from the
original calls. The [Structure specialization][specialize] produces a
guarded biconditional. Its existential is nested there, whereas the
eliminator opens a top-level assumption. The two owner guards, call,
four outer clauses and existential already exceed the [six-atom Boolean
bound][limit] for a single generic instance. No failed input was retried.

For a future comparison-only consumer, take the fixed original theorem
and definition identities, the two call occurrences and the ordered
substitutions (I,E,R), (I,E,T) from the same checked prefix. Reconstruct
each guarded equivalence at its call, discharge both owner guards from
the typed prefix and check the forward direction against the actual
premise. Require exact agreement with each expanded conjunct modulo
bound renaming. Open fresh domain slots keyed by call, then fresh row
and role slots under their parent scopes. Check each application against
its complete guard and require a witness-free result on branch exit.
Reject substituted owners, switched arguments, shared slots, omitted
clauses and escaping variables. Require independent Kernel checks for
the unfolding, role transfer, selection, equality transport and both
inclusions before reporting the original. Block any unsupported step.
No new proof rule, admission path or saved proof is proposed.

## Fixed comparison evidence

Formal `67d1195200aa57d8238c1dd1b8f07d2475460e3c`, [specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, [comparator][cli]
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, tree
`44340024bf08b11641e3910adcd7c2e1be615690`. Used the existing Rust 1.99.1
binary and [lock and executable digests](support_direct.md#sha-256).
The [driver][driver] calls [staged verification][stage] with development
policy and the existing [Kernel theorem check][check]. No rebuild here.
A separate rebuild would use that checkout and lock with
`cargo build --offline --locked -p mizar-driver --bin cargo-mizar`.

Each package used [this manifest, lock and empty lib.rs](support_direct.md#inputs-and-prior-evidence).
Under src/ preserve the formal/ paths. Take fol/syntax.miz lines 1–244,
source/syntax.miz 1–593, complete foundation/{integers,collections,data}.miz
and complete source/environments.miz. These six dependencies contain
208 definition blocks and no theorem. The seventh file is
source/resolution_witness.miz. Use the full entry for `both`. For the
two controls apply these commands independently to the full entry.

```sh
sed -n '1,4p;27,$ {s/env_selected(I, E, k, d)/env_selected(I, E, d, k)/;p;}' formal/source/resolution_witness.miz
sed -n '1,25 {24s/env_selected(I, E, k, b)/env_selected(I, E, k, a)/;p;}' formal/source/resolution_witness.miz
```

I ran this command once per fresh package in the order below.

```sh
B=/data/project/run-targets/dot-252-b909a5fa.epQhLnvA/debug/cargo-mizar
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/home/nakasho/.local/bin:/usr/bin:/bin LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 CARGO_PROFILE_DEV_DEBUG=0 CARGO_INCREMENTAL=0 CARGO_TARGET_DIR="$PWD/target" CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=55:55 --as=2147483648:2147483648 -- /usr/bin/timeout --signal=KILL 59s "$B" mizar verify --offline --locked </dev/null >stdout 2>stderr
```

| Entry | UTC on 2026-12-28 | Exit | Entry SHA-256 |
| --- | --- | ---: | --- |
| both | 18:37:20–27 | 0 | `1c0ef12668acb7629fd9cab2f06de2f78c1bbc3d642e8f62946fcaeb31bfe7ba` |
| swapped | 18:37:35–41 | 1 | `64f4c332affeb621ec7585b96fd890cc88fd4908314f8f7702e64e3d70aac91b` |
| crossed | 18:38:15–20 | 1 | `6246602cb9ad5383502236d4a9ce3db074ea45ba53217cb932d73c304c41de67` |

All stdout and the successful stderr were empty. Both negative stderr
streams were exactly the following line with LF.

```text
cargo mizar: formal: source.resolution_witness: kernel.theorem.unproved
```

A stored (k,d) gives no selection at (d,k). A row storing b gives no
selection of arbitrary a. These controls test the two inferences separately.
Refusal supplies no SRC countermodel. Before checking, the expanded bodies
matched the original spans after whitespace, the stated substitution and
outer grouping. A separate byte check compared all dependency cuts to Git,
reversed both mutations and checked raw streams and exits. The shared binary
and input selection remain common risks. Independent reviewer reproduction
is pending. No standalone local or ordinary acceptance, pilot execution,
R generation or P ⇒ R validation was tested.

The local handoff `guard-elim.U4SO3THh.tar.gz` contains the three packages,
expectations, scripts and raw results. Its SHA-256 is
`47df4180208c41d8cee3e9db064a200eadfb41ae9fd49851ccb21491e1a7a7cc`.
The 71-file manifest hashes to
`bc410b991923c84d7b38fb4ee2a535c5e16b932fec3334df9ee22cd0f457fb76`.

[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L310-L321
[cli]: https://github.com/aabaa/mizar-evo/commit/b909a5faba5cb31877c17e0d6f6359db3972eb55
[driver]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1618-L1625
[stage]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-proof/src/status.rs#L103-L139
[block]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3564-L3580
[bind]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3362-L3398
[check]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6184-L6190
[prefix]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5900-L5969
[specialize]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5970-L6001
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4990-L5006
[elim]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6948-L6972
[anchor]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7050-L7067
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7112-L7156
