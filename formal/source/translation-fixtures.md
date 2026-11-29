# SRC-06/v1 parser-free reference traces

These are **draft expectations**, not observed Tracer output or proofs. They use the exact hand-authored SRC-01 [complete fixture tables](fixtures.md), the [translation contract](translation.md) and pin `22d63fd0673b9b00e589ef4c363f67ca350277ec`. No source text was parsed to obtain these traces. The fixture byte/AST correspondence is manually specified; its general faithful-source theorem is not established. Mathematical expectation statements are in [translation_examples.miz](translation_examples.miz).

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

1. Earlier local existential registration `r` for the exact attributed type `T` generates old-signature goal `e = exists y. Guard_T(y)` at key 0. It is pending. Conditional inhabitation can carry support `{0}`; ordinary accepted `typ_activation` with no correctness receipt still returns no accepted registration.
2. A fresh unary `means` functor declaration `D` with parameter and return `T` generates **both** SRC-04 goals at keys 1 and 2: guarded typed existence and guarded typed uniqueness. All body/static source uses are checked against the old signature. Parameter/return inhabitation uses the exact key from step 1, even if the domain is vacuous. Conditional guard facts have the union of their original fact supports and registration support; no existential registration becomes a fact about an arbitrary argument.
3. `tr_definition_use` returns total support `{0,1,2}` plus any transitive/static supports, after authenticated static input and exact type gates. It does not call `def_release`. Once these old conditions hold, the model-extension edge chooses the fresh function satisfying the full guarded result/definiens formula. This is the first point where that axiom is eligible in the **conditional extended stage**; it remains outside unconditional `B`.
4. A later theorem use of that function must establish the full declared domain, source definedness and typing, and carry the whole edge support. Its complete rows include every leaf and side condition. A later claim carries that entire theorem bundle and all introduction support. For pure S0 theorem claims, `tr_claim_use` links the complete exact `tr_theorem` bundle directly.

Each row's old premises must have one of the admissible origins in the staged judgment. In particular, `A={false}` with no origin derivation is refused even if the resulting implication is a tautology. Generic row-shape predicates cannot certify this invariant. A failed prerequisite blocks dependent use; an unsupported introduction is not represented by an empty goal list. All these expectations and the staged induction/model-extension proof remain open.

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
| Keep functor existence but omit uniqueness; use pending `F(x)` to prove its own result guard | Incomplete introduction or old-signature violation; refuse |
| Use the candidate axiom before its model-extension edge/type/static gates | Premature symbol/definition use; refuse |
| Production has only `false -> false` while R requires `false` | P is insufficient; the extra false premise does not validate R |
| Only prove `B |= All(R) -> All(P)` or compare the final goals positionally | Wrong direction or incomplete coverage; no validation |
| Conditional definition with no explicit fallback, even under a tautological case guard | Owner-decided D2 requires refusal; conditional definitions are unsupported here regardless |
| Case guards overlap and return unequal values | No first-match rescue; preserve pairwise consistency requirements in the future extension |

Invalid carrier examples and unsupported syntax remain in SRC-01/SRC-02; this table adds semantic/coverage expectations without claiming any was executed.
