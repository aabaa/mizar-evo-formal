# Finite shift graphs for Formal #39

**[BindingShiftLeafGraphExistsUnique](binding_finite_leaves.miz#L1108) proves
that every finite set of variable keys has exactly one shift graph for
each natural shift amount.** The linked comparison accepted the assembled
entry at index 268. The only inputs are sets n and K satisfying
`fol_natural(n)` and [binding_leaf_domain(K)](binding_finite_leaves.miz#L10-L20).

K is finite in the sense of [FolFiniteDef](syntax.miz#L237-L244).
Every set a in K equals `fol_pair(c,t)` for a natural c and a variable t.
The unchanged #231 predicate `binding_variable(t)` requires a natural k
with t equal to `fol_free(k)` or `fol_bound(k)`. The conclusion asserts
existence and pairwise equality of all E satisfying the following
[three clauses](binding_finite_leaves.miz#L760-L768).

* `fol_graph(E,K)` gives exact domain, totality and functionality.
* Every read at `fol_pair(c,t)` with value u satisfies the original
  [fol_shift_leaf(n,c,t,u)](binding.miz#L141-L152).
* Every **object** z in E equals `fol_pair(fol_pair(c,t),u)` for sets c, t, u.

The last two clauses are the graph conditions of [FolShiftDef](binding.miz#L154-L164).
In particular, a graph cannot contain an unexamined malformed row.
Uniqueness fixes K and n. Different domains may give different graphs.

## Proof

The 20 new proof rows and 13 private definitions occupy indices 236–268.
The predicates name the key, domain, value and its existence, map invariant
and its existence, stage, listing, final graph, row shape, all-row shape
and graph existence. The private functor separates missing lengths.
All old results are dependencies only.

| Indices of new proofs | Argument |
| --- | --- |
| [239, 241](binding_finite_leaves.miz#L29-L122) | Decode a key. Use BindingShiftLeafTotal (204) at its own cutoff and variable. PlanPairInjective (118) makes the witness valid for every decoding. |
| [243–245](binding_finite_leaves.miz#L124-L269) | Keep a finite map whose reads at domain keys satisfy the shift rule for every decoding. PlanPutWrite (230) provides the concrete write. Functionality identifies the new value and PlanPutRetained (227) recovers every other read. |
| [248–253](binding_finite_leaves.miz#L271-L563) | Start with the empty graph on the empty image. ModelListingStep (232) extends the exact prefix image by adjoining the next key. Obtain its output from 241 at this step. A repeated key needs no freshness premise. |
| [255–257](binding_finite_leaves.miz#L567-L757) | Separate failed stages inside the successor of the length. Zero succeeds and failure descends to a predecessor. BridgeInduction (180) excludes all failures. ModelListingEquality (235) uses set membership on both sides to identify the final image with K. Extract the listing from finiteness. |
| [261–263](binding_finite_leaves.miz#L783-L929) | Decode the key of each actual graph object. PlanGraphLookup (120) supplies the domain premise for every paired read. Both original graph conditions follow. |
| [264–266, 268](binding_finite_leaves.miz#L931) | For each row in E, totality supplies a row in F at the same key. BindingShiftLeafUnique (209) equates the outputs. PlanGraphEquality (125) turns row transfer into equality. Use the constructed map for existence. |

At K empty the empty map suffices. For a repeated key, a second write
has the same shift result by 209. The proof needs no injection of listing
positions into K. For example, at amount one the same Bound(0) is raised
at cutoff zero and retained at cutoff one. These illustrations follow
from the definitions. They are not separate runtime tests.

## Reproduction and custody

FOL-02/v1, ASSURE-06/v1, Formal
`94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`.
[Language authority and predicate-parentheses exception](binding.md#authority-and-scope)
at `22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 12–14 and 16.
The following SHA-256 digests identify the unchanged originals and the new comparison.

| Input | SHA-256 |
| --- | --- |
| binding.miz | `1f3cd80cab0b77a08ae9ac21ca41371d7a444fe282d21de14530331cf31ee895` |
| binding_lemmas.miz | `4ded4f1b4cdc007802f6b321bb76cb18653456108cfe841be9aba915c5f7998d` |
| New fragment L | `c94e1e0be673a5532ad416bb38025bf9354084bf0a8843ea422cd17b76b8c082` |
| Assembled entry 09 | `56caff6ac0fe72d6a367b4289d8e008de2da52a164b8caa771d7f6e326cb99b7` |
| Stdout 09 | `777ec27e3ff5e58a3f3f13e478c59368e98b9d23cdfeecdbaea07f308c7c6fee` |

The [fragment L](binding_finite_leaves.miz) requires same-entry dependencies.
In the unsigned evidence bundle, V is the [#231](https://github.com/aabaa/mizar-evo-formal/pull/231)
trial 57 entry `prior/231/package/src/fol/binding_results.miz`
(`a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7`).
U is the assignment trial 22 entry
`prior/22-stack/package/src/foundation/model_assignment_extension.miz`
(`39862c7413a7b0905bd05eaaf9954419593c6e361742701dfa279bf4d7c959df`).
The listing induction adapts U's assignment argument to key-dependent
leaf values. No assignment or environment theorem supplies a graph here.

Use V's Cargo.toml, Cargo.lock and empty src/lib.rs. Copy the complete
Formal modules fol/{syntax,binding} and foundation/{integers,collections}
from formal/ into src/ with paths and extensions preserved. For
`src/fol/binding_finite_leaves.miz` concatenate these one-based inclusive
line ranges in order, retaining line endings and adding one LF between
adjacent ranges. The common arithmetic and graph proofs occur once.

```text
L 1–6
V 8–2354, 3140–3192, 3257–3369, 3724–3728, 5712–6112
U 159–227, 700–1141, 1156–1855, 3063–3187, 3276–3281, 3526–3606
L 8–1170
```

The author ran `python3 ../evidence/run.py 09-domain` from the checkout
using prebuilt [comparison 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The exact argv, stripped environment, package, source spans, UTC times,
exit, streams and hashes are under `author/09-domain/`. With IMPORTED
set to argv[9] in invocation.json, the equivalent command from the package
directory was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

Trial 09 ran 2026-12-26 07:40:03.746737–07:40:09.031247 UTC.
Wall 5.284 s, CPU 5.270 s. Loaded, collected 269, Kernel schema 1,
zero registration views, exit 0, empty stderr. The archived probe uses
a fixture snapshot. Its output gives indexed source checks under the
comparison processor and its built-in foundation. No reusable proof
receipt, standalone fragment check or official-pin acceptance follows.

## Failures, controls and scope

The 11 distinct entries include five overlapping passes, four failed
development entries and two rejected controls. The diagnostics give no
failing line. These are the changes between each failure and its sole
correction.

| Trials | Observation |
| --- | --- |
| 01 → 02 | Key proof unproved. Specialize the guarded totality implication while folding its existential into the existing binding_can_shift predicate. Passed at 242 items. |
| 03 → 04 | Induction unproved. Project just the three position facts before using the chosen value in the successor step. Passed at 258. |
| 05 → 06 | Read and shape entry unproved. Instantiate the decoding implication at a variable key before substituting the pair. Passed at 264. |
| 07 | Graph equality passed at 267. |
| 08 → 09 | The final statement with an inline quantified key guard stopped at `subset.source.unsupported_or_inconsistent`. Use the same condition via BindingLeafDomainDef and BindingLeafKeyDef in the statement and matching assumption. Passed at 269. |
| 10 | Replacing the domain guard with finiteness alone permits K = {0}. A total row would require the empty set to be an ordered pair. |
| 11 | Comparing the second graph at amount zero fails for n = 1 and K containing just (0, Bound(0)). The required outputs are Bound(1) and Bound(0). |

Both controls collected 269 and exited 1 with `kernel.theorem.unproved`.
The counterexamples are mathematical explanations. The processor did
not generate them.

All [19 typed targets](binding_lemmas.miz) remain open. In particular,
[BindingShiftExistsUnique](binding_lemmas.miz#L29-L34) still needs a
suitable key set from arbitrary syntax, a complete rebuild witness and
the formation arguments at both depths. No close totality, full trace
induction, typed collector replay or alternate grammar case was used.
The earlier failures stand. No build, pilot execution, R generation,
P ⇒ R validation, product, upstream, pin, Kernel, TCB, axiom or HOLD
change. Independent parent audit is pending.
