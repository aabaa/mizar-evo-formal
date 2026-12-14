# Algorithm semantics and independent reference VCs — SRC-07/v1

Issue [#21](https://github.com/aabaa/mizar-evo-formal/issues/21), based on merged
#6/#14 and the chain through #7/#19/#20. The [SRC-07 progress
record](../../README.md#algorithm-obligations) tracks syntax, execution
and proof status. The [#21 review](algorithm-review.md) records the
checks. The [hand fixtures](algorithm-fixtures.md) specify expected outcomes.

## Authority and bounded fragment

Language and parser pin remain **22d63fd0673b9b00e589ef4c363f67ca350277ec**.
All language claims below refer to pinned [Chapter 20][s20]. The mathematical
encoding uses existing [FOL-01](../fol/README.md), [FOL-02](../fol/binding.md),
[FOL-03](../fol/semantics.md) and [SRC-06](translation.md). See
[foundations and logic](../../README.md#foundations-and-logic) and
[source judgments](../../README.md#source-judgments) for prerequisite proof status.
No production AST, VCs, verdict or ATP output supplies a definition or
expected result. This work adds no source AST nodes to S0 and no parser,
host semantics, Tracer implementation, acceptance flag or function-promotion
axiom.

| Authority | Selected treatment |
| --- | --- |
| §§20.1.2–4 | Fixed finite resolved scalar identities; writable locals distinct from immutable parameters/consts; pre-state RHS evaluation, value copy, no aliases/fields. |
| §§20.2.1–2, 20.2.6, 20.13.3 | Sequencing, `if` with explicit skip for absent else, annotated `while`, innermost `break`/`continue`, value return, bare fail. Separate exits and every-path-returns static gate. |
| §20.3 | Non-ghost, set-based Pick normalized to a fresh candidate predicate; verification requires nonemptiness and every-choice correctness. |
| §§20.4–5, 20.13.3 | Preconditions, postconditions including return typing, assertions, invariant establishment/maintenance/exit/break/continue, optional scalar Nat measure. |
| §§20.7.2, 20.13.1 E1–E5 | Partial/safety versus universal normal return; no contract credit from failure, equality, exhaustion or declarations. |
| §§20.5.3, 20.13.5–7 | Reflection and ghost erasure are **unsupported**, with retained conditions listed below; internal set codes are never public `expr` values. |

The input is a **resolved initialized scalar block**, not arbitrary Algorithm
source: a finite G of identities, writable subset W, fixed signature S,
conjoined state type guards H.state_guard, entry precondition and postcondition.
Every location is initialized before block entry. Parameters/consts are in G
outside W. A fresh result ID occurs only in the postcondition. The return type
is included in that formula; it is not inferred from a production return.
The block may read initialized locals in its contract; embedding a whole
source Algorithm must separately enforce the source visibility of contracts.

`alg_command` admits FOL terms/formulas over G, but **FOL well-formedness alone
is not source typing, definedness or faithful translation**. The source bridge
requires exact independently justified source-expression translations, all
type/application/inhabitation prerequisites, and the guard meanings. Primitive
expressions here are pure, total mathematical operations in S; Algorithm calls
inside any expression are excluded. Dependent source types are excluded.
`alg_pick(x,a,p)` represents choosing a candidate satisfying p in the **old**
state and copying it to writable x. The candidate a is fresh, not a source
location. This supports the statically discharged nonempty-set route; it does
not implement the partial unchecked runtime fallback or type-based Pick.

`var`/`const` declaration syntax, initializer inference, uninitialized variables,
void procedures, fields/aliasing, range/set/sequence loops, `match`, calls and
recursion, tuple measures, snapshots/claims, ghost state, computation import,
reflection and promotion are outside this bounded fragment. No unsupported
construct is encoded as skip, a pure function, successful return or true VC.
Declaration prefixes and source-to-block lowering belong to subsequent work;
clients cannot freely choose initial local values instead of their declared
initializers. Mathematical drafts do not require an available runtime.

## State and control judgments

[algorithms.miz](algorithms.miz) defines tagged set codes and finite formation
witnesses. These codes describe mathematics and introduce no language syntax.
`alg_union`/`alg_difference` are ordinary set functors with explicit membership
contracts, following pinned [§13.1.2][s13]. Existence and uniqueness require
[foundation set formation](../../README.md#foundations-and-logic).
A store g is an exact G-to-M.domain assignment. Updating
x changes precisely that identity, preserving all others; reading x in the RHS
uses g before the update. Copying a value does not alias its storage.

A machine configuration records command, continuation frames, store, status and
optional result. Command frames sequence pending commands; loop frames retain
the exact enclosing while. The independent `alg_run_step`/`alg_unwind_step`
judgments define these transitions:

- Normal completion resumes the next command or rechecks the loop guard.
- Return, explicit failure and assertion failure discard all continuations.
- Break/continue discard pending command frames until the nearest loop frame.
  Break exits that frame; continue rechecks that loop. Outer frames survive.
- A true guard enters a branch/body; false takes else or exits the while.
  An invariant is not an operational assumption. Measures do not change steps.
- Pick permits **every** satisfying candidate. An empty candidate relation
  produces failure, never an arbitrary value. There is no global stable-choice
  axiom connecting distinct sites. Stable choice in specification formulas is
  a separate Chapter 13 operation, not a runtime Pick.

AssertError is a **reference safety observation** at the §20.4.2 proof
checkpoint, not a claim that the MVM executes assertions as runtime tests.
Erasing discharged checkpoints to skip must preserve ordinary executions;
that projection requires a separate simulation proof. This
instrumentation exposes a false assertion instead of hiding it in a
return-only contract. It specifies the reference safety judgment without
inventing a source runtime failure rule.

`alg_trace` records finite steps. `alg_reachable` defines finite normal return
and the other exits. `alg_infinite` explicitly quantifies an infinite step
sequence indexed by the actual set of natural ordinals; it is not defined by
one failed finite run. `alg_partial` requires the postcondition at every finite
return and excludes assertion failure. Failure/divergence do not give a return
or postcondition. This safety component is stronger than a return-only partial
contract. `alg_total` additionally requires a finite normal return, excludes infinite paths,
and requires every
reachable stuck configuration to be a value return: it rules out failure,
fallthrough, escaped jumps and malformed stuck execution, for **all** choices.
Progress, existence of maximal paths and finite/infinite decomposition require
set formation, induction and the usual dependent-choice principle; none is
proved or inferred from a resource-limited observation.

[algorithm_flow.miz](algorithm_flow.miz) is a separate finite syntactic
judgment. Sequence combines only the first command's Normal outcome with the
second's outcomes. If unions branch outcomes. While consumes its own Break
and Continue, always retains a possible normal guard exit, and propagates
Return/Fail. Break/continue are legal only under a loop, even in dead code.
`alg_body` rejects a possible top-level fallthrough (E0501); fail is allowed
only in partial mode. `alg_mode` rejects fail **anywhere** in total mode and
requires a measure at every while. This is conservative: an unmeasured loop
with an unreachable body is outside the total fragment too. Satisfying a VC
does not repair a static violation.

## Reference VC judgment

[algorithm_vcs.miz](algorithm_vcs.miz) defines a finite derivation with
explicit earlier child witnesses. A row fixes `(G, command, N, Bk, Ct, w, A)`:
normal, break and continue continuations; generated precondition w; and the
**complete** finite set A of closed auxiliary obligations. The return
continuation is the fixed H.postcondition over the same state plus result.
H, S and the partial/total flag are fixed throughout a derivation. Extra loop
snapshot IDs are immutable and cannot enter W. All rows and formulas must
check; a missing child/side row cannot be replaced by production acceptance.

Let `close_G(Γ -> p)` mean SRC-06 `tr_sequent`, universally closing the whole
implication with one shared assignment and capture-avoiding FOL-02 binders.
Let T be H.state_guard and Q the result/typing postcondition. The following
are mathematical schemas, not new Mizar-evo source forms:

| Construct | Generated precondition w and side obligations |
| --- | --- |
| skip | N |
| scalar assignment x := e | `forall a. (a=e -> (T and N)[x:=a])`, a fresh successor value; RHS e and other locations stay in the old state. |
| assert p | `p and N`; p must hold before it can justify the continuation. |
| return e | `Q[result:=e]`, capture avoiding; no normal continuation. |
| fail | true in partial mode, no ensures VC and no exit context; forbidden in total mode. |
| break / continue | Bk / Ct supplied by the innermost loop. |
| Pick into x, candidate a satisfying p | `(exists a. p) and forall a. (p -> (T and N)[x:=a])`; p keeps old x. |
| u;v | Generate v against N, then u against v's generated precondition. Union **all** auxiliary obligations from both. |
| if p then u else v | `(p -> w_u) and (not p -> w_v)`; union both auxiliary sets. |
| while p invariant I | w = J = `T and I`; independently closed body/exit checks as below. |

Assignment uses a relational successor scalar with FOL-02 substitution of
**the continuation** only. It does not textually substitute in accumulated
facts: from x=5, increment produces a new x=6, never x+1=5. There is no alias
analysis approximation in this scalar fragment. Sequential continuations
compose these old/new relations. Arbitrary compound source-expression checks
cannot be omitted merely because the corresponding FOL term is total.

`AlgAssignmentPreCorrect` explicitly requires `fol_interpretation(S, M)`;
the `FolInterpretation` record type alone supplies no validity. Both
`alg_truth` and `alg_value` require a valid interpretation, whereas
`alg_assign_pre` is syntactic. Without this hypothesis an invalid M makes
the truth side false and the universal successor side vacuously true.
[A37](algorithm-fixtures.md#malformed-model-assignment-regression-round-1)
retains this counterexample to the earlier open statement. No VC rule changes,
VC-generator unsoundness conclusion or proof follows from the repair.

For an unmeasured partial loop generate:

1. Body against normal `J`, break `J and N`, continue `J`.
2. `close_G({J,p} -> w_body)` and `close_G({J,not p} -> N)`.
3. Every auxiliary obligation of the body, recursively.

For a declared scalar measure t (mandatory in total mode), choose fresh z
outside G and the result ID, extend the body context by z, and set
`K = J and Nat(t) and t<z`. Generate:

1. Body against normal K, break `J and N`, continue K.
2. `close_G({J,p} -> Nat(t))`.
3. `close_(G+z)({J,p,z=t} -> w_body)`; z freezes the **head** measure.
4. `close_G({J,not p} -> N)` and every body auxiliary obligation.

Thus every normal back edge and continue must restore I and have an actual
Nat-valued smaller post-state measure. Break restores I and proves N, with
**no** negated guard and no decrease. Return proves Q; partial fail needs no
ensures. Nested loops install their own Bk/Ct and snapshot z. They cannot
consume another loop's exits or overwrite its snapshot. An unmeasured loop
cannot earn totality by the mere absence of an infinite observed run.

No entry precondition or entry-specific mutable fact is inserted in the
universally closed loop checks. This supplies the scalar cutpoint/havoc
boundary of §20.13.3: preservation holds for arbitrary head states satisfying
J, not just the initial state. The calculus conservatively forgets all
entry-specific information at the cutpoint; useful immutable facts must be
included explicitly in I or justified sentence background. It therefore may
require stronger annotations than production. The exit continuation is checked
separately on normal and break paths instead of merging guarded facts into an
unconditional context. Assertions after an if must follow from both reaching
branches; an early return/fail has no continuation.

The root normal/break/continue continuations are false. The complete reference
set is **all** root auxiliary goals plus
`close_G({T,requires} -> w_root)`. This includes invariant establishment.
Assertions, typing preservation, nonemptiness and return obligations are
embedded in preconditions, under their actual branch/sequence conditions;
loops additionally contribute separate universally closed side goals. There
is no promise of one exported VC per statement or of production's partition.
Sets may coalesce equal formulas; source occurrence/provenance multiplicity
must still be preserved in #22's export contract. Generation creates pending
formulas, never evidence or an accepted environment.

## Completeness, sufficiency and prerequisites

The two **completeness targets** imply neither a complete decision
procedure for semantic correctness nor completeness of FOL proof search:

- **Generation/coverage:** `AlgGenerationExists` states existence of a finite
  reference derivation for every well-formed body satisfying the stated
  partial/total syntactic gates. By induction on the command tree, every
  selected rule contains exactly its child goals and required local checks.
  No side obligation may disappear at joins, after loops, at a continue or
  through a prerequisite projection. This is the bounded-fragment meaning of
  completeness of generated obligations.
- **Relative annotation-calculus completeness (AC, prose target):** for fixed
  annotations and a justified background B, validity of the generated set is
  equivalent to derivability in the following independent Hoare calculus:
  scalar old-state update and every-choice/nonempty Pick; assertion obligation
  before use; guarded branch rules; sequence composition; four exits; and the
  universally quantified invariant/rank rules listed above. Atomic premises
  are semantic consequence in every B-model, not a production verdict.
  Prove both directions by structural induction and the substitution lemma.
  An arbitrary correct program need not have valid VCs for its chosen I/rank.
  Unreachable nested-loop checks can still demand global annotation validity.

[algorithm_lemmas.miz](algorithm_lemmas.miz) states targets for updates,
assignment/Pick preconditions, immutable framing, scoped exits, partial/safety
soundness, total normal-return soundness, finite-return contracts, complete
prerequisite coverage and generation. Partial sufficiency explicitly assumes
`alg_reference_vcs`, independent validity of **every** generated sentence,
a model of a justified B and the same initial store satisfying type guards
and requires. The proof must simulate the independent small-step semantics,
not merely unfold the generator or compare production output.

Total sufficiency additionally requires `alg_nat_model`: Nat and less are
interpreted by an injective coding of the actual natural ordinals and their
strict order. Arbitrary FOL interpretations of names spelled Nat/less, or a
nonstandard/production-only axiom set, do not establish well-foundedness.
Use induction on ranks plus structural/step simulation, including progress,
nested loops, all choices and escape/failure exclusion. The theorem concerns
mathematical universal normal return, not MVM budgets or computability.

[algorithm_package.miz](algorithm_package.miz) binds the exact independent
reference judgment to a complete earlier SRC-06 ledger and a frozen direct
prerequisite set with exact transitive support. It retains **every** earlier
ledger sequent via `tr_bundle` (a conservative superset of selected support),
and unions its entire range with the Algorithm VCs. A chosen closure graph
is used, not the infinite set of all possible formula encodings of a sequent.
Failed, missing, self/future or circular support fails the ledger/support
gates. Metadata is not evidence; generation neither discharges these rows
nor adds their pending claims to B.

**Source-level sufficiency (AS, [composition target for #23](../../README.md#proofs-and-evidence)):** fix exact
source bytes/unresolved AST, independently resolved typed block c, H, request,
source event/signature, environment and complete static/direct-prerequisite
records. Require independent authentication of their correspondence, guards,
initializers/entry store, literal/primitive meanings, immutable identities,
source scope and the full unsupported-feature screen. Require the SRC-06
staged-origin judgment and authenticated static/request receipts of
`TrStagedObligationsSuffice`; take M from its justified reduct-preserving
model path at the Algorithm's **actual** signature/event. Every lexical/path
assumption keeps its origin and context; an earlier conditional claim retains
all of its exact transitive prerequisites. The direct set is authenticated
against those complete source/static requirements, not chosen after seeing Q.
Require validity of the complete packaged bundle T at the appropriate stages,
not just an origin-free shape-correct ledger. Then source/store meaning
preservation and the resolved-block theorem yield the source partial contract
and assertion safety; the Nat interpretation and total flag additionally yield
normal return for every admitted input/choice. No existence or consistency of
a foundation model is assumed proved.

`alg_package` alone cannot establish this source authentication or stage
alignment. In particular, a prerequisite wrapped in `false -> goal` can be
valid but have no admissible origin; it supplies no source sufficiency. This
retains #14's B1 boundary. Pending local definitions/claims never become
unconditional B, and a later declaration cannot repair an earlier missing
type/definedness/inhabitation prerequisite. Source-to-block and source-text
fidelity require separate proofs (#22/#56 and #15).

For #19/#22, compare correctly closed complete sets under independently
justified signature/background/context alignment in the existing direction
`B |= All(P) -> All(R)`. R includes packaged prerequisites, type guards,
assertions, loop/rank/return checks and side obligations. A strengthened
production path assumption needs justification; matching formulas, omitting a
failed prerequisite or proving a single ATP goal is insufficient. Validated
P-to-R implication and validity of actual P are separate hypotheses before
reference sufficiency can apply. No production comparison was run here.

## Exclusions and specification findings

Reflection is not approximated by these set codes. Extending this fragment
must preserve §20.5.3's immutable finite DAG/UID structural equality, opaque
leaves, R1/R2/R3 distinctions, exact size and child order, ghost meanings,
Adm/InputOK, retained type/application/view conditions, compatible updates and
the same complete input/environment in M8/E1–E5. Certified syntax return does
not publish a mathematical fact without §20.13.7's full residual inspection.
No public UID constructor or unrestricted self-evaluation API is invented.
Missing library certification or a residual unsupported form must refuse.

Calls are excluded even when promoted: a source Algorithm application is
executed, not automatically a pure FOL function. A future partial-call rule
needs requires and continuation-only returns+ensures; total callers need
independent normal-return evidence (source 1 or 3), never that continuation's
source-2 assumption. Recursion additionally needs the smaller-measure induction
restriction of §20.13.4. No result symbol or equation is introduced here: E1's
typing, single-valuedness and off-domain inhabitation gates remain mandatory.
E2 is partial-contract assurance, E4 normal-return assurance and E5 one exact
finite evaluation. Neither failure nor exhaustion supplies E5 or nonreturn.

Known **O1** message-fail lexical conflict remains unchanged; this fragment
uses bare fail only. The owner-approved **L2** predicate-parentheses
extension leaves the pin unchanged. No new upstream defect is
claimed from authoring/probe mistakes. No upstream file was modified. See the
[self-review](algorithm-review.md) for actual checks, blockers and audit handoff.

[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[s13]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
