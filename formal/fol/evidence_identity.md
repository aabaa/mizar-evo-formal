# Two rows for implication introduction

Formal [#39](https://github.com/aabaa/mizar-evo-formal/issues/39), order 214,
ASSURE-06/v1, FOL-04/v1. Unsigned local author comparison on
`94a252c69d40df8a67623819ed0169b890e5fdd4`. The [proof fragment](evidence_identity.miz)
constructs the following history for **every set code** p. It has no
premise requiring a graph, row, rule, semantic value or open theorem.

| Index | Judgment J | Rule and payload K |
| --- | --- | --- |
| 0 | {p} ⊢ p | Hyp, 0 |
| 1 | ∅ ⊢ Imp(p,p) | ImpI, pair(0,p) |

**Five new local theorems checked in one comparison entry. All nine
original evidence targets remain OPEN.** This is a finite instance of the
[earlier-row proof plan](../proof-plan-evidence.md#replay-and-ordered-rup).
The interpretation and formation obligations of that plan remain.

## What was proved

The indices below are zero-based in the final indexed output, case
`14-present`. They differ from the two mathematical row indices.

* **95, EvidenceIdentityContexts** uses a singleton listing and an empty
  sequence to prove both `fol_finite` facts. It proves membership and the
  full [EvAddAssumptionDef](evidence.miz#L121-L126), including set members
  and the biconditional for every q. The discharged context is exactly ∅.
* **96, EvidenceIdentityHistory** constructs J and K together. In the
  assembled entry, `binding_two(D,r,s)` (638–644) asserts successor from
  i = {0} to n = i ∪ {i}, `fol_sequence(D,n)`, D[0] = r and D[i] = s
  using `fol_value`. [FolGraphDef](syntax.miz#L213-L244) enforces exact
  domain, totality and functionality. Each graph starts at
  `binding_unary(r)` and adjoins its second pair by `pilot_push`.
  `BindingTwoRows` is proved in this entry at 82. Both graphs therefore
  have length two. The parent read uses the completed J. The proof gives
  0 ∈ {0} and the actual sequent at 0 to [EvAtDef](evidence.miz#L104-L119).
  The [two selected arms](evidence.miz#L160-L170) use the stored s and t.
  Line 161 specializes A to {p}. Lines 169–170 specialize s to t, i to
  {0}, A to ∅ and the conclusion to `fol_imp(p,p)`. The existential
  witnesses are j = 0, q = p, r = p, C = {p}. No weakening step occurs.
* **97, EvidenceIdentityValues** builds separate one-row semantic prefixes
  E = [judgement(1,0,p)] and H = [V]. For any sets p,V,g it proves
  sequence shape and the two implications from presence and absence of
  (g,0) in V to the corresponding earlier value 1 and 0. Both use
  [FolTableValueDef and FolSemanticPriorDef](semantics.miz#L96-L111)
  with j = 0, i = {0}, formula sort 1, depth 0 and empty stack.
* **98, EvidenceFalseImplication** and **99, EvidencePresentImplication**
  prove the selected [binary implication truth clause](semantics.miz#L146-L152)
  with both prior reads at that same environment. For p = `fol_false`,
  V = ∅, the witnesses are p,p,0,0. For arbitrary p and
  V = {(g,0)}, they are p,p,1,1. These are concrete table calculations.
  A singleton chosen for g need not be the extension of p in any model.

The spelling of [Imp](syntax.miz#L141-L144), [falsum and judgement](syntax.miz#L161-L168),
[tags](evidence.miz#L8-L30), sequents and steps comes from the base.
The saved text comparison `correspondence.json` matches the two rule arms
to fragment lines 55 and 59–62 and the semantic witnesses to 191–196 and
232–239. It substitutes whole identifiers simultaneously, renames the
binary operands to q,r, selects the implication disjunct and ignores
whitespace and the surrounding disjunction punctuation. This comparison
checks source correspondence only. The indexed proofs supply the derivations.

## Exact comparison input

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. See [Chapter 16 §§16.1–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md)
and the [pending predicate-parentheses convention](evidence.md#authority-and-limits).
All 18 runs used the installed offline comparison tool for
`8e2656332727cea9d1db689732bab06e8b6cd202`, SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
No pin run, build, installation, definition change, axiom or TCB change.

The checked unit is a **scratch assembly**. The fragment alone needs the
following dependencies. Use the retained package in
`../evidence/science/author/14-present/package` relative to the repository.
It contains a 2026 manifest, lockfile, empty Rust library file, the complete
unchanged [syntax module](syntax.miz) as `src/fol/syntax.miz` and the
assembled `src/fol/evidence_identity.miz`. Its only public import is
`.syntax`. The graph proofs and the selected definitions are local.
No full linked check of the original evidence or semantics modules occurred.

Join these inclusive LF-terminated ranges in order with one extra LF
between consecutive ranges. The graph source B is the read-only
`11-empty-map/package/src/fol/binding_subst_leaves.miz` from the prior
substitution evidence, SHA-256
`b0df2c58b317bc55ea811fe5be6fcc9a84ec22ce8996513dd14e4b9631ff7ec2`.
Only graph support was needed after the direct construction stopped.
No old experiment ran. The assembled package retains every selected byte.

| Source | Source lines | Entry lines |
| --- | --- | --- |
| Fragment | 1–3 | 1–3 |
| B | 41–45, 47–529 | 5–9, 11–493 |
| B | 537–650, 768–794, 852–910 | 495–608, 610–636, 638–696 |
| evidence.miz | 8–30, 104–126 | 698–720, 722–744 |
| semantics.miz | 96–111 | 746–761 |
| Fragment | 5–268 | 763–1026 |

| Final material | SHA-256 |
| --- | --- |
| Fragment | `4606e56102557226ad64998b53036e223e1e73e67e66875a97bea56a83ccb603` |
| Entry basis, first 26178 bytes | `8816256cc4fd7392beba9d078247d9049139a82d3cea0955da3fcad9017bf851` |
| Complete entry | `276ae38bc8a06ef75720cc593b82ea135ce6d062fa6ded99e678c1de9c1cb105` |
| syntax.miz | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| Indexed stdout | `9d1252b481f19299620c20e07a90b045e1eb5a48c3aa31a41a8650c04bad5507` |

The driver resolved `../fixed/imported` from the repository and ran the
following command in each fresh package with offline Cargo, CPU 7 and
one worker. Full argv, environment and timings are in each invocation record.

```sh
taskset -c 7 prlimit --cpu=60:60 -- timeout --signal=KILL 60s /home/nakasho/dot-f39-p-proof-row.uBcTb7oT/fixed/imported fol.evidence_identity indexed </dev/null
```

Final exit 0, empty stderr, `collected 100`, `kernel 1 Hash(...)`,
`registration views 0` and indexed proof steps for 95–99. The eight
earlier local proof bodies also have steps. No displayed citation in
these thirteen proofs uses the three imported theorem rows 57–59.
The archive under `../evidence/science` includes `attempts.tsv`,
`theorems.tsv`, control diffs and per-case source, spans, hashes,
driver, invocation, stdout and stderr. `python3 ../evidence/science/verify.py`
checked all 18 distinct entries against their records and source bytes.
The first text audit started the final range one line late. Including
the quantifier at 232 corrected the audit without changing proof inputs.

## Failures, controls and STOP

Each failure exited 1. Intake means `subset.source.unsupported_or_inconsistent`
before collection. Unproved means `kernel.theorem.unproved` after collection.
Neither diagnostic identifies a failing proof step or establishes a counterexample.

| Cases | Observation |
| --- | --- |
| 01 | Direct context and listing attempt unproved at 90 items. |
| 02–03, 04–05 | Direct `src_seq1` two-row attempt and separate one-row prefix each stopped at intake twice. Both branches stopped. |
| 06–07 | Existing graph basis with new contexts and then J checked at 96 and 97. |
| 08–10 | Nested J under K unproved at 98. Joint witnesses checked at 97, then both semantic reads at 98. |
| 11–12 | General existential truth witness unproved at 99. Explicit polarity disjunction stopped at intake. General branch stopped. |
| 13–14 | Separate concrete table instances checked at 99 then 100. |
| 15 | Set the current index in `ev_at` to 0 while still citing 0. |
| 16 | Swap the implication payload to (p,0) while keeping the parent and discharge witnesses. |
| 17 | Supply ∅ as C instead of {p} in the existential proof. |
| 18 | Claim different values 0 and 1 for the two reads of falsum from the empty table. |

All four controls collected 100 and ended unproved with the same basis
as 14. These are failures of mutated mathematical proofs. No evidence
checker was executed.

**STOP at the expanded local clauses.** The typed `ev_rule` and
`fol_truth_clause` predicates were deliberately outside intake. There is
no new verdict on their typed binders. No signature, context, well-formed
theory or formula, semantic table validity, derivation or common model
has been established. In particular the prefixes do not qualify
[ev_trace or ev_derives](evidence.miz#L223-L241). No proof acceptance,
general replay soundness, RUP/SAT intake, pilot execution, R generation
or P ⇒ R validation follows.

All [nine original targets](evidence_lemmas.miz) remain **OPEN** —
`EvidenceReplaySound`, `EvidenceRefutationSound`,
`EvidenceSequentSubstitution`, `EvidenceUniversalEigenvariable`,
`EvidenceExistentialEigenvariable`, `EvidenceEqualityReplacement`,
`RupOrderedSound`, `RupTransitionPreservesModels` and `RupRefutationSound`.
No original #39 obligation closes.
