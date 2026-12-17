# Strict SubsetTrans syntax matching

[Issue #60][handoff] applies the [TR-02 decision][decision] to the
[importing pilot](../../../docs/migration-assurance.md#strict-subsettrans-pilot).
This experiment uses the [#88 pair][pair] at processor revision
`9a1ca42bbf29c1658fd166f067527a658d2b3b9e` (E) as a comparison input.
The [P0 rules](../../../formal/source/parsing.md) and the Formal pin
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (O) stay unchanged.
See [Algorithm checks and blockers](algorithm-checks.md) for the original
probes, [finite data for the pilot](finite-data.md) for library reuse and
the later processor comparison, [first matching row](hit.md) for the
#158 checks and minimal reproductions, and [Migration](../../../README.md#migration)
for current progress and outstanding obligations.

## Independent expectations

[Hand tables](test_observation.py) use significant occurrence numbers,
including punctuation. A nested tuple records a written occurrence and its
ordered children. Integer leaves refer to the original code tokens.
These are inspection fixtures like [P0's hand tables](../README.md).
The additional shapes are unresolved notation outside S0. They confer no
new SRC-01 version, Tracer support or runtime format.

| Unit | Derivation from E's English specification |
| --- | --- |
| Definition, 113 bytes, 30 terminals | [§9.1][pred] binds X and Y in one parameter group. The pattern introduces `c=` at bytes `[50,52)`. [§§2.3–5][lex] permit use only after the declaration ends at 107. Both `in` heads stay reserved and unresolved. The restriction and body are separate. The last semicolon ends at 112. The independent unit includes the final LF even though the parser root ends at 112. |
| Client, 107 bytes, 31 terminals | Under [§12.3][imports] the prelude `import old.subset;` seeds the body with the public predicate spelling. [§14.8][grammar] gives one X,Y,Z segment and the whole conjunction `[65,80)` under `st`. The two Y uses at 70 and 74 are distinct. The conclusion `[87,93)` precedes the separate [A.16][by] justification. Its reference is `[97,106)`. EOF follows the semicolon. |

The provider bytes match [Base at 28693cac][base] (package 0.1.0).
The [test workspace][workspace] uses **different identities**. It binds
`old` to base 1.0.0 in v1 and `modern` to base 2.0.0 in v2 with identical
source. The capture fixes the exact path-dependent disk IDs, edition 2026,
identity maps, import stub, cache keys and public lexical contribution.
A cache key alone cannot authenticate the complete active environment.
Authentication requires independent binding of the environment contents,
the implicit prelude and the actual lock. No historical pin or package
identity is replaced.

The test projects only [syntax fields][export] into the trees. A separate
comparison inspects the public lexical summary. It excludes production bindings, terms,
formulas and evidence from the trees. The test projection checks backward
edges and single ownership for **this** storage shape, excluding Root's
repeated inventory. Equal-span wrappers collapse at their child slots.
Even the parser's `BuiltinPredicateApplication` projects to raw `Apply`.
Imports and user notation fall outside the [HOST-01 adapter's S0 profile](../../../host/README.md).
The experiment uses no elaborated or resolved input as a substitute.

Controls change the original map, regroup the same 31 terminals, split
`in` or `c=`, lose or duplicate a comma or operand, swap equal Y occurrences,
drop the defining restriction, inject recovery, change the import, provider
or lexical key, or append input. Each mutation must fail its own comparison
without relying on a changed file digest.

## Whole pair

The [#72 handover][whole] selects these two complete sources. The
[TR-02 cursor plan](../../../formal/source/parsing.md#cursor-checking-for-the-strict-subsettrans-pilot)
uses each unresolved occurrence as a candidate grammar production.
The [hand tables](test_observation.py) fix an ordered yield for every row.
Expand a tuple by replacing its child tuples in place with their yields.
The result at each root must be all significant ordinals in order, with
punctuation. The coordinate test also gives one postorder allocation of
the 17 provider rows and 20 client rows. These IDs are local to each tree.

### Inputs and result

For [`pilot_pair`](whole.miz) freeze the following independently of the
candidate, including edition, grammar revision, original coordinate map,
prelude and lexical contributions in each environment snapshot.

- `provider` is the sequence `[source_id, original_bytes, Pair(environment, origin)]`
  for the defining unit D.
- `client` is a pair of the corresponding sequence for T and the expected
  source ID of the provider of `old.subset`. That ID must match D and differ
  from T's ID. The caller must establish the import mapping from the lock.
- D and T are [SRC-01](../../../formal/source/README.md#stable-independent-input-contract)
  candidates. CD and CT are their proposed code-token ID sequences.
  Check both complete bindings, `src_input`, `pc_inventory`, empty diagnostics
  and no recovery before traversing either root. Only proceed to the client
  after the provider matches.

On [normal return][contracts] require a [typed result][constructor] carrying
D and T in `provider_input` and `client_input`. Both have type `SrcInput`.
[O §3.4][structure] gives no implicit conversion of a Structure to a set.
The `matched` field must be one iff both bindings and both ordered matches
hold, and zero on refusal. Only `matched = fol_one` permits the handoff. Keep those
exact input trees, including all occurrence IDs, for independent resolution,
typing and R generation.
No reconstructed tree or separate lookup by digest can replace them.
Snapshot equality assumes authentic caller inputs. The capture checks
below do not establish a complete snapshot, runtime binding or codec.

### Occurrences and transitions

[Local spellings](words.miz) and [cursor steps](cursor.miz) fix every
word and gap for these bytes. Under `src_input` a token already equals
the original slice at its exact span. Starting at `(0,0)`, `pilot_take`
requires the specified gap (empty or one exact Space row) and the next
Code row in C at that byte, including its full spelling and end.
Its result is the next pair of byte and significant offsets. The empty
set propagates refusal and differs from the initial pair. Splitting a word,
merging a separator, hiding layout as Opaque or leaving a suffix breaks
a transition or the root check. These fixed boundaries assume the
[active lexicon][tokens] of this pair. The rule does not decide longest
match for other environments or generalize [layout][layout].

Each parent reads its own ordered child IDs, chooses the production and
resumes at its child's exit. `pilot_row` checks the occurrence's sort, tag,
detail, complete anchor list, number of children and exact span, excluding
the leading gap. The root spans the whole original. The table below expands
the hand names into SRC-01 `Notation` rows. Detail is the indicated ASCII
spelling. Direct terminals are anchors in order. Group and type details
follow [Binder groups](#binder-groups).

| Hand name | Sort and detail | Children in order |
| --- | --- | --- |
| Definition | item, `definition` | Parameters, Pred |
| Parameters | item, `let` | ParameterGroup |
| Pred | item, `pred` | LabelDecl, Pattern, Restricted |
| Pattern | item, `c=` | none |
| Import | item, `import` | Path |
| Path | item, `.` | none |
| Restricted | formula, `for` | QuantifierGroup, condition, body |
| Apply | formula, `in` or `c=` | left Var, right Var |
| By | justification, `by` | LabelRef |

Root, Theorem, LabelDecl, LabelRef, And and Var use their SRC-01 core
shapes. Theorem anchors only `theorem`. Its colon and semicolon still
consume terminals. The [theorem justification][theorem] uses notation
because SRC-01 reserves core By for steps. These shapes stay outside S0.

- [A.9][application] separates the provider's declaration pattern from
  applications. Site 0 starts after `definition` and LF plus two spaces.
  The [restricted rule](restricted.miz) takes site 1 after `means` and
  LF plus four spaces. Only `in` occurs in the two applications. The
  `pred` semicolon takes the cursor to (107,28), the earliest local
  [activation boundary][lex]. The block exits at (112,30), the unit at
  (113,30) after one LF.
- [A.12][module] puts the import first. After (18,5) the body uses
  imported `c=`. Site 2 follows the theorem colon and a space. Under
  [§14.8][grammar] the restriction consumes both applications and `&`
  through (80,24). The conclusion ends at (93,28). The separate
  justification exits at (106,30) and the whole client at (107,31).

For example, in the client hand allocation, Restricted row 15 must take
children 4, 11 and 14. Row 11 takes 7 and 10. The two Y leaves have
anchors 32 and 36. Using 32 for the second Y cannot satisfy the next
occurrence check. Changing only the import target ID must fail the binding
even with identical source bytes. These are contract expectations.
The Python tests inspect the capture and hand coordinates only.

### Checks before projection

The fixture requires integer offsets and child IDs. Substituting JSON
`false` or `0.0` for zero in the original map, lexical list, AST span or
import edge must fail even though Python compares the values as equal.
It checks each direct slot in E's storage before removing wrappers.
For example, the client's head needs PredicateHead → QualifiedSymbol →
PathSegment, while its module path has two PathSegments separated by a
direct dot. Moving a wrapper to punctuation can preserve the projected
tree. Six controls do so at the path, operand, head, formula, citation and
definiens. Each must fail at the parent slot. Moving the citation inside
the universal also preserves terminal order and must fail. Conversely,
exchanging the storage positions of two operand subtrees and retargeting
their parent edges to preserve written order must still match.

## Binder groups

The [binder handover][binders] concerns two distinct parent slots.
[A.12][parameters] gives a definition parameter after `let`.
[§14.4.4][variables] and [§14.8][grammar] give an explicit quantified
segment after `for`. Both allow `be` and `being`, so the qualifier alone
cannot identify the role. The test checks the direct child at zero-based
slot 1 before projection and keeps the distinction in the hand trees.

| Parent in E | Required child in E | Independent group |
| --- | --- | --- |
| `DefinitionParameter` | [`QualifiedVariableSegment`][qualified] | `ParameterGroup` |
| Universal `QuantifiedFormula` | [`QuantifierVariableSegment`][quantified] | `QuantifierGroup` |

The storage names describe E's export. In both groups the names, commas
and qualifier are direct terminals followed by one `TypeExpression`.
The tests substitute the client's kind, swap both provider kinds and
change each provider kind alone. Only the kind fields change. A separate
case moves the type wrapper onto a comma as a `PathSegment`. All preserve
the original bytes and terminals and must fail before wrapper removal.

### Local Mizar-evo rule

[group.miz](group.miz) covers exactly these prefixes. The parent supplies
the site, the original bytes B, the entry cursors (b, k) at a keyword
boundary, the keyword anchor a and its next group child ID g. It must
establish source and environment identity, the preceding layout and the
parent edge. The input must satisfy `src_input` and `pc_inventory` with
natural cursors. C lists the significant token IDs, counting one Space
row per nonempty gap in the underlying partition.

| Site | Prefix | (b, k) | Keyword, group and type token IDs | Next (byte, significant) |
| --- | --- | --- | --- | --- |
| 0 | `let X, Y be set` | (13, 1) | 2 · 4, 5, 7, 9 · 11 | (28, 7) |
| 1 | `for x being object` | (65, 15) | 27 · 29, 31 · 33 | (83, 19) |
| 2 | `for X, Y, Z being set` | (40, 8) | 12 · 14, 15, 17, 18, 20, 22 · 24 | (61, 16) |

Use the [SRC-01 carrier](../../../formal/source/README.md#occurrence-rows-and-formation-table).
The group is one `bindings` notation row spanning the first name through
the type. Its detail is the role in bytes (`let` or `for`). Its anchors
are the IDs between the dots, including commas. Its
single child is a type leaf with one anchor and the exact token span.
Use `Object` for `object` and type notation with detail `set` for `set`.
This local encoding keeps each name occurrence and the single written
type together. No variable or type is resolved.

`pilot_group_match` specifies the ordered yield and endpoints.
`pilot_group` walks the words and bytes, comparing the original bytes,
partition and anchors with each occurrence in C. Inside these prefixes
only commas have no preceding space. The final semicolon or space is
lookahead. On [normal return][contracts] the result must be `lib_ok`
of the exact next cursor pair iff the relation holds. Otherwise require `lib_err(k)`,
including for a wrong role, lost comma, displaced type or exhausted C.
The coordinate test reads the compared trees and captured tokens. It
does not evaluate this contract or encode a complete `SrcInput`.

## Predicate heads

[head.miz](head.miz) reuses SRC-01, LIB-01 and the ordered P0 inventory.
For the five written applications only, the calling rule must establish
the authentic source ID and environment, validated tree and layout, the
left term's end b, next significant index k, AST anchor a and permitted head
H. Only the two spellings with a single ASCII space on each side occur here.
The declaration pattern has its own role and is excluded. This is a
restriction on the experiment, not a general whitespace rule.

| Unit and H | (b, k) | a | Expected next (byte, significant) |
| --- | --- | --- | --- |
| Definition `in` | (88, 21) | 39 | (91, 22) |
| Definition `in` | (101, 25) | 47 | (104, 26) |
| Client `c=` | (66, 18) | 30 | (69, 19) |
| Client `c=` | (75, 22) | 38 | (78, 23) |
| Client `c=` | (88, 26) | 46 | (91, 27) |

C lists the code-token IDs in a partition with one Space row per maximal
gap. Thus C[k] must equal a, even for identical spellings. The transition
checks the byte binding, exact token and original slice, consuming the
leading space and two head bytes. The right space is lookahead. The
postcondition requires success in both directions. A wrong anchor, changed
word boundary, foreign B or exhausted C must return `lib_err(k)` under
the preconditions. For this transition the fixture tests check only the
call coordinates. Resolution and independent R generation require the
same fully checked tree.

## From matched inputs to reference terms

[The owner handoff][next] requires a single path through the two returned
inputs. [`pilot_reference_terms`](terms.miz) calls `pilot_pair` itself.
On refusal it retains the pair and exposes neither term table. On a match
it passes each returned `SrcInput` to the same private Algorithm. Only a
match **and two complete occurrence tables** allow further use. A
[stored zero](finite-data.md#one-slot-execution) occupies a slot even
though the default lookup of a missing slot also returns zero. Keep both
source identities in the pair and retain the caller's guard serials
alongside the tables. No external match bit, reparse or production
symbol is an input.

This is a narrow extension of the [SRC-02 scope discipline][scope] and
[TR-04 expression step][expressions] outside S0. Every Var in these two
matched trees is in the condition or body of one restricted universal
([E §14.4.4][variables]). Follow the root and child slots to its group.
The provider also has the enclosing [§9.1][pred] parameter group. The
pattern operands are declaration anchors, outside the scope of the inner
quantifier. Neither pattern nor citation is a Var. No matched scopes
shadow a name, so require a unique byte match among the visible names.
Extending this to shadowing would need nearest-scope lookup.

The name anchors occupy even slots of the group. For a use at node u,
store `[[g,a,t], Free(a), Guard(Free(a))]` at index u, with the group g,
binding token a and type node t. All other slots are empty. The table
position and the unchanged input retain the use token and span. Free
IDs are local to one unit. As in [TR-04][expressions], these are open
terms **before** binder closure. The caller supplies distinct natural
serials for unary object and set guards under a common interpretation.
The [FOL-01 constructors][fol] form the term and unary atom. Only the
matched set leaf can use type notation here. Retain both guards even
under [E §3.4][tg]. The signature, actual guard identities, static
applicability and inhabitation still require independent checks.

### Hand expectations for the coordinate fixture

These rows use the [fixture allocation](test_observation.py). The drafts
read edges and token bytes. They do not assume these row numbers.

| Unit | Use nodes (partition anchors) | [g,a,t] | Term and guard |
| --- | --- | --- | --- |
| Provider | 7 (37), 10 (45) | [6,29,5] | Free(29), object |
| Provider | 8 (41) | [1,4,0] | Free(4), set |
| Provider | 11 (49) | [1,7,0] | Free(7), set |
| Client | 5 (28), 12 (44) | [4,14,3] | Free(14), set |
| Client | 6 (32), 8 (36) | [4,17,3] | Free(17), set |
| Client | 9 (40), 13 (48) | [4,20,3] | Free(20), set |

A 17-slot provider table and 20-slot client table must cover exactly these
four and six Var uses. Deleting the second Y slot, using its use token
36 as the binding, changing the inner x to the outer X binding, or putting
a term at client citation row 16 must fail `pilot_term_table`. Retargeting
the import to T's own ID must suppress **both** tables. Equal guard serials
violate the caller's precondition. These are unexecuted expectations.

### Normal return across the two calls

Under [O §20.4.1][contracts] both Algorithms require the same
[`pilot_term_result`](terms.miz#L586-L605) on their actual return.
[The reference](reference.miz) fixes o = 0 and s = 1. Preserve both
inputs and the guard serials even on refusal. The match bit is one
iff the original pair matches. Both returned tables must pass their
respective relations on a match or both must be empty. The universal
clause also requires equality to **each** valid table pair on a match.
For any such pair substitute its two tables into that clause. This
rules out returning an unrelated pair while satisfying the checker's
existential condition with the right pair.

| Frozen inputs | Required tables | Pending sequence |
| --- | --- | --- |
| No match, even if the trees alone have tables | Both empty | Empty |
| Match, no simultaneous valid tables | Both empty | Empty, since typing requires both tables |
| Match, valid tables, wrong visible candidates | Both exact tables | Empty |
| Match and typing at any valid pair | Both exact tables | The singleton below |

For the last line, returning a false match bit violates the equivalence.
Returning a matched result with two empty tables violates the universal
clause for the 17 and 20 occupied slots. Returning those tables with no
row violates the refusal guard. Changing only V can suppress the row
without changing either table. No claim here requires a normal return
on every input.

### From a scan to a table

[Projection proofs](projections.md) cover record decoding, one-byte names,
tree coverage and cursor bounds. The [addition witnesses and four in-place
proofs](offsets.md) bring the cumulative helper count to 116. The
Algorithms then cited 62 distinct helpers. The [first application](hit.md)
and [four new conditional results](transfer.md) bring direct applications
to 5/66 on comparison #160, with 123 cumulative helpers.
The [assignment proof](assignment.md) closes the original post-write
nonzero assertion and checks the serial choice and write memberships.
The [extracted examples](state.md) isolate the two hits and a miss.
The [binding proofs and controls](binding.md) connect a matched type
row to the two memberships under explicit read, projection and tag
equality hypotheses. The [group lookup and node reads](groups.md) now
have strict mathematical proofs under their listed inputs. The group
match, tag classification and binding in the Algorithm still stop at
collection. The loop proofs remain open. See the
[earlier path and concatenation checks](matches.md) and the
[addition of a target alongside the scan](loops.md).

The following is a conditional argument for the [invariants of the three
loops](terms.miz#L343-L463) and the two normal returns. It assumes the
FOL graph, pair, ordinal and arithmetic laws, correct token and child
projections, distinct tags and the stated match and append contracts.
The [source lemmas](tables.miz) isolate individual steps.

**Uniqueness.** Fix I, L, o and s. For each key in the common domain
`PilotSlotTotal` gives a row in each proposed table. Non-Var rows are
zero. At a Var, take any candidate from the first table. Neither membership
in L nor [candidacy](terms.miz#L133-L147) depends on the proposed table.
Instantiate both universal clauses with that same candidate. The type child
is fixed, so [PilotBindingUnique](rows.miz) identifies the rows. For an
arbitrary member of either graph, graph shape supplies a key and value.
The row at that key in the other graph has that same value. That graph therefore contains
the original pair. Extensionality finishes both inclusions. This reasoning
does not assume a unique candidate. For the final equality see the
[extensionality control](finite-data.md#formal-prefix-witness).

**Existence and the actual scan.** The stronger fact needed for execution
is a single successful scan position per Var. In the strict patterns
[the groups](group.miz#L91-L113) have 4, 2 and 6 direct anchors.
Their even positions spell respectively X and Y, lowercase x, and X, Y
and Z. [Condition and body](restricted.miz#L7-L35) require x,X and x,Y
in the provider and X,Y then Y,Z then X,Z in the client. Under exact
coverage and byte correspondence these lists supply each Var with a
single binding position and a recognized type leaf. The upper bound on
j uses even group lengths. It need not hold for arbitrary anchor lists.

[PilotSinglePositionDef](terms.miz#L149-L159) requires one pair (h,d)
of group index and half-anchor index over the whole search. This
invariant must be established on entry to each scan. The input, groups
and use node are then fixed. The assertion makes no new demand on
callers. At (i,j) the scan covers every earlier group and just the even positions
below j in group i. At (0,0) no candidate has been seen. Each step adds
at most the current position. On the matching step the earlier row must
be zero. `PilotBindingExists` supplies a row, `PilotSelectedRow` identifies
the constructed row for the actual serial branch and
`PilotOpenRowNonzero` excludes the zero sentinel. The other steps keep
the row. In [PilotFirstHit](tables.miz#L147-L184),
H represents previously matched positions and x the current match.
Coverage must show x is fresh. With uniqueness, any member of H
would equal x, so the stored row is zero. The new hit set is {x}.
At the end of the group the covered positions coincide with
those at (i+1,0). A second successful position, even for an identical
row, would cause early refusal. Row uniqueness alone cannot exclude it.

[PilotNodeChoices and PilotNodeUnique](tables.miz#L118-L145) treat
the non-Var and both type leaves together. For a Var, apply the
relation at a common candidate. Arbitrary fields can stand in for the
unused candidate at a non-Var. Establishing that a candidate exists
and that the chosen row works at every candidate still needs the scan.

Start the outer loop with the empty graph. Append the selected row or
the non-Var zero, preserving all earlier rows. This constructs the prefix
of length u+1. At exit the prefix predicate at the node count is exactly
the table predicate. [PilotAppendStep](tables.miz#L186-L195)
uses a proposed append, sequence and occupied new key to exclude a
different value there. Instantiation still needs the graph and domain
of the result of `pc_concat`. The induction also requires coverage of all
nodes, token comparisons and the arithmetic and graph laws.

**Transfer to the caller.** Fix the two original inputs and guard
serials. Suppose A and B are sets containing exactly their respective
valid tables. [PilotCall](tables.miz#L197-L254) assumes that every
member of A is a sequence of the node count and any two members are
equal. The domain contains a node by the root requirement. Each member
rules out the private failure clause and hence equals the actual
return. None can equal zero. For empty A, this universal conclusion
is vacuous and the original private disjunction forces a zero return.

[PilotBothCalls](tables.miz#L256-L270) takes this consequence at
each reached call, together with validity of any nonzero return.
A failed match skips both calls, a zero provider result skips the
client and a zero client result suppresses both tables. Otherwise
return the two actual tables. In every case the returned fields
satisfy the joint disjunction and equal every valid pair on a match.
The [full result](terms.miz#L593-L605) needs the link to the actual
relations, including existence of these sets and
[graph extensionality](../../../formal/foundation/collection_lemmas.miz).
It also needs `pilot_pair` to supply the inputs, match equivalence and
private preconditions, and the record constructors to preserve them.

The [row laws](rows.miz) use pointwise truth sets for fixed inputs.
Read x as a set index for a request, M as match truth, A and B as
admissibility for the two tables, and membership in V in PilotPending
as typing truth at the returned tables. This last V is distinct from
the Algorithm's candidate lists. Only the indicated memberships matter.
No set of all inputs or conversion of a Structure to a set is assumed.
The laws require separate instantiation. They do not check execution,
the loop invariants, tag separation, or the validity of the fixture tables.

### Checked steps for the three loops

For later work, see [field projections](fields.md) and [the actual loop obligations](loops.md).
The following two sections describe the earlier proofs at their tested
revisions. The historical `--scan-149` and `--inputs-153` commands read
[the #96 tree](https://github.com/aabaa/mizar-evo-formal/tree/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42)
from the local Git repository to preserve the original proofs and controls.

[scan.miz](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/scan.miz) and [occurrences.miz](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz) prove eight
conditional laws and initial cases on [processor #149](finite-data.md#replaying-the-loop-proofs).
They isolate the mathematical work for [O §20.5.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#2051-loop-invariants-invariant).
The Algorithms still need their own initialization, preservation, exit
and normal-return checks with the actual language operations.

**Search.** For each Var fix its single position (h,d), its anchor
e = d+d and the nonzero row w. At the head (i,j), the projection of
`pilot_seen` onto this position is h ∈ i or (h = i and e ∈ j).
`pilot_cursor` requires w exactly on the covered side and zero elsewhere.
Under single-position coverage, functional lookup and binding uniqueness,
this suffices for both parts of `pilot_scan`. The identification of
the position and w is still an input obligation.

| Checked step | Inputs and conclusion |
| --- | --- |
| PilotScanStart | At (0,0) the stored zero works for every position. |
| PilotScanStep | Use the successor membership equivalences at e for j → k → l and exclude the skipped odd slot k in the matching group. Irreflexivity at i and j rules out a prior hit at the current position. A hit stores w. A miss preserves the old value. Both establish the cursor condition at (i,l). |
| PilotGroupStep | At the end of a matching group require e below its anchor count. The successor law at h makes the covered side identical after advancing i and resetting j. |
| PilotScanExit | At the group count n, h ∈ n forces w, ruling out an empty return for nonzero w. |

For example take the client's Y at anchor 2 in group 0. The cursor
at (0,2) still carries zero, at (0,4) carries w and at (1,0) keeps w.
For a provider parameter hit the later inner group must also preserve w.
These are hand instances. Establishing byte comparison iff the current
position matches, even lengths, the successor instances for `pc_add`,
bounds and traversal of the finite lists remains open.

**Node table.** Fix a single unit, group list and guard serials. A is a
set relation of admissible (node, row) pairs. C is a candidate pool.
The intended A uses the entire right side of the row condition in
[PilotTermPrefixDef](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/terms.miz), including every candidate at a Var.
C may contain extra entries. For instance one could include zero and
all rows constructed from the visible groups at each key. The actual
sets and both links to the input still have to be supplied. The guards
x ∈ {i,x} and y ∈ {y,i} admit all values, even when a coordinate repeats.

* **PilotConstruct.** Assume n natural, distinct type tags, availability
  in C and A of a zero or recognized binding at each key, and a common
  choice for each pair of admissible values there. The latter can use
  any one actual candidate since both values must work for all of them.
  For non-Var rows it uses the zero branch. The quantified witnesses do
  not authenticate those tags or candidates. The proof derives functionality
  of A on n and separates the admissible in-domain pairs inside C.
  It supplies both coordinates for graph shape and a value at every key.
  This constructs a sequence contained in C without assuming a table
  already exists. It still assumes local availability, including the
  membership of each offered row in A.
* **PilotFitsFamily.** For any family F of sequences that fit A, use
  functionality of A at each key. Every two sequences agree at every key.
  This part does not use `pilot_ext`. With the additional sequence
  extensionality law the proof yields the [PilotCall](tables.miz) family
  condition. The law needs the graph-shape and totality argument above
  and TG extensionality. F may be empty or incomplete. The caller still
  needs F to represent **all** valid tables on the actual input.
* **PilotFitsStart and PilotFitsStep.** Given naturalness of zero the
  empty sequence fits every A. For the step require a sequence T of the
  new length m, with the old length n in m and every key of m old or n.
  Require each old-key row of T in R and the new row at n in both T and
  A. The old invariant then transfers. Functionality of T forces every
  value at n to equal the admitted one. The step applies to zero rows
  too. It needs those facts from the actual append and length update.

### From the two spelling inventories to tables

Use the [hand coordinates](#hand-expectations-for-the-coordinate-fixture)
and [the search loops in terms.miz](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/terms.miz#L114-L149).
The observations in [test_observation.py](test_observation.py) enumerate
all Var keys, their direct anchors, the original byte slices, all group
terminals (including commas and qualifiers) and type children. These
checks inspect unresolved syntax only. The following proofs take
projections as mathematical inputs. They still need a derivation from
`pilot_provider_match` and `pilot_client_match` on a `SrcInput`.

**Spelling and coverage.** Let V be the Var keys and D a graph on V
reading the spelling of each use. Choose distinct byte sequences f, g, h
for the three binders in visit order. In both units f and g are X and Y.

| Unit | h | Keys and values of D | Group and even anchor visited |
| --- | --- | --- | --- |
| Provider | x | 7 ↦ h, 8 ↦ f, 10 ↦ h, 11 ↦ g | (0,0), (0,2), (1,0) |
| Client | Z | 5 ↦ f, 6 ↦ g, 8 ↦ g, 9 ↦ h, 12 ↦ f, 13 ↦ h | (0,0), (0,2), (0,4) |

[The two domain guards](spellings.miz) exclude additional uses. From the
listed reads and graph assumptions, `PilotProviderWords` and
`PilotClientWords` cover every key in V. `PilotClassify` uses
functionality to partition n into the three spelling classes X, Y, Z and
the remaining keys N. Each class is bounded by n. No binding has to be
looked up in D.

**Visits.** [PilotMatchedBytes](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/walk.miz) supplies the candidate at
the projected group slot when the two Code token reads have equal
bytes. Keep the module qualification for `PilotAtDef` when connecting
the [slot predicate `pilot_at_slot` in walk](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/walk.miz#L10) and the
[function `pilot_at` in cursor](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/cursor.miz#L32).
At a call the anchor graphs A and U must come from the group and
use, T must be the token graph and e must be `pc_add(d,d)`. The converse
requires identifying both anchors and both spellings for an arbitrary
candidate. `PilotThreeVisits` takes a read of D at a key of V and three
nonzero proposed rows. It derives which spelling matches and proves
existence and uniqueness of the visited position, both intermediate
rows l and m, and the final row r. A miss copies the row. A hit must
find zero, even if two binders would write the same row.

For each visit history and its position, `PilotProviderScan` and
`PilotClientScan` prove [the cursor predicate](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/scan.miz) at **every**
boundary below. The group transitions keep the stored row. The two
theorems state the exact membership and inequality premises on the
ordinals, including the parameters four and six.

| Unit | (group, anchor) ↦ stored row |
| --- | --- |
| Provider | (0,0) ↦ 0, (0,2) ↦ l, (0,4) ↦ m, (1,0) ↦ m, (1,2) ↦ r, (2,0) ↦ r |
| Client | (0,0) ↦ 0, (0,2) ↦ l, (0,4) ↦ m, (0,6) ↦ r, (1,0) ↦ r |

The remaining link to `pilot_single_position` must show that the group
list and anchor lengths give exactly these slots, that doubling and the
two increments reach them, and that there are no other candidates. The
history is a relation on three visits. Loop execution, termination and
refinement of the actual reads, byte tests, tag selection and updates
remain open.

**Construction.** [PilotOptionsAt](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/columns.miz) gives the exact lookup
in the union of four products. Pair X, Y and Z with the singleton of
their respective binding row, and N with the singleton of zero.
`PilotInputRows` constructs that relation A from a partition and the
binder coordinates. The first two rows share a group and a set type
child. The third uses its own coordinates with the guard serial selected
by its type tag. Require a non-Var tag for the unused fields of the zero
witness. At every key the proof supplies a row and a common choice for
any two rivals. This gives `pilot_pool A, A, n, o, s` and
`pilot_common A, n, o, s` with no pre-existing table or candidate pool.
`PilotScanRow` places the result of the walk at this same key of A, or
zero outside V. The graph, binder data and tag facts still have to be
obtained from the matched inputs.

For [PilotConstruct](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz) use C = A, natural n and distinct
object and notation tags. The application here explains how the checked
statements fit together. A single checked derivation from the two
Structures, including equivalence with all of `PilotTermPrefixDef` and
the append properties, is still missing.

**Whole tables.** [PilotSequenceExt](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/unique.miz) proves `pilot_ext` at
every length and proves `pilot_family` for any set of tables fitting one
functional A there. For a member p of either sequence, graph shape
supplies its key. Totality on the other side supplies a value there.
Agreement identifies the rows. Keeping the pair equation under
`not p in fol_zero` retains its witness until the proof uses emptiness.
Both sequences equal their intersection, hence each other. This handles
empty sequences too. A family may be empty or incomplete. Identifying
the family of **all** valid tables on each actual input is separate.

#### Reproduce the input proofs

Set `UPSTREAM` and `BASE` to absolute Git repository paths containing
[processor #153](https://github.com/aabaa/mizar-evo/commit/ba58aed1ff44629aced6eb8417f38b56e65bb909),
[Base #4](https://github.com/aabaa/mizar-evo-base/commit/e8b18b28620e8864d9b3e2708c38e61d24ae0771)
and the [Base #5 candidate](https://github.com/aabaa/mizar-evo-base/commit/20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab).
From the Formal root with the offline Cargo dependencies available run

```sh
P=tests/parsing/subsettrans
python3 -m unittest discover -s "$P" -v
bash -O nocasematch "$P/proof-checks.sh" --inputs-153
```

[inputs.sh](comparison/inputs.sh) archives each Base revision unchanged
under the scratch workspace. The [prefix client](../../../formal/foundation/base_prefix.miz)
uses the statement in [collection_lemmas](../../../formal/foundation/collection_lemmas.miz)
and restricts R with m × range(R). This includes rows whose values lie
outside m. The client against #4 must stop at `load: path.UnknownModule`.
The comparison against #5 uses its public module and no manifest edits
in Base. This does not change the dependency pin or admit the packet.

Check local and imported sequences separately. Require exit zero and
empty stderr for each positive, with 66, 70, 216, 237 and 267 items for
the prefix, spellings, walk, uniqueness and columns respectively. The
script records both streams and status in the printed directory. For
each edit below require successful loading and collection at the same
count followed by `kernel.theorem.unproved` and exit 1. Removing a
citation or damaging a witness tests the submitted proof. It need not
make the theorem false.

| Edits | What the edits test |
| --- | --- |
| no-range, no-product, no-intersection, no-pair, no-unordered, wrong-cut | Check each of the five citations. Using n instead of m retains the old row when n = 1 and m = 0. |
| provider-word, client-word, foreign-use, ambiguity | Repeating the earlier read leaves a later use unconstrained. A further key could have a fourth spelling. Equal g and h would let a key occur in two classes. |
| wrong-anchor, duplicate, empty-last | The use anchor graph need not contain a group slot. Repeating f on the third visit hits twice for f and misses h. A zero third row loses a last hit. |
| [absent](comparison/inputs.sh#L82) | Removes the explicit `q in V` guard from [PilotThreeVisits](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/walk.miz#L64-L86) and its assumption. The retained read still forces membership. |
| reset, client-end | Resetting to zero loses a provider parameter. Retaining m at the client exit loses the Z hit. |
| arbitrary, no-left, no-right, off-key | Different singleton sequences can disagree. Without graph shape a side can include junk. Reversing the empty guard loses the pair equality. |
| [free-table](comparison/inputs.sh#L91) | Replaces `pilot_tables(F,A,n)` with `pilot_tables(F,F,n)` in [Families and Inputs](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/unique.miz#L54-L75). The proof still tries to derive that each table fits A. |
| crossed, spare, tag-choice, stale, visit-key | Swapping the first row, losing N, freeing the object serial or offering the first binder for the second class breaks the lookup or the proof witness. Substituting g for h in the last class can discard the third hit. |

For `absent` and `free-table`, the Kernel refusals concern only the
edited proof attempts. The retained premises rule out counterexamples
for the following reasons.

* In `absent`, [`pilot_words(V,D,f,g,h)`](spellings.miz#L22-L28) gives
  `fol_graph(D,V)`. The retained [`fol_value(D,q,B)`](../../../formal/fol/syntax.miz#L213-L229)
  puts `(q,B)` in D. Graph shape gives `(q,B) = (i,x)` for some i in V.
  Injectivity of the [Kuratowski pair](../../../formal/fol/syntax.miz#L24-L27)
  gives q = i, so q is in V even without the explicit guard.
* In `free-table`, [every set in F](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz#L169-L173) must be
  a [sequence fitting F](https://github.com/aabaa/mizar-evo-formal/blob/0c58bb9a0abbaecb6578fff2390e4731e6d5ab42/tests/parsing/subsettrans/occurrences.miz#L8-L18), so any such table has
  [natural length n](../../../formal/fol/syntax.miz#L219-L235). If n is
  positive, the table has a row `(0,x)`. Fitting F puts that pair in F,
  so it too must be a sequence. But `(0,x) = {{0},{0,x}}` contains
  `{0}`, whose only member is empty.
  Every member of a Kuratowski pair is nonempty, so `{0}` cannot be a
  pair. Thus graph shape rules out any table in F at positive length.
  At length zero every sequence is empty and all agree. If F is empty
  or has no set members, [family agreement](tables.miz#L199-L204) is vacuous.

## One pending sequent

[The #60 handoff](https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7773295401)
uses the same pair. [Reference generation](reference.miz) takes only
the independent inputs and V, the complete candidate lists for the three
lookups. V must contain exactly positive primitive membership in the
definition environment, the fresh predicate at the pattern and its
separate defining label in the importing environment. Preserve operand
order 0,1 and empty actuals. Extra candidates, swapped arguments, an
antonym, a foreign source ID or the pattern in the label slot must fail.
The pair fixes the written names and roles. These checks still require
an authenticated lock, complete prelude, visibility and freshness.

Use the binding and type leaf of each Var. Number predicates object,
set, membership and subset 0 through 3, with arities 1,1,2,2. Read
each argument from its own occurrence row and locate the entire
[term row](#from-matched-inputs-to-reference-terms) in the innermost-first
frame. A misplaced or missing row fails before closure. These are hand
expectations for [E §§9.7–9](https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/09.predicates.md#L127-L192) and [§14.7.5](https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/14.formulas.md#L257-L267).

| Scope | Bound variables starting at 0 | Ordered argument indices |
| --- | --- | --- |
| Head of the equivalence | Y, X | Sub(1,0) |
| Definiens | x, Y, X | μ(0,2) and μ(0,1) |
| Client | Z, Y, X | Sub(2,1), Sub(1,0) and Sub(2,0) |

The sole conditional row carries the five application sites, separate
citation, one premise D and goal T. Retain the guards O and S even if the
interpretation makes either universal.

```text
D = ∀X Y. (S(X) ∧ S(Y)) ⇒ (Sub(X,Y) ⇔ ∀x. O(x) ⇒ (μ(x,X) ⇒ μ(x,Y)))
T = ∀X Y Z. ((S(X) ∧ S(Y)) ∧ S(Z)) ⇒ ((Sub(X,Y) ∧ Sub(Y,Z)) ⇒ Sub(X,Z))
```

A fresh unconditional predicate needs no functor existence or uniqueness
row. [O §17.3.4](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md#1734-inhabitation-evidence-and-existential-registrations)
supplies the bare object and set cases under the core assumptions.
Admission of D still requires checking its body in the old signature,
parameter types, source order, extension and exact declaration identity
before using the label. Neither the theorem nor a successful export can
license D.

[The narrow Translation Checker](check.miz) regenerates R. It checks
closed FOL formation, both occurrence tables and the ordered prerequisite
list. Exact equality of the complete one-row sequences, including origins
and the full premise list, gives the identity basis 0 ↦ 0 for [P ⇒ R][remaining].
There is no rule for dropping or duplicating a row or adding T to its
own premises. The second bit requires the same input key, exact export
and receipt together. A different receipt leaves the translation test
unchanged. A missing introduction license must block translation even
with a matching receipt.

Only translation requires an external binding of the **entire**
production projection to its bytes. Both bits require the same input key. Source admission, introduction, projection
fidelity and strict Kernel replay are explicit external premises. The
sets recording them must be independently established and tied to the
actual invocation. No self-reported success flag, caller-chosen subset
of P or arbitrary normalized row supplies such evidence. This draft
does not convert #88 wire data or extend the S0 entry in `tv_check`.

## Replay

From the Formal root, run the observation tests with Python 3.12.

```sh
python3 -m unittest discover -s tests/parsing/subsettrans -v
```

The [singleton caller](calls.miz) now imports the [Algorithm](read.miz#L1-L25).
Its [graph proof](singleton.miz#L190-L195) uses only mathematical imports.
The historical probes use the original 23-line Algorithm prefix.
Appending 0 gives length 1.
Expect two raw zeros, `lib_some(fol_zero)` at 0 and `lib_none` at 1.
The caller excludes 2. The [external observer](finite-data.md#selected-set-algorithm)
passes 2 to the generated entry to check refusal before any read.
To replay the comparison probes from the repository root,
set `UPSTREAM` to the processor repository. The receipt probe needs the
Vampire executable below at `.tools/provers/vampire-4.9/vampire` in that
repository. Both scripts use private targets and print the retained directory.

```sh
bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --pilot-142
bash -O nocasematch tests/parsing/subsettrans/proof-checks.sh --pilot-148
bash tests/parsing/subsettrans/comparison/receipt.sh
```

See [comparison commands](finite-data.md#replaying-the-two-processor-changes)
for the [public Boolean caller and its controls](finite-data.md#public-boolean-caller)
and `--tables-149`. The public probe also exercises the set-valued
caller with the whole producer and the same 23-line entry as above.
The Boolean observer reads the two generated exports. It cannot check
all option payloads or generate the independent translation.

For the new scan and occurrence laws use the [loop proof replay](finite-data.md#replaying-the-loop-proofs).
For the [table lemmas](tables.miz) remove the index guard on an empty
sequence, allow an unrelated type tag, swap distinct group and anchor
IDs or select the object serial for a notation with distinct serials.
Replacing the index in the triple witness breaks its proof. For
`PilotRealized`, an empty valid sequence could itself be zero in the
absence of a key. Without uniqueness use two different admissible
sequences. Without the refusal guard return zero despite the valid
nonempty sequence. The linked tests change one condition at a time.

The pilot suites separate CLI and resolver outcomes from Kernel checks.
For the negative proofs take S empty and R = [0], read inside that R,
or choose x in G and B but outside A, respectively.

In `--pilot-148`, `missed` permits m = 0 on a match and `invented`
permits m = 1 without a match. For the former choose valid a,b. For
the latter let typing hold. In `provider` and `client` keep only the
named table equality and change the other output. In `partial` choose
a nonmatch with p = 0 and q = 1. In `absent` use an empty graph.
The `untagged` proof drops tag separation, and `empty` supplies the
empty set for a singleton. A rejected proof alone does not establish
a false statement. The receipt script runs
[wire mutations](comparison/receipt.rs) in an external copy of the #88
test fixture and checks syntax against the fresh workspace. The old
receipt is used only as a negative input. See [Migration](../../../README.md#migration)
for scope.

[Export](export.json.gz) and [receipt](receipt.json.gz) retain the separate
JSON bytes from one local run. The tests pin their uncompressed SHA-256s.
Use a fresh archive of E, a private Cargo target, Rust and Cargo 1.99.1,
E's unchanged Cargo.lock and the [#88 tools][tools]. The first run without
the ignored Vampire executable failed before capture. The successful run
used Vampire 4.9 with Mizar timer fix 1 and the live CaDiCaL 3.0.0 option.
From the archive root with those executables provisioned, run

```sh
export CARGO_TARGET_DIR="$(mktemp -d)" CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0
export CARGO_PROFILE_TEST_DEBUG=0 CARGO_PROFILE_DEV_DEBUG=0
export MIZAR_SAT_CHECK_CADICAL=/absolute/path/to/cadical
cargo test --offline --locked -p mizar-test --test module_imports strict_import_formal_export \
  -- --exact --nocapture > run.log
cargo test --offline --locked -p mizar-test --test module_imports strict_import
```

Strip the `strict export ` and `strict receipt ` prefixes and display LFs,
then compress each with `gzip -n -9`. A new temporary workspace changes
identities. Keep the new pair together. Compare the trees using its own
capture identities. Never reuse this receipt for another export.

For each of O and E, build [the existing probe](../../capabilities/README.md#reproduce-the-checks)
with that archive and lock, copying formal/ and tests/ verbatim under
the input root's src/. Run the following with the resulting executable.

```sh
lib01-syntax-probe "$INPUT" clean tests/parsing/subsettrans/head.miz \
  clean tests/parsing/subsettrans/group.miz \
  clean tests/parsing/subsettrans/words.miz \
  clean tests/parsing/subsettrans/cursor.miz \
  clean tests/parsing/subsettrans/restricted.miz \
  clean tests/parsing/subsettrans/whole.miz \
  clean tests/parsing/subsettrans/rows.miz \
  clean tests/parsing/subsettrans/terms.miz \
  reject tests/capabilities/invalid_return.miz
lib01-syntax-probe "$INPUT" observe formal/fol/syntax.miz \
  observe formal/foundation/integers.miz observe formal/foundation/collections.miz \
  observe formal/foundation/data.miz observe formal/source/syntax.miz observe formal/source/parsing.miz
```

The probe supplies direct lexical summaries. It checks files individually
without linking or type checking imports. The fixture sources and captures
retain the [Base][base-license] and [processor][processor-license] MIT terms,
copyright 2026 Kazuhisa Nakasho and 2023–2026 Mizar Evolution contributors.

[next]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7751771449
[scope]: ../../../formal/source/environments.md#scope-judgments-over-the-unresolved-tree
[expressions]: ../../../tracer/reference-translation.md#implemented-draft-bodies
[fol]: ../../../formal/fol/syntax.miz#L96-L119
[tg]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/03.type_system.md#L202-L215
[remaining]: ../../../docs/migration-assurance.md#strict-subsettrans-pilot
[structure]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#L130-L151
[constructor]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L257-L279
[whole]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7742066605
[layout]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/02.lexical_structure.md#L29-L32
[tokens]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/02.lexical_structure.md#L49-L64
[application]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L321-L347
[module]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L418-L449
[theorem]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L678-L698
[handoff]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7738205880
[binders]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7741299569
[contracts]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L615-L618
[parameters]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L449-L469
[variables]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/14.formulas.md#L154-L161
[qualified]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-parser/src/module.rs#L2224-L2265
[quantified]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-parser/src/module.rs#L10219-L10260
[decision]: https://github.com/aabaa/mizar-evo-formal/issues/15#issuecomment-7738178277
[pair]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-test/tests/module_imports.rs#L805-L938
[pred]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/09.predicates.md#L21-L33
[lex]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/02.lexical_structure.md#L223-L246
[imports]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/12.modules_and_namespaces.md#L50-L74
[grammar]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/14.formulas.md#L315-L344
[by]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/doc/spec/en/appendix_a.grammar_summary.md#L668-L687
[base]: https://github.com/aabaa/mizar-evo-base/blob/28693cac0365e472edeb4df3bbafebd4080bfffb/foundation/src/subset.miz
[workspace]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-test/tests/module_imports.rs#L23-L84
[export]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/crates/mizar-driver/src/frontend_adapter/vc.rs#L80-L100
[tools]: https://github.com/aabaa/mizar-evo/pull/88
[base-license]: https://github.com/aabaa/mizar-evo-base/blob/28693cac0365e472edeb4df3bbafebd4080bfffb/LICENSE
[processor-license]: https://github.com/aabaa/mizar-evo/blob/9a1ca42bbf29c1658fd166f067527a658d2b3b9e/LICENSE
