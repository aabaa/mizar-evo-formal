# One exclusion clause for eligibility and storage

Unsigned author comparison for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39),
FullTruthTableTseitin/v1 and FOL-04/v1. The linked comparison checked three
independent prerequisites. **All five original encoding targets and all nine
evidence targets remain open.**

[SatBlockDef](encoding.miz#L201-L212) binds C twice. A row b qualifies
using some exclusion set satisfying `rup_literals(V,C)`. A numbering
entry for b requires some exclusion set stored at j in L. For the same X
and b, [SatExclusionStored](exclusion.miz#L124-L175) supplies **one C**
satisfying both requirements. It takes the stored witness and transports
legality from the first witness by equality. The proof needs both
existentials. It does not construct either from X and b alone or establish
the rest of the block.

| Index in 13-join | Checked argument |
| --- | --- |
| 81 | [SatExclusionUnique](exclusion.miz#L12-L70) proves equality of any two exclusion sets for the same X,b. Their set members agree by the exact four-witness test. Both `fol_set_members` guards are needed to extend the comparison to objects. This works for arbitrary input relations, including empty and repeated rows. |
| 82 | [SatExclusionInsert](exclusion.miz#L74-L101) supplies j, v, bit and sign to that test. The reads use the same index j. Any Boolean sign different from the read bit puts the literal (sign,v) in the given C. |
| 86 | [SatExclusionStored](exclusion.miz#L124) joins the two witnesses at the supplied j. This gives no uniqueness of j. Equal clauses at different positions remain possible. |

The four private predicates name the literal test from
[SatExcludeRowDef](encoding.miz#L191-L196), the two existential clauses
above and their conjunction with one witness. No representation or original
definition changed. Row 82 supplies the membership step at
[PlanSatExclusionTruth line 133](encoding_lemmas.miz#L122-L137) once the
actual bit and its Boolean guard are available. The equivalence with clause
truth remains unproved. No open theorem occurs in the comparison input.

## Scope and reproduction

Formal parent `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [specification pin](../../docs/upstream-spec.md) stays at
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, including
[Chapter 16 §16.2](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md).
Predicate parentheses remain pending there. The comparison used only the
prebuilt [#254 processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and the indexed imported probe with a fixture snapshot. Shared processor
and fixture errors remain possible. No build, standalone check or pin run.

The offline review used the saved #39 criteria, the [#37 plan](../proof-plan-evidence.md#encoding-structure-before-semantics),
the original files, merged #148–184 history and checker proofs, and local
#39 graph and formation reports. The mainline RUP proofs cover graph,
scan and transition steps. [EcKeyEquality](../../checker/rup_transition.miz#L12121-L12186)
provided the object comparison pattern. The [historical exclusion attempts](../../README.md#migration)
were left untouched. The available order 40 record identified the earlier
P run, but contained no proof, collector diagnostic or candidate report.
Overlap with that unpublished work could not be independently checked.
No earlier package was submitted for comparison.

The research archive contains the exact driver, original files, input
packages and per-run byte maps. The accepted fragment is a suffix for the
following comparison package. Line ranges are inclusive, with LF endings.

* Use the saved vocab07 Cargo fixture (edition 2026, empty src/lib.rs).
  Use [syntax.miz](syntax.miz#L1-L351) lines 1–351 and all of [rup.miz](rup.miz)
  under src/fol/.
* For src/fol/encoding.miz use `import .syntax;` followed by lines
  173–177 of encoding.miz, one blank line and lines 189–196.
* For src/fol/exclusion.miz use `import .syntax, .rup, .encoding;`, one
  blank line, [collection_lemmas.miz](../foundation/collection_lemmas.miz#L115-L188)
  lines 115–188, one blank line and the entire [fragment](exclusion.miz).

The author command was `python3 -B ../evidence/research/run.py 13-join`.
From the assembled package the driver invoked the following command with
IMPORTED denoting the recorded absolute path. The complete environment
and UTC interval are in author/13-join/invocation.json.

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.exclusion indexed </dev/null
```

Single worker, offline. Exit 0, 87 items, Kernel schema 1, step traces
at 81, 82 and 86, zero release registration views, empty stderr.

| Bytes | SHA-256 |
| --- | --- |
| imported | `6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd` |
| Fragment | `7c2d8504c577037cee05191d861846e40c0c6c6efd979bdc64b6195a071d8cc6` |
| Assembled entry | `6417ecd5d291e6bf81ad8de65c4f954e1637c3ebdf3d23d69278e27df169cbf5` |
| stdout | `1c22636c592aeb4a8e6df8968da43db9c3f1d0d2cb1478ec257f8bf02ea386cc` |

## Stopped routes and controls

There were 16 distinct inputs. Only 13-join counts. Passes 01 and 06
are overlapping prefixes. The failed extensions below supply no proof
credit. The probe gave no failing proof line.

* 02–03 tried to bound all produced literals by the two signs times the
  range of X. Reordering the witness conditions did not close the bound.
* 04–05 combined literal decoding and a mismatch-to-truth proof. The
  second separated valuation typing. Both stopped in the Kernel.
* 07 tried to derive complementary signs from a repeated ID with unequal
  bits. Collection stopped at `subset.source.unsupported_or_inconsistent`.
  The block lacked the [required witness step in this comparator](https://github.com/aabaa/mizar-evo/blob/8e2656332727cea9d1db689732bab06e8b6cd202/crates/mizar-checker/src/source_sequent.rs#L4021-L4026).
  08 supplied the two literals and 09 separated the Boolean cases.
  Both collected and stopped in the Kernel.
* 14–15 tried to combine storage, membership and universal uniqueness in
  one existential conclusion, directly and via a private predicate. Both
  stopped in the Kernel. All Kernel failures gave `kernel.theorem.unproved`.

Controls 10–12 mutate 06. Control 16 mutates 13. All collected and
exited 1 with `kernel.theorem.unproved`. The following counterexamples
are by hand. Write [x,y] for the two reads at indices 0 and 1.

| Control | Why the altered claim fails |
| --- | --- |
| 10, use X as the second bit row | X = [1], b = [0] gives opposite singleton signs for b and X. |
| 11, require equality of sign and bit | The same row excludes (1,1). It has no (0,1). |
| 12, read b at v | With X = [1,2], b = [0,1], index 0 and v = 1, the wrong read permits (0,1). Only (1,1) and (0,2) occur. |
| 16, read L at b | Take empty X,b,C and V, and L containing just the pair (1,C). Both premises hold at j = 1 and L has no row at b = 0. |

**Next independent hypothesis.** Given a length-r sequence X of IDs in
V and a valuation g on V, there exists a unique b satisfying
`sat_bits(b,r)` whose reads satisfy `b[i] = s` iff some v has
`X[i] = v` and `g[v] = s`. Separate pairs in r × fol_two and use graph
totality and functionality twice. This constructs the actual coordinate
row even for repeated IDs and an empty sequence, independently of any
exclusion set, literal decoding or block enumeration. It was not run.

No solver, pilot or semantic execution, evidence admission, R generation,
P ⇒ R validation or qualification change. Independent root audit and
Draft review remain pending. HOLD, WAIT and NO-RETEST remain in force.
