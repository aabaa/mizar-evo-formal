# SRC-07/v1 hand-reasoned Algorithm cases

The [SRC-07 progress record](../../README.md#algorithm-obligations) tracks
checks, execution and proofs. The mapping below connects hand cases to the
`open theorem` items in [algorithm_examples.miz](algorithm_examples.miz).
The commands below are explanatory resolved mathematical blocks as defined in
[algorithms.md](algorithms.md), not parser fixtures or claims about the source
adapter. Expected outcomes follow pinned [Chapter 20][s20], particularly
§§20.1.4, 20.2.6, 20.3, 20.5, 20.7.2 and 20.13.1–3, and ordinary integer
reasoning under an explicitly intended model. No production verdict was read.

`T` is the exact state guard; `Q` includes return typing; `true`/`false` in
these tables denote formulas. Natural/integer operations are explanatory
standard-model operations, whose source identities/typing must be justified
before any source-level claim. “Valid” below is an informal model/calculus
expectation, never a checker status. Static rejection and unsupported are
separate from a false VC.

## State, exits and safety

| ID | Input / mutation | Independent expectation and reason |
| --- | --- | --- |
| A01 | Immutable parameter x, `return x`, Q: result=x | Return substitutes the result ID only. No normal fallthrough; finite value equals input x. |
| A02 | Initialized writable x=5, `x:=x+1; return x`, Q: result=6 | RHS uses old x=5. Relational update introduces successor 6; it does not turn old x=5 into x+1=5. |
| A03 | A02 with Q: result=5 | False return obligation: concrete successor is 6. Keeping the original mutable equality would be unsound. |
| A04 | Copy local y=x=5, then `x:=x+1; return y`, Q: result=5 | y stays 5. Value copy introduces no storage alias. |
| A05 | x outside W, `x:=x` | `alg_command` rejects parameter/const write even though values would agree. |
| A06 | Read an ID outside G; or return the result ID as if initialized | Formation rejects an out-of-scope free ID. Uninitialized source locals are outside the input fragment, never fabricated. |
| A07 | `assert false; return x` under feasible entry | Precondition includes false; assertion failure is reachable. A return-only contract must not hide this safety failure. |
| A08 | `assert p; return x` | Must establish p first. A generated/assumed p cannot justify its own assertion. |
| A09 | `if p then return x else return y`, Q instantiated separately | Both guarded return obligations required, sharing the entry state. Choosing one branch's result globally is invalid. |
| A10 | `if p then fail else return x`, Q holds for returned x | Partial contract can hold; p paths fail without a result. No postcondition/returns fact from those paths. |
| A11 | A10 in total mode, including p=false as a known fact | Static fail gate rejects the whole body, even an infeasible fail branch (§20.2.6). Logical vacuity does not legalize the construct. |
| A12 | `fail; assert false; return x` in partial mode | Fails before assertion; no continuation. The unreachable assertion adds no root precondition, but all syntax/child witnesses still check. |
| A13 | Body skip, or conditional with a normal fallthrough branch | E0501-style body gate rejects; false root continuation alone is not a substitute for static checking. |
| A14 | Top-level break/continue, also after return | Scope gate rejects both, even dead code. Inside a loop they unwind only that loop. |

## Worked loop and path contexts

For A15 fix G={x}, W={x}, `T=Nat(x)`, requires `Nat(x)`,
Q=`Nat(result) and result=0`, and this mathematical block:

```text
while x>0 invariant Nat(x) decreasing x:
    x:=x-1
return x
```

Write `J=T and Nat(x)`. The reference root precondition is J; its obligation
is `forall x. (T and requires -> J)`. The three measured-loop side goals are:

```text
forall x.    (J and not x>0 -> Nat(x) and x=0)
forall x.    (J and x>0 -> Nat(x))
forall x,z.  (J and x>0 and z=x ->
                 forall a. (a=x-1 -> T[x:=a] and
                            J[x:=a] and Nat(a) and a<z))
```

These display the generated formulas after harmless conjunction simplification
and result substitution, retaining universal successor/head variables. No
entry equality x=2 is used at the loop cutpoint. Each arbitrary positive Nat
has a Nat predecessor smaller than its old value; the normal exit has x=0.
A finite trace from x=2 visits 2,1,0 and returns 0. To prove that every admitted
trace returns, use well-founded Nat and the simulation theorem. See [proof status](../../README.md#algorithm-obligations).

| ID | Input / mutation | Independent expectation and reason |
| --- | --- | --- |
| A15 | Countdown above | Informally valid entry, head-Nat, restoration/decrease and normal exit checks in the intended Nat model; both partial/safety and total targets applicable conditionally. |
| A16 | Change body to skip, retain decreasing x | Back-edge VC demands x<x. False at x=1; actual infinite execution exists. Finite syntax is not termination. |
| A17 | A16 with no measure in partial mode; final `return x`, Q true | Partial/safety contract can hold; no demand for normal return. Actual true-guard execution diverges. Total-mode gate refuses the unmeasured loop. |
| A18 | `x:=0` entry fact, loop modifies x, invariant true, post assertion x=0 | Cannot retain the initial mutable fact in universal loop checks. Example loop incrementing x then breaking reaches x=1 and refutes the assertion. |
| A19 | `while x>0 invariant Nat(x): break; return x`, require x=1, Q result=0 | Break still has x=1 and the guard true. Break continuation must establish Q without not(x>0); exit check fails. |
| A20 | Invariant x=0, body assigns x:=1 then breaks | Break restoration fails even if Q=true. Specification requires I at every break. |
| A21 | Positive-x countdown body `continue; x:=x-1` | Continue bypasses assignment; x unchanged and decrease fails. The skipped statement cannot repair its VC. |
| A22 | Positive-x countdown body `x:=x-1; continue` | Continue sees the new value. Restoration and decrease hold in the intended model. |
| A23 | Nested loops, inner break then outer update | Inner loop consumes break; outer sequence continues. No outer break/decrease credit follows from the inner jump. |
| A24 | Invariant false at a feasible entry | Establishment fails even if maintenance/exit are vacuous. Dropping the root VC is invalid. |
| A25 | Measure integer x may be -1 at a feasible true guard | Nat head obligation fails. Mere strict integer descent is not a well-founded Nat argument. |
| A26 | Fake FOL interpretation Nat={v}, less(v,v)=true | Does not satisfy `alg_nat_model`, so cannot earn totality despite apparently valid less formulas. Finite stuttering is an infinite machine path. |

## Nondeterminism, completeness and refusal

| ID | Input / mutation | Independent expectation and reason |
| --- | --- | --- |
| A27 | Pick x from {0,1}; return x, Q: result=0 or result=1 | Exists-candidate and every-choice obligations hold in the intended model. Two returns permitted; no function symbol/promotion is introduced. |
| A28 | A27 with Q: result=0 | Fails at candidate 1; existentially finding 0 is insufficient. No successful runtime sample can prove every-choice correctness. |
| A29 | Empty set-based Pick | Operational failure with no value. Nonemptiness VC is false; this statically nonempty verification fragment cannot certify it. Partial runtime fallback is outside the selected verification route. |
| A30 | Pick relation `a=old x or a=old x+1`, writing x | Relation is evaluated before update. Replacing old x by a inside the candidate predicate could admit the wrong choices. Separate sites have separate candidate binders. |
| A31 | Missing invariant/decrease goal; missing else child; or using a later child row | No complete reference witness. `Q` must equal the required unions and all selected children precede the parent. Compare the full reference, never the smaller exported set. |
| A32 | Prerequisite missing/failed/self/future/cyclic; wrong direct/transitive support | `tr_ledger`/`tr_support` fails; no complete package. Removing a required closed earlier sequent from T also fails its exact range equation. |
| A33 | Arbitrary prerequisite `false -> existence_goal`, shape-correct ledger | `alg_package` alone may be structurally satisfiable. Source-level sufficiency **must refuse** without admissible SRC-06 origins, authenticated direct coverage and stage context; false is no source premise. |
| A34 | Production P has an extra unvalidated false premise; P-to-R comparison or ATP says success | No source assurance: background/context admission and actual P validity remain separate. Unknown, unsupported, timeout and exhausted evidence are never success. |
| A35 | Treat a reflected expr as its mathematical value; alpha-identify distinct UIDs; use ghost val to drive a branch | Unsupported. Required §20.5.3 structure/Adm/InputOK/library certification and ghost isolation are absent. No ordinary set-code rule supplies them. |
| A36 | Field update, call (also promoted), recursive call, `for`, void return, snapshot/claim, type-based Pick or message fail | Outside the declared block fragment. Calls cannot be silently replaced by pure FOL apps; return/recursion evidence and O1 message conflict remain explicit. |

## Malformed-model assignment regression (round 1)

| ID | Input / mutation | Independent expectation and reason |
| --- | --- | --- |
| A37 | Empty valid signature S; G={0}, x=0, g={0↦0}, e=free(0), continuation true. M has domain {0}, empty predicate table and function table {function_symbol(0)↦∅}. | The extraneous function-table key violates `fol_graph(M.function_values, S.functions)`. `alg_assign_pre` still holds, but `alg_truth` and every `alg_value` are false because both require `fol_interpretation(S, M)`. The old assignment theorem gives false iff true; the repaired theorem excludes this M. |

Here 0 is `fol_zero`, true is `fol_not(fol_false)` and the exact precondition
is `w = fol_all(fol_imp(fol_eq(fol_bound(fol_zero), fol_free(fol_zero)),
fol_not(fol_false)))`. Choose fresh candidate ID 1: replacement leaves the
true continuation unchanged, and closing candidate 1 produces bound index 0
while preserving free source ID 0. This constructs `alg_assign_pre` without
consulting M. The universal successor clause is vacuous because no value can
be evaluated in M. These conclusions follow the independent
[FOL model predicates](../fol/semantics.miz) and
[assignment-precondition definition](algorithm_vcs.miz); they are a manual
counterexample to the old open theorem, not a VC-generator unsoundness result.
`AlgExampleMalformedAssignmentModel` retains the concrete record fields,
syntactic premises and both sides as a formal expectation.

The Mizar examples address A01, A04–A08, A11, A13–A14, A19,
A21, A17, A29 and A37 plus identity and freshness gates. Keep hand groups
and formal statements separate from executed corpus counts. [#22 tests](../../tests/tracer/algorithm-obligations.md)
must bind exact source, AST and typing inputs and preserve all these negative
cases. [#56](../../docs/roadmap.md#assurance-and-composition) owns the
implementation refinement proof.

[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
