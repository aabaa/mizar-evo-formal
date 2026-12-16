# Evidence proof dependencies and modular refinement

This is the ASSURE-05/v1 response to
[comment 7283179783](https://github.com/aabaa/mizar-evo-formal/issues/37#issuecomment-7283179783),
against the corrected ASSURE-03 interfaces in baseline
`3acc2c5348dce47afe742d61682dc1a2a3c82fbb`. All reasoning is an **informal
sketch**. See [proof and execution status](../README.md#proofs-and-evidence). The [single target inventory](proof-plan-inventory.md)
includes all nine FOL-04 and six ASSURE-03 targets without copying their
statements. The [main plan](proof-plan.md) retains registration closure as
the first proof slice and existing dispatch dependencies.

The independent [evidence calculus](fol/evidence.miz), [RUP](fol/rup.miz) and
[FullTruthTableTseitin/v1](fol/encoding.miz) define the mathematics, rather
than production encodings or solver behavior. Authoring and execution
boundaries follow pinned [Chapter 16 §16.2][proofs] and
[Chapter 20 §§20.4, 20.7–9, 20.13][algorithms]. FOL semantics here is the
independent set-coded FOL-03 interface; a solver's UNSAT answer is no premise.

## Shared prerequisites

Reuse #39's exact finite graph domain/lookup/insert/delete, pair injectivity,
sum-tag disjointness, enumeration, finite natural arithmetic and induction.
Reuse the new `PlanSequencePrefix`, `PlanAppendExistsUnique` and
`PlanConcatExistsUnique` statements, rather than building evidence-specific
container libraries. Semantic replay additionally needs FOL formation
inversion, exact FV, capture-safe opening/closing and whole-sequent
simultaneous substitution, semantic value totality/uniqueness, assignment
pullback, quantifier clauses and identity equality. #40's finite growth method
is reusable for bounded monotone scans; it does not directly prove termination
of RUP replay with deletions, whose measure is the remaining finite step/hint
sequence.

Five [local theorem targets](fol/encoding_lemmas.miz) fill concrete gaps:
`PlanSatAdditionCorrespondence` and `PlanSatAppendCorrespondence` identify
existing witness relations with LIB-01; `PlanSatChildBeforeParent` supplies
the child/postorder edge; `PlanSatExclusionTruth` characterizes emitted clause
truth; `PlanSatTruthValuation` supplies one valuation agreeing with every
occurrence at the same model/assignment. No executable realization follows
from these statements.

## Replay and ordered RUP

Prove `EvidenceReplaySound` by finite earlier-row induction. The invariant
is: every processed J row is formed in its exact shared context and is a local
consequence of its **actual** premise set, with exactly its K rule and earlier
parents. A successful `ec_rule` check proves that local `ev_rule`; it does not
establish the parents. Replay checks **every** row and exact final A,p, not
only a reachable slice chosen by the caller. Implication introduction and
elimination must track discharge and union of premise sets. Universal and
existential eigenvariables are fresh in original bodies and all undischarged
assumptions (and in the existential conclusion). Substitution transforms
premises and conclusion together at one pulled-back assignment. Equality
replacement uses semantic identity and capture-safe substitution; it grants
no equality-schema bypass. Refutation then uses the **negated** exact goal.

For `RupOrderedSound`, fix a valuation v satisfying the current active map M
and suppose v falsifies candidate C. Initial T0 contains exactly complements
of C, hence every literal of T0 is true in v. At each nonfinal ordered hint,
require a live clause ID, no already-true literal and an exact singleton
residual. The unit literal must then be true in v; extending T preserves the
invariant and consistency. At the final hint, the exact residual is empty,
contradicting truth of its live clause. Intermediate empty or nonunit residuals,
missing/deleted hints and inconsistent trails refuse. The final U includes
the pre-hint and every post-hint assignment; no invented trail supplies credit.

`RupTransitionPreservesModels` follows: Add uses the preceding result and
exact insertion; Delete restricts the active map, so preserves every old model
in the forward direction only. The trace invariant for `ec_rup` at prefix i
relates the actual compact-record prefix to E[0..i), Z[0..i], exact active map
and high-water h, all clauses formed in V, all live IDs≤h. Add requires fresh
j>h and updates high to j; Delete removes exactly the named nonempty live
ID set and leaves high unchanged, so deleted IDs cannot be reused. The body
uses successor IDs, a valid subcase of the relation's possibly skipping IDs.
The initial m clauses have IDs 1..m from exact C0 order; equal clause values
at distinct indices keep distinct IDs. Earlier empty additions and any suffix
after final empty are disallowed. Trace induction plus the impossibility of
satisfying the empty final clause proves `RupRefutationSound` for the exact
initial C0 even if initial clauses were deleted later.

## Encoding structure before semantics

First prove finite occurrence-tree existence/uniqueness for a formed finite
quantifier-free F. Keys are (F index,path); path is a finite 0/1 sequence.
Parent closure excludes disconnected nodes and exact child closure excludes
missing/extra children. Repeated equal subformulas at different paths are
distinct occurrences. Derive child-before-parent, strict total postorder,
finite ordered enumeration W and its uniqueness using sequence arithmetic
and path-prefix/first-difference reasoning. The code has no standalone
subtree-work-extension relation yet; do not assume one from output shape.

Next establish atom and auxiliary bijections and exact ranges: atom IDs 1..a
cover distinct syntactic atomic formulas (including equality); auxiliaries
a+1..n cover **nonatom occurrences** in postorder. No auxiliary/atom collision
and no holes. For fixed atoms, these ranges and order determine aux,V.
Truth-row enumeration orders coordinates lexicographically. Every retained
bad row has one exact exclusion set; repeated literals collapse, complementary
literal pairs are omitted, and equal emitted clause sets at different row
indices remain different sequence entries. Prove each node block uniquely
ordered, boundary additions exact, and concatenation has no gaps or overlaps.
An F root contributes its unit **after its block**; recursive children do not
emit root units. Empty F gives empty C0,V; False gives a negative block unit
then a positive root unit. These shape/index facts establish
`SatEncodingDeterministic` independently of semantic truth.

## Same-assignment model construction

The [valuation draft](fol/encoding_lemmas.miz#L139-L206) constructs all
rows at once. Keep the model M and assignment g fixed. Select a pair
(id, bit) from V × {0,1} exactly when bit = 1 is equivalent to the
existence of a true occurrence using id. This bounded separation is the
open `Select` step. Every ID has exactly one bit, even before proving
agreement with individual occurrences. For empty V this selects no rows.

[The maps](fol/encoding.miz#L113-L137) place every used ID in V.
If two occurrences use the same ID, the disjoint ranges exclude a mixed
pair. Atom injectivity gives the same formula. Auxiliary injectivity
gives the same key, hence the same formula by lookup in O. Thus one
true occurrence suffices for every occurrence using the ID. For repeated
P in P ∧ P the two leaves share a bit. Repeated copies of ¬P receive
distinct auxiliary IDs but agree in truth. Giving one ID to P and ¬P
would invalidate the argument in a model satisfying P. A map that reuses
an atom ID for that auxiliary violates the range condition.

This construction still needs pair injectivity and exact graph lookup.
Postorder and the semantic Boolean equations remain necessary for the
encoding argument below. A truth valuation alone says nothing about
whether every root is true.

For each emitted exclusion clause, the actual coordinate row obeys the gate's
Boolean equation and hence differs from the enumerated bad row at some
coordinate. `PlanSatExclusionTruth` yields a true literal. It also covers
repeated coordinates/literals; an inconsistent coordinate row can yield a
tautology, whose omission adds no obligation. Duplicate non-tautological clause
values remain separately true at all IDs. False's bad row has z=1 and the
actual z=0 satisfies its negative unit. Every F-root unit is true when that
root is true in M,g. Exact block/root concatenation then makes every entry
of C0 true; the exact initial ID map produces the witnesses of
`SatEncodingModelExtension`.

For `SatInstancesPreserveTruth`, replay **each** D derivation under Delta at
that M,g, using `EvidenceReplaySound`; arbitrary named equality schemas get
no exemption. Compose with model extension to obtain `SatCountermodelToCnf`.
For `SatEvidenceSound`, assume A true and p false at one M,g, so Delta=A∪{¬p}
is true there. Countermodel-to-C0 yields a Boolean model of the exact C0;
`RupRefutationSound` contradicts its exact refutation. Local consequence
follows. `EcLogicalSound` splits direct replay, refutation and SAT routes.
No converse, assumed solver trust or production encoding equivalence is used.

## Actual corrected Algorithm contracts

The authoritative [success-contract review](../checker/contracts.md) records
the local PR #53 correction. The eight contracts concern normal successful
return. They establish neither termination nor authenticated runtime behavior.
See [ASSURE-03 progress](../README.md#proofs-and-evidence) for proof status.

| Routine / existing result predicate | Required refinement invariant and caller facts |
| --- | --- |
| `ec_ordered` / `ec_ordered_result` | Every Ok(U) supplies exact `rup_ordered`, including complete U. Hint-prefix trail invariant above; remaining-hints termination measure. |
| `ec_rup` / `ec_rup_result` | Every Ok(w) existentially decomposes as (E,(Z,k)) with `rup_refutes` for the actual C0; active-map/high-water and complete-prefix reconstruction above. |
| `ec_rule` | Result is 0/1; 1 implies `ev_rule` at the exact S,G,J,i,A,p,step. Prove each of 24 branches and actual finite formation/substitution/open decisions; no parent truth from local success. |
| `ec_replay` / `ec_replay_result` | Every Ok(w) equals the actual (J,(K,k)) and satisfies `ev_derives`; all-row/earlier-parent and exact endpoint invariant above. |
| `ec_encode_node` / `ec_encode_node_result` | Every Ok(w) yields (id,next) with an actual work value. Atomic ID/seen and field frame are specified; nonatom shape/high/aux entry is **partial**, without exact subtree refinement. |
| `ec_encoding` / `ec_encoding_result` | Every Ok(w) yields actual W=w, exact seen/aux/V/C0 fields and `sat_encoding`. Processed F-prefix invariant plus recursive subtree extension must establish this; output shape alone cannot. |
| `ec_sat` / `ec_sat_result` | Every Ok(witness) gives `ec_logical(Q,payload,witness)`; replay every D entry, exact baseline reconstruction and entire supplied E/Z/k comparison. |
| `ec_check` / `ec_check_result` | Every Ok(value) is (Q,(payload,witness)), Q=expected and logical witness. Expected must be independently frozen; invocation/bytes authentication remains external. |

The recursive contract required for `ec_encode_node` is local. Given formed
finite p, a natural F index and path, a functional covering atom map with
distinct reserved positive IDs, and a valid work prefix with natural high,
exact finite seen/auxiliary/clause fields and no allocated occurrence in this
subtree, append **exactly** this subtree's postorder blocks. Preserve the old
clause prefix and outside-subtree auxiliary map, extend seen by exactly its
atoms, allocate one fresh consecutive ID per nonatom, return its root ID and
new high. Repeated atoms may already be seen. Left recursion establishes
right recursion's disjointness/frame hypotheses; the parent block uses the
actual returned child IDs. Recursive calls add no F-root unit. The outer
F-prefix loop adds it once and connects the work to `sat_encoding`.

A standalone formal statement needs a defined subtree/work-prefix relation
and a faithful record-to-set construction/recovery interface for
`EcEncodingWork`. The #37 plan identified both gaps. Preserve this blocker instead of
inventing a returns primitive, coercion, generic work-state axiom or global
encoding contract on arbitrary recursive input. Pair projection/result-tag
proofs also need executable refinement: nonpairs default to zero; two implies
the exact Ok shape only after pair/tag lemmas. Err((2,detail)) has outer tag
three, so resource detail two is no Ok result. The corrected existential
shape contracts prevent vacuous success with arbitrary Ok witnesses; they
do not prove that any intended record is representable or any call returns.

Separate obligations remain: successful-result shape/refinement;
mathematical logical soundness; termination by finite loop/structural measures
with callable primitives; actual runtime/codec/resource bounds and complete
invocation association. Limits on selected structures are not gas or memory
theorems. Keep [R17 contract controls](../checker/contracts.md) and the
[existing evidence regressions](../tests/evidence/README.md) for wrong tuples,
non-work witnesses, stale requests, root polarity, deleted/reused hints and
unchecked equality instances. See [evidence regression and proof status](../README.md#proofs-and-evidence).

[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
