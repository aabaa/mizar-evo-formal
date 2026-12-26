# Formation histories and node sets for Formal #39

**The linked comparison checked the one-row construction. The full
child-closed carrier theorem remains open.** This unsigned H slice of
[ASSURE-06](https://github.com/aabaa/mizar-evo-formal/issues/39) uses
the [#37 proof plan](../proof-plan.md) and the FOL-01/02 definitions.
[Trial 14](formation.miz) adds 23 proved comparison helpers, zero new
definitions and zero closures of original statements. All 19
[binding targets](binding_lemmas.miz) retain their original status.

## What was checked

The indices are zero-based in the single accepted entry 14-adjoin.
Rows 0–185 are dependencies. All claims below use the original graph,
pair, judgement and prior predicates.

| Rows | Result and limits |
| --- | --- |
| [186–187](formation.miz#L6) | A read of the argument graph determines its key in the formation domain. Take the index at that key from the earlier semantic construction of the least matching rows. Functionality identifies its stored argument with the actual read. FormationLocate therefore gives a strict prior term judgement for **every** read. Its premises are natural i and model_children, the exact sequence and per-slot conjuncts of [both list rules](syntax.miz#L284-L303), plus the read. |
| [188–191](formation.miz#L119) | Using the same code on both sides of binding_wrapped projects its payload. Pair injectivity identifies the symbol and argument graph of two list witnesses. FormationArgument applies 187 without equating the two length witnesses. |
| [192–195](formation.miz#L260) | FormationBinary uses both prior rows at the supplied premise sort and depth. Either operand of an independently decoded binary witness inherits a prior row, including coincident operands. FormationUnary preserves the supplied formula depth, unchanged for negation and the actual successor for either binder. These results compare witnesses **within** a family. |
| [196–200](formation.miz#L427) | Complete the six missing distances in the singleton tag chain. Free differs from Iff, All and Ex, Bound from All and Ex, and App from Ex. Together with the earlier shorter distances, each of the three term heads excludes all ten formula heads. |
| [201–204](formation.miz#L992) | Project constructor heads and exclude App at a variable. FormationContext takes the two scoped variable alternatives or a nonvariable head. At a free code, the nonvariable heads are impossible. BindingVariableOrigin then recovers the ID in G. The head disjunction must still be derived from the typed rule. |
| [205–207](formation.miz#L1321) | Project the sort and depth/node payload of a judgement. Equality to the new code is equivalent to equality of all three coordinates. FormationImageStep uses #271's ModelListingStep to extend a supplied exact image of **codes**. |
| [208](formation.miz#L1479) | FormationNodeStep constructs the next set of **nodes** directly from a row of the original sequence and a successor cut. It takes arbitrary X. No image of codes, prefix graph, closed carrier or FV hypothesis is required. |

Specifically, let D be a sequence of length L, i in L, with judgement
(s,d,t) at i. These are exactly the three conjuncts of model_listing_row.
Let k be the successor of i. Write P(j,r,e,u) for fol_prior(D,j,r,e,u)
in this explanation. Row 208 supplies Y = X ∪ {t}, proves t ∈ Y and checks

    P(k,r,e,u)  iff  P(i,r,e,u) or (r = s and e = d and u = t).

The reverse direction reuses the old index or takes i. In the forward
direction an index in k lies in i or equals i. At i the graph is
functional, and 206 decodes the resulting equality. Two further clauses
check the corresponding node update with the old witnesses exposed.

* Given a new judgement and the implication from that same old judgement
  to u ∈ X, conclude u ∈ Y.
* Given u ∈ Y and witnesses r,e that work if u ∈ X, obtain a judgement
  before k at (r,e,u) or at (s,d,u).

These pointwise implications are part of the conclusion. Applying them
inductively to build an exact image at every cut remains a separate step.

## Construction for an arbitrary history, informal

Take the actual D and final index from [well-formedness](syntax.miz#L317-L351).
Use its successor length L. Start with X₀ empty and, for each i in L,
adjoin just the node t of the judgement at i. [FolStepDef](syntax.miz#L317)
supplies a natural depth and one of the two sorts. Functionality and 206
make the projection independent of the witness. Inductively Xᵢ consists
exactly of those u for which some r,e satisfy P(i,r,e,u). The base follows
from no index lying in zero. For coverage use the first pointwise clause
of 208. For provenance choose old witnesses when u ∈ Xᵢ and arbitrary
sets for r,e otherwise, then use the second clause. This construction
retains unrelated rows and permits repeated nodes.

For any [child](binding.miz#L24-L35) of a newly adjoined node, compare the
formation and edge witnesses. Term/formula separation, variable exclusion
and the earlier BindingHeadExclusion for the six formula families rule
out different families. Variables and False have no child. For App and
Atom, i is natural by PlanNaturalMember applied to L. Use 191 at the
edge's actual slot. For Eq use 193 at sort zero, and for And, Or, Imp
and Iff use it at sort one. For Not, All and Ex use 195 at the premise
depth. In every case the child lies in Xᵢ by strict precedence. Members
of Xᵢ retain their old children. At a free code, 204 gives membership of
the ID in G. Finally the last row puts the designated root in X_L.

**Unproved connections.** The linked entry does not eliminate the
signature-dependent derivation into these cases, combine the existential
branches of fol_child with the comparisons, or prove the induction
constructing X_L with binding_closed and the context invariant.
Consequently it cannot yet supply X_L to
[#271](https://github.com/aabaa/mizar-evo-formal/pull/271)'s
BindingOccurrenceClosed. No carrier-to-FV or freshness inference was
tested. The [comparison collector](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L3582-L3602)
requires a trivial guard on proof lets. The [structure rule](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-kernel/src/checker.rs#L5970-L6001)
does not specialize below binders. This is a static limitation on direct
typed proof blocks. No typed failure was replayed.

The formal statement still needed is that every fol_wf_node(S,G,d,s,t)
admits a set X containing t such that all its fol_child successors stay
in X and every b with fol_free(b) in X belongs to G. No assumption of
reachability of all stored rows is appropriate. In the zero-edge case
the final node itself can be free. With a nullary application the list
rule provides no slot, so it introduces no child obligation.

## Outcomes and invalid cases

Nine overlapping successes (04–07, 09–11, 13–14), eight development
failures and four rejected controls. Only 14 counts. The probe reports
no failing step. The changes below describe inputs, without attributing
a diagnostic to a particular proof line.

* 01 loaded and stopped at subset.source.unsupported_or_inconsistent.
  It repeated a quantified premise in an assumption. 02 and 03 collected
  124 and failed with kernel.theorem.unproved. The combined two-read
  and direct slot branch stopped. 04 started from selected earlier
  indices instead. 05–07 extended it to independently named children.
* 08 collected 194 and failed in the Kernel. 09 split head exclusion
  into three smaller families. 10 added context recovery, 11 the code
  image. 12 collected 209 and failed in the Kernel. 13 separated the
  position dichotomy before combining the two implications. 14 includes
  that cut argument inside the node construction.
* 15 collected 210 and failed in the Kernel on an extension extracting
  the two existential alternatives from fol_child after excluding the
  unary cases. No retry. 16 and 17 collected 213 and failed in the Kernel
  on a separate extension with empty images and pointwise closure and
  free-code steps. 17 grouped the implication premises. That branch
  stopped. No new row in these extensions receives credit.
* 18–21 each collected 209 and exited 1 with kernel.theorem.unproved.
  These counterexamples are informal checks on the mutations.

| Control | Why the altered statement fails |
| --- | --- |
| 18, read at i instead of selected j | At i = 1 a unary application can have its only argument at j = 0. The application differs from that term. |
| 19, repeat the left prior | Store only p before i and choose the right child q ≠ p of Eq(p,q). No earlier judgement for q is required by the mutation. |
| 20, accept the free head without scope | Free(0) has the free tag even for empty G. |
| 21, adjoin the judgement | Take empty X and a one-row sequence storing (0,0,∅). The nonempty pair code differs from the empty node. Row 208 requires only a stored judgement. |

## Reproduction and custody

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`.
[Language authority](README.md#authority-and-authoring-language) at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.5, A.9–10, A.12–14,
Chapters 5, 9, 10, 12–14 and 16, with the
[binding authoring caveat](binding.md#authority-and-scope).
Comparison [#254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
used the existing imported probe, rustc 1.99.1 per its build record.
The fixture snapshot, processor and built-in basis are shared dependencies.

| Source | SHA-256 |
| --- | --- |
| A, #271 cf202f2fc0fb26d7f45e7f852b044a7af22e573e, 11-path binding_supply.miz | `a55b26fc11e2fcd1d17151571f3050486027150782a35ca6bd16eab3215a071a` |
| V, #231 57-fresh-image binding_results.miz | `a119810e5501a5ad51f6a68ba0fefb55414a3e76a0138101b820d94c8a2e78f7` |
| I, #239 19-path binding_results.miz | `47f0b728092574cff85e42e96bf2d50f86ba3ee000429a09a16cf1fa86d7380f` |
| J, 23-occurrences model_environments.miz | `6941c573d87510a6626186bc9e116de35feb9e50cce33beffa44e179c5a47130` |
| New [fragment](formation.miz) | `d18da24d9e7b1501bfc1773452a2755b1ac633ff214de2d5354ef8419dfe94b7` |
| Assembled entry 14 | `6cc3a7ad1dd0813716cf2dbfce0495725af02c06f4aa29082eb78649d226044b` |
| Prebuilt imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Stdout 14 | `37ae09323869c8281a82834c42fef379d87d48a8d0959a8c355d72b847411e59` |

Use A's Cargo.toml, Cargo.lock and empty src/lib.rs. Copy the whole
Formal fol/{syntax,binding} and foundation/{integers,collections} modules
from formal/ to src/ with their .miz extensions. Assemble src/fol/formation.miz
from the following inclusive one-based lines, retaining line endings and
adding one LF between every two ranges. Private dependencies require
the same entry.

```text
A 1–18
V 17–81
J 82–242, 392–396, 661–1056
I 6334–6338, 6346–6380, 6980–6987, 10874–11004
I 8857–10553, 11343–11368, 11605–12252, 12260–12265
V 3257–3369, 7470–7486, 7581–7660
A 973–1123
formation.miz 1–1659
```

The author ran `python3 ../evidence/research/run.py 14-adjoin`.
From the saved package its comparator invocation was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.local/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s \
  /home/nakasho/dot-mizar-typed-loci-quote.6gM3iXvG/evidence/target/debug/imported \
  fol.formation indexed </dev/null
```

Trial 14 ran 2026-12-26 16:43:08.168978–16:43:12.289521 UTC,
4.120 s wall, 4.115 s CPU. Loaded and collected 209, Kernel schema 1,
zero registration views, empty stderr, exit 0. The separate research
archive includes the prior inputs, probe and lock records, exact packages,
range maps, per-run drivers, argv, environment, UTC, exits, streams,
attempts.tsv and theorems.tsv. Author integrity checks use verify.py.
No historical package was rerun. No standalone or pin check,
build, pilot execution, R generation, P ⇒ R validation, reusable proof
artifact, upstream change or change to pins, Kernel, TCB, axioms,
product, qualification or HOLD. Independent root audit and Draft disposition
remain pending.
