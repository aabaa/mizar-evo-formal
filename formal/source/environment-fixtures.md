# Resolution examples and negative controls

These are **hand-authored SRC-02/v2 mathematical expectations**. `Pair`, sequence lists, natural numbers and quoted UTF-8 byte strings abbreviate the set codes in [SRC-01](README.md). Expand the existing complete [binding/proof fixture](fixtures.md#complete-bindingproof-fixture) to obtain `I_id`; retain its 136 source bytes, 84 tokens, 38 nodes, identity and snapshot exactly. No production AST or elaborated identity supplies these traces. For every mutation allocate a new bundle/unit identity and update spans consistently; no mutable fixture is falsely given an old identity.

## Complete SRC-01 proof trace

Let `E_core` have `syntax_environment = I_id.environment`, explicitly supplied frozen core module `C`, namespace map `C -> canonical_core_path`, roots `{C}`, order `[C]`, no dependency/re-export edges, symbols `{O,Q}`, owners `O -> C, Q -> C`, public symbols `{O,Q}`, and roles `O -> Object, Q -> Eq`. Require `O = External(C,0)` and `Q = External(C,1)`. These are **parameters**, not assertions that a real canonical core has been selected or authenticated. That instantiation requires [O2 inputs](../../docs/parser-boundary.md#owner-handoff). See [binding status](../../README.md#foundations-and-logic). No meaning of `object` or equality is established here.

The independent declaration trace is:

| Declaration row | Written bytes | Query role | Scope node | Active region |
| --- | --- | --- | --- | --- |
| 0 | `Id` | proposition/module | Root 37 | Later items only; none in this fixture |
| 2 | `x` | variable | All 11 | Body 10 and descendants |
| 13 | `x` | variable | Proof 35 | Steps after Let 15: Assume 20, Assert 27, Thus 34 |
| 16 | `A` | proposition/local | Proof 35 | Steps after Assume 20: Assert 27, Thus 34 |
| 21 | `B` | proposition/local | Proof 35 | Step after Assert 27: Thus 34 |

The exact proposed resolution graph is the union of these rows, **with no declaration-row entries or extra domain keys**:

| Reference rows | Exact selected identity |
| --- | --- |
| 1, 12 (`Object`) | `O` |
| 6, 9, 19, 24, 30 (`Eq`) | `Q` |
| 4, 5, 7, 8 (`Var`) | `Local(I_id.source_id,2)` |
| 17, 18, 22, 23, 28, 29 (`Var`) | `Local(I_id.source_id,13)` |
| 25, 31 (`LabelRef A`) | `Local(I_id.source_id,16)` |
| 32 (`LabelRef B`) | `Local(I_id.source_id,21)` |

Thus the domain has **20** reference rows. Binder 2 and binder 13 are different identities; neither shadows the other because their scopes are siblings. Label 21 is visible at reference 32 but not at its own reference position 25. Even after these bindings are resolved, assertion 27 needs its proof obligation checked and theorem 36 is not accepted. The resolution graph carries no formulas, evidence or status promotions.

## Shadowing and scope exit

Source designs here follow the pinned chapter table in [environments.md](environments.md#authority-and-supported-constructs). They assert intended unresolved trees, not faithful parsing. Named declaration/use letters below abbreviate **different occurrence rows**, never same-name identity reuse.

```mizar
theorem Nested: for x being object holds
  (ex x being object st x = x) & x = x;
```

The hand tree has outer binder `d`, outer quantifier `q`, inner binder `e`, inner quantifier `r`, inner equality variable occurrences `u,v`, and outer-right equality occurrences `w,z`. `q.body = And(Paren(r), Eq(w,z))`; `r.body = Eq(u,v)`. Both binder names are exactly `x`. Scope identities are `q` and `r`, not one statement-wide scope. Draft judgments: `Nearer(e,d,variable)`, candidates at `u,v` are `{Local(source,e)}`, and candidates at `w,z` are `{Local(source,d)}`. `Declarations` holds: the equal names are in distinct scopes and variable shadowing is permitted. Changing `ex` to `for ... holds` preserves this scoping rule.

```mizar
theorem Local: contradiction proof
  let x be object;
  A: ex x being object st x = x;
  thus x = x;
end;
```

With proof binder `d` and assertion quantifier binder `e`, the quantifier scope is nested inside the proof scope, so its equality selects `e`; the `thus` equality selects `d`. Omitted justifications stay obligations. The label `A` becomes available only after the assertion, and the assertion's quantified `x` does not scope over its justification. These examples specify lexical scope only, not that the proof skeleton establishes the theorem.

| Negative/new fixture | Required independent disposition |
| --- | --- |
| In `I_id`, replace proof Let 15 by an explicitly identified fixture without that step | Proof variables have no candidate. The theorem's binder 2 cannot repair the missing proof binder. Missing references. |
| Put a use of `x` in a proof step before its `let x` | Missing variable; storage postorder is irrelevant. |
| Two single-variable `x` segments in one quantifier | Same quantifier scope: invalid redeclaration under §4.6. No last-segment choice. |
| Two `let x be object;` steps in one proof | Same proof scope: invalid redeclaration even if no later variable use. |
| Same `x` in two distinct sibling quantifiers | Valid separate scopes, distinct IDs; no cross-sibling leakage. |
| `by A` in `A: contradiction by A;` with no earlier A | Missing reference; the assertion cannot justify itself. |
| In `I_id` change row 25's bytes from `A` to `B` | Missing forward label: B is not available until Assert 27 completes. |
| In `I_id` change row 32's bytes to `Z` | Missing local reference; no widened imports or guess. |
| Duplicate visible local label A | Invalid declaration conflict under §15.10, even if a lookup could choose one. |
| Two named theorem/lemma items with the same module label | Same module scope: invalid duplicate. Role `lemma` does not create a separate namespace. |
| A later proof declares a label equal to an earlier visible module theorem name | Invalid label shadowing under §15.10. The earlier module result itself is outside the local citation subset. |
| Two separate proof blocks each contain local label A | Neither is visible in the other: permitted label reuse. A reference from the other proof to the first A still fails. |
| `theorem First: contradiction; theorem Second: contradiction proof thus contradiction by First; end;` | `env_nonlocal_reference`: known module result, unsupported S0 citation. Do not select First or report that the full language lacks module citations. |
| `let A be object; assume A: A = A;` | SRC-02/v2 allows it under the explicit E1 overlay. Variables and citations resolve to distinct occurrence identities; see the complete [TR-03 mutation trace](../../tests/tracer/README.md#complete-e1-trace). Missing candidates never fall back across roles. |
| Dotted `by M.T`, explicit imports, nested reasoning blocks or a `Notation`/`Alternatives` node | Unsupported S0, preserving the original construct. Do not choose a lexical alternative or extend scope rules silently. |
| Corrupt snapshot, node/tree/spelling anchor, version, recovery or diagnostics | Fail preflight; no candidate-resolution claim salvages invalid input. |
| Omit one entry from the proposed graph above, add an entry for a declaration, or map row 17 to binder 2 | Fails exact reference domain or selected-identity requirement. |

## Dependency closure, public visibility and ambiguity

The concrete environment constructors and resolution expectations are in [environment_examples.miz](environment_examples.miz). Their byte-coded namespaces are **synthetic carrier values**, not purported valid source module paths or real artifacts. They require no parser or runtime.

| Setup / mutation | Required judgment |
| --- | --- |
| Roots `{A}`, dependencies `{A -> B}`, modules `{A,B}`, order `[B,A]` | Exact dependency closure and valid order. A's own public object provider is visible. |
| Same environment with public equality provider owned by B, no re-export | B is needed for compilation but its declaration is not visible from A's public interface. Equality lookup is missing, not an automatic transitive import. |
| Add explicit `A -> B` re-export | B's public equality provider becomes accessible. No root widening. |
| Mark B's provider private | Still inaccessible after re-export. No signature/proof-status inference. |
| Make both A and B provide equality, and explicitly re-export B | Two distinct visible IDs: ambiguous. Dependency or namespace order cannot select one. |
| One public identity reached through two re-export paths | One candidate identity, not ambiguity; candidate sets are extensional. |
| Reverse order to `[A,B]`, omit B, repeat a module, self-depend or add B -> A | Invalid dependency order/closure. Missing dependency C cannot be fetched implicitly. |
| Add unrelated C to modules while roots/dependencies stay fixed | Invalid exact closure. Adding C to a global index cannot affect this input. |
| Give A and B the same canonical namespace bytes | Invalid snapshot namespace association; do not choose a revision by load order. |
| Supply a re-export edge absent from dependencies | Invalid environment. |
| Give one identity both Object and Eq roles or assign an unknown role | Invalid core-interface input. Distinct identities may share a role and then produce ambiguity. |
| Change supplied core axioms/acceptance receipts without changing the binding graph fields | Outside this judgment. Authentication, core semantics and evidence admission remain independent obligations. |

See [SRC-02 progress](../../README.md#source-judgments) for evaluation and
proof status. Text consistency, external syntax diagnostics and agreement
with an upstream resolver cannot establish these expectations.
