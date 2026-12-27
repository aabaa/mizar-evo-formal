# Ordered conjunction in a finite translation graph

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39), ASSURE-06/v1,
SRC-06/v1. **Seven auxiliary proofs passed the linked comparison.**
Construction from source alone and equality of arbitrary competing graphs
stopped at intake. All 19 [typed targets](translation_lemmas.miz) stay open.
This is unsigned author evidence. Independent root audit is pending.

## Relation and checked results

Use N for I.nodes and write H[i] = x for [fol_value](../fol/syntax.miz#L213-L244).
The [arm](conjunction_graph.miz#L4-L16) is the existential part of
[TrFormulaClauseDef](translation.miz#L66-L82) selecting src_and. It requires
slots 0 and 1 at u with respective keys i and j, reads H[i] = x and H[j] = y,
the conjunction kind, and p = fol_and(x,y). The slot and value witnesses
are local to this arm. Its identification with the original disjunct is by
inspection. [FolAndDef](../fol/syntax.miz#L131-L134) encodes an ordered pair.
Semantic commutativity would not justify swapping its coordinates.

| Case 08 index | Checked statement and argument |
| --- | --- |
| [270](conjunction_graph.miz#L26-L75) | TrAndSite starts with fol_graph(N,X), N[u] = src_node(q,s,src_and,A,C,d), fol_sequence(C,n), C[0] = a and C[1] = b. It derives the kind and both exact [slots](environments.miz#L39-L51) using TrFixSlot. The singleton guards include every set. |
| [271, 273](conjunction_graph.miz#L79-L221) | TrAndCoordinates and TrAndCode take this site and any graph H with H[a] = t and H[b] = v. TrOperandAt fixes each coordinate of any arm witness. Thus p = fol_and(t,v), even if the values coincide. |
| [275](conjunction_graph.miz#L224-L281) | TrAndRead uses tr_and_graph(N,u,a,b,t,v,H). This requires a finite map on exactly {a,b,u}, the two operand reads and **some** parent read satisfying the arm in H. For every z, H[u] = z iff z = fol_and(t,v). It identifies the parent value across all such graphs. |
| [276](conjunction_graph.miz#L285-L348) | TrAndWrite adds u to any finite map T on D with u outside D and the two operand reads. The actual lib_write of fol_and(t,v) satisfies [lib_put](../foundation/collections.miz#L87-L109), preserves both operands and witnesses the arm in the output. Every old read is retained in both directions. |
| [278](conjunction_graph.miz#L353-L435) | TrAndFinish gives existence for the same tr_and_graph relation as 275 from a map on {a,b} with the requested reads, the site and u distinct from a and b. No parent value is assumed. |
| [282](conjunction_graph.miz#L437-L567) | TrForkClose takes the site, a negation at a with slot 0 pointing to c, false kinds at b and c, and a finite T on D missing u with reads T[c] = T[b] = fol_false and T[a] = fol_not(fol_false). It constructs H on D ∪ {u} with all three reads and H[u] = fol_and(fol_not(fol_false),fol_false). It rebuilds the negation arm using c in H and witnesses the conjunction arm using a,b in H. D may contain unrelated keys. |

The nine private predicates name conditions and witnesses over existing
sets. No original definition changed. The partial map inputs of 276, 278
and 282 are explicit local hypotheses. None assumes tr_translation, and
none discharges construction of those inputs from alignment and context.

## Exact outstanding claims and informal arguments

For the node and ordered children of 270 and u distinct from a,b, the
intended raw statement for arbitrary t,v is

    (there exists H with tr_and_graph(N,u,a,b,t,v,H)) iff (a = b implies t = v).

Any two such H must be equal. Informally, start at the empty map and
write a ↦ t and then b ↦ v. For equal keys the second value agrees by
the right side. Otherwise the first read survives. Apply 278. Conversely
functionality forces agreement at a repeated key. By 275 the two parent
reads agree. Together with the child reads this exhausts the domain, so
row transfer and PlanGraphEquality give equality. **The empty-map and
whole-graph steps remain mechanically open.** Repetition here concerns
raw maps only. [SrcLinksDef](syntax.miz#L511-L528) requires child-before-parent
order and excludes repetition across different child positions.

For the asymmetric tree take distinct occurrences c,a,b,u with the node
of 270, false kinds at c,b and the negation kind at a with slot 0 equal
to c. No translation or code is supplied. The intended graph on precisely
{c,a,b,u} has rows in construction order

| Key | Code |
| --- | --- |
| c | fol_false |
| a | fol_not(fol_false) |
| b | fol_false |
| u | fol_and(fol_not(fol_false),fol_false) |

Informally [#307](https://github.com/aabaa/mizar-evo-formal/pull/307)
constructs the first two rows from empty. Write the fresh sibling b,
retaining c and a by TrKeepChild, then use 282. These four reads determine
the map by functionality and exact coverage. **The sibling insertion and
composition with #307 stopped.** Only 282 checks the final step with all
three earlier reads supplied. No credit for an unconditional construction.

[TrTranslationDef](translation.miz#L85-L103) still requires S0 alignment,
the exact binder context, finite coverage of all and only term and formula
occurrences, sorts, scoped FOL formation and all clause obligations at
every read. Derivation of local hypotheses, case separation and preservation
of arbitrary earlier clauses are open. There is no result about parsing,
source truth, pilot execution, R generation, P ⇒ R validation or qualification.

## Reproduction and stops

Formal parent 94a252c69d40df8a67623819ed0169b890e5fdd4, tree
e2266a27ea95aac77056e7513046e82547390684. Unchanged
[specification pin](../../docs/upstream-spec.md)
22d63fd0673b9b00e589ef4c363f67ca350277ec, especially
[§§14.5.2, 14.7, A.14](translation.md#authority-and-fragment) and Chapter 16.
The predicate-parentheses caveat remains. Dependencies use SRC-01/v1.1,
SRC-02/v2 E1, LIB-01 and FOL-01. This uses the existing bounded
[comparison processor](https://github.com/aabaa/mizar-evo/commit/8e2656332727cea9d1db689732bab06e8b6cd202)
and built-in basis. Shared fixture and probe errors remain possible.

Use the archived [#287](https://github.com/aabaa/mizar-evo-formal/pull/287)
case 10 package including [#278](https://github.com/aabaa/mizar-evo-formal/pull/278)
excerpts. Keep Cargo files, src/lib.rs, fol/{syntax,binding} and
foundation/{integers,collections} unchanged. To the 112561-byte entry
src/fol/binding_finite_leaves.miz append LF, the complete 9320-byte
#307 negation_graph.miz, LF and this [proof suffix](conjunction_graph.miz)
starting at byte 121883. No prior entry ran alone. The initial coordinate
transport and write proofs adapt #287's patterns. No prior provider counts
as a new result. Only the assembled entry was checked, without a standalone
suffix, full typed import, official pin check, build or reusable receipt.

Case 08 ran offline with the stripped environment in command.txt, one
worker, from the saved package. IMPORTED denotes the recorded probe.

```sh
/usr/bin/taskset --cpu-list 3 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$IMPORTED" fol.binding_finite_leaves indexed </dev/null
```

2026-12-26 23:56:39.113948893–23:56:44.010576207 UTC, exit 0, 283
collected, Kernel schema 1, zero registration views, empty stderr.
The seven theorem indices have proof steps. The unsigned author archive
in ../evidence/conjunction contains exact sources, packages, historical
tool metadata, commands, UTC endpoints, exits, raw streams and hashes.

| Asset | SHA-256 |
| --- | --- |
| Probe | 6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd |
| #307 prefix before LF | 069e9e52ccf6edbc6c03d71a6179fd06af573f5336196fcce0e5a9ead8d1a8e1 |
| Candidate | a2c831927d94fd77fea6c53a9b977a78cdbc29509cd4ee29be7f22c4e4bb89c6 |
| Entry | df8e15bd54bb264b04aaea6542b4d2d68fdda599ade1b8471fc47d9a606a2cf1 |
| Stdout | 863e6d25829b1777d073af816f497888e8d45d341190091955afac8e25e5215e |

Thirteen distinct inputs. All failures exited 1 without a failing line.
Intake below means subset.source.unsupported_or_inconsistent.

| Cases | Outcome |
| --- | --- |
| 01, 05 | Overlapping passes at 269 and 272 items on the #287 prefix. Count only 08. |
| 02–03 | Whole-graph transfer via a shared-read lemma and then inline key cases both stopped at intake. |
| 04 | Collected 272, kernel.theorem.unproved. Separating retained reads and existential witnesses passed in 05. |
| 06–07 | Construction from empty with repeated-key compatibility, then literal agreement and separate necessity, stopped at intake. |
| 09–10 | Inserting the sibling and eliminating #307's existential, then separating projections and freshness, stopped at intake. |
| 11–13 | Independent alterations of 08 each collected 283 and returned kernel.theorem.unproved. |

By hand, 11 reverses the read code. Distinct operands give different
ordered pairs. In 12 both source slots point to a, leaving b arbitrary.
Taking b different from a contradicts the claimed slot-one result on this
raw input. In 13 omit the grandchild read and take D = {a,b} with all
four keys distinct. The output domain then cannot contain c. These
arguments supply the expected refusals. A refusal itself proves no
counterexample. No pin, Kernel, TCB, axiom or admission change.
