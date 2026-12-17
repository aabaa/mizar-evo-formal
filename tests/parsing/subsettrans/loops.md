# From the two matches to the three loops

[Issue #60](https://github.com/aabaa/mizar-evo-formal/issues/60) uses the
[SubsetTrans provider and client](README.md#hand-expectations-for-the-coordinate-fixture)
at E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`.
[O §§13.8.6, 14.4, 16.2–5](https://github.com/aabaa/mizar-evo/tree/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en)
govern the set expressions, quantification and proofs.
[O §§20.1.3, 20.4–5](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md)
give ghost constants, normal returns and loop obligations.

At [Formal #98](https://github.com/aabaa/mizar-evo-formal/pull/98) the [Algorithms](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz) cite **14 of the previous 55 helpers and
eight of the ten additions** directly. The other two additions use Base
in [zero.miz](zero.miz). The strict graph has no Base dependency. The
[earlier projections](fields.md) remain useful for deriving premises.
The source checker validates individual theorems in the indicated modules.
Resolving `by` in an Algorithm does not establish the assertion, prove an
invariant, or transfer a theorem between packages.

See [the subsequent checks](matches.md) for the new premises and the remaining gaps.

## What each step needs

1. **Read the same fields as the matcher.** [pilot_row](cursor.miz#L53-L60)
   and [pilot_group_match](group.miz#L90-L110) expose their original
   row and type clauses in [leaves.miz](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/leaves.miz).
   `PilotSingleRead` uses the nonzero end cursor to rule out a failed token
   read and recovers the sole anchor at zero. Hence the same Var has the
   required spelling. [pilot_apply](cursor.miz#L97-L121) asserts this for
   both arguments. `PilotGroupTag` identifies the exact type record at a
   given in-domain read by graph functionality and the site test.
   Decoding a raw node through `pc_get`, its children, anchors and
   `pc_tag` remains necessary.
2. **Cover all uses.** [The two paths](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L27-L77) start at the
   last node. The provider follows the definition body to the condition
   and goal, with uses (x,X) and (x,Y). The client follows the conjunction
   and goal, with uses (X,Y), (Y,Z) and (X,Z). Each coordinate is an
   actual child. The [old inventory proofs](readings.miz) take these keys,
   the exact domain guard and unambiguous reads. They now live alongside
   the key and reading definitions outside the Base client. The assertions
   that the matches imply those inventories still need to exclude extra
   Vars, justify the paths and establish unambiguity.
3. **Locate the hit.** [PilotReadPosition](positions.miz) gets a position
   for the current name from `pilot_readings`, key membership and the
   actual spelling. `PilotPositionTest` proves byte equality iff both
   coordinates agree, given two positions, distinct spellings and disjoint
   coordinates. The first two are (0,0) and (0,2). The third is (1,0)
   for the provider and (0,4) for the client. At [the call site](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L209-L247)
   the position of the binder read, the inequalities and the correspondence
   with *every* candidate are obligations. [Candidacy](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L80-L95)
   now uses the same [slot predicate](walk.miz#L8-L14) as the forward proof,
   passing the actual double of the name index. Its label is `PilotAtSlotDef`
   to distinguish it from the cursor's `PilotAtDef`.
4. **Cross a hit once.** [pilot_tracks](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L128-L148) retains a
   target (group h, even anchor e, nonzero binding w) and the cursor
   relation in both inner loops alongside `pilot_scan`. Before (h,e) the
   row is zero. After it the row is w. [PilotCursorVisit](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/scan.miz#L107-L171)
   invokes `PilotScanStep` with two successive increments and exclusion
   of the skipped index. Given the exact test, a hit finds zero, a visit
   exists and every legal update establishes the next cursor. The actual
   body records the old row and asserts the visit after either branch.
   Target existence and uniqueness, the stride, the group bound at exit
   and reconciliation with the original scan are open. In particular,
   reaching the end of a group must cover all its possible even anchors.
5. **Extend the node sequence.** The [outer loop](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L200-L208)
   keeps the original prefix and adds fit to **each** valid table T.
   This quantification can be vacuous. At [the update](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L273-L286),
   first prove that T admits the actual row. For `next = pc_concat(R,[row])`
   use [PcConcatDef](../../../formal/source/parsing.miz#L177-L198)
   with the two sequences and their actual lengths u and 1.
   [PilotJoin](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/append.miz#L182-L274) starts at that successful
   `lib_concat` branch. Given u + 0 = u and 0 ∈ 1, it proves the
   old lookup equivalence, the new lookup at u and existence of a length
   m satisfying u + 1 = m. At a successor length with the sequence law
   it invokes `PilotAppendFits` to prove `lib_append` and the next fit.
   [PilotUnitTrace](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/append.miz#L113-L178) identifies the first successor
   index and both payloads from the expanded first step and endpoints
   of an addition trace. [PilotSingleton and PilotZeroOffset](zero.miz)
   prove the singleton graph at arbitrary payload and supply u + 0 = u
   for natural u using [u]. Still open are admissibility of the raw
   functions, extracting the recurrence witnesses and identifying m with
   `pc_add(u,fol_one)` in the actual update.
6. **Return.** [PilotFitsExit](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/append.miz#L276) turns a fit at full length
   into equality with a sequence of that length. The private postcondition
   retains the original alternative and now requires agreement with every
   valid table. [The caller](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/terms.miz#L322-L352) records the impossibility
   of a table on each zero path and both equalities on success. The
   prefix, a nonempty domain on a match, the two early returns in the
   scan, the structure fields and the public contract still need proofs.
   The preconditions and public contract are unchanged.

## Moving the four proofs

At #155 the [collection](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/formal/foundation/collection_lemmas.miz) and
[singleton](https://github.com/aabaa/mizar-evo-formal/blob/3c171b3bf525c85c5eae1a1aba54f3d5e05abe41/tests/parsing/subsettrans/singleton.miz) declarations remained open. See [the #158 results](offsets.md)
for their subsequent proofs in place and the remaining import boundary. Their four statements
match the [comparison](../../../formal/foundation/base_graph.miz) and
[zero](zero.miz) statements byte for byte. Count each once. Either prove
the needed set laws in Formal with its current dependencies or wait for
owner acceptance, publication and a compatible authorized Base dependency.
No such dependency was added.

| Original | Condition for closing it in place |
| --- | --- |
| PlanPairInjective | Identify the two guarded pair constructors and use a checked injectivity argument available in this module, or prove both projections from the local encoding. |
| PlanGraphLookup | Supply the graph range, product and intersection argument for arbitrary keys with the pair bridge, or invert the original graph entries locally. Preserve the out-of-domain exclusion. |
| PlanBoundaryDomain | Use the lookup domain implication at the successor and split its membership. The comparison does not require PlanGraphExtensional. To check a closed prefix, prove the intervening open claim or move the complete boundary result before it. |
| PilotZeroGraph | Specialize PilotSingleton at zero with an available pair proof. Address the original parsing imports, collection dependencies and preceding Algorithm, or put a closed mathematical prefix first with accepted dependencies. The standalone source proof gives no Algorithm verdict. |

For each move, check the original file prefix locally and with its real
public imports, including the appropriate invalid control. Keep the
statement identity and check availability of citations in that scope.

## Reproduction

Use Bash, GNU tools, Rust and Cargo 1.99.1, cached dependencies and absolute
paths to the processor and Base Git repositories. Run at the root of a
Formal Git checkout containing `3c171b3bf525c85c5eae1a1aba54f3d5e05abe41`.
The current launcher archives that tree for the proof and strict inputs.
See the [#99 audit exception](projections.md#historical-replay-exception)
for the strict manifest template.
This comparison uses [processor #155](https://github.com/aabaa/mizar-evo/commit/b724ff5ff1be454122e6193d00296d4bbe84a3ac)
and [Base #5](https://github.com/aabaa/mizar-evo-base/commit/20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab).
The processor tree matches [the merge](https://github.com/aabaa/mizar-evo/commit/f69fca9922367d8674e92bc4eff21f370084e748).
Neither comparison changes the Formal pin.

```bash
P=tests/parsing/subsettrans
export UPSTREAM=$HOME/mizar-evo BASE=$HOME/mizar-evo-base CARGO_PROFILE_DEV_OPT_LEVEL=1
bash -O nocasematch "$P/proof-checks.sh" --loops-155
```

The first line gives the scratch directory W. The author ran the stages
separately and compared retained inputs and outputs against the
[combined recipe](comparison/loops.sh). It preserves each status and both
streams. Local checks remove imports and concatenate the exact dependencies.
Linked checks retain module names and imports, check the collected sequence
in the Kernel and apply the release policy with zero registration views.
Only the examples file stops at a closed prefix, just before AppendAndAt.
Each count below applies to both paths. All 22 exit 0 with empty stderr.

| Entry | Items | Entry | Items |
| --- | ---: | --- | ---: |
| examples | 119 | leaves | 195 |
| readings | 212 | positions | 234 |
| scan | 71 | walk | 220 |
| append | 236 | zero | 198 |
| project | 221 | slots | 233 |
| complete | 279 | | |

Twenty edited linked entries collect the same item counts and exit 1 at
`kernel.theorem.unproved`. A refusal alone does not refute a proposition.
Four controls remove citations (`no-injectivity`, `no-step`, `no-fit`,
`no-singleton`). `no-offset` removes an addition premise. The stronger
statement needs a derivation such as PilotZeroOffset. The other fifteen
have the following counterexamples to the edited propositions. Numbers
denote finite ordinals and square brackets denote zero-based sequences.

| Control | Witness |
| --- | --- |
| failed-token | Var at key 0, sole anchor 0, empty children, p = q = 1 and no tokens. |
| wrong-type | At site 1 read the bare object record, whose tag differs from notation. |
| missed-provider, missed-client | Give use 10 or 13 a fourth spelling. The edited premises repeat use 7 or 9. |
| foreign-name | Take V empty and read a fourth spelling at a key outside V. |
| coincident | Set the third position to (0,0). The first and third names differ. |
| false-hit | At (0,0) target (0,2), skip 1, advance to 2, w = 1, r = 0. Equal bytes satisfy the group-only test too early. |
| odd-hit | At (0,0) target (0,1), skip 1, advance to 2 with unequal bytes. The miss leaves zero despite crossing the target w = 1. |
| bad-token | Use anchors [0] and [1] at d = e = 0 and two Code tokens with distinct spellings. |
| wrong-tail, wrong-size | Append x = 1 to the empty sequence. The edited tail [0] misses x. The real tail [1] has length 1, different from 0 + 0. |
| wrong-key | D = [0,0], b = 2, j = 1, x = n = m = 0, y = 1. Reading m at j fails to tie y to the endpoint. |
| no-sequence | The empty prefix fits [0] at n = 0 but differs from it. |
| fixed-value | The singleton [1] stores 1. |
| shifted | The proposed sum at n = 0 would force 0 + 1 = 0. |

### Strict package

In a separate package without Base, the selected probe loads each graph,
resolves references and then calls `check_module_set_algorithm`. Each
last call exits 1 with `algorithms.unsupported_source_types`.

| Entry | Imports | References |
| --- | ---: | ---: |
| whole | 12 | 504 |
| terms | 22 | 427 |
| reference | 23 | 377 |
| check | 24 | 118 |

Ordinary check and build both exit 1 with
`cargo mizar: formal: fol.syntax: algorithms.unsupported_source_types`.
Replacing PilotCursorVisit by NoSuchVisit in an invariant or assertion
separately fails reference resolution with `name.unresolved: NoSuchVisit`.
Thus these 50 results distinguish proof, reference and type checks.

### Isolated execution

With W set to the printed absolute path, run
`bash "$P/comparison/projection.sh" "$W"` once in a fresh comparison.
[This two-module client](comparison/projection.sh) copies the
[nine-field SrcInput declaration](../../../formal/source/syntax.miz#L547-L559)
unchanged. A public unary Algorithm returns I.nodes and a second module
forwards the call. Ordinary check, build, host compilation and execution
pass. Exchange zero and one in the tokens and nodes fields. Both results
select nodes, retain its allocation and survive dropping the input.
Changing the selector to I.lost fails ordinary checking in records with
`algorithms.unsupported_source_types`.

These two records test field order only. They are synthetic and carry no
authenticated syntax. Independent R still needs the strict Algorithms,
admitted finite operations, source and environment authentication and a
lossless codec. [Earlier production evidence](comparison/receipt.sh)
remains separate. A complete production P conversion, same-input join
and checked P ⇒ R are all outstanding.
