# W3 · Provenance and lifetime of the pilot type witnesses

**The concrete fixtures have three type children. Their coordinates agree
with the retained syntax capture. The proof connection from those children
to the assertions in `pilot_terms` remains open.** No original assertion,
Algorithm contract, formal definition or proof behaviour changes here.

Owner dispatch: [Formal #60][dispatch] and [processor #30][upstream-dispatch],
「12/19 第4回・W3」. This is an author investigation, not the separate
W1/W6 audit or a signed independent review. Keep both issues open.

## Inputs, authority and kinds of evidence

The investigated Formal target is main
`0e56a342b16dca1447cc9f50e0ad19191bcfb9ee`, tree
`6fdecd17d07a49eda397f7ea10f838e226164520`. The branch is
`formal/w3-typedata-witness-20261219`. TR-02/P0's importing SubsetTrans
pilot is the fragment. The formal pin remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (O).
The retained [syntax capture](../tests/parsing/subsettrans/export.json.gz)
comes from processor `9a1ca42bbf29c1658fd166f067527a658d2b3b9e` (#88, E).
E's storage and fixture grammar are comparison inputs, not a repin.

The normative checks are against O's [qualified variables][quant],
[predicate parameters][pred], [old-state assignment][assign] and
[loop cutpoints and VCs][vc]. The independent definitions below specify the
witness relation; production behavior supplies no replacement semantics.

Labels used throughout:

- **M (measured here):** the existing 17-test syntax suite, exact-byte/hash
  inspection and capture reads. These establish bounded fixture facts.
- **C (code inference):** consequences of the displayed definitions and
  control flow, conditional on the required mathematical/operation facts.
  These are not new mechanically checked Mizar proofs.
- **H (historical measurement):** explicitly linked existing processor
  checks. No new processor, ATP, Kernel or Algorithm invocation occurred.

There is no executed, serialized runtime `SrcInput` in this investigation.
Write D and T for the two **candidate inputs in the pilot material**.
Their `nodes` use the documented hand postorder allocation, checked against
the syntax capture by
[test_whole_fixture_coordinates](../tests/parsing/subsettrans/test_observation.py#L345).
This is distinct from E's raw surface-AST node IDs. D has 17 rows and
55 partition token slots; T has 20 and 54. Source/environment authentication,
the SRC-01 set representation and faithful source parsing are not established
by the structural comparisons.

## The three concrete instances

**M:** the passing coordinate/group tests read the parent paths from the
compared unresolved trees and assert the following coordinates. Direct
inspection of the original capture independently found the raw TypeHead
rows and their token spans. D's original bytes have SHA-256
`5981a51bd130df2239ca66040e84593e65c5db8c806b26c44700c142f78c1f27`;
T's have
`90f39972c17d3bdca897f13b24c67f8796a2737847f22df8f2536a713a94e4fa`.
The full strings and allocation are retained in
[test_observation.py](../tests/parsing/subsettrans/test_observation.py#L16).

| Candidate N | Parent path from the final root | Parent / group g / child t | Type-span b | Type anchor v | site / S supplied to the relation |
| --- | --- | --- | --- | --- | --- |
| D.nodes | root.child(0).child(0).child(0) is g | 2 / 1 / 0 | src_span(D.source_id,25,28) | 11: `set` | 0 / pilot_set |
| D.nodes | root.child(0).child(1).child(2).child(0) is g | 13 / 6 / 5 | src_span(D.source_id,77,83) | 33: `object` | 1 / pilot_set (unused in this arm) |
| T.nodes | root.child(1).child(1).child(0) is g | 15 / 4 / 3 | src_span(T.source_id,58,61) | 24: `set` | 2 / pilot_set |

Raw E TypeHead IDs are respectively 30, 35 and 36, with direct code-token
ordinals 6, 18 and 15. All three raw token kinds are `ReservedWord`.
The partition slot IDs above include intervening Space rows; they are
neither significant-token ordinals nor raw AST IDs. The capture's
`source_unit` byte digests distinguish D
(`855bf426be1ea8f7cb61b8521a025b87f542aa7db568c0a35d604672f7c8c297`)
from T
(`4f356c972e7aa17655b75ef81da52669ed075acb1c57aa7bedc9c855de0724f4`);
these are observation identities, not newly authenticated SRC-01 IDs.

**C:** under the constructors, the first/third leaf rows are
`src_node(src_type,b,src_notation,src_seq1(v),fol_zero,pilot_set)`;
the second is
`src_node(src_type,b,src_object,src_seq1(v),fol_zero,fol_zero)`.
The syntax tests do not execute those set constructors. In particular,
valid child t = 0 in D must not be mistaken for a failed/default lookup.

## Per-witness provenance and scope

[PilotTypeDataDef](../tests/parsing/subsettrans/leaves.miz#L15) is a relation,
not a constructor or witness-returning function. Its fifth argument selects
exactly two arms: site = 1 or site != 1. It asserts a `fol_value` row at N,t.
It does not itself assert sequence formation, a bound for t, token
authenticity, byte spelling, a parent edge or a resolved source type.

| Witness | Where the concrete value comes from (C unless marked M) | Exact scope and limits |
| --- | --- | --- |
| b | The type leaf's span. PilotGroupMatchDef shares its existential s between `src_token_range I.tokens,v,s` and the type row. In pilot_group's final word iteration, local `span := src_span(I.source_id,pos,stop)` is compared with the leaf. M gives the three endpoint pairs above. | This leaf, source ID and N,t. Not the whole binding group's span or the prefix's initial byte cursor. TypeData alone does not connect b to a token or restrict it to a well-formed span. |
| v | The type leaf's sole anchor. The match concatenates keyword, group anchors and this v into U. In the body, the final local `token` is both the checked Code token and the singleton leaf anchor. M gives 11,33,24 and their original words. | One token partition in the same input. It is not the current binder token a or a Var-use token; it is not a bound variable/guard serial. TypeData alone states no token lookup. |
| site | The parent production: provider parameters call prefix at 0; provider Restricted at 1; client Restricted at 2. PrefixMatch requires site in 3 and carries it to GroupMatch, whose word/layout tables enforce the prefix. | A parent/group occurrence and its chosen production. TypeData alone allows every site != 1 for a notation row, and cannot distinguish 0 from 2 (or an out-of-profile value). Do not infer the exact parent from TypeData. |
| S | Every actual group application supplies `pilot_set`, not a lookup of a semantic type. PilotSetDef builds the three-byte sequence for ASCII `set` (115,101,116); the final group comparison also checks that spelling. | In the notation arm S is the node detail, a raw spelling. In the object arm S does not occur in the row at all; arbitrary S gives the same constraint. This does not resolve a declaration, authenticate a carrier or prove type applicability/inhabitation. |

The span parameter is named s in leaves.miz and `range` in the hit
assertions, but b in binding.miz. These are alpha-renamings of the same
argument position. By contrast, the b in PilotGroupDataDef is the
**group** span, with separate s for the type span. The local b in
pilot_terms is a **Var-use token**; lowercase s there is the **set guard
serial**. None of these is the witness b or uppercase S by spelling alone.

For the exact fixture allocation, the checked coordinate tests give
the following use/binder inventories (**M**). Their intended binding and
lexical scope follow from the complete matched productions (**C**).

| Type child / group | Var-use rows covered in these sources | Binding anchors |
| --- | --- | --- |
| D t=0 / g=1 | X at 8; Y at 11 | X=4, Y=7 |
| D t=5 / g=6 | x at 7,10, in the defining condition and body | x=29 |
| T t=3 / g=4 | X at 5,12; Y at 6,8; Z at 9,13 | X=14, Y=17, Z=20 |

Provider parameters also occur in the declaration pattern, but its operands
are anchors of a Pattern row, not Var-use rows in this table. Neither a
citation nor an import path is covered. The inner x does not extend to
the outer parameter declaration or client. The client group covers its
restricted condition and conclusion, not the separate justification.
TypeData itself makes no assertion about this lexical-use scope.

## Propagation through the actual consumers

The following is **C**, tracing current source rather than presuming that
any preceding Algorithm assertion has been proved.

1. [Provider/ClientMatch](../tests/parsing/subsettrans/whole.miz#L36) and
   [RestrictedMatch](../tests/parsing/subsettrans/restricted.miz#L24) reach
   [PrefixMatch](../tests/parsing/subsettrans/cursor.miz#L125). This supplies
   GroupMatch for the parent's actual child zero. In
   [GroupMatch](../tests/parsing/subsettrans/group.miz#L90), the existential
   type child t is shared between `src_seq1(t)` in the group row and
   TypeData at that t. Parent input formation alone cannot replace this
   explicit matched child-row condition.
2. [GroupData](../tests/parsing/subsettrans/singleton.miz#L1110) packages the
   group row and TypeData at the **same** w, retaining site,S while hiding
   the spans/anchor existentially. It forgets token/cursor constraints.
   [GroupRead](../tests/parsing/subsettrans/singleton.miz#L1121) transports
   existing GroupData along the selected L index; it does not derive
   GroupData from sequence lookup. Its conditionals require the client
   or both provider group facts separately.
3. [pilot_terms](../tests/parsing/subsettrans/terms.miz#L390) drafts those
   parent facts, selects `g := pc_get(L,i)`, and at a spelling hit sets
   `t := pilot_child(I,g,0)`. The existential facts do not allocate runtime
   variables b,v,site. The universal at 29765 requires a GroupData
   hypothesis; the existential at 30101 must establish that such data
   actually exists. A universal implication alone would be vacuous.
4. [GroupChild](../tests/parsing/subsettrans/binding.miz#L207) requires the
   actual group read, its selector relations, singleton children and
   lookup at zero. [MatchedChild](../tests/parsing/subsettrans/binding.miz#L8)
   establishes t=w, then substitutes t for w in TypeData. b,v,site,S and N
   are preserved, not recomputed. Without this equality, an arbitrary
   child read or a switch from g to another child has no such connection.
5. [TypeLookup](../tests/parsing/subsettrans/binding.miz#L280) uses sequence
   shape, the same N,t's TypeData, its get relation and right/right/left
   selector results. [StoredNode](../tests/parsing/subsettrans/binding.miz#L177)
   recovers the in-range read; [MatchedTag](../tests/parsing/subsettrans/binding.miz#L66)
   joins that read with the same b,v,S projection. Projection alone consists
   of two implications and does not establish either row shape.
6. At [the tag capture and write](../tests/parsing/subsettrans/terms.miz#L512),
   `tag = pc_tag(pc_get(I.nodes,t))` must refer to this same read. p starts
   at s (p0); the object branch may update it to o (p1).
   Selection and `pilot_open_row(g,a,t,p)` must both use p1. Neither
   nonzero nor either membership alone reconstructs TypeData.
   [MatchedBinding](../tests/parsing/subsettrans/binding.miz#L108) consumes
   the matched read/projection/identity and both memberships at the same
   values. S is not the guard serial. Replacing `pilot_set` by `s`
   changes the premise.
7. [OpenRow/Binding](../tests/parsing/subsettrans/rows.miz#L6) stores
   `[[g,a,t],Free(a),Guard_p(Free(a))]`. b,v,site,S disappear from the row.
   The [term-prefix relation](../tests/parsing/subsettrans/terms.miz#L208)
   binds it to the original input and use index u; the
   [result](../tests/parsing/subsettrans/terms.miz#L600) retains both inputs,
   the guard serials and the tables. In [reference.miz](../tests/parsing/subsettrans/reference.miz#L23),
   PilotBinder reconstructs expected rows from those inputs and
   PilotTyped checks full operand rows, with fixed guards 0/1.
   [check.miz](../tests/parsing/subsettrans/check.miz#L9) encodes all nine input
   fields and compares binding tables and request identity. These are
   downstream contracts/drafts, not recorded execution of the propagation.

Inside a hit, I.nodes, g and t have no assignments. The inner loop writes
j,row and the branch-local p; the middle loop later rebinds g through a new
i, and the outer loop advances u. Therefore a witness is reusable only
with the same source/table/key and applicable parent. At a new g, the
connection must be established again; at a new I or changed table it must
not be inherited. Immutable source facts can survive the loop cutpoint
under O's VC rule, but this does not prove their initial establishment
or any implementation's extraction of them. No stale-state compiler
defect is inferred from source inspection.

## First stops and proof boundary

**M:** the syntax suite completed; the supplemental observer's first stop
was its own token-kind assertion, described below.

**H:** the [S2 table](pilot-115-s2.tsv) records independent selected checks
on #125's 388-item input, #183 `53d49bb5` and old #194 `cc91e16f`.
The parent-to-child connection already stops at collection: the client
and provider prefix assertions at lines 390 and 400, and group selections
24527/24877, are not established Algorithm premises. In the hit:

| Original byte start | Obligation | First stop on old #194 (H) |
| --- | --- | --- |
| 28990 | retain GroupMatch and GroupData at g | collection: checker.operand-type |
| 29765 | carry GroupData through the actual child lookup | collection: checker.operand-type |
| 30101 | existential type witnesses at I.nodes,t | collection: algorithms.unsupported_source_types |
| 30247 | actual type get relation | collection: subset.source.unsupported_or_inconsistent |
| 30403 | read/projection and site classification | collection: checker.definition.citation (PcTagDef) |
| 30921 | recognized tag disjunction | collection: subset.source.unsupported_or_inconsistent |
| 32207 | original binding assertion | selected proof: kernel.theorem.unproved |

The detailed [S6 trace](pilot-s6-paths.md#two-paths-to-the-same-algorithm)
locates 30101's stop at transitively staged pilot_head, not a direct
execution of it or a refutation of the witness proposition.

The separate [T6 report at its fixed head][t6] uses #126's 417 items,
Formal `5f06db67552db963bf3ba885d66ccd163360a4a7` / tree
`051aae41e190f817dd96aa1bb0575ae11a6b5fba` and processor
`9b266be6d7fe0848bf4c5f0c2a35e84d8d72ac07` / tree
`6317645c3356c4d41dbc3bb317177b25c4745551`. It reports the same four stops
30101–30921, successful guarded composition, and unproved original
32207. Its no-conflict condition remains explicit: functionality's
conversion to that condition is W2's separate obligation. W3 neither
assumes W2 nor imports PR #134's unmerged sources.

These are linked historical reports, not reruns or new measurements at
`feccac0b3b0517176e1755004126e71c564f3b9f`. V5 reserves that processor
series for new comparisons; none was needed here. The existing **1/4**
tracked-original result (31790 only), and all proof/execution counts,
remain unchanged.

The first unresolved semantic bridge is establishment of the selected
parent's matched child data and its actual lookup/projection at the
program point. A `SrcInput` guard gives structural well-formedness,
not that a particular child has the pilot's set/object shape.
No demonstrated misassociation or product/proof defect is claimed.
The relation's weaker site/S constraints are explicit scope limits;
do not silently strengthen them when consuming it.

## Commands, retained evidence and remaining obligations

[Raw command output](pilot-w3-evidence.txt) retains both initial commands,
exits and the failed observer's traceback. Python 3.12.3, Git 2.43.0,
Linux/Bash, one local suite invocation; no randomness, processor build or
external runtime dependencies.

```sh
PYTHONPATH=. python3 -B tests/parsing/subsettrans/witness_trace.py
PYTHONPATH=. python3 -B -m unittest discover -s tests/parsing/subsettrans -p test_observation.py -v
```

The suite returned 0: **17/17 tests passed**, including changed binder
kinds, misplaced wrappers, missing/duplicated children, wrong grouping,
noninteger coordinates, altered source maps and source/lexical mutations.
The existing capture/projection code is shared with these checks and can
mask common fixture errors; this author check is not an independent audit.

The supplementary [observer source](../tests/parsing/subsettrans/witness_trace.py)
returned 1 at line 83 before producing output rows. It incorrectly
requires raw capture kind `Code`; inspection found `ReservedWord`
for all three type words. Code is the SRC-01 partition role, a different
representation. Under **NO-RETEST**, the observer logic was not corrected
or rerun; its output earns no coordinate or execution credit. The only
post-run source change removes one extra EOF newline for diff hygiene.
The exact attempted bytes are the retained source plus one LF, SHA-256
`72f3b4409ff583534b5f3084079aaa8cf1aa1f7385eb3096afa46fa559925d63`.
Any token-kind correction is
separate evidence hygiene. The suite was submitted in the same initial
batch, not as a retry. Its substantive evidence stands.

The first staged `git diff --cached --check` returned 2 for that extra
EOF blank line. It was removed; that failed check was not rerun. Earlier
read-only local-file link and whitespace inspection passed. These are
document/evidence checks and confer no mathematical verification credit.

| Artifact (unchanged unless identified as new) | SHA-256 |
| --- | --- |
| terms.miz | 5cbaadff028c8eefe2a8c667df1032a2945d99e54a314b83a8ff2c783cafc384 |
| leaves.miz | b868c32c1d821071398ab0c5b9bbb4e5f1668f8b0d0468dd5e332880cd96e9b2 |
| group.miz | bde927670439adaa33c7224e3d59f9c83522436774c8f1ff9860655141e00815 |
| singleton.miz | 426ead882f8b55e250ea03401e88bd48d8ec04a17af547b13d25b2137c45b7d3 |
| binding.miz | 7f51137365a9edf182e79ad50a7808def434152cddd8a31d61e7f835f5f8d387 |
| test_observation.py | 26ed6f30212eecc2bd159e70a5fffd7dcd4f994c9ba1a43e11b724559d0f4d53 |
| export.json.gz (compressed) | 768e865e4afccde9f290a4698eae0c5aaf6c244d2cad8c4494733fe4b5a4c5d9 |

The fixed test also checks decompressed capture SHA-256
`f4659e3f5c4ebce907d3a9dbbda2e5856671ea5ebdc3eda9fe9b8fbacc48db57`.
The PR head identifies the new report, observer attempt and transcript.
No signed text or original source was edited.

**Drafted:** this investigation and the C arguments.
**Mechanically checked:** bounded syntax-fixture assertions only, not
Mizar acceptance of the witness chain. **Executed:** Python observation
tests and read-only inspection, not pilot Algorithms. **Proved:** no new
theorem. Remaining work is the actual parent/child proof connection,
operation-to-relation correspondence, W2's no-conflict derivation,
W4's program-point proof and independently audited checking. Strict
pilot execution, independent R generation, integrated P ⇒ R validation,
source correspondence and M1c/G3 remain open. No changed definitions,
formal pin, TCB, axioms, inference rules or acceptance criteria.

This report reuses [the existing audit requirements](../CONTRIBUTING.md#independent-audits)
and [#63](https://github.com/aabaa/mizar-evo-formal/issues/63).
The [research agenda](https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md)
was read via its file API (the displayed SHA is a blob ID; use the
[blob API](https://api.github.com/repos/aabaa/mizar-evo-research/git/blobs/21553de9108a3a32718d47a6113f1b0be20d9648)
for immutable bytes). Only missing witness reproduction details are
added here; no separate task queue, research log or backfill is created.

[dispatch]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7865602912
[upstream-dispatch]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7865601237
[t6]: https://github.com/aabaa/mizar-evo-formal/blob/5f06db67552db963bf3ba885d66ccd163360a4a7/docs/pilot-t6.md
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L154-L161
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[assign]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L259-L283
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1670-L1722
