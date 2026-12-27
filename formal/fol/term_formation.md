# A two-row unary application for #39 H

**Three new helpers passed the linked comparison.** They construct a
history for a unary function applied to a scoped bound variable and
identify the unique argument slot and value satisfying the strict prior.
The original typed derivation and well-formedness goals remain open.
Unsigned author evidence for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
[ASSURE-06](../assure06.md) and the [#37 proof plan](../proof-plan.md).
Independent audit is pending.

## What the proofs establish

Use the original [syntax and judgement codes](syntax.miz#L90-L170),
[sequence and graph laws](syntax.miz#L206-L248) and
[prior and term rule](syntax.miz#L277-L294). For natural depth d,
k ∈ d and natural serial s, write x = Bound(k), h = FunctionSymbol(s)
and A = {(0,x)}. The function set is {h} and the arity table is
{(h,1)}. All pairs here denote fol_pair. The constructed D has length
the successor of one.

| Index | Value in D | Rule witness |
| --- | --- | --- |
| 0 | Judgement(0,d,x) | k is natural by PlanNaturalMember and lies below d. |
| 1 | Judgement(0,d,App(h,A)) | h, A and arity one. At slot zero take x, with its term judgement at index zero strictly before one. |

* [227 FormationApplicationRows](term_formation.miz#L6-L81) works for
  arbitrary set codes d,x,h. It constructs D by pushing the second code
  onto the singleton containing the first row. It proves succession,
  sequence, both reads, the strict prior and model_children. The latter
  uses the existing ModelChildrenDef and ModelChildDef (assembled lines
  552–556 and 325–329). It requires a sequence and an earlier term of the
  same depth at **every** argument position.
* [228 FormationBoundApplication](term_formation.miz#L85-L157) specializes
  227 and exhibits D and its length. It proves the actual bound and
  application alternatives of FolTermStepDef with the two function
  fields instantiated as above, including symbol membership, arity
  lookup and the expanded per-slot existential. No graph, length,
  read, step or prior is assumed.
* [229 FormationApplicationSlot](term_formation.miz#L161-L244) supplies
  h,A,1,0 in the [list alternative of FolChildDef](binding.miz#L24-L35).
  For arbitrary d,x,h and this same explicit construction it proves
  the following equivalence for all i,u.

      fol_value(A,i,u) and fol_prior(D,1,0,d,u)  iff  i = 0 and u = x

  Thus the argument read and strict prior have a unique joint witness.
  This result concerns the specified A. The direct conclusion fol_child
  did not check. Neither uniqueness of D among histories nor uniqueness
  of the whole constructor witness triple was mechanically established.

**Informal connection to the original.** Take the above function fields
with empty predicate fields and empty context. The function domain is
enumerated by the one-element sequence of h. Its only arity pair has
first coordinate h and natural second coordinate one. The empty fields
and context have empty enumerations. The two indices exhaust the successor
of one. Both stored judgements have natural depth d and term sort, so
the two alternatives above supply the step cases. The final read selects
the application. The list witness implies the child edge by disjunction
introduction. This reasoning still needs formal checks of the
[signature and context](syntax.miz#L239-L275), typed selectors,
FolTermStepDef, [FolStepDef through FolWfTermDef](syntax.miz#L317-L342)
and FolChildDef. All original statements and all 19 binding targets
retain their status. No change to definitions, guards or axioms.

[PR #276](https://github.com/aabaa/mizar-evo-formal/pull/276) recovers
a prior from an existing argument premise. Here 227 constructs that
premise. [PR #311](https://github.com/aabaa/mizar-evo-formal/pull/311)
supplies the first two storage laws. Its other constructor proofs are
outside the prefix. [PR #265](https://github.com/aabaa/mizar-evo-formal/pull/265)
concerns semantic tables. D stores syntax judgements only.

## Source and comparison

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. FOL-01/02 v1,
[language authority](README.md#authority-and-authoring-language)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, A.5, A.9–10, A.12–14,
Chapters 5, 9, 10, 12–14 and 16, with the
[predicate-parentheses caveat](binding.md#authority-and-scope).
Only the supplied [comparison #254](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
imported probe and its built-in basis were used. No pin check or rebuild.

Case 10-slot uses the package from the supplied #311 evidence/09-binders,
including Cargo.toml, Cargo.lock, empty src/lib.rs and the complete
fol.syntax, fol.binding, foundation.integers and foundation.collections
modules. In src/fol/formation.miz keep lines 1–6029 (193697 bytes).
Append one LF and the [whole fragment](term_formation.miz), preserving
final LFs. The first 5238 lines are #276 case 14-adjoin, followed by
formal/source/syntax.miz 263–267, formal/source/parsing.miz 46–223
and 314–733, then #311 formation_history.miz 1–184. One additional LF
separates each range. All lines are inclusive.

| Input or output | SHA-256 |
| --- | --- |
| #276 entry | `6cc3a7ad1dd0813716cf2dbfce0495725af02c06f4aa29082eb78649d226044b` |
| #311 entry | `5a0fd17e91970e5a4cde2eeb0668304260fcbdab7a496547a3e857ecedcfb3d4` |
| Retained prefix | `f3206e12750b1f3689e5eb80a01a9b337e497cdcee776d337e4558092164d139` |
| Fixed imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Fragment | `9d88170ab8f906e4846840d2f0a51860701981a81969b8323d42c41eb5c9f547` |
| Entry | `9dc0c123716e7d9bb2a50c522af629ff46937a34545948acdbc5553e0b8eac59` |
| Spans | `d3720cd68a9b4ec1cf5a4afea66470e3772e4f88aff00ac842c5a4ba4932b1a4` |
| Stdout | `b2205e942d6e900080ecec92164c60a16f37a81fc191ee2cb7d8f0e85910f8f3` |

Author command `python3 ../evidence/h-term-formation/run.py 10-slot`.
The recorded invocation from the case package was (local paths are represented by placeholders; exact argv is preserved in the author evidence)

```sh
env -i HOME=<HOME> PATH=<HOME>/.cargo/bin:/usr/bin:/bin \
  LC_ALL=C TZ=UTC CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /usr/bin/taskset --cpu-list 5 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s \
  <FIXED_COMPARATOR> fol.formation indexed </dev/null
```

2026-12-27 00:05:40.595471–00:05:44.688517 UTC, 4.093 s wall,
3.991294 s user and 0.114929 s system. Exit 0, empty stderr, Kernel
schema 1, zero registration views, 230 indexed items. Entries 0–226
match the archived listing. Proofs 227–229 are local to this linked
entry. No standalone check or reusable proof artifact.

## Attempts and controls

The archive in `../evidence/h-term-formation` contains per-case inputs,
source spans, invocations, UTC, exits, streams, comparator and SHA-256
manifest. `python3 ../evidence/h-term-formation/verify.py` checked 18
distinct entries and generated attempts.tsv and theorems.tsv without
invoking the probe. No prior case was run alone. Only 10 counts.
Intake means `subset.source.unsupported_or_inconsistent` after loading.
Unproved means `kernel.theorem.unproved`. Both returned exit 1 without
localizing a proof line.

| Cases | Observation |
| --- | --- |
| 01, 08, 10 | Overlapping passes with 228, 229 and 230 items respectively. |
| 02–03 | Original sample fields, first with literal membership and then direct citations. Both stopped at intake. |
| 04–05 | Combined exact prior cut unproved at 229. Pointwise version stopped at intake. |
| 06–07 | Singleton arity graph with exact lookup unproved at 229, including with explicit pair codes. |
| 09 | Direct child predicate unproved at 230. Case 10 proves its list alternative and the slot equivalence. |
| 11–12 | Constructor witness equivalence stopped at intake. Explicit existence and decoding unproved at 230. |
| 13–14 | History uniqueness with independent lengths and then a common length stopped at intake. |

Cases 11–14 retained #311 only through line 104. Controls 15–18 each
changed one statement line of 10, leaving the proofs intact. All four
collected 230 and were unproved. The counterexamples are informal.

* **15** moves the argument premise to cut zero. No earlier row exists.
* **16** requires b ∈ k. Take d = 1 and k = 0.
* **17** changes the declared arity to zero. The argument graph still
  has a row at zero, impossible for a sequence of length zero.
* **18** drops i = 0 from the equivalence. Take i = 1 and u = x.

No original acceptance, semantic or pilot execution, R generation,
P ⇒ R validation, qualification or #188 work. The pin, Kernel, TCB,
product, acceptance criteria and HOLD remain unchanged.
