# Two-row formation histories for #39 H

**The linked comparison checked four new helpers.** At any natural depth
they construct histories for Not(False), All(False) and Ex(False). Each
history has a strict formula prior and an actual [child edge](binding.miz#L24-L35).
The original typed formation and well-formedness obligations stay open.
Unsigned author evidence for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
[ASSURE-06](../assure06.md) and the [#37 proof plan](../proof-plan.md#foundation-and-fol).
Independent root audit is pending.

## Construction and scope

Use the original [judgement](syntax.miz#L165-L170) and [prior](syntax.miz#L277-L282).
Write J(s,d,t) for the judgement code. The proof starts with the singleton
graph storing J(s,d,t) at zero. It appends a pair at one with value y.
The new length is the constructed successor of one. No graph, length,
earlier read or child edge is supplied to either constructor result.

| Index in 09-binders | Mechanically checked result |
| --- | --- |
| [225 FormationFirstPrior](formation_history.miz#L6) | For arbitrary sets s,d,t,y, the explicit graph is a sequence of that successor length. It has both reads and the strict prior at cut one, witnessed by zero. This storage law imposes no validity condition on y. |
| [226 FormationUnitCut](formation_history.miz#L107) | In any sequence with zero in its domain storing J(s,d,t) there, the prior at cut one for (r,e,u) holds exactly when all three coordinates agree. Singleton membership forces the index, graph functionality identifies the code and #276's FormationSingleton (206) decodes it. |
| [227 FormationNegatedFalse](formation_history.miz#L188) | For natural d, the first row stores J(1,d,False) and the second J(1,d,Not(False)). The proof supplies False as the operand in the existential of the negation clause and proves the edge. |
| [228 FormationQuantifiedFalse](formation_history.miz#L234) | For natural d and q equal to All(False) or Ex(False), construct e as the successor of d. The rows store J(1,e,False) then J(1,d,q). The proof gives the child edge, the strict prior at e and both witnesses of the binder clause. |

The last two proofs apply 225. Their existential clauses match
[lines 306–307 and 312–313](syntax.miz#L306-L313) of FolFormulaStepDef.
The False alternative is an equality. No signature lookup or free ID is
needed for these alternatives. Informally, zero and one exhaust this
successor length, so the two rows give the required cases. Applying 226
to the binder history rules out a body prior at the parent depth since a
natural differs from its successor. The single theorem collecting all
cuts did not check.

**Boundary.** No application of the typed FolTermStepDef, FolFormulaStepDef,
FolStepDef, FolDerivationDef, FolWfTermDef, FolWfFormulaDef or
[FolWfNodeDef](binding.miz#L8-L14) is certified by these proofs. The
[signature, context and depth guards](syntax.miz#L284-L351) remain in
force. No changed definition, new axiom, closure of an original statement
or credit for the 19 binding targets. No general formation induction,
child-closed carrier, FV theorem or semantic table result follows.

The supplied [#276](https://github.com/aabaa/mizar-evo-formal/pull/276)
report (head `7a184be7`) covers 23 helpers through FormationNodeStep
on an existing history. Its carrier induction and existential alternative
failures remain stopped. The supplied
[#265](https://github.com/aabaa/mizar-evo-formal/pull/265) report
(head `23da69bd`) covers 20 semantic helpers including ModelGeneratedPrior.
Here the rows contain syntax judgements. No B all-environment/TG,
R typed graph or speculative typed probe was retried.

## Inputs and reproduction

Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. FOL-01/02 v1, unchanged
[language authority](README.md#authority-and-authoring-language)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.5, A.9–10, A.12–14,
Chapters 5, 9, 10, 12–14 and 16, with the
[predicate-parentheses caveat](binding.md#authority-and-scope).
Fixed comparison [#254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
uses the supplied imported probe and its built-in basis. No rebuild or pin check.

Start with the exact archived #276 `author/14-adjoin/package`, including
its manifest, lock, empty lib.rs and full fol.syntax, fol.binding,
foundation.integers and foundation.collections. Keep all 166035 bytes
of src/fol/formation.miz and its 18 source spans. Append the following
ranges in order with one additional LF before each, retaining final LFs.
Lines are inclusive. Only the last range is new work.

| Source | Lines | Assembled lines |
| --- | --- | --- |
| #276 entry | 1–5238 | 1–5238 |
| [src_seq1](../source/syntax.miz#L263-L267) | 263–267 | 5240–5244 |
| [Singleton graph](../source/parsing.miz#L46-L223) | 46–223 | 5246–5423 |
| [Successor and push](../source/parsing.miz#L314-L733) | 314–733 | 5425–5844 |
| [New fragment](formation_history.miz) | 1–286 | 5846–6131 |

The indexed rows 0–208 match the archived listing. Rows 209–224 reuse
13 set definitions and three proofs in the same entry. The four proofs
are local to this assembled entry in the linked check. No standalone
check or reusable proof artifact.

| Input or output | SHA-256 |
| --- | --- |
| #276 entry | `6cc3a7ad1dd0813716cf2dbfce0495725af02c06f4aa29082eb78649d226044b` |
| #276 spans | `3e1c30574ceac90ece9d2da4047ebe46dfb33102561eb0a73f966def8378343e` |
| Fixed imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| New fragment | `f1c16b9ac4bef274499381ca4babd122decb08028357aabe2cf9e08ad95af643` |
| 09 entry | `5a0fd17e91970e5a4cde2eeb0668304260fcbdab7a496547a3e857ecedcfb3d4` |
| 09 spans | `ac1e29701a06f4e12653882c39fb06658fb6280edf3e0cdca21e7d26523b3e9f` |
| 09 stdout | `52a4bb9991326c21c947a9879d9ae6786c98f29f3795d8045ccb463366ff823b` |

Author command `python3 ../evidence/run.py 09-binders`. From the saved
package the probe invocation was

```sh
env -i HOME=/home/nakasho PATH=/home/nakasho/.cargo/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s \
  /home/nakasho/dot-f39-h-formation-closure.c0Ix8xMT/fixed/imported fol.formation indexed </dev/null
```

2026-12-26 20:29:21.177809–20:29:25.096114 UTC, 3.918 s wall,
3.802059 s user and 0.113790 s system. Loaded fol.formation, collected
229, Kernel schema 1, zero registration views, all 229 indexed items,
empty stderr, exit 0. Only 09 counts.

## Attempts and invalid inputs

The archive in `../evidence` preserves each package, candidate, spans,
driver, identities before and after, invocation, UTC, exit and streams.
`python3 ../evidence/verify.py` checked all 15 distinct entries without
calling the comparator and produced attempts.tsv and theorems.tsv.
No old input was run alone. Apart from 01, failures below returned
exit 1 with `kernel.theorem.unproved`. The probe gives no failing step.

| Cases | Observation |
| --- | --- |
| 01 | Exit 1 before loading, OS error 2. The prior PATH lacked Cargo here. Subsequent inputs used the Cargo directory shown above. |
| 02–03 | 02 collected 227 and failed. 03 checked 227 with explicit singleton membership and a direct proof of the retained row. |
| 04–05 | Negation with existential graph projection failed at 228. 05 used the explicit graph throughout 225 and its application, and checked 228. |
| 06–07 | Three rows for a term, formula and parent with wrong-depth exclusion failed at 229. The direct push repair also failed. Stopped. |
| 08 | Free-variable equality with a shared term prior and a binary edge failed at 229. Stopped. |
| 09 | Both binder choices checked with negation and the two storage laws. |
| 10–11 | Combining position coverage, no prior at zero and the exact cut at one failed at 230, including after separating the facts. Stopped. |

Controls 12–15 each changed a single statement line of 09 and kept
the proof text. Each collected 229 and failed in the Kernel. The
following reasons are informal.

* **12** moves the prior to cut zero in 225. There is no earlier index.
* **13** drops depth equality on the right of 226. A singleton storing
  depth zero cannot also provide the same sort and node at depth one.
* **14** requests a term prior for the negation operand. The only
  earlier judgement has formula sort.
* **15** stores False at d while still requiring the binder prior at
  its successor. Functionality at zero and judgement injectivity rule it out.

No execution of a semantic or pilot Algorithm, qualification, R generation,
P ⇒ R validation or Stage 2. No change to the Formal pin, Kernel, TCB,
axioms or HOLD.
