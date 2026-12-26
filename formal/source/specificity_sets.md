# Uniqueness and coverage of the SRC-05/v1 result sets

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · unsigned author comparison · 2026-12-26 UTC

**Two supplied triples of candidate, viable and maximal sets agree at
every stage for the same frozen inputs.** The [set proof](specificity_sets.miz#L321-L390)
allows independent candidate witnesses. [Coverage](specificity_sets.miz#L392-L472)
puts every eligible root in the viable set, including a root beaten by
a competitor. No success, enumeration, transitivity or winner is presumed.

Run 13 checked nine auxiliary theorems in one linked comparison.
The [typed targets](elaboration_lemmas.miz#L37-L58) remain open.
The field correspondence below is a mathematical argument by hand.
The comparison did not check that correspondence or singleton selection.

## Exact projection of the old predicates

Use the [old scope](elaboration.md#specificity-and-complete-ordinary-root-resolution)
at [pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
Chapter 19 §§19.1–2 and 19.4, with its documented grammar limits.
The [inventory](../proof-plan-inventory.md) retains the separate
existence, closure, outcome and semantic obligations.

Freeze S, the typed vocabulary, U, R, k, name, A and n. Retain
`spc_catalog(S,V,U)`, `fol_natural(n)`, `spc_database(S,V,R)` and
`spc_closed_vector(S,V,R,A,n)` on the typed side. They are necessary
for the correspondence. The set lemma is uniform even in arbitrary
tables and cannot establish any such guard. In the new file **V denotes
a set of vectors**, never the typed vocabulary.

Use one universe with the actual [candidate values](specificity.miz#L79-L105)
as set representatives, preserving membership and equality throughout.
Every member of U must be known to be a candidate. Keep the entire
value, including identity and result contract, as the key. Never identify
rows by comparing a few fields. For the correspondence, supply these
same exact projections for both triples, independently of the results.

| Input | Required meaning |
| --- | --- |
| K, L, P | Graphs on U with unique values `c.category`, `c.name_key`, `c.parameters`, respectively. For each c in U and every set x, `fol_value(P,c,x)` iff x is that parameter vector, and likewise for K and L. |
| V | In the domain consisting of A and all parameter vectors from U, exactly those satisfying [SpcVectorDef](specificity.miz#L51-L58) at S, the vocabulary and n. |
| B | On that domain squared, exactly the pairs satisfying [lines 75–76](specificity.miz#L69-L77) with the same R. For every index and both stored types, the first type must be `spc_le` the second. Here [fol_value](../fol/syntax.miz#L213-L217) tests pair membership. B can relate one vector to many others. |

Thus `spc_row_le(V,B,p,q)` restores **both** vector guards and the
pointwise clause. The projection needs no table over all sets.
Informally the finite U gives the three field images by replacement,
then separation on the vector domain and its square gives V and B.
Construction, exact field reads, typed set representation and the bridge
to the old comparisons still need mechanical proofs. TG sethood supplies
no static conversion or executable test.

For each set z, unwind the [three membership biconditionals](specificity.miz#L107-L148)
in sequence.

1. A candidate witness equals z and belongs to U. Its reads give K and
   L at the requested keys and a P value in V. Conversely z in U with
   those reads is itself the required candidate. Hence C contains exactly
   the matching roots and is contained in U.
2. Every member of C is now a candidate. In either direction the P
   witness is precisely its parameter vector. The test for E is membership
   in C together with the forward comparison from A. Consequently E is
   contained in C, including when no vector compares successfully.
3. For c in E every competing e in E is also a candidate. Their P values
   uniquely identify the same two operands in the forward and reversed
   tests. Thus the existence of a strict competitor is equivalent in
   both formulations, including under negation. Membership in M requires
   c in E and absence of such an e. Extra rows outside E fail immediately.

The finite guards on C, E and M remain in the predicates. Under the
fixed guards and projections this proves equivalence for each supplied
triple. For two old resolutions expose their respective C and D and use
row 75. For [SpcNoLostCandidate](elaboration_lemmas.miz#L53-L58) use
p equal to the given candidate's parameters in row 76. Neither step
assumes the candidate has already been selected. Deleting a declaration
from U itself is outside this check and requires independent source
authentication.

## What the comparator proved

The ten new private predicates name the projected tests, agreement on
set rows and the conjunction for a supplied triple. Original definitions
and theorem statements are unchanged. Zero-based rows and direct
citations below refer to the final 80-item input.

| Row | Checked theorem | Argument and cited rows |
| --- | --- | --- |
| 64 | [SpcFiniteRowsEqual](specificity_sets.miz#L30) | Finiteness gives set representatives for arbitrary objects on both sides. Transfer membership in both directions, then use extensionality. 36, 37, 44, 63 |
| 65 | [SpcCandidateRowsUnique](specificity_sets.miz#L112) | The same catalog and field tests characterize C and D. 62–64 |
| 72 | [SpcViableRowsUnique](specificity_sets.miz#L203) | Transport the second filter along C = D and compare all rows. 63, 64, 68 |
| 73 | [SpcMaximalRowsUnique](specificity_sets.miz#L258) | Transport the entire competitor pool along E = F before comparing maxima. 63, 64, 71 |
| 75 | [SpcResolutionRowsUnique](specificity_sets.miz#L321) | Derive C = D, E = F and M = N from two supplied triples. 65, 72–74 |
| 76 | [SpcEligibleRow](specificity_sets.miz#L394) | At the supplied P read, forward comparison implies formation. The same p witnesses candidacy and viability. M membership is then equivalent to being unbeaten. 61, 62, 66–68, 71, 74 |
| 77 | [SpcStrictExclusion](specificity_sets.miz#L475) | A strict competitor in E excludes c from M even if the competitor itself loses. 69–71 |
| 78 | [SpcUnbeatenTie](specificity_sets.miz#L518) | Two distinct unbeaten viable roots witness the original [SpcAmbiguousDef](specificity.miz#L158-L162). 60, 71 |
| 79 | [SpcEmptyViablePool](specificity_sets.miz#L568) | Empty E forces empty M by the exact test and finite extensionality. 0, 63, 64, 71 |

**Outcome boundary.** Empty E means no match on valid inputs. Bad
arguments or a conflicting catalog supply no resolution. Distinct
equivalent or incomparable roots can both survive, provided no other
viable root beats either. The sets are unordered. The old catalog
excludes aliases and supplies no order or return-based tie-break.
By hand, if M = {c} and M = {e}, then c belongs to {e}, hence c = e,
and every two members coincide. This singleton argument remains unchecked.
There is no proof of `SpcFiniteOutcome` or construction of a resolution.

[Migration N5](../../docs/migration-assurance.md#source-and-judgment-changes)
replaces this test. Being unbeaten is weaker in general than being at
least as specific as every viable member. For example, in an abstract
two-element reflexive relation with no cross edges, both elements are
maximal and neither is greatest. This illustrates the distinction only.
No old-to-new transfer, `SpcTransitive`, expanded instance identity,
ordered alias maps or signs, local or non-Template preference, lookup
authorization or call acceptance follows.

## Comparison and controls

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. The supplied
[comparison](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
[imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
has SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Revision attribution uses supplied provenance. The recorded
[collector limit](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L2991-L3013)
on mixed theorem binders motivated the set projection. The prior typed
registration comparison used a different binary. No blocked typed
import or unchanged old pass was replayed.

For run 13 use the previously accepted model-push scratch package's
Cargo.toml, Cargo.lock, empty src/lib.rs and complete src/fol/syntax.miz
only. Copy the following Mizar inputs verbatim, inclusive lines with LF.
The provider excerpt contains only the original ambiguity predicate.

| Source under formal | Destination below src | Lines | SHA-256 of copied bytes |
| --- | --- | --- | --- |
| fol/syntax.miz | fol/syntax.miz | 1–387 | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| source/specificity.miz | source/specificity.miz | 158–162 | `4b7eea606522d94122e6ed1d19fa69ba94022d954ff31345f238ea9f16374ad1` |
| source/specificity_sets.miz | source/specificity_sets.miz | 1–602 | `62cfe7ab84f0742418243a61f54f7400b1b5edd9c2d61c2dba0ce5eb9d374bee` |

Equivalent invocation in that package using the supplied absolute binary path.

```sh
env -i HOME="$HOME" PATH="$HOME/.cargo/bin:/usr/bin:/bin" LC_ALL=C TZ=UTC \
  CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RUSTUP_AUTO_INSTALL=0 \
  RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 \
  CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= \
  NVIDIA_VISIBLE_DEVICES=none GPU_DEVICE_ORDINAL= \
  /usr/bin/taskset --cpu-list 7 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" source.specificity_sets indexed </dev/null
```

Run 13 started at 15:31:45.632150 UTC, exited 0 in 0.5424 wall and
0.5405 CPU seconds. The before and after manifest hash was
`438bb02ef1657ecd387c654264b20c8f28cb6603e06e6376385c793a5697ba70`.
Stdout SHA-256 was `1f4449d52bf3e91b0820715fef9433d4d2923af6eea771770a938a4235294d67`.
All cases loaded and collected. Passes gave Kernel schema 1 on the
comparison TG basis, zero release registration views and empty stderr.
Every refusal exited 1 with `kernel.theorem.unproved`, without a failing
leaf, indexed acceptance or counterexample. Counts overlap.

| Cases | Collected | Observation |
| --- | --- | --- |
| 01–02 | 62 each | Direct singleton selection and an explicit membership witness both failed. Stopped. |
| 03–05 | 64, 64, 65 | Direct representative transfer failed. Two explicit inclusions passed, then candidate uniqueness passed. |
| 06–08 | 73, 73, 75 | Combined filter extension failed. Separating input equality and pointwise tests passed, then the combined uniqueness proof passed. |
| 09–10 | 76, 77 | The direct U-to-E biconditional with the P read hidden failed, including the guarded witness variant. Stopped that elimination argument. |
| 11–13 | 76, 79, 80 | Introduction with the actual field supplied passed. Strict exclusion and ambiguity passed, then the empty case passed. |
| 14–16 | 80 each | Replacing iff by forward implication at C, E or M separately permits dropped rows. All refused. |
| 17–18 | 80 each | Swap category and name for the second resolution or substitute P for its B. Both refused. |
| 19–20 | 80 each | Drop the name guard or conclude unconditional maxima membership for an eligible root. Both refused. |
| 21–24 | 80 each | Omit reverse failure, allow an outsider competitor, omit distinctness, or assert nonempty maxima for empty E. All refused. |

Cases 03–11 omit the unused ambiguity provider. The separate author
evidence retains each package, spans, manifests, invocation, streams,
accepted names and control diffs. This checks an assembled linked input
only. No full typed package, separate local or pin check, processor
implementation, semantic execution, independent R generation or P ⇒ R
validation. No Kernel, TCB, axiom, pin or acceptance change. Independent
audit and owner disposition remain pending.
