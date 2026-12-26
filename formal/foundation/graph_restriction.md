# Exact graph restriction for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison checked [PlanRestrictionGraph](graph_restriction.miz#L54-L135)
and [PlanRestrictionUnique](graph_restriction.miz#L3-L52) at zero-based
rows 106 and 105 of 107 in trial 13. These are two new ASSURE-06/v1
proofs over FOL-01/v1 and LIB-01/v1. The file is a proof suffix for the
assembly below. The original declarations retain their status.

## Argument and scope

For any [graph R on A](../fol/syntax.miz#L213-L229) and any
[subset B of A](../fol/syntax.miz#L171-L183), take the existing
[separation](collection_lemmas.miz#L74-L84) with arguments R and B.
It bounds the output T by R and specifies membership for **every object**.
The repeated membership in R keeps the same row at the key witness.
The value guard x ∈ {i,x} always holds. Hence the cut takes precisely
the old pairs with key in B. The graph proof supplies both set coordinates
for every retained row. Set membership of the domain elements, totality
and functionality descend from A and R.

The conclusion includes the actual equivalence
`fol_value(T,i,x) iff fol_value(R,i,x)` for every i ∈ B and every set x.
Outside B there can be no such T row by the existing
[PlanGraphLookup](collection_lemmas.miz#L157-L188) applied to the
resulting graph. This last implication is a hand consequence here.
Trial 13 does not cite that lemma or check a separate all-key equivalence.

For uniqueness, the witness supplies both directions of row transfer on B.
For any candidate graphs T and U on B it suffices that T transfers to R
and R to U on B. Each T row then transfers with its very same value to U.
[PlanGraphEquality](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz#L411-L562)
proves equality by both object inclusions. Its reverse inclusion uses
totality at the same key and functionality of the receiving graph.
No open PlanGraphExtensional citation or assumed uniqueness is involved.

If A is [finite](../fol/syntax.miz#L237-L244), PlanFiniteSubset gives
finiteness of B and [LibMapDef](collections.miz#L87-L91) gives
`lib_map(T,B)` for the same witness. Neither a finite listing nor a
natural length is required as input. Empty B forces an empty cut.
For B = A the original graph qualifies as a rival, giving T = R.
Repeated payloads at different keys do not identify those keys.

## Prior work and source map

[Prefix](collection_lemmas.miz#L86-L113) and
[predecessor restriction](https://github.com/aabaa/mizar-evo-formal/pull/199)
use ordinal domains. [Removal](https://github.com/aabaa/mizar-evo-formal/pull/213)
deletes one key and [Put](https://github.com/aabaa/mizar-evo-formal/pull/216)
writes one. [Enumeration](../../checker/rup_transition.miz#L10406-L10490)
from #174 and the [selected image](https://github.com/aabaa/mizar-evo-formal/pull/254)
address other constructions. Only the verified finite-subset and equality
blocks from [#210](https://github.com/aabaa/mizar-evo-formal/pull/210)
and [#206](https://github.com/aabaa/mizar-evo-formal/pull/206) enter via
the saved [#213 source](https://github.com/aabaa/mizar-evo-formal/blob/1813c8f2d6a44496e953a1aa2c1809c8872811c6/formal/foundation/map_remove.miz)
(SHA-256 `09e5b4919b8d20d00a7e35648750ebd2f4bd4e896890e4b7d8c67582b1eb0235`).
Those blocks include their existing definitions and proof bodies.
The #213 removal results and unaccepted drafts are excluded.

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
Use the approved fixed/vocab07/package unchanged, including
[syntax.miz](../fol/syntax.miz#L1-L351) lines 1–351. Under src/foundation
add complete [integers.miz](integers.miz) and [collections.miz](collections.miz).
Concatenate the slices below without separators into graph_restriction.miz
there. Lines are inclusive, bytes zero-based with exclusive ends.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| #213 map_remove.miz | 3–4 | 138–174 | 0–36 |
| #213 through PlanFiniteSubset | 6–379 | 228–12696 | 36–12504 |
| #213 through PlanGraphEquality | 410–563 | 13559–18520 | 12504–17465 |
| collection_lemmas.miz | 78–85 | 3810–4091 | 17465–17746 |
| graph_restriction.miz | 1–135 | 0–5093 | 17746–22839 |

Trial 13 entry SHA-256
`568f1dac0ffe1cab437b993a842522a4b2d98cc0540a9a513b7042e59a52dab2`.
Rows 98, 99, 103 and 104 are PlanFiniteSubset, lib_row_transfer,
PlanGraphEquality and lib_prefix_rows respectively.

## Author observations

[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3, 13.4 and Chapter 16.
The [comparison predicate notation](README.md#authority-and-reuse)
remains outside pinned A.9. The fixture identifies comparison processor
`8e2656332727cea9d1db689732bab06e8b6cd202`. Prebuilt fixed/imported
SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each trial used a fresh package on dev-linux3, the fixture environment
with Cargo bin prepended to PATH, offline Cargo, one build job, one thread
and GPUs disabled. From each package with FIXED the absolute fixed directory
the command was

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_restriction indexed </dev/null
```

| Trials | Outcome |
| --- | --- |
| 01–02 | Unconditional lib_rows pair inversion on arbitrary sets stopped after unproved (106 items) and intake refusal. |
| 03 | Graph and retained values on the concrete prefix separation passed (108). |
| 04–05 | Separate all-key variants with lookup and pair inversion both stopped at intake. |
| 06–08 | Uniqueness attempt stopped at intake. Explicit existential and equality witnesses passed, then exact object membership, transfers and finite map passed (107 each). |
| 09–11 | Option-valued LibLookupDef extension stopped at intake, then twice unproved (107 each), including explicit payload witnesses. |
| 12–13 | Equality inside the existential was unproved (107). The existential and universal uniqueness clauses as separate conjuncts passed together (107). |
| 14–19 | Six invalid variants each collected 107 and were unproved. |

Passes exited 0 with Kernel schema 1, zero registration views and empty
stderr. Intake refusals exited 1 with `subset.source.unsupported_or_inconsistent`
and no collection count. Unproved means exit 1 with `kernel.theorem.unproved`.
No diagnostic locates a specific failing step. Passes overlap. Only trial
13 supplies the final two rows. Each entry was distinct.

Hand counterexamples for the controls, in order

* 14 reverses inclusion. Take A empty and B a singleton.
* 15 requires the old graph domain, 16 changes the outer membership
  conjunction to disjunction and 18 requires the old map domain.
  Take a singleton graph and retain no keys in each case.
* 17 swaps the old key and value. Retain the single row (0,1).
* 19 replaces transfer to U by self-transfer of R. On the same singleton
  domain take T = R and give U a different payload.

Rejection alone establishes no counterexample. Raw streams, exact packages,
edits, source maps and timings are in the outer evidence/author record.
No separate local check, ordinary acceptance, independent audit, full
option lookup proof, original goal closure, pilot execution, R generation
or P ⇒ R validation is claimed. Foundation consistency and MML correspondence
remain open. No changes to definitions, axioms, signatures, Kernel, TCB,
pins or qualification. All HOLD and prior stop decisions remain in force.
