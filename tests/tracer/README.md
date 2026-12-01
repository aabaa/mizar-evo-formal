# TR-03 parser-free regression expectations

Issue #16 supplies [draft Algorithm calls](algorithms.miz) against the [independent formal judgments](../../tracer/resolution-typing.md), plus the complete mutation traces below. These are **drafted, unexecuted and unproved**. A syntax-clean importing file does not check its dependencies or run its Algorithm calls. #20 owns later corpus execution; #17 owns complete generation. No host implementation of these semantic tests is supplied.

The five test Algorithms currently contain 31 comparisons, each returning its failing case IDs. An empty return would mean those comparisons passed on a demonstrated runtime, not a proof, an accepted environment or complete source verification. No such return was observed. `lib_ok` is a subroutine result, never a TR-01 `Generated` result. The synthetic core/vocabulary examples from #9/#11 remain parameters without authenticated library meanings. The tests now import the owning modules directly under pinned Chapter 12; global name availability or dependency reachability supplies no module visibility or type acceptance.

| Suite / case IDs | Expected comparison and independent judgment |
| --- | --- |
| Slices 0–7 | Empty at EOF (including empty source) and ordinary in-range slices succeed; empty past EOF, reversed endpoints, changed bytes, nonempty past-EOF slices and nonnatural endpoints reject. `src_slice` itself has bounds, independent of `src_range`. Four new open formal slice expectations also include nonnatural offsets. |
| Environments 0–3 | Empty hand fixture resolves to empty graph; dependency-only B stays private to compilation; explicit re-export exposes its public identity; reversed dependency order fails. Compare SRC-02 environment examples. |
| Closure 0–3 | Chain plus set-to-object widening equals `typ_demo_closed(t)`; a functor registration without its full result guard does not fire; an existential produces no arbitrary subject fact; an opposed seed fails. Compare `typ_closure/fatal`. |
| Support 0–5 | Exact two-row transitive support; missing, failed and current/future IDs block. Rows `L_0={}`, `L_1={0}`, `L_2={1}` with direct `{0,2}` must block on row 2 despite aggregate `{0,1,2}`; supplying the full `L_2={0,1}` succeeds. Fabricated rows test bookkeeping only, never premise authenticity or whole-ledger admissibility. |
| Conditional 0–3 | Both alternative supports survive propagation; no attributed value introduction without exact existence evidence; all antecedents union their support; a missing antecedent supplies no choices. Queries receive the actual seed as well as the completed facts. Compare `tr_propagation/type_use`. |
| Conditional 4–6 | Reuse one conflict-free completion for attributed existing-term classification and bare-set classification. Full guard choices retain `{0,2}`, `{1,2}` **and** the mixed `{0,1,2}`; base support is `{}`. The same fixed-point facts with a changed seed lacking the empty fact are ineligible: `trc_completed` must fail. |
| Conditional 7–8 (owner B1) | Unsaturated `set(t):{}, empty(t):{0}` with supported `set & empty -> not empty` (support `{2}`) is ineligible, so no type query is called. Saturation must return `Blocked` with the retained seed, `object(t):{}` and `not empty(t):{0,2}`. The intended premature query is existing-term `empty set`, `introducing=0`. |

Additional invalid/unsupported traces below are hand-reviewed expectations, not runtime results. Existing #11/#14 examples retain the wider multi-antecedent, static conflict, cycle, false-premise, full-type, definition and declaration-order coverage. The test Algorithms are intentionally ordinary unpromoted Algorithms: no unproved `terminating`, assumed postcondition proof or fabricated `by computation` is used.

The completed-closure predicate comparisons are mathematical draft gates, with no executable decision binding supplied. Successful closure's new postcondition and its query precondition remain unproved; the calls do not establish them mechanically. Site/seed/table authentication is external even for these synthetic examples. An ineligible query is tested through its precondition, not by making an out-of-contract call and asserting an unspecified result.

## Complete E1 trace

Start with the **complete** [136-byte/84-token/38-node SRC-01 fixture](../../formal/source/fixtures.md#complete-bindingproof-fixture) and the [20-entry SRC-02 resolution graph](../../formal/source/environment-fixtures.md#complete-src-01-proof-trace). Replace exactly the code bytes `A` with `x` at original offsets **87, 109, 126** (token ordinals **42, 63, 76**). Allocate source identity `Pair("tr03-e1-hand-v1",0)` and update **every** span to that ID. Retain offsets, source length, token classes/anchors, child/sort/kind/detail fields, environment and `Hand,0`, with empty diagnostics and no recovery. Source bytes become exactly the following ASCII line without newline:

```mizar
theorem Id: for x being object holds x = x implies x = x proof let x be object; assume x: x = x; B: x = x by x; thus x = x by x, B; end;
```

Supply the same synthetic explicit core family `C,O,Q` from the original trace, with no new core/provider or parser input. The **entire** resolution graph has the same 20 keys/targets as the original, replacing only its source identity in every `Local` target:

| Reference keys | Exact identity |
| --- | --- |
| 1,12 | O |
| 6,9,19,24,30 | Q |
| 4,5,7,8 | Local(new source,2) |
| 17,18,22,23,28,29 | Local(new source,13) |
| 25,31 (written x, citation role) | Local(new source,16) |
| 32 | Local(new source,21) |

At rows 22/23/28/29, both variable 13 and label 16 named `x` are visible, yet variable references select **13**. Citations 25/31 select **16**. Declaration 16 is not in conflict with 13 under SRC-02/v2. Same-role duplicates, visible label shadowing, forward/self citations and variable scope exit retain their previous rejection rules. The theorem/proof binders 2 and 13 remain distinct siblings. No proof skeleton or accepted source is inferred. With an explicitly aligned synthetic S/V, `trc_s0_types` has exactly ten term keys: 4/5/7/8 map to `fol_free(2)` and 17/18/22/23/28/29 to `fol_free(13)`; each guard is `object_symbol` applied to that same term. These are required guards, not proofs of them.

Negative no-fallback controls, each with a new source identity and consistent bytes/tokens/spans:

- Rename only label 16's written byte at offset 87 to `Z`, leaving variable 13 and citations 25/31 written `x`. The citations have no proposition candidate despite a visible variable named `x`; never select variable 13. Offsets and the entire tree remain unchanged.
- Rename only proof binder 13's written byte at offset 67 to `Z`, leaving proof variable uses and label/citation bytes `x`. Later term rows 22/23/28/29 have no variable candidate despite visible label 16 named `x`. The theorem binder 2 is outside the proof. Offsets and the entire tree remain unchanged.
- Remove label 16 while leaving variable 13 named `x` and citations 25/31 written `x`: missing citations, not variable fallback. Remove proof binder 13 while retaining a label named `x`: missing terms, not label fallback. Removal fixtures rebuild the full occurrence tree and byte partition; deleting only graph rows is malformed, not a semantic control.

[namespace_roles.miz](../source/namespace_roles.miz) contains the owner's shared-name example, a visible module-label/variable positive, and isolated missing-variable/missing-citation designs. They are source designs for future syntax-only adaptation, not AST-fidelity evidence. No elaborated output or production binding link is consumed.

## Conditional registration/type trace

Use the #11 synthetic signature/vocabulary, fixed subject `t=typ_demo_constant`, `W={t}` and the same empty free context. Seed `set(t)` with support `{}` and `empty(t)` with support `{0}`. Independently generated, source-ordered local coherence goals 1 and 2 license `empty -> finite` and `finite -> countable`; goal 1 records support `{0}`, goal 2 records support `{0,1}`. At use event 4 the checked registration table therefore maps the two rules to `{0,1}` and `{0,1,2}`. Every goal has its exact declaration/event origin and all required guards, per [SRC-06's complete staged traces](../../formal/source/translation-fixtures.md); the numbers alone are insufficient.

Expected annotations: `object(t):{}`, `finite(t):{0,1}`, `countable(t):{0,1,2}`. The original seed annotations remain present. The set guard and the empty/finite antecedents are all required; an object fact alone never fires the set rule. For introducing the full type `empty finite set`, also require its **exact** existence registration, e.g. event 3 with support `{0,1,2,3}`. Its support unions with every guard support. Existing-term classification and value-introduction inhabitation are distinct. Omitting event 3 blocks introduction even though finite propagation succeeded. Nothing enters accepted `J` or unconditional background.

| Mutation | Required refusal |
| --- | --- |
| Delete goal 1 but retain its ID; mark it failed; make it current/future; add self or 1↔2 cycle | Block support/use; no conditional fact, accepted environment or complete generated bundle |
| Row 2 omits transitive prerequisite 0 | Nontransitive ledger blocked; do not repair by quietly adding it |
| Same rows `L_0={}`, `L_1={0}`, `L_2={1}`, but direct is `{0,2}` | `trc_support` itself blocks on row 2; aggregate membership of 0 is insufficient |
| Supply goal `False -> existence` with no origin for False | `tr_staged_reference`/origin gate blocks, even if the closed sequent would be valid |
| Replace the registration's own goal by another declaration's equal AST | Exact owner/event/signature/provenance gate blocks |
| Add opposite attribute through any available support | Conservatively block provisional closure; this is not a proof of source invalidity |
| Only an existential for `empty finite set`, query `empty set` | Exact normalized inhabitation key absent; block |
| Imported row reachable but not explicitly admissible/visible | No local-obligation shortcut or root widening; block |
| Resource cutoff before fixed point | Incomplete runtime observation; no successful closure result |

For B1, use A=`empty` and exact query type `typ_type(typ_demo_set,{typ_positive(typ_demo_empty)})`, with `introducing=0`. Its guards are already present in the unsaturated seed above; that alone does not make a query eligible. The negative literal is generated on the first exact round and conflicts with the seed on the next conflict check. There is no conflict-free `trc_completed` witness. This is the reviewed subroutine-contract counterexample, not evidence of an accepted-environment bypass.

The [site-indexed Eligible relation](../../tracer/resolution-typing.md#completed-closure-input-contract-b1-option-b) supplies the further hand-reviewed mismatch controls for #17: retain the same successful closed facts but change C by adding/removing a lexical assumption, change shared assignment identity α, change G, or move the checked table to another site/request. In each case `Ξq ≠ Ξ`, so Eligible fails and the caller must Block without a query. Equal ground fact bytes do not authorize reuse under a new context. Similarly, retaining facts while deleting their actual seed origin or changing the rule/support table is ineligible. These are mathematical call-site expectations, not an implemented authentication checker. No runtime or proof is required to draft them; all remain unexecuted/unproved.

## Declaration-site trace and negative gates

Use the reviewed [#14 declaration/extension trace](../../formal/source/translation-fixtures.md), retaining its exact `(F,U,O)`, `TrDeclarationSite`, static stamp and old signature. Check declaration-time parameter, return and mode RHS support before declaration; bind **own** closed introduction goals to event IDs at/after declaration and before extension. Later use requires the exact installed edge and strict later visibility. Earlier pending registration goals may support generation with full support; they need no proof replay. They remain pending throughout.

For each supported declaration kind, mutate one condition while keeping all others fixed: missing static receipt even for an obligation-free predicate; wrong declaration identity/stamp; wrong old signature; same formula from another declaration/event; nonempty introduction/static context; absent uniqueness; omitted equals static result typing even with no optional coherence clause; registration after declaration but before use; dropped transitive type support; extension before own goal; missing/mismatched installed edge; hidden or current use. Each must block/refuse, with no definition release. These cases correspond to SRC-04 examples and corrected SRC-06 B1/B2 expectations. Mathematical goal construction and authentic receipt producers remain #17/evidence dependencies; this milestone does not synthesize them.

A conditional definition, with or without `otherwise`, remains unsupported. A future D2 extension must separately reject missing explicit fallback, recovery or malformed source before semantic publication; no successful unconditional record may be fabricated from it.

Issue #19 adds [TR-05 three-layer validation tests](validation.md): five draft Algorithms / 48 conditional comparisons against independent rules, bundle admission and complete reference association. They remain unexecuted/unproved and preserve all original TEST-01 layer hypotheses and deferred groups.

Issue #22 adds [TR-06 Algorithm obligation tests](algorithm-obligations.md):
five draft Algorithms / 34 case groups for exact scalar WP, nested loops and
fresh heads, every-choice Pick, partial/total gates, missing/equal-formula
occurrence controls and conservative #19 comparison. All are unexecuted and
unproved. The complete 37 #21 case groups and 17 open expectations remain
unchanged; none is counted as an executed corpus pass.

[ASSURE-02 representation controls](refinement.miz) add eight open mathematical
success/error-shape, wrong-binding and support-choice expectations. Round 1
adds six open controls for finite node ancestry, off-node reflexivity, correct
and wrong registration goals, missing registration rows and surplus rows. They
are unexecuted and prove no refinement; all existing semantic regressions remain
unchanged. See the [contract/proof development](../../tracer/refinement.md)
and [actual checks](../../tracer/refinement-review.md).
