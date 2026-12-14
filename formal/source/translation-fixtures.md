# SRC-06/v1 parser-free reference traces

These hand traces specify expected results. See [SRC-06 progress](../../README.md#source-judgments) for evaluation and proof status. They use the exact hand-authored SRC-01 [complete fixture tables](fixtures.md), the [translation contract](translation.md) and pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`. No source text was parsed to obtain these traces. The fixture byte/AST correspondence is manually specified. See [source-to-AST assurance](../../README.md#transport-parsing-and-tests) for the general faithful-source theorem. Mathematical expectation statements are in [translation_examples.miz](translation_examples.miz).

## Complete S0 proof trace

Use the 136-byte `Id` fixture, its exact source identity, token partition, node graph, environment snapshot and original spans:

```mizar
theorem Id: for x being object holds x = x implies x = x proof let x be object; assume A: x = x; B: x = x by A; thus x = x by A, B; end;
```

Supply an authenticated core environment with exactly the requested dependency closure, visible object/equality identities and an independently justified FOL signature/vocabulary interpretation. The earlier synthetic SRC-02 environments illustrate carrier shapes only; they are not selected authentic core artifacts. Required resolution entries for this trace are:

| Source use nodes | Resolved identity |
| --- | --- |
| 1, 12 (`object`) | The same explicit visible object declaration |
| 6, 9, 19, 24, 30 (`=`) | Explicit visible identity-equality declaration |
| 4, 5, 7, 8 | Local binder occurrence `(source_id,2)` |
| 17, 18, 22, 23, 28, 29 | Local binder occurrence `(source_id,13)` |
| 25, 31 (`A`) | Local label occurrence `(source_id,16)` |
| 32 (`B`) | Local label occurrence `(source_id,21)` |

Let `O(a)` abbreviate the explicit object predicate on free ID `a` and `E(a)` equality of that free variable to itself. `G={2,13}` is the allocation context. The complete translation graph has exactly term/formula nodes `{4,5,6,7,8,9,10,11,17,18,19,22,23,24,28,29,30}`. Variable rows use the IDs above; equality rows use `E(2)` or `E(13)`; row 10 is `E(2) -> E(2)`; row 11 is the closed guarded universal. Other source rows are retained in `I` and do not become extra FOL expression rows.

| Event | Required residual before | Residual after | Context/provenance effect |
| --- | --- | --- | --- |
| `let`, node 15 | `forall a. O(a) -> (E(a) -> E(a))` | `E(13) -> E(13)` | Fresh proof occurrence 13; add `O(13)` for later leaves |
| `assume A`, node 20 | `E(13) -> E(13)` | `E(13)` | Label 16 names the exact antecedent in this proof only |
| assertion `B`, node 27 | `E(13)` | `E(13)` | Generate pending row 27; label 21 conditionally names `E(13)` |
| `thus`, node 34 | `E(13)` | done (separate control marker) | Generate pending row 34; proof ends with no residual |

The complete pending ledger and closed graph have key set `{27,34}`:

| Key | Exact leaf premises | Goal | Prerequisites | Original origin |
| --- | --- | --- | --- | --- |
| 27 | `{O(13), E(13)}` from type guard and explicit `by A` | `E(13)` | `{}` | `(source_id,27,[97,111))` |
| 34 | `{O(13), E(13)}` from type guard and explicit `by A,B` | `E(13)` | `{27}` | `(source_id,34,[112,131))` |

Although the premise sets coincide, row 34 retains both citation occurrences and the dependency on assertion 27. Logical set deduplication cannot remove that dependency. Each row is closed as `close_{2,13}((AND premises) -> E(13))` with the same assignment on both sides. Binder 2 is unused at these leaves and is quantified vacuously. The original theorem's bound index is not shared with proof binder 13 by spelling.

All required S0 side conditions are represented: syntax/carrier gate, exact resolution/core identity alignment, object typing guards, residual match, strict earlier citation scope, complete leaf coverage, shared-variable closure and provenance. They are not authenticated or proved by this trace. `B` contains justified core hypotheses only. Even if an ATP reports both leaves successful, a clean theorem receipt still requires independently accepted evidence and the reference-sufficiency/meaning-preservation proofs. This trace produces no accepted status.

## Complete omitted-justification trace

Use the exact 25-byte fixture `theorem T: contradiction;` from SRC-01. Nodes 0–4 are label, falsum, missing justification, theorem and root; `G={}` and `T={1 -> false}`. No source reference is resolved, but the explicit core/vocabulary alignment remains an input gate. The complete bundle has one key, item node 3:

```text
row 3 = (G={}, A={}, goal=false, K={}, origin=(source_id,3,[0,25)))
Q[3] = (true -> false)     # a chosen empty-conjunction witness
```

Omitting a justification leaves the obligation pending. Under the existing explicit synthetic two-element core model this goal is false. That model is a mathematical fixture, not a consistency proof for the actual foundation. An empty obligation graph would fail the exact key-domain requirement.

## Conditional registration and definition trace

This uses resolved SRC-03/SRC-04 records, **not invented source syntax or an extension of S0**. Provide an authenticated, strictly source-ordered event map; natural IDs below abbreviate those events and retain their original declaration identities/spans in the request.

Use events 0–4, an event count at least 5, and retain each event's original source span and owner identity. Events 0–3 have old signature `S`; the successor of extension event 3 and event 4 have `N`. All these declaration/introduction contexts are empty: parameter assumptions/guards occur inside the closed goals.

| Event | Row or edge | Premise origins / exact support |
| --- | --- | --- |
| 0 | Registration `r` for exact attributed type `T`; pending goal `e = exists y. Guard_T(y)` | `A={}`, `K={}`, original registration/declaration owner. Nothing proves `e` during generation. |
| 1 | Declaration `D` and its first introduction event: typed existence goal | Frozen declaration snapshot at 1 sees `r` from 0. Type support `{0}` is strictly before declaration. Row's side-direct set `{0}` retains that dependence; `A={}`, `K={0}`. Owner includes exact `S,V,D,snapshot,goal-kind` and original span. |
| 2 | `D`'s typed uniqueness goal | Same old signature/snapshot, a distinct exact goal ID and kind; `A={}`, side-direct `{0}`, `K={0}`. Every required goal remains pending. |
| 3 | Definition extension edge | Exact goals map `{existence -> 1, uniqueness -> 2}`, authenticated source-static stamp for `S,V,D,snapshot` with empty additional static keys, parameter/return type support `{0}`. Full edge support `{0,1,2}`. All introduction support precedes 3. |
| 4 | Later closed claim `a` using the defining formula | Witness `tr_premise(a,{0,1,2},3,3)` selects the actual edge. `A={a}`, full stage/premise support `{0,1,2}`. `a -> a` is valid, conditional on that edge; it does not prove its introduction goals. |

This describes exact `TrOriginData`, `TrDeclarationSite` and `TrExtension` inputs to the mathematical judgment. Source/record/order/static authentication is an external assumption; these are resolved records, not new source syntax. `tr_staged_reference` checks every row origin and the extension gate. `tr_stage_validity` is a **separate** hypothesis, never a reference-generation task: if goals 0–2 are valid, each old model can be expanded at 3 before row 4 is interpreted. If any is false, generation can remain pending but the sufficiency hypothesis fails. Ordinary `typ_activation` and `def_release` still receive no accepted evidence.

The fully instantiated, single-signature positive expectation `TrPositiveStagedDependency` uses rows 0 and 1 with true goals: row 0 has no premises/support, row 1 selects that exact earlier row with support `{0}`. It supplies complete premise/context/provenance/signature/side maps and an empty extension graph. The staged derivation and its validity are separate expectations. The table above adds the selected definition-extension trace.

### B1: unjustified falsum and contextual laundering

`TrFalseRegistrationPremiseRefused` and `TrFalseDefinitionPremiseRefused` use the explicit `def_demo_model`. Take `T = set with the negative existing attribute 2`; its only set value has the positive attribute, so the supported existential registration and mode inhabitation goal are false. The forged row `A={false}, K={}` has a valid closed implication `false -> goal`. Its claimed background witness is rejected because `false` is absent from the justified background, the lexical context is empty, and no earlier row or edge exists. This holds even if the row has the correct registration/definition owner stamp. A valid implication alone cannot license the goal.

Moving falsum into an earlier forged row does not repair it: **every** row needs its origin derivation and full support. A genuinely pending earlier false goal may be represented, but its validity must be supplied separately; later tautologies cannot remove it from the bundle. Likewise, a claim made under a lexical false assumption or type guard cannot be used after that context disappears, even if the earlier explicit hint set omitted the assumption. `TrEarlierClaimContextCannotDisappear` records that negative expectation under an exact functional context map.

### B2: registration after declaration cannot repair it

Fix declaration at 1, introduction before extension at 2, later use at 3. For a mode RHS, attributed functor parameter, or attributed functor return, put the only exact matching existential registration at 2. Even if visible before the later use and even if its goal is valid, `tr_definition_types` checks the immutable declaration snapshot at **1** and rejects all three cases. `TrLateModeRhsRegistrationRefused`, `TrLateFunctorParameterRegistrationRefused` and `TrLateFunctorReturnRegistrationRefused` isolate those role gates, without relying on missing correctness goals or receipts for refusal.

For the positive mutation put that same registration and goal at **0**, visible in the declaration snapshot. `TrEarlierRegistrationSupportsDeclaration` retains support `{0}` at declaration; it remains conditional, without an accepted registration receipt. Introduction goal IDs still belong to `D` in its old signature and must precede its own extension, with all static/type prerequisites preceding 1. Substituting a goal with the same formula from another declaration, using an introduction row in the extended signature, or moving a static prerequisite from before declaration to between declaration and use must be refused.

## Required negative outcomes

| Mutation / input | Required outcome |
| --- | --- |
| Add an assertion of `contradiction` before the final `thus`, but never cite it | Its obligation remains in R; no dead-code deletion of proof obligations |
| Omit `by A` from assertion B in the Id trace | No proposition hints for B; only `O(13)` remains. This particular reflexive goal may still be valid; its exact sequent changes |
| Change the declared implication antecedent without changing `assume A` | Skeleton mismatch; no successful bundle for this strategy |
| Leave a conjunct or universal undischarged at `end` | Incomplete skeleton; no successful theorem bundle |
| Cite B in its own assertion, a later label or a label from a closed proof | Resolution/scope error; never a premise |
| Reuse the theorem-formula binder ID as the proof binder because both are spelled `x` | Wrong occurrence resolution; refuse |
| Drop `O(13)`, close premises separately, or use a dangling bound index | Wrong reference sequent/ill-formed context; refuse |
| Remove row 27 while retaining row 34's dependency | Missing prerequisite and incomplete coverage; refuse |
| Remove key 0 from a derived conditional type support, or use a weaker inhabitation key | Inexact support/type evidence; refuse |
| Use a registration/definition from the same or a future item, a hidden import, or a failed/unsupported goal | Unavailable prerequisite; refuse without widening imports |
| Wrap a false registration/definition goal in an unjustified `false` premise, or launder it through another row | Invalid origin derivation; tautological closed implication supplies no goal truth |
| Reuse an earlier row after one of its lexical assumptions/guards leaves scope | Inapplicable full context; refuse |
| Put mode-RHS/functor-parameter/functor-return registration after declaration but before later use | Declaration-stage type gate fails; no retroactive repair |
| Use another declaration's equal goal or move static support after declaration | Wrong owner/snapshot or unavailable static prerequisite; refuse |
| Keep functor existence but omit uniqueness; use pending `F(x)` to prove its own result guard | Incomplete introduction or old-signature violation; refuse |
| Use the candidate axiom before its model-extension edge/type/static gates | Premature symbol/definition use; refuse |
| Production has only `false -> false` while R requires `false` | P is insufficient; the extra false premise does not validate R |
| Only prove `B |= All(R) -> All(P)` or compare the final goals positionally | Wrong direction or incomplete coverage; no validation |
| Conditional definition with no explicit fallback, even under a tautological case guard | Owner-decided D2 requires refusal; conditional definitions are unsupported here regardless |
| Case guards overlap and return unequal values | No first-match rescue; preserve pairwise consistency requirements in the future extension |

Invalid carrier examples and unsupported syntax remain in SRC-01/SRC-02; this table adds semantic/coverage expectations for the same hand inputs.
