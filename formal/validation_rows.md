# Which goals can one row supply?

[Formal #56](https://github.com/aabaa/mizar-evo-formal/issues/56) · TR-05/v1 · SRC-06/v1 · FOL-01/03 v1 · unsigned author comparison

**Five component proofs passed together in an excerpt package.** The
[original eleven targets](validation_lemmas.miz) remain open. The useful
distinction for [one local check](../tracer/validation.md#three-gates-and-checked-rules)
is between choosing a child and repeatedly descending into a formula.
Even two legal projections can lead to a goal that a single check must refuse.

## Checked results

Indices are from the linked comparison 27-identity. The [proof fragment](validation_rows.miz)
is assembled after the original pair proof as described below.

| Index | Result |
| --- | --- |
| 60 | [TvRowCoordinates](validation_rows.miz#L3) recovers G, A, p, K and origin separately from equality of two [row codes](source/proof_obligations.miz#L13-L17). No shared field or unequal-coordinate premise is needed. |
| 61 | [TvAndCoordinates](validation_rows.miz#L78) recovers both operands, in order, from equality of [conjunctions](fol/syntax.miz#L131-L134). |
| 64 | [TvAndAlternatives](validation_rows.miz#L132) proves that a projection of And(p,q) to r exists iff p = r or q = r. Either direction allows p = q. |
| 65 | [TvProjectionDepth](validation_rows.miz#L199) constructs two projections and rules out both direct projection and direct equality for the resulting grandchild. |
| 66 | [TvGoalIdentityDomain](validation_rows.miz#L306) proves for the actual typed predicate that `tv_goal_rule(S,G,p,p)` iff `fol_wf_formula(S,G,fol_zero,p)`. It cites the linked [TvGoalRuleDef](validation.miz#L110-L116) at index 56. |

Rows 60 and 61 use [PlanPairInjective](foundation/collection_lemmas.miz#L115-L146)
at index 59. Transport the code through the singleton containing its
expanded pair. Peel off four pairs for the row, or the tag and operand pair
for the conjunction. In [TvBasisStageLocalRules](validation_lemmas.miz#L61-L71)
the intended use of row 60 is twice, once on each side. Functionality of
P.rows and R.rows at the **same** i identifies the respective codes with
the [coverage witnesses](validation.miz#L172-L186). This identifies each
selection with its own witness and allows A and H to differ. The graph
application and typed stage recovery did not check here.

The two new [private definitions](validation_rows.miz#L119-L130)
name the disjunction of the two conjunction equations and its existential
closure. Expanding them gives the existential in line 115 of validation.miz.
Row 64 considers every possible sibling, using row 61 in both orders.
For the converse the other operand is a witness. This is a code lemma.
The expansion into the literal quantified formula and the combined typed
classification did **not** pass. Keep both formation guards, the identity
alternative and the original signature when applying this argument by hand.

For row 65 take arbitrary unequal p and q and write

    t = And(p,q)       l = And(t,p)       x = And(l,l).

The two checked projections are x to l and l to t. Equality of l and t
would identify p with q by their right operands. Equality of x and t
would identify both p and q with l. Any projection of x to t would make
l equal to t. Thus the failure persists with repeated children. This is
about raw codes. No formation, model or claim of false semantic entailment
is needed for this obstruction.

## From a true conjunction to a shorter trace

**Informal argument for [TvGoalRuleSound](validation_lemmas.miz#L8-L12).**
The following gives a witness construction for review under the
[stated set-theoretic background](fol/semantics.md#authority-and-assumptions).
Only the components above have mechanical credit. In particular this
argument does not invoke general semantic uniqueness or a truth carrier.

1. Keep S, M, G and g from the statement, with depth and stack both zero.
   If p = r, use the given satisfaction witness. Otherwise the goal rule
   gives a sibling and one of the two orders, and formation of r in S.
   Open [satisfaction and semantic value](fol/semantics.miz#L186-L212) for
   p. Obtain the same environment, E, H, last key k and table V. The two
   successor lengths in the derivation and trace agree by extensionality
   of the successor equation. Call that length n. It contains k.
2. At k, functionality of E and H forces the witnesses of
   [the semantic step](fol/semantics.miz#L162-L184) to have exactly the
   selected judgment and V. Pair injectivity recovers sort one, depth
   zero and p from the judgment. Zero and one differ since only one
   contains zero. Hence [table value](fol/semantics.miz#L96-L111) one
   at formula sort puts the environment pair in V. Apply the step's
   biconditional there.
3. In [the truth clause](fol/semantics.miz#L133-L160) only the conjunction
   alternative can produce this code. Indeed equality of outer pairs
   forces equal tags. The [tags](fol/syntax.miz#L29-L79) are successive
   singletons starting with the empty set. Equality at different heights
   would cancel singletons until an empty set equalled a nonempty singleton.
   Both prior values are therefore one. By ordered decoding in either
   projection case one prior formula is r. Read its witnesses j in k and
   table W from `fol_semantic_prior`. These are actual reads of E and H
   with the same depth, assignment and stack.
4. Set m = j ∪ {j}. Here [naturality](fol/syntax.miz#L185-L211) follows
   directly. Since k is natural and j belongs to k, j is transitive with
   set members and j ⊆ k. Hence m ⊆ k too. For either j or m the clauses
   about individual members, total comparison and extrema of nonempty
   subsets restrict from k. Transitivity of m follows since j ⊆ m and
   each member of j is a subset of j. Thus `fol_successor(j,m)` holds.
   No enumeration of a semantic table or general finiteness claim enters.
5. Restrict E and H by separation to pairs whose keys belong to m.
   Both restrictions are sequences of length m. Shape follows from the
   cut, totality from m ⊆ n and functionality from the old graphs. Pair
   injectivity gives equivalence of each old and new read at a retained
   key. For every i in m all keys below i are retained by transitivity.
   Consequently `fol_prior` and `fol_semantic_prior` agree **in both
   directions** for all their arguments at i. The former preserves each
   [syntax step](fol/syntax.miz#L277-L333). The latter preserves the
   argument relation pointwise, then the term and truth clauses, including
   all pushed environments and the tests for value zero. Tables, tuple
   tests, interpretations and pushes are unchanged. This preserves the
   entire semantic step, including the reverse truth implication.
6. The restricted sequences now witness a semantic trace ending at j.
   Its last judgment is exactly the formula r at zero and its table is W
   with the required value one. Formation of r gives the formula branch of
   [FolWfNodeDef](fol/binding.miz#L8-L13). Reuse the original environment
   and interpretation to obtain satisfaction of r.

The open mechanical work includes ruling out foreign constructors in the
actual clause, extracting trace reads, proving simultaneous restriction
through all clauses and assembling the typed satisfaction witness. No open
theorem is a dependency of the checked fragment. The supplied truth and
evaluation data from #246–248 are unnecessary.

## Reproduction and limits

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`, tree
`e2266a27ea95aac77056e7513046e82547390684`. [Language pin](../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec` remains unchanged, including
the pending predicate-parentheses direction. See the pinned [proof rules](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
The only processor was the supplied [#254 comparison](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
`imported`, SHA-256 `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Offline scope used the [issue handoff](../tracer/proof-continuation-review.md)
and [roadmap](../docs/roadmap.md#assurance-and-composition).

Reconstruct 27 from fixed/vocab07/package's Cargo.toml, Cargo.lock and
empty src/lib.rs. Under src use these three providers only, mapping paths
from formal/. Retain the inclusive lines byte for byte through the last
indicated line. In a skipped prefix replace every non-LF byte with ASCII
space and overwrite the initial bytes with the indicated import, without
inserting a newline. This preserves the offsets of the original blocks.
The excerpt-local block numbers and package identity can differ.

| Provider | Lines | Initial import |
| --- | --- | --- |
| fol/syntax.miz | 1–351 | unchanged |
| source/proof_obligations.miz | 13–17 | `import ..fol.syntax;` |
| validation.miz | 107–116 | `import .fol.syntax;` |

For src/validation_rows.miz concatenate the following three import lines
and a blank line, [collection_lemmas.miz lines 115–146](foundation/collection_lemmas.miz#L115-L146),
one blank line and the complete [fragment](validation_rows.miz), using LF.

```text
import .fol.syntax;
import .source.proof_obligations;
import .validation;
```

Entry SHA-256 `0afea9068efc26f1f18f7952eedf20a985047010e2541a947ce467311ffcb7a8`.
The invocation in each new package used null stdin and the supplied offline
environment with `/home/nakasho/.cargo/bin` prepended to PATH for existing
Cargo metadata lookup.

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" validation_rows indexed
```

The author handoff under `evidence/author` retains all packages, source
maps, drivers, input hashes before and after, argv, environment, times,
exit status and both streams. Each input was distinct. Success means exit
0, Kernel schema 1 and zero registration views. Stops exited 1. Intake
means `subset.source.unsupported_or_inconsistent` after load. Unproved
means `kernel.theorem.unproved` after collection. No failing leaf was
reported. Overlapping successful prefixes count once.

| Cases | Scope | Results in order |
| --- | --- | --- |
| 01 | Row coordinates | Pass 62 |
| 02–03, 04–05, 06–07 | Event reads, witness order, premise transport | Intake throughout |
| 08–11 | Conjunction decoding and projection | Pass 61, intake, unproved 63, pass 64 |
| 12–13 | Combining row and goal witnesses | Both intake |
| 14–16 | Literal shape, typed classification, direct literal citation | Intake, unproved 66, unproved 65 |
| 17–19 | Depth obstruction | Intake, unproved 65, pass 65 |
| 20–21, 22–23, 24–25 | Earlier table membership, projected prior, preservation | Unproved 69 and 70, both intake, both unproved 69 |
| 26 | Delete only `not` before the grandchild projection in 19's conclusion | Unproved 65 |
| 27–28 | Typed identity, then replace its equivalence by unconditional identity | Pass 67, unproved 67 |

The two invalid variants contradict the depth and formation tests
respectively. For the latter, the empty code cannot be a final formula
since every constructor is a nonempty pair. Rejection alone proves neither
claim. No full validation import, standalone local check, typed projection
acceptance, reusable receipt or independent Root audit is claimed.

The stage proof still needs the shared signature at i, formation from each
ledger and the original background included in Bᵢ with only earlier edges.
There is no backward validity argument or reconstruction of structure values.
No pin, Kernel, TCB, axiom, signature or hold changed. Runtime and codec,
normal-return refinement, immutable invocation association, authentication,
actual production export and validity remain separate. No pilot or Checker
execution, reference generation or P ⇒ R validation occurred.
