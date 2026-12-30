# Pending template reads at the original schema

[Formal #39 F](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8203403602),
SRC-05/v1 at [#379](https://github.com/aabaa/mizar-evo-formal/pull/379)
`7deb5121b60bd9f212274acf1f57a574209ad820`.

**[TplPendingCuts](template_pending.miz#L22-L86) passed the bounded linked
comparison. [TplCompletePending](elaboration_lemmas.miz#L73-L77) remains
open mechanically.** The two checked formulas have the original sole
premise. Independent universal segments are nested in their original
order. The step applying one formula to the other is by hand.

## Derivation

Write n for D.parameter_count. The first formula matches the whole
[TplPendingDef](template_instances.miz#L52-L63) equivalence, including
the instance at zero and the quantified guard clause. Its three type
guards have witnesses S, V and D themselves. Thus the negative alternative
is false and the given call yields both a successor m with fol_graph(O,m)
and fol_value(O,n,c).

[Rows](template_pending.miz#L41-L84) proves the second formula. Keep the
same m and O. For an arbitrary i in n, [successor membership](../fol/syntax.miz#L206-L211)
gives i in m. The [graph clause](../fol/syntax.miz#L219-L229) there gives
a read and functionality. Retain the read. The singleton at m binds the
length witness locally. No guard, type-vector lookup, actual lookup or
totality hypothesis is supplied. The comparison specializes Rows at O,
D.parameter_count and c. Applying its forward direction to the two facts
above gives exactly the final c read and the universal in the original
conclusion. When n is empty only the final read is required.

The remaining direct Boolean projection would expose three Structure
guards, the pending call and four right-hand atoms, exceeding
[the six-atom bound][limit]. The comparison uses [guarded specialization][law]
and [whole-formula matching][match]. It checks neither a standalone
application of that projection nor the final modus ponens. No direct
over-limit fallback was run. [#341](https://github.com/aabaa/mizar-evo-formal/pull/341)
already checked a graph implication without TplPendingDef. Neither that
entry nor the actual-map, uniqueness, coercion or specificity cases were
submitted. The three private proof abbreviations leave all inputs intact.

## Named fixtures on STOP

The first shared unsupported dependency of [T07–T09](elaboration_examples.miz#L243-L257)
is [ElbSignatureDef](elaboration_examples.miz#L12-L23), the nullary
`elb_signature -> FolSignature` in `formal/source/elaboration_examples.miz`,
Git blob `b8cd4ffe1ca4938a67939d709bbb5ec7c8c535ef`. Its original LF block
occupies bytes [337,1128), SHA-256
`601f8190198ff5b97e3a6ecbc43bc10f53832978e47dab2d722056db740ceb83`.
The [reference pass][reference] requires a [primitive result][primitive]
at the [functor use][result]. ElbVocabularyDef at 25–34 and ElbSchemaDef
at 195–200 also return Structures. This is the [existing STOP](environment_tags.md#screening-after-374).
No fixture invocation, new diagnostic or replacement by variables.

* **ElbMissingSchemaReceipt.** [TplUsableDef](template_instances.miz#L72-L80)
  requires D in J. Here J is fol_zero, so there is no such D, regardless
  of the discharged formulas.
* **ElbMissingTemplateConstraint.** Usability gives pending at the same
  arguments. Its final read at n has value c. Instantiate the universal
  discharge clause at n,c to obtain c in E, contradicting the premise.
  Neither argument needs parameter coverage.
* **ElbMissingTemplateGuard**, conditional on the coverage result above.
  The supplied schema has count one. The read at zero would put
  fol_pair(fol_zero,g) in the singleton containing fol_pair(fol_one,c).
  [Pair injectivity](../foundation/collection_lemmas.miz#L115-L150) would
  equate zero and one, impossible since zero belongs to one and is empty.

These are hand deductions under the [fixed use contract](elaboration.md#capture-safe-explicit-value-templates)
and [pinned §18.10.5][constraint]. No authentication, general semantics,
instance uniqueness or receipt generation follows.

## Reproduction and audit

LIB-01/v1, FOL-01/v1, FOL-02/v1, SRC-03/v1 and SRC-05/v1. Specification
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, [proof scope][proof].
Development comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
tree `44340024bf08b11641e3910adcd7c2e1be615690`. Existing [binary and lock](support_direct.md#sha-256)
matched before and after. Build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.

Use the [isolated offline command and cached Rust metadata](coe_identity.md#reproduction-and-audit)
on CPU 5 with the [manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence).
Each fresh package maps formal/ to src/. Concatenate inclusive LF ranges
in order. All 88 dependency blocks are reachable from tpl_pending.

| Module | Lines |
| --- | --- |
| fol/syntax.miz | 8–14, 24–351 |
| foundation/integers.miz | 4–15 |
| fol/binding.miz | 5–14, 66–201 |
| source/types.miz | 5, 10–96, 104–112, 125–157, 166–174 |
| source/specificity.miz | 4–5, 51–58 |
| source/template_instances.miz | 4–5, 7, 9–63 |
| source/template_pending.miz | Whole entry with at most one edit below |

Ran `cargo-mizar mizar verify --locked --offline --message-format json`
once per row, 55 s CPU, 59 s wall and 2 GiB address space.

| Start UTC | Independent entry edit | Exit |
| --- | --- | ---: |
| 2026-12-29 23:59:23.148710 | None | 0 |
| 2026-12-30 00:00:05.005353 | Line 85 remove `TplPendingDef, ` | 1 |
| 2026-12-30 00:00:08.651660 | Line 36 change `fol_graph(O, m)` to `fol_graph(m, O)` | 1 |
| 2026-12-30 00:00:12.318083 | Line 38 change c to p | 1 |

The edits remove the definition link, reverse the domain relation or
substitute the body for the constraint. These test proof dependence.
In particular, rejection of the reversed graph supplies no countermodel.
All stderr streams were empty. Exact LF-terminated stdout for the pass
and each rejection follows.

```jsonl
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
{"command":"verify","error":"formal: source.template_pending: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

Separate read-only reconstruction from eight frozen blobs by declaration
name checked the matrix, conclusion, blocked identities, 40 package files,
four manifests, four compiler caches and 32 raw records. Eight textual
mutations were detected. Audit drafts needed narrower matches for the
outer holds, binder list and reversed graph edit. They are preserved
alongside the inputs. Monitoring recorded cargo-mizar and Cargo opens
and no rustc open. Local archive `/tmp/tpl-pending.qBEoxmyf.tar.gz`
has 123 manifest entries, SHA-256
`519e7a8b164b2f0c49cf9d0ef9f0e5fdac179c8acb6311aadfcad337a5e974ca`.

The author audit shares the executable, source snapshots and captures.
Independent reviewer reproduction and signature remain pending. No
standalone local check, build, solver, full run, admission, pilot execution,
R generation or P ⇒ R validation. All prior holds and pins stand.

[constraint]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md#L1108-L1114
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006
[law]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5960-L5988
[match]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6921-L6928
[reference]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-driver/src/bin/cargo-mizar.rs#L1552-L1581
[primitive]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L520-L524
[result]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L655-L680
