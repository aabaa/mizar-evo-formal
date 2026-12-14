# Resolved mathematical corpus

The arguments and truth tables give manually reasoned expectations.
See [TEST-01 progress](../../README.md#transport-parsing-and-tests) for
execution and deferrals and [proofs and evidence](../../README.md#proofs-and-evidence)
for assurance. Notation expands to the existing independent
records under [the pinned authorities](README.md#authority); it is not source
syntax, an executable host semantics, or an authentication mechanism. All
external hypotheses below are explicitly stipulated for synthetic inputs.

## AST controls

A01 uses the complete [hand-minimal.json](hand-minimal.json) with its fixture
environment, `Hand,0`, exact seven tokens/five nodes and empty diagnostics.
The expected SRC-01 preflight is structurally S0; generation still needs the
independent core/vocabulary stamp. The false theorem remains pending row 3,
not an empty successful bundle. The complete 136-byte proof fixture retains
its 20 resolution entries and 17 translated expression occurrences, including
distinct theorem/proof binders 2 and 13, A's label 16 and B's label 21.

A02 is the following family of independent single mutations. Allocate a new
immutable source ID and update all spans for a changed fixture, except in the
deliberate source-ID mismatch control. Preserve all fields not mentioned.

| Mutation | Expected gate |
| --- | --- |
| Minimal token 1 range `[7,9)` while retaining token 2 `[8,9)` | InvalidInput: partition overlap |
| Delete token 1 and update ordinal references without filling `[7,8)` | InvalidInput: partition gap |
| Token 0 bytes become `lemma` while source/span remain unchanged | InvalidInput: byte mismatch |
| Missing justification range `[26,26)` on 25-byte source | InvalidInput: direct empty-slice past EOF |
| Node 3 child list `[0,1,3]` | InvalidInput: self/forward reference |
| Root children `[3,3]`, or root children `[]` with nodes 0–3 retained | InvalidInput: shared/orphan occurrence |
| Label anchor becomes token 1 (Space), or child 1 has sort term | InvalidInput: trivia/wrong-sort |
| Foreign source ID on one span, source reused with changed bytes/environment, or recovered=1/error diagnostics | InvalidInput/contract refusal; no repaired semantic input |
| Replace formula with the well-formed explicit unsupported carrier from the retained TR-04 bad-input fixture, including its nonempty reason bytes | Unsupported; never first-candidate selection |

The direct SL0–SL7 relations in the manifest apply even without any token table.
An AST of the wrong grammar grouping might pass structural checks; this family
does not establish source-to-AST correspondence.

## Registration

REG1 instantiates the retained [TR-03 conditional trace](../tracer/README.md#conditional-registrationtype-trace).
Use its synthetic S,V, fixed existing term t, W={t}, empty allocated context
and shared assignment alpha. At use event 4, stipulate active lexical guards
set(t) and empty(t), each with support {} and its exact lexical origin at 4.
These guards are independent input hypotheses, **not** instances inferred
from an existential. Visible declarations/goals at events 0–3
are independently stipulated with exact request, original owners and empty
closed introduction contexts. Full premise-origin checking remains required.

| Event | Declaration-owned pending goal | Support |
| --- | --- | --- |
| 0 | Existence of `empty set` | {} |
| 1 | Full guarded coherence `set & empty -> finite`, premise the exact goal at 0 | {0} |
| 2 | Full guarded coherence `set & finite -> countable`, premise the exact goal at 1 | {0,1} |
| 3 | Existence of exact full type `empty finite set`, premise the exact goal at 2 | {0,1,2} |
| 4 | Existing-term query and separate introduction query | Include selected guard supports and exact inhabitation goal 3 |

Row 0 has no premises; rows 1–3 each have the earlier-claim witness (tag 2)
for the stated premise with its full support. All side-direct sets are empty;
there is no hidden background promotion. Seed set(t):{} and empty(t):{}.
The checked rule table contains the first
coherence rule with {0,1}, the second with {0,1,2}. Expected closure retains
set/empty, widens object(t):{}, derives finite(t):{0,1} and
countable(t):{0,1,2}. Introduction of `empty finite set` additionally retains
{0,1,2,3}. Existence produces no arbitrary empty(t) on another term. All goals
remain in the reference bundle, even when a later implication is tautological.

The **accepted** control instead stipulates independently authenticated proof
receipts and `typ_activation` for the exact visible earlier declarations, and
uses the ordinary accepted registration set. Its activation behavior remains
unchanged. Removing those accepted receipts does not activate anything; the
conditional route above generates obligations without calling activation.

REG2 applies these isolated controls: delete/rename goal 1; mark it failed;
move its registration or goal to event 4/5; add a self-edge or 1↔2 cycle;
remove set(t); omit transitive support 0 at row 2; replace the full-type key by
an existential for another attribute combination; import the rule without
explicit admissibility/visibility. Each blocks the corresponding use.
Adding derived facts to unconditional B or accepted exports is refused.
V30 drops the existence obligation in a paired bundle; V31 retains a complete
conditional earlier claim. Shape and production acceptance cannot launder it.

## Release

REL1 uses exactly `def_demo_signature`, `def_demo_vocabulary`,
`def_demo_background`, `def_demo_identity` and `def_demo_model` from
[the independent examples](../../formal/source/definition_examples.miz).
Write these as S0,V,B0,Df,M0. O,Set,A are unary predicate identities 0,1,2;
f is fresh unary function identity 0. Df is kind 1 (`means`), identity 1,
parameter/result type object, assumption true, body y=x, coherence_request=0.
Free IDs are x=0,y=1,z=2; no ambient bound indices. Let R0 be empty accepted
registrations (bare object uses the justified core), N=S1=S0+{f:1} and
C=B1=B0 union {af}, **exactly**, with

```text
E_f = forall x. (O(x) & true) -> exists y. (O(y) & y=x)
U_f = forall z,y,x. ((O(x) & true) & O(y) & O(z) & y=x & z=x) -> y=z
a_f = forall x. (O(x) & true) -> (O(f(x)) & f(x)=x)
```

Parentheses abbreviate the explicit conjunction witnesses of SRC-04, not a
new normalization rule. E_f uses witness x; U_f follows identity equality.
These arguments hold in every model of B0, whose object predicate is universal.
Bare-object inhabitation uses the explicit nonempty-domain/core hypotheses.

**Receipt premise:** Jf={Df} denotes an externally authenticated receipt for
the whole exact declaration, old S0,V,B0,R0, request `test01-release`, source
revision/identity `hand-resolved-release-v1`, declaration site 0, typing,
definedness, completed introduction and acyclic dependencies. This membership
is stipulated as a hypothesis; no bytes are called an authenticated receipt.
Under those hypotheses, expect `def_release(S0,V,B0,R0,Jf,Df,S1,B1)`.

| Model table | M0 at S0 | M1 at S1 |
| --- | --- | --- |
| Domain | {0,1} | {0,1} |
| O | {0,1} | {0,1} |
| Set | {0} | {0} |
| A | {0} | {0} |
| Old functions | none | none |
| f | absent | 0→0, 1→1 |

Both instances of a_f are true: f(0)=0 and f(1)=1, with O true on both
outputs. Every old predicate/equality tuple is identical; there are no old
function tables to alter. In particular Set(0), not Set(1), A(0), not A(1),
O(0), O(1), 0=0, 1=1 and not(0=1) retain truth. An informal induction on old
formulas gives preservation for **every** assignment and old formula, since
the domain, tables and quantifier ranges are identical. This argument asserts no consistency result
for a real foundation model. See [proof status](../../README.md#proofs-and-evidence).

REL2 keeps other inputs exact and applies each mutation separately:

| Mutation | Expected refusal reason |
| --- | --- |
| Jf={} | Even admissibility and true goals do not manufacture a receipt |
| Receipt for another body/identity/site/request/old theory | External context binding premise absent; bare set membership must not be reused |
| Body false | Existence false in M0; inadmissible regardless of alleged receipt |
| Body true with object result | Uniqueness false at y=0,z=1; inadmissible |
| Body y=x, result type set, parameter object | Existence fails at x=1; result guard cannot disappear |
| New signature adds g as well as f, changes an old arity, or C omits/adds an axiom | Exact extension/theory-union gate fails |
| Install f's defining axiom in B0 to prove its own goals | Old-signature/admissible-background gate fails |

## Stages

STG1 extends REL1 with **two fresh definitions**, not two rows in one
signature. Use request `test01-stages`, origin artifact
`hand-resolved-stage-v1` (a resolved fixture identity, not claimed source
text), empty failed set and event_count=6. All contexts at events 0–5 are
(G={},C={}), all rows/uses share assignment alpha. B0 and V are as above.
Df is the exact identity `means` declaration above. Dg is kind 2 (`equals`),
fresh identity 2, fresh unary function symbol 1 (g), parameter/result object,
assumption true, body f(x), coherence_request=0. Its old signature is S1;
the first fresh symbol is therefore genuinely used by the second definition.

| Signature | Exact functions | Exact predicates/arities | Theory |
| --- | --- | --- | --- |
| S0 | {} | O:1,Set:1,A:1 | B0 |
| S1 | f:1 | O:1,Set:1,A:1 | B1=B0∪{a_f} |
| S2 | f:1,g:1 | O:1,Set:1,A:1 | B2=B1∪{a_g} |

```text
G_g = forall x. (O(x) & true) -> O(f(x))
a_g = forall x. (O(x) & true) -> (O(g(x)) & g(x)=f(x))
H   = forall x. (O(x) & true) -> (g(x)=x)
```

Exact declaration snapshots are
Lf=(declaration_event=0,extension_event=2,visible_inputs={},positions={},
source_origin=(artifact,`Df`)) and
Lg=(declaration_event=3,extension_event=4,visible_inputs={Df},positions={Df→0},
source_origin=(artifact,`Dg`)). Symbols/declaration identities are opaque;
these provenance pairs are exact resolved-record fixture slots, not fabricated
byte spans. Future source binding must supply authenticated original spans.
V retains the same old type predicates and their independent declaration IDs
at all stages. The exact old declaration stamps are (S0,V,Df,Lf) and
(S1,V,Dg,Lg). External source-static hypotheses stipulate
`tr_static_stamp(stamp_f,{})` and `tr_static_stamp(stamp_g,{})`, each for this
request/revision and whole snapshot; they assert no pending correctness.

| Event | Signature at event | Exact own row/edge and origin | Premises, direct side keys, full support |
| --- | --- | --- | --- |
| 0 | S0 | Df declaration and existence E_f, goal key 0, owner stamp_f | A={}, direct={}, K={} |
| 1 | S0 | Df uniqueness U_f, goal key 1, owner stamp_f | A={}, direct={}, K={} |
| 2 | S0→S1 | Edge Xf, own map {0→0,1→1}, axiom a_f | static_direct={}, edge_support={0,1} |
| 3 | S1 | Dg declaration and mandatory static-result goal G_g, goal key 3, owner stamp_g | A={}, direct={}, K={0,1} from earlier Xf |
| 4 | S1→S2 | Edge Xg, own map {3→3}, axiom a_g | static_direct={}, edge_support={0,1,3} |
| 5 | S2 | Closed target H, own claim slot 5 | A={a_f,a_g}, direct={}, K={0,1,3} |

Signature boundaries 0,1,2 are S0; 3,4 are S1; 5 and terminal boundary 6
are S2; event_count=6. The obligation-ID set is U={0,1,3,5}, with row
order [0,1,3,5] and exactly
`domain(O)=domain(Q)=domain(F.premises)=domain(F.side_direct)=U`.
The separate registration collection is empty; there are no registration
goals or omitted unused introduction rows. F.premises has empty witness sets
at rows 0,1,3 and exactly `tr_premise(a_f,{0,1},3,2)` and
`tr_premise(a_g,{0,1,3},3,4)` at row 5. F.side_direct has exactly the four
keys 0,1,3,5, each with value {}. Non-row extension events 2,4 add no entries
to either row-keyed map. F.contexts and F.provenance instead have every event
key 0–5; every context is the empty allocation/lexical context, with the
shared empty assignment. F.signatures has all boundary keys 0–6 and
F.extensions has exactly keys 2,4.
Origins bind the request, exact artifact/slot, row kind and whole owner stamp;
goals at different events are not interchangeable. In `tr_owned_origin`,
all three definition rows have origin kind 1, with owner stamp_f/stamp_g
and slot equal to their goal key 0/1/3, respectively; these keys are not
origin-kind tags. F.provenance[0]=(artifact,`Df`) and
F.provenance[3]=(artifact,`Dg`) match the declaration snapshots; the other
raw origins identify the uniqueness, Xf, Xg and claim slots at 1,2,4,5.
The terminal claim uses its own raw provenance. Both Xf and Xg retain
their vocabulary, location, complete goals/maps,
static receipt hypotheses, edge support and axiom. G_g is the SRC-06 semantic
typing goal even though SRC-04's `equals` correctness bundle is empty. The
source-static stamp at declaration 3 is distinct from that pending goal.

The expected path is M0→M1→M2, with M0/M1 above and M2 adding only
g(0)=0,g(1)=1. G_g holds at each x because f is identity and O is universal.
a_g holds at both x because g(x)=f(x). Thus H holds at both x. S0 tables
remain identical in all three models; S1 additionally retains f's entire table
in M2. The old-formula induction from REL1 applies to each reduct, hence also
to their composition. Introduction truth here is a **manual conditional model
argument**; generation itself neither runs proofs nor issues accepted receipts.
J for ordinary accepted release remains empty on this staged pending track.
The terminal claim is part of this mathematical staged-reference fixture.
It is not an expectation that the current TR-04 resolved-record generator
emits claims; that hook's supported registration/definition records and S0
syntax remain unchanged.

STG2 makes each isolated mutation: use a_f as a premise at event 1 before
Xf; omit row 1 or Xf support 1; remove row 3 from Xg; use old S0 for Dg;
add g already in S1; swap S1/S2 at a boundary; reuse an equal G_g from another
declaration or event; change Lg after generation; or omit one defining formula
from the complete comparison edge inventory. Each refuses the corresponding
origin/introduction/coverage gate. A tautological row or identical formula
bytes cannot repair a missing stage. N1's two actual signature extensions and
two reduct edges are essential data of this fixture.

## Origins

ORG1 uses the admissible old M0 from REL1. Let T be full type
`set with negative A`. There is no T value: 0 is a set but A(0), and 1 is
not a set. Both an existential registration goal E=exists y.(Set(y)&not A(y))
and the mode-T inhabitation introduction goal are false in M0. For each use
the forged row has empty external context, K={}, premises={false}, goal=E,
and a claimed background origin for false. Its closure false→E is true in
M0 (indeed in every model), and its singleton dependency ledger is acyclic.
But false is absent from B0, there is no lexical/earlier/edge origin, and no
receipt or activation follows. The origin gate must reject both rows.

ORG2 moves that premise into an earlier forged claim: row 0 has the same
unjustified origin, row 1 cites it with support {0}. Every row is checked,
so the acyclic two-row ledger still fails. A genuine earlier pending false
claim is instead permitted to generate a conditional later row, with its false
obligation retained; this never satisfies separate stage-validity hypotheses.
Further controls alter alpha between premise and goal, remove an earlier
lexical assumption/guard from a consumer context, lose its support ID, or use
the defining formula before its licensed edge. Each refuses without replacing
the real context by separate universally closed premises. V16/V17 give explicit
two-element countervaluations for wrong closure and occurrence identity.

## Declarations

DEC1/DEC2 use the retained [declaration fixture](../../formal/source/translation-fixtures.md#b2-registration-after-declaration-cannot-repair-it).
Give declaration D at event 1, introduction goal at event 2 (additional own
goals get distinct events before extension), extension later, use still later.
For each of mode RHS, attributed functor parameter and attributed functor
result, use exact type T=`set with positive A`. REG existence is owned by
its exact declaration with goal exists y.(Set(y)&A(y)). Freeze all old
signature/vocabulary/visibility/positions in D's snapshot at event 1.

Positive: REG and its goal occur at 0, are visible at 1 with full support
{0}, and the old-signature own goals, static stamp and edge retain {0} plus
their own introduction IDs. This generates conditionally without accepting
REG. Negative: move REG to 2, still before use, but after declaration; each
of the three roles fails **at declaration**, even if REG is true. Also refuse
a weaker/different full-type key, another owner's equal goal, wrong stage,
nonempty closed-introduction context, missing mandatory static result typing,
or moving a required static support to after event 1. Same formula, different
event/owner does not meet `tr_declaration_stamp`. Ordinary accepted activation
continues to require its exact authenticated earlier receipts.

## Closure

CLO1 uses seed set(t):{}, A(t):{0}, and rule set&A→not A with support {2}.
The seed is initially nonconflicting but not a completed closure. Direct
existing-term classification as A-set is ineligible (do **not** call a
subroutine outside its precondition). Saturation retains object(t):{} and
derives not A(t):{0,2}; full closure must Block on opposed attributes.
The unchanged conflict-free alternative/reuse tests in TR-03 retain all three
supports {0,2},{1,2},{0,1,2} and base support {}.

CLO2 changes independently the actual seed, full lexical context, assignment,
request, site, signature/vocabulary, rule/support table or frozen W={t}; equal
facts do not satisfy equality of the authenticated Eligible tuple. Supplying
an arbitrary fixed point with an extra fact but no exact-round derivation
from the seed is ineligible. Direct import/module visibility and dependency
type checking remain separately required, never inferred from known names.

SUP1 supplies rows L0={}, L1={0}, L2={1} with direct={0,2}. Aggregate
{0,1,2} masks row 2's missing transitive 0; **row-wise** support must reject.
Positive L2={0,1} gives the full support {0,1,2}. Retain valid
alternative-support cases and missing/failed/current/future/cyclic controls.
Bookkeeping supplies no proof receipt. See [TEST-01 progress](../../README.md#transport-parsing-and-tests).

## Association

ASSOC1 supplies a resolved-registration-only input Ir: request `assoc-r`,
S0,V from REL1, W={}, G={}, C={}, alpha, REG declaration identity `rA` at
event 0, own existence goal at 1, use at 2. V has exact identities O→0,
Set→1,A→2 and attribute-base A→O. The source-declaration/FOL-symbol map is
{ObjectDecl→O,SetDecl→Set,AttrDecl→A}; declaration rA is a registration,
not an inferred predicate symbol. Registration type is `set with positive A`,
positions={rA→0}, own-goal-map={rA→1}. Pending row 1 has empty premises,
context and support, closed goal exists y.(Set(y)&A(y)); its own origin
includes rA, event 1, S0,V and this request. The schedule is S0 throughout.
There is no existing-term query in this association control; W is empty
because S0 has no ground function symbols and G is empty. At use event 2,
the conditional registration lookup has support {1}, without instantiating
its existential into a subject fact. The registration row's owned origin
has kind 0, owner (rA,0), slot 0 over its exact raw goal provenance at 1.
Here event_count=3, the registration collection is {rA}, U={1}, and exactly
`domain(O)=domain(Q)=domain(F.premises)=domain(F.side_direct)={1}`.
F.premises[1]=F.side_direct[1]={}; row 1 has K={}. F.contexts and
F.provenance have keys 0,1,2, F.signatures has keys 0–3 (all S0), and
F.extensions is empty. The declaration and use events 0,2 are not row keys.
Supply all of Ir and its independently stipulated input authentication
alongside the exact generated (F,O,Q,order), with order=[1], not that
four-tuple alone. No fact is proved or activated.

The mixed input Im uses **the same registration at 0/1**, then shifts STG1
events by 2: Df at 2, uniqueness 3, Xf 4, Dg/typing 5, Xg 6, claim 7.
event_count=8; request `assoc-m`; own signature boundaries are S0 at 0–4,
S1 at 5–6, S2 at 7–8. Df's existence is at 2. REG is retained even though
these bare-object definitions do not use it. Order=[1,2,3,5,7]. Contexts and
assignment are the exact empty/alpha inputs; the new independent declaration
map additionally has Df→f, Dg→g. Every goal, edge support and premise witness
is shifted consistently: Xf {2,3}, Xg {2,3,5}; the final row retains both
edges. Original rA position and own-goal event stay 0 and 1. This is a mixed
stage fixture, not production-based reconstruction of missing vocabulary.

In Im the registration collection is {rA} and U={1,2,3,5,7}, exactly the
domain of O,Q,F.premises,F.side_direct. Row supports are respectively
1:{}, 2:{}, 3:{}, 5:{2,3}, 7:{2,3,5}. F.premises is empty at 1,2,3,5;
at 7 it contains exactly `tr_premise(a_f,{2,3},3,4)` and
`tr_premise(a_g,{2,3,5},3,6)`. Every side_direct value is {}, on those five
keys only. Non-row events 0,4,6 have no entries in either row-keyed map.
F.contexts/F.provenance have all keys 0–7, signatures all keys 0–8,
extensions exactly 4,6. Shifted snapshots are
Lf=(2,4,{rA},{rA→0},(artifact,`Df`)) and
Lg=(5,6,{rA,Df},{rA→0,Df→2},(artifact,`Dg`)), in the same field order as
STG1. The visible registration is unused: it adds no definition support.
Recompute stamp_f=(S0,V,Df,Lf), stamp_g=(S1,V,Dg,Lg), both static stamps
with direct={}, and every row/edge origin under request assoc-m.
Xf's own goal map is {0→2,1→3}; Xg's is {3→5}; their old/new signatures,
axioms and complete goal formulas are unchanged. The claim at 7 has its own
slot 7, not STG1's slot 5. This shifted terminal claim likewise remains a
mathematical fixture outside the current resolved generator's output scope.

ASSOC2/V32 mutate one of: remove V or its identity map; swap rA for rB with
the same goal formula; swap declaration position 0 with own goal 1; use
assoc-m output with assoc-r input; substitute S1 at REG's goal; or fill any
missing identity from P/spelling/row order. Each blocks/refuses comparison.
The positive requires exact independently authenticated input/result
association, not a proposed new public representation. Formula equality
alone does not establish it, even in the registration-only case.
Each ASSOC2 mutation starts independently from the complete Ir or Im above;
all untouched domains, contexts, supports, stamps and formulas stay fixed.
In particular exchanging input/output requests does not silently renumber
events or rebuild stamps, and a stage mutation does not repair the schedule.

## Contexts

CTX1 uses the complete 136-byte proof AST. After let at node 15 and assume
at node 20, the full lexical C at assertion node 27 and thus node 34 is
{O(13),Eq(13,13)} with G={2,13} and shared alpha=(request,G). Their explicit
premise sets coincide, but row 34 retains three origin witnesses (let guard,
citation A, citation B) and prerequisite {27}. Repeated written occurrences
and equal propositions never erase provenance. Term node 22 and equality
subformula node 24 **inside B's assertion**, and term 28/subformula 30 inside
the final step, lie under that active let/assume. Their current non-obligation
occurrence events may carry placeholder empty contexts. Those placeholders
are nonsemantic and must not be used as authenticated empty-context type/use
sites (V33). If supported as use sites later, require their actual full C,
G, alpha, event/stage and occurrence binding; no production-only backfill.

CTX2 exits the proof: its local 13/16/21 declarations and O(13)/A assumption
are unavailable in a following item or sibling proof. The theorem-formula
binder 2 and proof binder 13 remain distinct even with spelling x. An earlier
row's context must be applicable in any later consumer in full, including an
assumption omitted from its explicit hints. Empty syntax unit and genuine
closed-introduction empty C are separate positives; neither authenticates a
placeholder. The complete E1 trace and no-cross-role-fallback negatives remain
in the frozen TR-03 corpus under the explicit owner overlay.

## D2

The normative pin is unchanged. Conditional definientia with **or without**
fallback remain Unsupported in the reference mathematical/source routes.
Do not claim amended-grammar rejection by this old parser. No conditional
source syntax or default is invented here. On future selection of the
[owner contract](https://github.com/aabaa/mizar-evo/blob/589d2b234e858744c419ffa152bf45c3a57c0aa9/doc/design/task_contracts/en/DEF-OTHERWISE-REQUIRED.md)
and supported definitions, retain this explicit deferred matrix:

| Branch fixture | Required expectation at that future revision |
| --- | --- |
| One explicit guard plus fallback | Residual fallback is the negation of that guard; declared domain retained |
| Multiple guards plus fallback | Fallback residual excludes all guards; every introduction/definedness obligation retained |
| Two overlapping branches agree | Agreement obligation remains; no first-match policy |
| Two overlapping branches disagree, despite fallback | Reject inconsistency; fallback cannot rescue overlap |
| Exhaustive guard, no fallback | Missing explicit fallback rejected even though residual is false |
| Nonexhaustive guard, no fallback | Reject; no invented value or use-site coverage policy |
| Unconditional definition and existing Algorithm syntax | Unchanged; no broadened D2 restriction |

These expectations are specification/owner-decision conditions for activation,
not a present claim of parser, typing or semantic support.
