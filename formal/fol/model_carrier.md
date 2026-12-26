# One subset cover suffices for all environments

Unsigned author comparison for [#39 B](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8088421850),
2026-12-26 UTC. FOL-03/v1 over FOL-01/v1 and LIB-01/v1, parent
`f13935794851d0fc8fb611d51ee8842be71ff42c` (#245).
The [independent semantics and language references](semantics.md#authority-and-assumptions)
at Formal pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` retain the
predicate-parentheses caveat. The pin was unchanged and was not run.

**The comparison Kernel checked nine new theorems. One existence premise
remains.** Put X = (G × D) ∪ (d × D). Supply a set U containing every
subset of X. U can have extra members. This is the entire extra hypothesis
in [ModelCarrierTables](model_carrier.miz#L370-L431). D has set members
and is nonempty, G is a finite natural context and d is natural. D may be
infinite. No environment family, evaluation table or valid history is assumed.

## Construction and scope

Separate the assignments on G and the depth-d stacks **independently**
inside U. Take their product C. For every object z the result satisfies

```text
z in C iff ex g, b being set st
  z = fol_pair(g, b) & fol_environment(D, G, d, g, b)
```

The two products forming X and the outer product forming C use the
[existing grid](model_push.miz#L714-L733). This saves both pairs of
cover steps in the proposed five-cover construction. Only the step from
rows to sets of rows still needs a cover. The [seven private definitions](model_carrier.miz)
describe the two separated factors, valid keys, bounded relations and
their covers, X and the subset-cover condition. Original definitions are unchanged.

| Final index | Checked result in the assembled entry |
| --- | --- |
| [214, 216](model_carrier.miz#L19-L69) | Product lookup requires both factor bounds and the original environment. All objects in the product are valid keys, even for incomplete bounds. Thus the product has formula-table shape. |
| [219, 220](model_carrier.miz#L71-L187) | Covers of the two classes of relations give the converse inclusion and the exact #247 predicate `eval_space`. The relation test requires row shape and range, allowing partial and multivalued relations. |
| [223, 224](model_carrier.miz#L189-L305) | Each such relation is contained in any X including its row grid. The proof takes both coordinates of each row and recovers the range guard at the same read. One subset cover of the union gives both covers and hence C. This part needs no nonemptiness guard. |
| [225](model_carrier.miz#L307-L366) | #246's ModelEnvironmentExists (197) supplies an actual pair. Every exact C is inhabited under the original guards. |
| [226](model_carrier.miz#L370-L431) | Construct one inhabited, exact C before quantifying over P, E, H, i and t. Applying #247's EvalExtensionExists (211) gives V equal to its `eval_extension` and proves `fol_semantic_table(D,G,d,fol_one,V)` for every such choice. |
| [227](model_carrier.miz#L433-L495) | Any two exact carriers are equal and give equal extensions for the same parameters. By #247's EvalExtensionLookup (208), at **any** pair, membership in that extension is equivalent to the environment guard and `eval_clause` together. Apply this also with the same carrier twice. |

The last two results are separate. Together they give the following
lookup for the constructed extension V, including outside keys.

```text
fol_pair(g,b) in V iff
  fol_environment(D,G,d,g,b) & eval_clause(D,P,E,H,i,d,g,b,t)
```

The [truth clause](semantics.miz#L135-L160)
body matches #247 after replacing `M.domain` and `M.predicate_values`
by D and P. All prior witnesses remain in the test. Equality here compares
carriers with **fixed** E and H. It gives no agreement between derivations.
No typed interpretation bridge, general term-table construction, history
induction, general child occurrence inclusion or elimination of the
[#245 least dispute](model_descent.md) was checked here.
[ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain open. No original target closed. No model existence, semantic execution,
pilot run, R generation, P ⇒ R validation or processor adoption follows.

## Where the proof interface stops

At [comparison 6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
the [resolver record](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-resolve/src/resolved_ast.rs#L21)
includes the Tarski clause. Informally choose its universe containing X,
then apply its internal cover clause at X to obtain U. This argument is
**unchecked**. The [sequence checker](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5332-L5354)
binds the basis digest. Its [theorem path](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5648-L5766)
uses proof steps, local facts and citations. The
[bound test](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L5994-L6047)
and [construction cases](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6146-L6161)
admit the products, union and cuts used here. I found no callable Tarski
cover instance or general subset-collection rule on this path.

Attempt 02 collected 66 items and returned `kernel.theorem.unproved`.
It used the #247 package with entry src/fol/model_carrier.miz,
module `fol.model_carrier`, and the same command options as 21. Its entry
concatenated B lines 1–3 and 69–88 (B defined below), then this suffix,
with a blank line at each join.

```mizar
:: FOL-03/v1, #39. Same-entry comparison as described in model_carrier.md.
:: Language pin 22d63fd0673b9b00e589ef4c363f67ca350277ec.

definition
  let G, d be set;
  private func CarrierKeysDef: carrier_keys(G, d) -> set means
    for z being object holds z in it iff z in G or z in d;
end;

definition
  let X, U be set;
  private pred CarrierCoverDef: carrier_cover(X, U) means
    for R being set st fol_subset(R, X) holds R in U;
end;

theorem CarrierCoverExists:
  for X being set holds ex U being set st carrier_cover(X, U)
  by CarrierCoverDef, FolSubsetDef;
```

This refusal supplies no impossibility proof. No axiom, new rule, Kernel,
TCB, acceptance or upstream change was made.

## Reproduction of attempt 21

Use the minimal edition 2026 package of [#246](https://github.com/aabaa/mizar-evo-formal/pull/246)
22-stack at `de87fa58`. Retain Cargo.toml, Cargo.lock, empty src/lib.rs
and complete src/fol/syntax.miz, src/foundation/integers.miz and
src/foundation/collections.miz. These imports match the Formal parent.
Replace its entry with **src/foundation/model_carrier.miz**. A denotes the
assembled #246 entry, B the assembled [#247](https://github.com/aabaa/mizar-evo-formal/pull/247)
31-shared-witnesses entry at `68795b65`. Use the archived entries or
their respective reproduction maps. Read inclusive lines with final LF
and insert one blank line between consecutive ranges.

| Input | Source lines | Entry lines |
| --- | --- | --- |
| A | 1–4023 | 1–4023 |
| B | 25–67 | 4025–4067 |
| B | 82–88 | 4069–4075 |
| B | 392–396 | 4077–4081 |
| model_table.miz | 548–552 | 4083–4087 |
| B | 2126–2223 | 4089–4186 |
| model_carrier.miz | 1–495 | 4188–4682 |

| Input | SHA-256 |
| --- | --- |
| A | `39862c7413a7b0905bd05eaaf9954419593c6e361742701dfa279bf4d7c959df` |
| B | `19b2bb4588d86a472eb5bc63eec38150583a1f73b0e8d62c594d25cfb5a0642a` |
| Prefix through blank line 4187 | `1b90ed7848fc44656fc1e86c2ca966d3e2adaf45b6e72ab73cecbce97014a774` |
| New suffix | `d4701de9a0fe390b657f07003ef3b76174b97fa3ffec7fb6af997dd239f17f07` |
| Entry, 150624 bytes | `d03b5014383280f4bcfa4c398f74601c404e801e8922280c20563607629f2f85` |
| Existing imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |

From that package with PROBE set to the fixed binary and Cargo on PATH

```sh
LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 CUDA_VISIBLE_DEVICES= \
  HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= NVIDIA_VISIBLE_DEVICES=none \
  GPU_DEVICE_ORDINAL= /usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$PROBE" foundation.model_carrier indexed < /dev/null
```

21 ran 12:24:45.951827–12:24:49.307419 UTC, loaded and collected 228,
Kernel schema 1, 62 block step records, release registration views 0,
empty stderr, exit 0. The dependencies above were linked. The new proofs
and their mathematical prerequisites from A and B were checked in one
entry. No standalone suffix, full typed semantics import, reused theorem
artifact or rebuild. Independent audit pending.

## Distinct inputs and controls

The unsigned author bundle under `carrier/` records packages, maps, before
and after hashes, argv, resources, UTC, streams and outcomes. All 24
entries are distinct from each other and from the 232 distinct hashes
among 234 supplied prior records. The probe emits steps only after the
Kernel succeeds. Passes
09, 10, 13–15 and 19–21 overlap. Only 21 is counted.

* 01 stopped at source intake on the grid-specific cover. 02 tested
  the general theorem above. Common enlarged grid (03–04), iterated pair
  bounds (05–06) and direct separation in a supplied upper bound (07–08)
  each stopped at `subset.source.unsupported_or_inconsistent`.
* In the independent product route 11 stopped at intake, 12 reached
  `kernel.theorem.unproved` and 13 passed with separate coordinate facts.
  The combined quantified truth-row attempts 16–17 were unproved and
  stopped. 18 was unproved before 19 retained the guarded specialization
  and used the equivalent library code for the inhabited key.
* Single edits 22–24 each collected 228, exited 1 and returned
  `kernel.theorem.unproved`. Omitting the stack grid loses nonempty stacks
  when G is empty. Checking b in the wrong factor fails for U containing
  the empty assignment and V empty at depth zero. Dropping the environment
  guard admits outside keys when the test succeeds, for example a negation
  with a false prior in an arbitrary history. These are mathematical
  boundary cases. The diagnostics provide neither a failing line nor a
  countermodel.
