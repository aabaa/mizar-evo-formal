# Independent evidence examples: FOL-04/v1

These are **hand-reasoned specification expectations**. No production
verdict, ATP or differential run supplied an outcome. See the
[FOL-04 and Checker progress record](../../README.md#proofs-and-evidence)
for implementation, execution and proof status.
`eligible` below means satisfying the stated mathematical contract, conditional
on its required lemmas and explicit hypotheses; it is not a recorded acceptance.
L/A/I are the [three separate layers](../../tests/corpus/layers.md).
All notation is mathematical, not new Mizar-evo source or a wire codec.

## Complete replay witnesses (L only)

Use finite well-formed S,G; h is any formula at depth zero.

**F01 — discharge.** J has exactly two rows, K exactly two witnesses:

| i | J[i] | K[i] |
| --- | --- | --- |
| 0 | `{h} |- h` | `(Hyp,empty)` |
| 1 | `{} |- Imp(h,h)` | `(ImpI,(0,h))` |

Last index k=1. The child context is exactly `{}+h`; every reference is earlier.
The whole implication is valid for either truth value of h; no origin claim
about a real source h is made. Changing the final goal to h makes this exact
evidence ineligible even when h happens to be true in one model.

**F02 — equality transport.** S has constants c,d and unary P; G={a};
`A={Eq(c,d),P(c)}`. Terms abbreviate nullary App nodes.

| i | J[i] | K[i] |
| --- | --- | --- |
| 0 | `A |- Eq(c,d)` | `(Hyp,empty)` |
| 1 | `A |- P(c)` | `(Hyp,empty)` |
| 2 | `A |- P(d)` | `(EqReplace,(0,(1,(a,P(Free(a))))))` |

The two single-ID substitutions construct exactly P(c) and P(d). In any model
of A, c and d denote the same value, so P(d) holds. Syntactically distinct
constants need not be unequal. No unique-names axiom is available.

**F03 — vacuous-premise universal identity.** G={a}, A={};
`b=Eq(Bound(0),Bound(0))` at depth one.

| i | J[i] | K[i] |
| --- | --- | --- |
| 0 | `{} |- Eq(Free(a),Free(a))` | `(EqRefl,Free(a))` |
| 1 | `{} |- All(b)` | `(AllI,(0,(b,a)))` |

a is fresh in A and the original b. Varying a over the nonempty carrier
justifies universal introduction. This supplies no source-type inhabitation.

## Replay negatives and boundary positives (L only)

Each case supplies only the stated mathematical hypotheses. A rule-only
example does not authenticate a bundle or a production certificate.

| ID | Candidate / mutation | Independent expectation and reason |
| --- | --- | --- |
| F04 | F01 final context `{}` and goal h using Hyp | Refuse: h is absent. h=false countervaluation refutes the proposed consequence. |
| F05 | Any child index equal to its own i, greater than i, negative or missing | Refuse earlier-index formation; a cycle is no derivation. |
| F06 | J/K hole, extra graph entry, conflicting row at one key, length mismatch, k outside last index or empty proof | Refuse exact-domain sequences/final judgment. Duplicate wire keys must also refuse before decoding as sets. |
| F07 | Valid F01 prefix followed by an unknown tag or invalid unused row | Refuse: every row and the whole stream must check. |
| F08 | Use row `{h} |- h` as `{} |- h` via Weak | Refuse subset direction. Weak to `{h,q} |- h` is eligible. |
| F09 | ImpI drops unrelated q: child `{h,q} |- r`, target `{}` |- Imp(h,r) | Refuse exact child context; only the named assumption h is discharged. |
| F10 | From `{P(Free(a))} |- P(Free(a))`, substitute a↦c in goal alone | Refuse Subst: premise image must be `{P(c)}`. In a two-element model choose P true only at g(a), with c different. |
| F11 | Same substitution on both premise and goal | Eligible `{P(c)} |- P(c)`; image equality checks every member in both directions. This says nothing about the origin of P(c). |
| F12 | Simultaneous `{a↦Free(b), b↦c}` applied to Eq(Free(a),Free(b)) | Exact output Eq(Free(b),c); cascading to Eq(c,c) refuses this substitution witness. |
| F13 | Substitution map with missing/extra/conflicting entry, nonnatural domain, formula image or dangling Bound(0) | Refuse FOL-02 admissibility, even when the bad image is unused. |
| F14 | AllE opens `Ex(Eq(Bound(1),Bound(0)))` with c | Exact result `Ex(Eq(c,Bound(0)))`; changing inner Bound(0) as well refuses. |
| F15 | Generalize `{P(Free(a))} |- P(Free(a))` to All(P(Bound(0))) | Refuse eigen freshness in A. A two-element P extension containing only g(a) refutes the generalization. |
| F16 | AllI with original body `Eq(Bound(0),Free(a))`, opened as Eq(Free(a),Free(a)) | Refuse freshness in b. The open instance is valid, but All(x=a) is false in a two-element model. |
| F17 | ExE on Ex(P(Bound(0))) exports witness P(Free(a)) as p | Refuse freshness in p. A nonempty P need not hold at every assignment to a. |
| F18 | ExE whose a already occurs in original body or an undischarged premise | Refuse; witness assignment cannot vary independently. |
| F19 | EqReplace uses Eq(c,d) from a different context or P(d) not matching the declared template substitution | Refuse exact parent contexts/template. An equality-looking ATP string is no premise. |
| F20 | EqRefl on malformed term, undeclared symbol or formula operand | Refuse term/sort/arity formation. |
| F21 | Arbitrary predicate `equals(c,d)` used as Eq(c,d) | Refuse constructor identity; its extension can be empty or universal independently of model equality. |
| F22 | A contains False, final p well formed, Hyp then FalseE | Eligible vacuous consequence. Does not authenticate A or prove any foundation consistent. |
| F23 | Native arithmetic, existential Skolem replacement or new rule tag | Unsupported feature, never logical success or a new language rule. |

## Complete SAT refutation witness (L only)

**R01.** V={1,2}, C0 is exactly `[{1,2},{-1},{-2}]` (m=3).
Signed integers here abbreviate `(sign,positive-ID)`. Initial state is
`high=3, M={1->{1,2},2->{-1},3->{-2}}`.

| Step | Exact operation | Ordered propagation witness / next state |
| --- | --- | --- |
| 0 | Add(4,{2},[2,1]) | T sequence `[{−2},{−2,−1},{−2,−1}]`: hint 2 units −1; hint 1 conflicts. high=4; insert 4->{2}. |
| 1 | Delete({2}) | high=4; active IDs exactly {1,3,4}. |
| 2 | Add(5,{},[4,3]) | T sequence `[{}, {2}, {2}]`: hint 4 units 2; hint 3 conflicts. high=5; insert 5->{}. |

E has length 3, Z contains the initial state and the three next states, k=2.
The [bounded byte profile](sat-evidence.md#bounded-byte-profile-for-future-integration)
would represent this trace as the following exact LF-terminated records:

```text
4 2 0 2 1 0
4 d 2 0
5 0 4 3 0
```

The initial problem is unsatisfiable: its two negative units force both
variables false, contradicting clause 1. This is a manual argument. See [SAT and RUP execution status](../../README.md#proofs-and-evidence). The example's FOL interpretation/origin is
not supplied, so it gives no FOL result.

## RUP negatives and strict-profile boundaries (L only)

| ID | Candidate / mutation | Independent expectation and reason |
| --- | --- | --- |
| R02 | Add empty to initial `{1},{-1}` using H=[1,2] | Eligible: unit 1 then conflict. |
| R03 | Initial C0=[{}], V={}; Add(2,{},[1]) | Eligible: initial empty clause conflicts immediately; U=[{},{}]. Empty evidence still refuses. |
| R04 | Initial C0=[], V={}; Add(1,{},[]) | Refuse nonempty hints/no conflict. Empty CNF has its empty Boolean model. |
| R05 | Initial `{1},{-1,2},{-2}`; Add empty H=[2,1,3] | Refuse first residual has two literals. H=[1,2,3] is eligible. Order matters; no search repairs it. |
| R06 | Same chain, H=[1,2] | Refuse final unit without conflict, despite actual UNSAT. |
| R07 | Same chain, H=[1,1,2,3] | Refuse satisfied repeated hint; it is not skipped. |
| R08 | R01 final H=[4,3,1] | Refuse conflict before last hint; suffix is not ignored. |
| R09 | R01 final hint references 2, 0, 5 or unknown 99 | Refuse deleted, zero, current or unknown ID before use. |
| R10 | Add ID 4 again after its deletion; add ID below high; overwrite active ID | Refuse high-water invariant; deletion never permits reuse. |
| R11 | Delete absent/already-deleted ID; duplicate deletion wire ID; empty deletion | Refuse exact deletion formation; no default no-op. |
| R12 | Delete an original clause unused by later hints | Eligible if the remainder of the proof still checks; deletion preserves satisfiability, not equivalence. R01 gives one such case. |
| R13 | New clause has repeated/complementary literals, variable zero, out-of-V ID or nonnumeric literal | Refuse carrier/decoder; no tautology shortcut. |
| R14 | Negative hint group, RAT pivot or extension-variable step | Unsupported RAT/extension feature; not accepted as positive-hint RUP. |
| R15 | Missing zero terminator, final newline or final empty step; overflow; extra tokens or malformed suffix after empty | Refuse complete bounded byte profile or resource failure. A valid prefix never suffices. |
| R16 | U invents a unit, omits an assumption from negated C, starts with unrelated assignment, or retains T from earlier Add | Refuse exact initial/transition witnesses; no caller-provided conflict bit. |
| R17 | A correct proof refers to a permutation/different initial CNF with the old IDs | No credit for this C0; initial order fixes IDs, and immutable request association must match. |

## FOL-to-SAT composition and integration controls

**C01 (composition, stipulated A).** Request `{All(P(Bound(0)))} |- P(c)`.
Delta includes Not(P(c)); AllE derives P(c), Hyp derives Not(P(c)). Choose
F=[P(c),Not(P(c))], atom map P(c)↦1, Not occurrence↦auxiliary 2. The specified
encoding emits root {1}, Not clauses {1,2} and {-1,-2} in lexicographic truth-row
order, then root {2}. IDs 1..4 are exact. Add(5,{},[1,4,3]) conflicts:
T={}, {1}, {1,2}, {1,2}. This illustrates every logical stage with a synthetic
input. See [encoder and checker progress](../../README.md#proofs-and-evidence). Removing the
universal premise, its origin or the negated-goal polarity invalidates the route.

| ID / layer | Candidate | Independent expected boundary |
| --- | --- | --- |
| C02 / L | Use positive p instead of Not(p) in Delta, take p=False | `{False}` is UNSAT although `{} |= False` fails. Reject wrong polarity. |
| C03 / L | Arbitrary ATP formula False appended to F | An UNSAT certificate for it proves nothing about Delta; reject missing derivation. |
| C04 / L | Drop type guard G(x) from All(G(x)->P(x)), then assert P(c) | Reject unjustified instance; with empty G and P extensions the universal holds while P(c) is false. |
| C05 / L | Treat Ex(P(x)) as P(c), or a residual universal as one Boolean atom | Unsupported instantiation/encoding; no preservation justification. |
| C06 / L | Merge distinct P(c),P(d) atom IDs by spelling, reuse an auxiliary ID, swap equality schema arguments/arity | Refuse exact atom/auxiliary/schema correspondence. SAT correctness cannot repair it. |
| C07 / L,A | Valid UNSAT trace for solver-preprocessed C0', different target, omitted clause, encoding/profile or context | No credit for Q until exact initial CNF and all correspondence/association gates pass. Hash equality alone is insufficient. |
| C08 / A | Tautological goal/equality replay with missing guard origin, future definition axiom, cyclic prerequisite or incomplete bundle | L may succeed; A refuses. No source acceptance or integrated validation. |
| C09 / I | Admissible complete pair, bridge search timeout/unknown/unsupported, independently supported structural rule succeeds | No bridge credit; whole #19 validation may still succeed via that rule. No rule succeeds => no validation, not a countermodel. |
| C10 / I | Checked bridge for exact Q, but missing reference row/coverage or inadmissible premise | Bridge success does not repair A/coverage; integrated validation refuses. |
| C11 / A,I | Same echoed binding/basis but changed full evidence, request input, return bytes, checker/runtime/codec or invocation | Refuse reuse without the exact immutable full association required by #19 and FOL-04. |
| C12 / L,A,I | ATP says UNSAT, two implementations agree, or solver exits 0 without checked evidence | No evidence success; agreement/search/exit status alone proves no rule or original theorem. |

These cases leave the frozen Issue #20 corpus and its
[execution counts](../../README.md#transport-parsing-and-tests) unchanged. [Checker tests](../../tests/evidence/README.md) based on L fixtures must preserve
invalid cases and independently reasoned outcomes. A/I require their own
authentic producers, complete metadata, checked bridge route and coverage;
they cannot be inferred from these small logical witnesses.
