# SRC-05/v1 hand-reasoned cases

The [SRC-05 progress record](../../README.md#source-judgments) distinguishes
hand cases from formal expectations and tracks execution and proof status.
The independent authority for these cases is the pinned chapter correspondence in
[elaboration.md](elaboration.md#authority-and-exclusions). Concrete terms,
graphs, declarations and expectations are in
[elaboration_examples.miz](elaboration_examples.miz). No source parsing,
accepted declarations, authenticated receipts or proved lemmas are claimed.

## Common resolved inputs

Signature: unary function symbols f=0, g=1; nullary c=2; unary predicates
O=0 (object), S=1 (set), A=2, B=3. Attribute bases are O, with distinct
declaration identities 0..3. Write `O`, `S`, `A`, `B`, `AB` for normalized
types O{}, S{}, O{+A}, O{+B}, O{+A,+B}. Unless explicitly mentioned, the
conditional registration set R is empty. `AtoB` denotes the single conditional
registration O: +A -> +B. No specific interpreted model is assumed here;
these expectations concern syntactic/closure relations. Actual guard
consequence and reduction equality require the separate semantic hypotheses.

Ordinary roots `r_i(T,Q)` have identity i, category/name key 0, one parameter
T and result contract Q. U is a **complete** earlier current-scope declaration
set for these examples, with no imports, redefinitions or templates. Every
input row is written in the expectations, including the alternatives. Actual
source-to-U completeness is not established by these hand inputs.

For template cases, `Free(i)` denotes a parameter identity and `Bound(i)` a
de Bruijn index. `True` is `not False`. The explicit actual graph has domain n,
not just the variables used by a particular body. For reduction examples,
`x=Free(0)`. Synthetic FQN comparator keys are byte sequences `[1]` and `[2]`,
with `[1] < [2]`; these are not asserted to be legal source labels. General
module/label authentication is outside the mathematical comparator test.

## Overload and specificity

Authority: pinned Chapter 19 §§19.1, 19.2.1/3, 19.4.1–4.

| ID | Complete setup | Independently reasoned expectation |
| --- | --- | --- |
| O01 | R={} | A strictly precedes O; S strictly precedes O. A closure contains O,+A; S closure contains S,O. Conversely O contains neither +A nor S. |
| O02 | R={}, types A/B | Incomparable: each closure lacks the other's positive attribute. |
| O03 | R=AtoB, types A/AB | Distinct raw types have identical closures {O,+A,+B}; both directions hold, neither is strict. |
| O04 | U={r0(O,S), r1(A,O)}, argument A | Exact viable E=U; maxima M={r1}. Result contract S on r0 does not win. |
| O05 | U={r0(A,O), r1(B,O)}, argument AB | E=U and M=U: two incomparable ordinary roots, ambiguous. |
| O06 | U={r0(A,O), r1(AB,O)}, R=AtoB, argument A | E=U and M=U: equivalent closed parameter types remain distinct roots; raw-attribute count cannot select r1. |
| O07 | U={r0(A,O), r1(A,S)} | Catalog conflict before resolution: same ordinary argument signature with distinct roots/return contracts. |
| O08 | U={r0(A,O)}, argument O | E=M={}: no-match, not ambiguity. The absent A attribute is not inferred. |
| O09 | O05 input, alleged E=M={r0} | No resolution derivation: r1 is also eligible and viable; an exact set cannot omit it. |
| O10 | U={r0(O,O)}, argument O{+A,-A} | No successful argument closure, so no resolution at all; do not report a generated no-match result. |
| O11 | Vectors (A,O) and (O,A) | Neither dominates componentwise: each loses at a different position. Improvement in one position cannot compensate for being worse in another. |
| O12 | U={r0(A,O)}, query uses a different category, different name, or arity 2 | Exact candidate C is empty in each case; unrelated lookup rows cannot leak into viable-root selection. |
| O13 | Binary roots r0 with parameters (A,O), r1 with (O,O), both result O; arguments (A,O) | E=U, M={r0}: componentwise at least as specific, strict only in the first position, equal in the second. |

For O05/O06 there is no declaration/import-order or matching-return rescue.
For O09, omitting r1 from **both** U and E would give a different input; a
source consumer must independently establish U's completeness. `SpcNoLostCandidate`
states only the exact-input property, never faithful source lookup from shape.

## Legal coercion

Authority: pinned §§19.2–19.3.1 and §13.8.7.

| ID | Setup | Independently reasoned expectation |
| --- | --- | --- |
| C01 | `AB qua A`, term x | Supported same-radix widening; encoded term remains x. Static validity still needs authenticated support in an integrated generator. |
| C02 | `A qua AB`, R={} | Refused narrowing: +B is absent from A's closure. Matching a name cannot supply it. |
| C03 | S to O, term x | Implicit widening succeeds mathematically; explicit `coe_qua` is outside its same-radix selected scope. This is no claim of full-language invalidity. |
| C04 | Dispatch after `A qua O` | The selected O view cannot re-acquire +A merely by copying the stronger original closure. An A-only candidate is not viable from O. |

Structure paths, renamed fields, diamonds and `reconsider` are excluded. A
future implementation must preserve reduct terms and view-local attributes;
the identity-term rule is not a default for those cases.

## Explicit value template instances

Authority: pinned §§18.2.1, 18.2.5/6, 18.10.1/5 and the FOL-02 substitution
contract. Use guards/constraints remain pending and no body receipt is created.

| ID | Schema and exact actuals | Independently reasoned expectation |
| --- | --- | --- |
| T01 | n=1, type O, True constraint, body `All(Eq(Free(0),Bound(0)))`; ambient depth 1, actual 0:=Bound(0) | Instance is `All(Eq(Bound(1),Bound(0)))`: ambient bound 0 shifts below the local quantifier. |
| T02 | T01 with alleged instance `All(Eq(Bound(0),Bound(0)))` | Refused capture; the actual ambient binder must not become the schema's local binder. |
| T03 | n=2, both O, body Eq(Free(0),Free(1)); actuals 0:=Free(1), 1:=Free(0) | Eq(Free(1),Free(0)); inserted actuals are not substituted again. |
| T04 | n=1 with empty actual graph | Refused even if the body ignores parameter 0. Exact declaration-domain instantiation is required. |
| T05 | n=1 with two different entries for key 0 | Refused nonsingle-valued graph; do not choose one actual arbitrarily. |
| T06 | n=1, body uses Free(1) | Invalid schema: free identity 1 escapes its parameter context. |
| T07 | Any candidate instance, empty schema receipt J | Not usable. Formation cannot establish symbolic body validity. |
| T08 | Instantiated constraint c absent from E | Not usable even with a schema receipt; c is a required pending entry at key n. |
| T09 | n=1, pending O has only constraint key 1 | Invalid pending graph: key 0 must retain the actual's type guard. |
| T10 | n=1 with actual graph keys {0,1} | Refused surplus key 1; the exact parameter domain cannot be extended by unused actuals. |
| T11 | n=1, type A, True constraint, body Eq(Free(0),Free(0)), actual x; guards gOA=((True & O(x)) & A(x)), gAO=((True & A(x)) & O(x)) | Both are distinct valid guards of the same complete required facts {O(x),+A(x)}. Pending graphs O_OA/O_AO are each usable with hypothetical J={schema}, E={their guard,True}. Fixed O_OA with only E={gAO,True} refuses: representation mismatch, not missing type facts. Future integration must adapt independently supported facts to the stored guard. |
| T12 | T11 schema/actual, hypothetical J={schema}, E={gO,True}, where gO=(True & O(x)); no support deriving +A | No pending graph is usable with that E. This is genuinely missing required +A support, not merely a permutation. Constraint evidence and a schema receipt do not supply it. |

T01 tests the mathematical ambient-depth interface, not newly claimed source
template syntax. No inference is run. In particular type-actual ambiguity,
closure-free inference, type inhabitation and pred/func schema substitution
are not misrepresented by these value-only cases.

## Guarded reductions and order

Authority: pinned §§17.6.4, 17.9.4 and §19.2.3. Unless indicated otherwise,
the variable has type O, the side condition is True, and every necessary
type guard is available at the site. J membership in positive mathematical
examples is **hypothetical**; no equality proof or active receipt is supplied.
R07–R10 test the pure priority relation on an explicit match set. Full
normalization must first compute that set through `red_matches`.

| ID | Rule/input | Independently reasoned expectation |
| --- | --- | --- |
| R01 | f(x) -> x | Rule shape admitted: size 2 > 1; FV(rhs) subset FV(lhs); no duplication. Reducibility is still a pending guarded equality. |
| R02 | f(x) -> g(x) | Refused same-size orientation, regardless of structural/FQN order. |
| R03 | x -> f(x) | Refused increasing orientation; cannot register the inverse of R01. |
| R04 | f(Free(0)) -> Free(1) | Refused fresh RHS variable even though node count falls. |
| R05 | Matching R01, J={} | Not applicable; matching and finite decrease do not establish reducibility or activation. |
| R06 | f(x) -> x with `such False`, False absent from E | Not applicable. Even a structurally present receipt cannot supply the missing site condition. |
| R07 | Matches f(f(x))->x with O guard/key [2] and f(x)->x with A guard/key [1] | Pattern-subsumption winner is the longer pattern first; neither stricter guard nor smaller key rescues the less specific pattern. |
| R08 | Same f(x) pattern; O guard/key [1] vs A guard/key [2] | Pattern tie, A guard wins before FQN. |
| R09 | Same f(x) pattern; A guard/key [1] vs B guard/key [2] | Guards incomparable; both remain through guard filtering, then [1] wins. Reduction ties are deterministic, unlike overload ambiguity. |
| R10 | Same f(x) pattern/O guard; one rule has an extra `such` condition | `such` never makes a rule more guard-specific. First discharge applicability, then compare pattern/type only. |
| R11 | Keys [1], [2], [1,0] | [1]<[2], not conversely; [1]<[1,0] as a proper prefix. |
| R12 | Active A=J={g(x)->x [1], f(g(x))->x [2]}, input f(g(x)), E={guard_O(x)} | One complete strategy step at the inner g(x) yields f(x); f(x) is normal. Outer-first would yield x, illustrating why traversal matters and confluence is not claimed. |
| R13 | Generated guarded equality for g(x)->x, J={} | Still not applicable even when the goal bytes occur in E. Pending equality does not authenticate a rule receipt. |
| R14 | Ground f(c)->c, zero pattern variables, hypothetical receipt, E={} | Rule shape and complete one-step trace hold with empty actual graph and no variable-type evidence. Equality validity remains a separate hypothesis. |
| R15 | f(x)->x, variable type A, True such, hypothetical J={rule}; gOA/gAO as T11 | E={gOA} and E={gAO} each permit applicability through an existential guard witness. E={O(x),A(x)} alone refuses the exact-AST relation despite complete fact formulas: the future justified adapter must expose a suitable guard. No unconditional arbitrary-E invariance is claimed. |
| R16 | R15 rule/receipt, E={gO}, no independently justified +A derivation | Not applicable: genuinely missing +A. Reordering cannot repair absent support; receipts and True such do not establish the missing fact. |

T11/R15 are representation controls; T12/R16 are missing-fact controls.
The [guard evidence contract](elaboration.md#guard-evidence-contract) requires
support for **every** required radix/signed fact at the exact use site,
context, assignment and stage, with full prerequisite origins and separately
discharged constraints/`such`. These exact-AST expectations do not implement
that adapter or authenticate any hypothetical J/E. No canonical guard order,
ATP equivalence search or new acceptance path is assumed.

The concrete R12 trace is D=[f(g(x)), f(x)], labels=[[1]], k=1.
Root and child can both match initially, but `red_step` rejects the root
because a descendant is applicable. After the child step, neither g(x) nor
f(g(x)) matches any occurrence of f(x); hence the trace is complete. Returning
after a fixed fuel count without that last normality check would not satisfy
`red_normalize`. Adding a rule or changing E is a different frozen input and
may change the strategy normal form.
