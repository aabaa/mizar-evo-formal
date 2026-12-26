# Agreement of supplied substitution assignments

Unsigned [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) author
comparison, FOL-02/v1 and FOL-03/v1 over FOL-01/v1, 2026-12-26 UTC.
Formal parent `b192d3bdfdac3c5dfe4df0cfef6ec03626bfa482`, tree
`5a41f74af4b3ecd62918f20e45cd583c6e659beb`. The [language references and
predicate-parentheses caveat](semantics.md#authority-and-assumptions)
at pin `22d63fd0673b9b00e589ef4c363f67ca350277ec` apply.

**Two supplied source assignments agree if their observations agree on
the actual images of mapped source keys.** The [proof](model_assignment_agreement.miz)
keeps the same substitution graph R and target assignment g throughout.
[ModelAssignmentSubstExistsUnique](semantics_lemmas.miz#L41-L48) remains open.

## Correspondence to the original rule

Fix the intended target (S,M,J,d,g,b) with D = M.domain and the same root
stack b throughout. Write T(x,y) for fol_value(T,x,y). In the set comparison
V(r,v) records a supplied observation of term r with value v. The term is
the actual second coordinate of R at a, never the free ID in its place.
S, M, d and b are implicit in the intended reading of V. The proof establishes
no association of an arbitrary V with that target.

* [FolAssignmentSubstDef, lines 279–282](semantics.miz#L279-L282) requires
  an assignment h on G. For every a in G and every h(a,v),
  [the row rule](model_assignment_agreement.miz#L10-L23) requires either
  a in A with some r satisfying R(a,r) and V(r,v), or a outside A with
  g(a,v). This replaces just the evaluation test in the row. The rule
  runs from the supplied h read to the branch.
* [FolSubstitutionDef, lines 169–176](binding.miz#L169-L176) uses H = J.
  [The graph comparison](model_assignment_agreement.miz#L25-L32) requires
  fol_graph(R,A) and G ∖ A ⊆ J. No inclusion A ⊆ G is required.
  [Both assignments](model_assignment_agreement.miz#L2-L8) retain exact
  graph domains and values in D. The general results need no finiteness
  of D, G, J or A.
* [The specialization](model_assignment_agreement.miz#L549-L654) adds
  fol_context(A) and uses [FolAssignmentDef](semantics.miz#L54-L59)
  unchanged for g on J and h,k on G. These original predicates already
  require [finite natural contexts](syntax.miz#L246-L250).
  The specialization adds no finiteness requirement on D.

## Checked arguments

Indices refer to the assembled comparison sequence, starting at zero.

| Index | Theorem | Argument |
| --- | --- | --- |
| 70 | [ModelImageAtKey](model_assignment_agreement.miz#L35) | Given a in A and R(a,r), functionality identifies any existential image t with r. Conversely r witnesses the image read. |
| 71 | [ModelPullbackRow](model_assignment_agreement.miz#L82) | Recover v in D and the two alternatives at the very same h(a,v). |
| 73 | [ModelOutsideRead](model_assignment_agreement.miz#L128) | For a in G ∖ A derive a in J, a target read by totality and **h(a,v) iff g(a,v)**. In reverse, take h's stored value and identify it with v by functionality of g. |
| 74 | [ModelMappedRead](model_assignment_agreement.miz#L226) | For a in G ∩ A with R(a,r), **h(a,v) iff V(r,v)** assuming single-valuedness at r. Use 70 forward. In reverse compare the observation to the value already stored by h. |
| 76 | [ModelPullbackAtKey](model_assignment_agreement.miz#L335) | Compare any h(a,v) and k(a,w) at a in G. Off A use coverage and g. On A obtain r from R by totality, apply 70 on both sides and compare the resulting reads. |
| 77 | [ModelPullbackEquality](model_assignment_agreement.miz#L477) | Totality of k and 76 transfer every h row to k. [PlanGraphEquality](model_push.miz#L5-L157) uses both exact graphs on G and [object-level shape](syntax.miz#L219-L229) to exclude extra members and conclude h = k. |
| 79, 80 | [ModelAssignmentPullback](model_assignment_agreement.miz#L558), [ModelAssignmentAgreement](model_assignment_agreement.miz#L595) | Project the graph conditions from original assignments, then apply 77 to the two supplied witnesses. |

[Compatibility](model_assignment_agreement.miz#L325-L331) requires that for
a in G ∩ A and R(a,r), every V(r,v) and W(r,w) give v = w.
Taking W = V gives single-valuedness on just these images.
There is no requirement that V and W be equal, total, or graphs on all terms.
The two-witness proof uses cross-relation agreement directly. Agreement
elsewhere, including at images used only outside G, plays no role.

## Open semantic obligations

The [typed conditions](semantics.miz#L271-L283) still need the interpretation,
signature, depth, root environment and well-formedness of substitution terms.
A typed bridge must justify the link to [fol_eval](semantics.miz#L186-L204)
at precisely J,d,g,b for each used image. Even a sound subset of real
evaluation observations can omit needed reads. To cover arbitrary typed
witnesses one must account for their actual reads. Existence also requires
values in D for every needed term and formation of the entire assignment
graph. [ModelTraceExists and ModelValueExistsUnique](semantics_lemmas.miz#L12-L28)
remain open, including independence from the derivation and trace chosen.
No assignment construction, typed uniqueness or term or formula substitution
theorem follows here. No original declaration, definition, axiom, Kernel,
TCB or pin changed.

## Reproduction and evidence

Use the [10-negation package](model_formula_agreement.md#reproducing-the-accepted-entry),
including Cargo.toml, Cargo.lock, empty src/lib.rs and complete src/fol/syntax.miz.
Replace its entry with src/fol/model_assignment_agreement.miz built from
the following inclusive ranges. Insert one blank line between ranges.
Keep the final newline of the suffix. Paths are relative to formal/fol.

| Source | Source lines | Same bytes in 10-negation | New entry lines | Indices |
| --- | --- | --- | --- | --- |
| model_table.miz | 1–3 | 1–3 | 1–3 | import |
| semantics.miz | 54–59 | 12–17 | 5–10 | 60 |
| model_push.miz | 5–157 | 2015–2167 | 12–164 | 61–65 |
| model_assignment_agreement.miz | 1–654 | new | 166–819 | 66–80 |

| Input | SHA-256 |
| --- | --- |
| Prior 10-negation | `c4cba370f1fd6e95e5ba704f4f46e1e73ea1be5a858468c6e7900242673e68c8` |
| Prefix through blank line 165 | `7ff645313343dd4700102a6c7fa8730e26326a63815c8c3ebb8e4bec5ec21b50` |
| New suffix | `a0a4a0e7269ff84fa0f972fbfa8a3833f41d618c67b05a0777197fc3886a8e4d` |
| 18-assignments, 26,460 bytes | `a5cac8597ec8b63ac9ba01ca6db1d00dc1a755fd1a5f0cd093c6d7d84af1e7b3` |
| Frozen imported probe | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |

PROBE denotes the existing comparison binary at
[6a41df21970ca98c7549e5c134069dd03f91e567](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567).
From each scratch package, offline on CPU 5 with one thread and GPU visibility disabled, run

```sh
/usr/bin/taskset --cpu-list 5 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$PROBE" fol.model_assignment_agreement indexed
```

**18-assignments collected 81 items, Kernel schema 1, release registration
views 0, empty stderr, exit 0.** Elapsed 0.967 s, user 0.910 s, system
0.054 s. The eight new theorem blocks and seven private predicates checked
locally in the assembled entry with linked syntax (indices 0–59).
The probe uses a fixture snapshot. No standalone suffix check, typed
collector retry, replay of prior standalone inputs, rebuild or official pin run.

Of 24 distinct new inputs, 03, 05 and 14–18 passed. 04 stopped at
`subset.source.unsupported_or_inconsistent`. 05 used an explicit range
witness as required by the [comparison block profile](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3577).
01–02 and 06–13 reached `kernel.theorem.unproved`. The direct mapped
projection, cross-transfer, generic fibre test, graph test and separate
image-agreement attempts each stopped after one correction. Their drafts
remain in the evidence only. The checked proofs use local row implications
and compare the two supplied values at a key before transferring graph rows.

Controls 19–24 each collected 81 and exited 1 at `kernel.theorem.unproved`.
The probe identifies neither a failing line nor a countermodel.

| Control | Why the changed condition can fail |
| --- | --- |
| 19 Read V at a | The term r may differ from the ID a. |
| 20 Reverse g's coordinates | A three-cycle assigns a different successor and predecessor. |
| 21 Compare only w in r | Two distinct observations can both lie outside the term code. |
| 22 Compare V only with itself | Two single-valued relations can disagree at the same image. |
| 23 Drop object shape | An extra object changes an empty-domain graph without changing any guarded reads. |
| 24 Put k on J | With G empty and J a singleton, k can have an extra row. |

The unsigned author evidence retains exact packages, maps, source hashes,
control diffs, commands, UTC times, CPU usage, streams and exit records.
Independent root audit is pending. #188 HOLD/NO-RETEST stands. No semantic
Algorithm or pilot execution, R generation, P ⇒ R validation, push or merge.
