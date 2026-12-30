# Static review of the SRC-04 declaration key

**Draft · comparison only.** These hand cases come from the original
declaration, lookup and availability contracts and the pinned specification.
I derived the expectations before comparing them with the [design](declaration-key.md).
This is an independent derivation by the author. A separate reviewer's
[audit and receipt](../../CONTRIBUTING.md#independent-audits) remain outstanding.

## What the original inputs require

At Formal `1fa9b9a3fc7c1d8de362843dc55d40f3d5454783` the
[owner](definitions.miz#L11-L22) has eight set fields. The [SRC-04 receipt
contract](definitions.md#L35) identifies the entire declaration. Number the
fields from zero. Use an exact aggregate A with values (0,1,2,3,4,5,6,7)
in source order and B with the same values except body = 8. These are
synthetic selector inputs, with no claim of admissibility. For each ordinal
in turn also replace just that coordinate by 8. By [§5.8.4][constructors]
the named projections recover these values. Each change must distinguish
the result from A, including at 0 (identity) and 7 (coherence_request).
Reordering the named constructor arguments alone must preserve it.

[FolValueDef](../fol/syntax.miz#L213-L217) tests a particular pair.
Consequently compare **all** positions for each query, before checking the
existential in [DefAvailableDef](definitions.miz#L263-L271). In the table,
`A@i` denotes a supplied typed row. Assume A is visible and receipted,
site = 2 and no import except where varied. Positions are von Neumann
naturals unless specified. Each row is a separate hand case.

| Input or mutation | Required outcome and reason |
| --- | --- |
| No rows, query A | No position and no local witness. Import A and the result becomes true even at site 0 with the same empty table. |
| Import A, omit A from J or from visible, or use a nonnatural site | False in each case. All three common conjuncts precede the disjunction. A receipt for B cannot replace A's. |
| Only A@1 | True locally. Moving the row to 0 preserves this Boolean but breaks lookup at both 0 and 1. At site 1 the move changes the Boolean too. |
| Only A@2, then only A@3 | Both rows remain readable. Neither position belongs to site 2. |
| Only A@{1} | Retain the set as supplied. It lacks 0 despite containing 1, so fails transitivity in [FolNaturalDef](../fol/syntax.miz#L185-L204). It cannot witness local availability. |
| Only B@1 | No A row. Identity alone would invent one. Supplying A@1 as well keeps the relation functional since distinct declarations can share a position. |
| A@1 twice, then add A@2 | Repetition leaves one distinct position. Adding 2 breaks functionality even though only 1 qualifies locally. A last-write policy could lose that witness. |
| A@1 with its encoded row removed or accompanied by an extra A@0 | Loss breaks forward lookup. Addition breaks reverse lookup. Both violate the exact image. |
| Add junk, an unknown tag, a short or overlong spine, a wrong terminator or a well-shaped key outside the supplied area | Reject table correspondence even if every intended lookup agrees. Query tests alone miss unrelated entries. |
| Exchange the two unequal type fields of A | The result can encode another declaration. It cannot stand for A. A foreign owner using identical leaves must also fail to supply A's row. |

There is a separate counterexample to an unrestricted reflection claim.
[§5.8.5][ext] permits distinct descendants U,V agreeing on every base
field but differing in extra data. This is a possible model, without
asserting such descendants occur in the inputs. Give only U a row at 1.
Lookup by the common base fields would also answer for V. Give V a row
at 2 instead of leaving it absent and the source remains functional while
the shared key has two positions. Even agreement on all **stored** rows
cannot license reflection for an absent query outside the evidence.

## Comparison findings

* **Layout.** Reading from the outside gives the reserved owner tag,
  identity, kind, symbol, parameter_type, assumption, result_type, body,
  coherence_request, then ∅. These match lines 13–20 in order. Cancelling
  up to the first changed field would equate its old ordinal with 8.
  This separates all eight single changes. The tag choice gives no
  protection against a second writer reusing it for another layout.
  Such a writer violates the agreement before lookup.
* **Rows.** For the empty, singleton and duplicate cases the image gives
  respectively no pair, exactly one, and the same singleton. With A@1
  and A@2 there are two distinct pairs with one key. With A@1 and B@1
  there are two keys with one position. This agrees with both directions
  of the functionality argument. Quantifying over every member of the
  candidate set catches even junk that no pair lookup could see. This
  check belongs to table correspondence, outside the availability formula.
* **Scope.** The descendant example defeats the abstract step precisely
  where equality of keys would have to identify the writer with the
  query. The design stops at equal vectors there. The supplied set of
  indices bounds the image even when C contains arbitrary absent queries.
  For example an empty index set gives an empty image without enumerating C.
* **Site.** Only the local lookup argument changes between the two models.
  The comparison retains the set witness, both naturalness tests and
  strict membership. D remains the subject of all three membership tests.
  The import case works with an empty table. Neither a graph condition
  nor a release premise enters either branch.

## Source check and STOP

The supplied R-c `evidence/trace.md` (SHA-256
`9ae3d21301d4d04e984a62b5058a3c954ed89761e9a4ea001a791d57acc0655d`)
records the static stop against processor #391
`e569fea6ca6f1f0a26dc1eade69074967fb65e43`. The
[inventory row](structure-set.tsv#L2) identifies D at UTF-8 bytes
[11909,11910), bound at [11665,11666) in block 15. Written argument
two would occupy the set slot x in [FolValueDef](../fol/syntax.miz#L214-L216).
The binder in [DefReleaseDef](definitions.miz#L253-L261) is separate.
The new model uses the set-valued key in that slot and leaves the
original static stop intact.

The following read-only commands from the repository root exited 0.
The scope is the 13 originals from the trace, excluding the comparison
client. The inventory used an earlier, larger graph.

```bash
rev=1fa9b9a3fc7c1d8de362843dc55d40f3d5454783
files=(formal/{fol/{binding,semantics,syntax},foundation/{collections,data,integers},source/{definitions,environments,reductions,registrations,specificity,syntax,types}}.miz)
git ls-tree -r "$rev" -- "${files[@]}"
git grep -n -w -E 'def_available|DefAvailableDef|DefDeclaration|P' "$rev" -- "${files[@]}"
git grep -h '^import ' "$rev" -- "${files[@]}" | awk -F, '{n+=NF} END {print NR, n}'
git diff --exit-code fd43b57bd2edc065faa20dad4195af9913a0a914 "$rev" -- formal/{source/definitions,fol/syntax}.miz
```

All 13 blob IDs match the supplied `origin.txt`. There are 30 import
lines with 36 targets. The diff is empty for the two relevant files,
blobs `17d960a67dcc82c83ffd241c6b8ff72bebbd2ed7` and
`7576545167c12435e6bb20c243d2b9cf5e40b8eb` respectively.
Only the declaration at line 268 names `def_available`. Inspection of
the other P bindings finds sequences, environment paths, a symbol set,
registration positions and reduction candidates. In particular,
[TypOrderDef and TypActivationDef](registrations.miz#L98-L119) have set
registration keys and their own order conditions. None supplies this P.
The [example calls](definition_examples.miz#L266-L275) and
[open strictness target](definition_lemmas.miz#L86-L89) are outside
these 13 originals and provide no authenticated producer.

**Actual hookup STOP.** No writer, caller or evidence of full abstract
reflection was found for this site in the fixed inputs. The comparison
leaves those obligations open. This is static text inspection and hand
reasoning only. No prior replay, processor invocation, local or linked
mechanical check, execution, proof, R generation or P ⇒ R validation.

[constructors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L404-L434
[ext]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#L436-L457
