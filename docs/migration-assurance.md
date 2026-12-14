# Migration and assurance design

**Issue [#60][issue] · 2026-12-12 · preparation only.** The [owner's Q1–Q3
decision][owner] accepts the [I60 report and independent re-audit][research]
as research. B1–B3 and N1–N4 below retain its corrections. N5–N7 specify the
remaining design changes and future controls. The [#60 follow-up][amendment]
applies [processor #32][correction] to this proposal. The [owner's subsequent
instruction][compat] adds [predicate and chain compatibility](#membership-identity-and-checking-stages)
after approval of processor #33's design. See the [migration progress
record](../README.md#migration) for integration, admission and schedule review.

**Recommendation B.** Prepare mathematics and supported proofs early.
Run the [strict SubsetTrans pilot](#strict-subsettrans-pilot) once Formal
can independently check source fidelity, generate reference obligations R,
check that production obligations P suffice for R and establish P's validity
separately. The [schedule proposal](#m1c-scheduling-proposal) moves that
observation from base day 11.6 to 32.8 without changing acceptance criteria.

## Authority and evidence

| Input | Role |
| --- | --- |
| [Formal baseline](https://github.com/aabaa/mizar-evo-formal/tree/17616255f9ab56e7e230ecc6f3c26bc1ef07a215) | `17616255f9ab56e7e230ecc6f3c26bc1ef07a215` throughout the inventory |
| O · [current pin](upstream-spec.md) | `22d63fd0673b9b00e589ef4c363f67ca350277ec` and [INIT-02/v1](supported-fragments.md) remain in force |
| S · [frozen English specification][spec] and [approved Batch 19A decisions][decisions] | `092f6fc3c688420c1fa8e80d789cb806d91ab37f` is the comparison baseline for section numbers. Apply #32 below when planning successors |
| D · [ready order][plan], [projected DAG][dag] and [estimates][cost] | `7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f` is a reviewed planning input. Use the table's 76 rows |
| [Base bootstrap](https://github.com/aabaa/mizar-evo-base/tree/65c5d3ee4e222708cb98bb49598f79ff61a2abf6) | `65c5d3ee4e222708cb98bb49598f79ff61a2abf6`, documentation only. [Base #1][base] withdraws the encoding in [Draft #2][base-draft] at `88822d861a07d76ce689100cb05bdb67c83c36ec`. Definitions and bindings remain unadmitted |
| [Processor #33 design][design33] and linked English draft sections | `5e1d429ed1ef6654bcad767369b020c870c42dbe` is the approved **review input only** for this follow-up to [merged #61][merged61] at `e218408130ad12d399f98ac70485e5b982c96d7e` |

The #33 references below describe proposed successor judgments. Before any
adoption, compare the integrated text and grammar with this exact draft,
reconcile the authenticated TG interface and compatible Base and tool pins,
and obtain separate authority to revise O and its fragment together.
This documentation changes no definitions, support, receipts or contracts.
The [readiness](#readiness-and-acceptance-observations) and
[capacity proposal](#m1c-scheduling-proposal) stand as written. Schedule
approval remains a separate owner and Muse decision.

The owner supersedes only the conflicting [Phase 3E M-04/M-05 decisions][old-tg]
and dependent provisions. Revisit [S §3.4][sets], the use of §3.7.2 for
static comparison, the [§9.7 ban on defining `in`][heads], §§9.9, 9.10,
14.2, 14.5.3 and their grammar. Preserve the research findings. The
[Draft #61][draft] review and receipt apply to
`0b822043cd886472532b5900ce12b9208ddf0c00` only. Review this delta afresh.
Reconcile the revised English text, Japanese companion, grammar and Base
identities with the #32 owner before adoption.

On 2026-12-12 GitHub showed [processor PR #28][pr] open, draft and unmerged
(base S, head D). Processor and Base main matched S and the bootstrap above.
I60 records unchanged specification blobs from S to D and identical 19A
decision text at the README reference. Recompare before adoption.

Keep #60 open. Under [#30][recovery], disjoint Phase 5a repairs continue.
Preserve R-ENV failures, frozen contracts, test intent, custody inputs and
receipts. Check contextual grammar against R-WORD and source-derived tests,
diagnostic expectations against R-DIAG and changed claim identities against
R-TRUST. R-ATP reliability and [#29's SAT direction][sat] stay separate.
This proposal changes no contracts, tests, policy, dispatch or assurance
status. Before R0, Muse must reconcile the exact combined documentation
and repair changes and the publication route. Any change
of scope, base or custody transition stays blocked for separate review and
owner approval. Require independent review, approved renewal, full unfiltered
success with real solvers and fresh signed [prior-main admission][custody]
for the exact combined commit and tree. No direct merge or ordinary work.
R0 and separate explicit Phase 5b permission remain necessary.

The following is I60's baseline evidence, carried forward without rerunning
the probes. Use the [architecture status vocabulary](architecture.md#status-vocabulary).

| Dimension | Evidence and limit |
| --- | --- |
| Drafted | 111 tracked `.miz` files, 19,550 physical lines, 109 Algorithms and 751 `open theorem` declarations overall. Outside tests, 70 Algorithms, 730 declarations (542 example expectations and **188 mathematical targets**) and six draft proof bodies. The [inventory](../formal/proof-plan-inventory.md) and later work account for 146 targets + 28 helpers + 9 refinement/validation + 5 parsing statements. Prose and new release obligations remain additional |
| Mechanically checked | Historical bounded syntax/capability observations, including rejections and probes with unchecked imports. Acceptance of the authored formalization under S is unverified |
| Executed | Historical [TEST-01](../tests/corpus/review.md) recorded 37/103 with parser and 7/103 without. [#15's follow-up](../formal/source/parsing.md) records four further boundary tests. Semantic Tracer/Checker execution, actual complete P comparison and strict evidence integration remain undemonstrated |
| Proved | No mechanical discharge established for correspondence, soundness, refinement or evidence. Draft closures, ATP outcomes, agreement and the unauthenticated local review receipt supply no proof or coverage credit |

**Reproduction gap.** I60 reports the pinned checkout, MF1 evidence probe
and previous unit checks under `~/orchestration/mizar-formal/` absent here.
Historical receipts, distribution contents and tool runs remain unverified.

The [2026-12-14 authoring check](semantic-checking.md) follows one unchanged
FOL-01 file through S's frontend and declaration collection. The type
runner stops while extracting checker input. The note includes the minimal
case and the independent reproduction handoff to #63.

## Staged migration

1. **Version pin and fragment together.** Trace overlays, sources, fixtures
   and targets from O through S to a reviewed #32 revision and D's
   [successors][routes]. Propose version changes for affected contracts.
   Preserve old bytes, failures, assumptions and unsupported cases.
2. **Check authoring support.** Pin parser, adapter, checker and library
   separately. Record syntax, import, type and proof outcomes on actual files,
   malformed controls and a small imported theorem.
3. **Establish correspondence.** Start with Base identities, pair/graph laws
   and one typed record/result boundary. Check small proofs on stable interfaces
   wherever supported, independently of runtime availability.
4. **Execute the pilot** with the pilot-specific positive and refusal
   observations in [Strict SubsetTrans pilot](#strict-subsettrans-pilot),
   including the actual imported prerequisites. Retain the broader membership
   controls for X-FORMAL; they are not blanket prerequisites of M1c.
5. **Extend to release scope** through the [proof and corpus work](#continuation-and-release).

### Source and judgment changes

**B1 · Storage.** Review all 63 ordinary `as T` annotations (34 outside tests,
29 in tests, file breakdown in [I60 §3.2][research]). These include
[Checker](../tracer/validation.miz#L108-L196) lines 115, 130, 134 and 188
and [obligation generation](../tracer/obligations.miz#L35-L60) lines 42 and
58. Under [§20.1.3][storage] and [Appendix A][grammar], review `be` or
`being` and justification at each site. Freeze declared type and dependent
actuals, evaluate once, normalize and establish the actual guard. Test both
spellings, reject retired annotations and bad guards, retain `as expr`,
`reconsider` and module aliases. A new annotation cannot decode a record.

**N4 · Overlays and status.** Recheck predicate parentheses separately for
declaration patterns (§§9.3, 9.10) and applications (§14.2.1, existing
complete interpretations take precedence). Retest quantified contract
scope on real files. Preserve E1's shared spelling with separate variable
and citation lookup (§§4.6, 16.4.2) and D2's required `otherwise` with
diagnostic/cache controls despite retirement of the old task. See the
[contract redirects][redirects]. [§§16.1–2][status] retire `conditional`.
Review every unfinished intent, including all 751 declarations, distinguishing
`draft` proofs in progress from author-designated unresolved `open` problems.
Track deliberate `assumed` origins, permitted explicit `sorry` and actual
dependencies. Ordinary omission invokes auto-proof. Failed inference leaves
no implicit hole.

| Baseline and target | Reuse and required successor |
| --- | --- |
| [FOL-01–03](../formal/fol/README.md), SRC-01/02/06, TR-03/04 · §§2, 4, 11–16, 21, 23 | Retain finite signatures, locally nameless binding, capture-safe substitution, shared assignments, independent meaning and staged origins. Extend unresolved syntax, position-dependent notation, import identities, binder groups, proof skeletons and all implicit supports. Prove substitution, embedding and model extension |
| [SRC-03/04](../formal/source/definitions.md) · §§3.3–7, 7–10, 17 | Separate formation, static evidence, full actual guard, inhabitation, set bound (containment), exact carrier (equivalence) and executable test. Preserve old-signature admission before fresh symbols. Add dependent actuals, residual coverage and overlap agreement |
| [Clusters](../formal/source/registrations.miz) · §17.7, M-REG | Retain finite monotone growth, activation order and alternative supports. Saturate admitted occurrence/subject/view keys. Replace fatal local conflict and blanket rejection of opposed conclusions. Preserve baseline and both signs without explosion, fresh witnesses or reverse flow. Distinguish authenticated global inconsistency. Revisit `TypClosureTerminatesOrConflicts` and `TypSuccessFatalDisjoint` |
| Structures and Properties · §§5, 7.8, 8, 13.6, 19.2, M-VIEW/PROP/TREE | Implicit ancestor use needs a unique resolved path, proved identity and full guards. Select diamond routes and changing views explicitly. Keep outer forgetting, recursively normalized dependent storage and justified finite well-founded trees. Retire `extends set`. Key a Property by target owner, declaring Property and complete actuals. Reject same-identity conflicts while allowing independent siblings. Require completion and result guards |
| [SRC-05](../formal/source/elaboration.md) · §§11.1.6, 17.6.4, 18–19 | Reconstruct ordered Template dependencies per candidate with explicit logical/Algorithm actuals and definition-time scope. Keep guarded decreasing reductions. Under §17.6.4, use strict LHS pattern subsumption first, then position-wise admitted guard comparison where it gives a unique winner. For remaining equivalent or incomparable matches choose the lexicographically smallest canonical rule key: resolved package source identity, package name, canonical version, module identity, stable rule declaration ID, in that order, comparing canonical UTF-8 encodings componentwise. Reject collisions between distinct resolved identities; display FQNs, aliases and import order do not decide ties. Separate aliases, synonyms, refinements and `impl` |
| Reflection · §§13.10–11, 14.4, 20.5.3, M-RAW/MEAN, A-RAW | Add raw quantified construction/matching with ordered groups, dependent annotations, restriction/body scope, UID correspondence, capture avoidance and structural equality. Separately require `Typed[I,T,G]`, nonempty compatible environments, Eval coverage/functionality, fixed captures, shared valuations, proof-only `val`, Boolean meaning and Binder exact-carrier correspondence |

**N8–N9 · Retained dispositions.** The #32 correction does not change
representation precedence or inheritance/view admission. Honor explicit and
standard mappings first; automatic representation is only for eligible otherwise
unmapped Structures. Implicit ancestor use still needs a unique resolved path,
proved same-value correspondence and full target guards; explicitly selected
diamond chains check each step. Mathematical sethood supplies neither a
representation nor a static widening or path-selection rule.

**B3 · Inhabitation.** Under [§3.7.3][guards], mere formation of a
quantifier, type assertion or reservation needs no independent witness.
Ordinary proof/definition `let`, choice, Mode RHS, functor result and Template
type actual require full-type inhabitation. Initialized bindings and
`reconsider` need the actual guard. Storage checks apply at storage boundaries.
[§7.8.2][property] treats **only the Property implementation subject in its
own correctness obligations** as guarded universal even for a pending,
uninstantiable target. Require no separate inhabitant there. Other prefix
binders and other items sharing the prefix retain ordinary gates. Exclude
self-justifying equations and guards. Direct construction still requires
all implementations and ordinary constructor/inhabitation obligations.

**N5 · Overload resolution.** Replace [SRC-05's root-only catalog and
maxima](../formal/source/specificity.miz#L79-L162) under [§19.4][overload]
and M-ROOT. For admitted inputs with settled evidence, use these controls.

| Change | Future observation |
| --- | --- |
| Extend `SpcCandidate` and `spc_catalog` to key the resolved root, full instantiated actual vector and ordered operand/parameter correspondence. For predicates include the primitive and compose alias maps and signs under [#33 §19.4][selection33]. Preserve all lookup origins and check declaration legality separately | Deduplicate an exact repeat. Keep distinct permutations, opposite signs and distinct instantiations of one root. Revise [`SpcNoLostCandidate`](../formal/source/elaboration_lemmas.miz#L48-L59) to retain every viable complete identity after candidate-local deduction |
| Replace `spc_maxima` with the greatest set G. Each member must be at least as specific as **every** original viable candidate in V | Empty V gives no match/deduction failure. Nonempty V with empty G gives ambiguity. Test A ≥ B and B ≥ C with A ≥ C unavailable. Do not assume `SpcTransitive`. Defer decisions depending on pending evidence |
| Compute L and N independently on all of G. L prefers current-module over imported candidates of identical signature. N prefers non-Templates over Templates of equally specific concrete signature. Revise `spc_ambiguous` and `SpcFiniteOutcome` accordingly | Test empty and non-singleton L ∩ N as ambiguous, a singleton as selected and a strictly more specific Template as eligible. A failed selected obligation fails admission without retry |

### TG sethood and static typing

**Mathematical interpretation (#23, #39).** In the target TG domain every
object, including every Structure value, is a set. Both bare guards hold
throughout that domain. Keep [distinct vocabulary identities][vocabulary].
The historical [`typ_core_theory`][core] requires universal objecthood,
set-to-object implication and a set witness. Its target successor must also
justify `∀x (G_object(x) ⇒ G_set(x))` under the identified TG authority.
Extend the signature correspondence beyond the unary vocabulary to one
designated binary predicate μ interpreted by ordinary TG membership.
Carry that correspondence through [staged model extensions][stages].
Keep generic FOL interpretations and the [two-element fixture][fixture]
(only one element satisfies its set predicate) for their original purposes.
Neither supplies a TG model or a new axiom.

**Static derivation (#40, #56).** Prove soundness from admitted typing to
the complete semantic guard, with its dependencies, under the justified
model and context. The converse fails as a typing rule. Preserve the
`set` → `object` direction in [`typ_step`][step], [support propagation][support],
[`trc_step`][trc] and [`spc_le`][specificity]. No automatic `object`,
Structure or numeral → `set` follows. For [§17.7.1][closure] fix admitted
occurrences and views, actuals and dependency spines, parameters, numeral
prefixes and active attribute instances. Bind loci only from matched sources.
Keep earlier inputs read-only. Prove finite growth, leastness and supported
steps on those keys. A sethood theorem or hypothesis alone adds no seed.
For [`SpcGuardSound`][guard-sound] justify each directed comparison of
declared signatures. Coextension supplies neither aliases nor mutual
specificity. Recheck these premises in the #23 sufficiency and #56 refinement
targets without changing the historical statements.

**Bounds and equality.** Universal sethood gives no universal set. For each
generator prove containment in an actual set, and for an exact carrier
prove both directions using μ. To use the [#33 §13.4.2][bound33] direct
membership bound, require a positive filter mapping to μ(x,A) with the
generator x first and an independently admitted static set A free of x.
Retain the guard and filter. A mapped `A contains x` can qualify.
`A exclude x`, an ordinary root or a chain merely containing the atom
needs independent bound evidence. With the admitted Element law and bounds,
`{ x where x is Element of S }` at `S = {}` gives `{{}}`.
Adding the primitive filter `x in S` gives `{}`. Reject unconditional
membership or automatic Binder certification. Equality remains logical
identity. Prove aggregate extensionality on the exact constructor image.
Equal inherited fields alone need not identify descendants. Distinct types
or paths give no inequality or disjointness.

### Membership identity and checking stages

**Source grouping (#15).** Extend the [two correspondence steps][source15]
from exact bytes and the position-specific syntax environment through the
syntax-only export to an independent unresolved AST. Check ordered token
yields, spans, roles, alternatives and grouping before resolution. Under
[#33 Appendix A.9][grammar33], reserved `in` can introduce ordinary predicate
notation. Keep it out of the user-symbol dictionary and functor heads.
Keep `=` and `<>` primitive-only and unavailable as definition heads.
Preserve collection delimiters, Binder syntax, longest match and [dot
roles][dots33] (`M.in` versus `R.carrier`). New heads and alias left sides
are unqualified. References, including alias targets and redefinitions,
can be qualified. Preserve complete term, functor and formula readings
ahead of predicate-list parentheses. With an active Template-capable head,
prefer a complete suffix in `x P[a,b]`. Writing `x P ([a,b])` forces the term.
Reject residual ambiguity without arity, type or proof feedback
([§14.2.1][chains33]).

**Prelude and scope.** Authenticate the [implicit virtual module][prelude33]
`miz_core` by [language edition, TG interface digest and module name][identity33]
before imports, even in Foundation. Check its trusted basis and sole `in`
export μ, a non-Template `object × set` predicate. This semantic dependency
creates no Cargo package, file or lock entry. Reject stale authority and
namespace collisions. `x miz_core.in S` restricts lookup to μ. A variable
named `miz_core` shadows the qualifier. A fresh prelude alias from
`import miz_core as C;` permits `x C.in S` without adding a competitor.
Refuse hidden or unresolved paths without retrying unqualified lookup.

**Independent selection (SRC-02/05, TR-03).** At every ordinary predicate
segment reconstruct all active candidates visible for that role and path.
Where eligible, μ competes as an imported root without priority. Separate
the notation owner and its import paths from the authenticated root.
Recover each candidate's complete type, value and declaration actuals,
including hidden dependencies. Preserve Template definition-time bindings
under capture-safe substitution. Check [explicit logical actuals][actuals33] such as
`Schema[miz_core.in]` for unique identity, map, sign and full domain.
An explicit Template suffix cannot instantiate μ.

Compose [synonym and antonym][aliases33] permutations and signs through to
the root. Compare instantiated signatures in **written** operand order
using N5, with L determined by the notation's declaring module. Keep local
status if any identical origin is local. A local object × set antonym of μ
spelled `in` can win the identical-signature tie against the positive
import. Qualification through `miz_core` still selects the positive root.
Map operands into **formal** order and combine the alias sign with segment
negation. The antonym `A exclude x` of `A contains x` denotes ¬μ(x,A).
Thus `A does not exclude x` has positive sign. Preserve both negations
and all guards.
Only μ licenses TG membership laws. An ordinary root needs its own
[admitted guarded definition][definitions33].

**Coherence (SRC-04/06).** A [refinement][refine33] adds no competitor.
Restrict targets by the written reference and alias path. A `coherence with`
label must select a unique complete earlier target there. `TGMembership`
identifies μ only for this purpose and supplies no theorem. Without a label
require unique strict sharpening at the same role and arity. Reject residual
sign or map ambiguity even for one named root. In the old signature prove
the restricted domain suffices and the description is equivalent to the
mapped, signed old atom, including all case and overlap checks. Exclude the
pending label, equivalence and properties. μ has no synthetic body. After
root selection align applicable refinements by order and polarity under
their exact guards. Keep activation, original signed coherence proofs and
separate property dependencies. A missing required proof blocks use.

See [migration progress](../README.md#migration) for execution of these target controls. Take `x` of type `object`, `X`
of type `set`, and `R` of schematic type `OneSorted` with a set field
`carrier`. Unless varied below only μ is visible for `in`. Admission of a
formula leaves its truth to proof.

| Source or variation | Required stage and observation |
| --- | --- |
| `x in X`, `R in {R}`, `x in R.carrier` | Resolve μ with admitted operand and construction or selector guards. The singleton law proves the second formula. No set typing of R is needed on the left |
| `x in R`, even after `assume H: R is set;` | Syntax forms. Static viability fails without admitted set typing. This yields no mathematical non-sethood claim. No automatic projection |
| `reconsider Y = R as set by H;` then `x in Y` | Under §§4.4.2, 15.5.1 check H as in-scope evidence for the full guard, e.g. an admitted instance of universal sethood. Bind Y = R and select μ on that value. Neither a reduct nor the carrier is substituted. Refuse omitted justification absent static evidence. Earlier occurrences stay fixed |
| Schematic `pred CarrierIn: x in R means x in R.carrier;` | Allow the ordinary head. Check parameters, inhabitation, selector and body against earlier declarations. After admission a visible applicable root κ gives κ(x,R) ↔ μ(x,R.carrier) under its guards. Import or permitted qualification must resolve the intended identity. Hiding the overload restores the primitive-only refusal |
| Distinct `object` and `set` parameter overloads | Retain both declarations. With otherwise equal parameters, a statically set operand favors the set signature. An object-only operand with a logical sethood fact still selects the object signature |
| `x in D` where D has a descendant type and κ requires an ancestor view | Accept implicit use only on a unique proved same-value path with full target guards. Refuse an ambiguous path or implicit changing view |
| Both μ and κ independently viable with incomparable right parameters | Refuse as ambiguous without a unique winner. A failed selected application obligation never triggers fallback |
| [OnSets][definitions33] refining μ on set × set | Even repeating the original atom needs coherence. Replacing it with equality fails at two empty sets. Refuse circular support from the new description |

### Ordered predicate chains

Under [#33 §14.2.1][chains33] a chain occupies one atomic position. Expand
it in source order into a left-associated conjunction. Start each continuation
with the previous segment's **last written ordinary term**, before permutation,
then append all its written arguments. Require that boundary and a nonempty
continuation list. Template actuals never supply the boundary. Check each
link independently, without regrouping, transitivity or static facts from
its predecessor's truth. Fixed binary `=` and `<>` may start or continue
a chain without qualification, suffix, list or segment marker. Keep `.=`
as a proof step. `does not` and `do not` affect one ordinary application.
Outer `not` scopes over the entire chain.

For [each written occurrence][report33] keep one source identity and yield.
For every boundary derive **two uses** linked to it. Record the expression,
segment, written operand position, mapped formal slot, binder identity, view
and guard derivation for each use. See [chain control status](../README.md#migration).

| Draft case | Independent reconstruction or refusal |
| --- | --- |
| `A contains x in B` with the §11.1.1 synonym and only μ for the second head | The first map reads positions (2,1) to form μ(x,A). The last written term x starts the next link, whose map (1,2) gives μ(x,B). Both signs are positive and neither instance takes Template actuals. Keep both uses of x even though both map to slot 1 |
| [`x in S in R`][occurrences33] with S a set and CarrierIn visible | Require μ(x,S) and κ(S,R). Check S as the primitive's set argument and independently as κ's object argument. Retain κ's selector and definition dependencies. With only μ and no set typing for R the second link fails statically |
| `(a,b) P (c,d) do not Q (e,f) = g` | With direct heads and identity maps the boundaries d and f give (P(a,b,c,d) ∧ ¬Q(d,e,f)) ∧ (f = g) in logical notation. Reject `a = b =` during parsing for its missing operand |
| `not a = b = c` | Require ¬((a = b) ∧ (b = c)). Reject dropping a link or moving negation to just the first equality |

In an [executable context][execution33] statically check every segment.
Where admitted, short-circuit `&` in order and preserve operand order,
transfers, actual results and reached-call evidence. For `a = F() = c`
refuse execution unless existing rules account for the occurrence and
both uses of its result. Logical expansion licenses neither replay of a
relational call nor a new sharing rule.

### Reflection and obligation coverage

**Raw Reflection.** Construct and match the [ordered expansion][raw33]
with uniquely resolved heads, complete instances, formal child order,
refinement data and the actual negation structure, even for two cancelling
signs. Preserve quantified groups, scope and binding UIDs. In
[`case p miz_core.in q = r do ... end;`][pattern33] match μ(p,q) and
equality(q,r) under the conjunction. Count q twice in `expr_size` even with
shared storage. A changed second UID fails the repeated capture. Only a
fixed-head test may ignore a same-root refinement. A fixed κ pattern fails
to match μ with identical children. Reject an ambiguous head before matching.

**Semantic Reflection.** Structural equality supplies no meaning. Establish
[`Typed[I,T,G]`][semantic33] for semantic use with the Boolean result guard,
fixed captures, nonempty compatible environments, shared valuation per
group and functional Eval coverage of the expansion and both boundary
roles. Refuse incompatible I or G even for identical code. Keep `val`
proof-only and out of head selection. Raw traversal needs no such admission.

**Independent R and comparison (#17, #19, #23, #56).** Regenerate the
expansion and obligations from the checked unresolved input and pinned
dependencies. Treat production resolution and export as untrusted. Trace
each signed instance and both boundary uses through substitutions, premises,
goals, guard and coherence prerequisites to their staged row IDs. The
separate Translation Checker must account for every actual P row and
[cover every required R ID][basis] in checking **Bᵢ ⊨ All(Pᵢ) ⇒ All(Rᵢ)**
with both ledgers, justified signature and context at each stage. Link
count does not determine row count. Require checked group implication for
any split or merge beyond TR-05/v1. Equal formulas cannot excuse a lost
use or a missing prerequisite.

**Evidence and reuse (#25, #26).** Separately bind actual P validity to
the [same origins through Core, VC, ATP and Kernel][evidence33]. Where SAT
applies, independently reconstruct the atom map and canonical CNF or check
their derivation, then check the witness for that exact problem. Mutate
one link, boundary origin, root, actual, map, sign, guard, context or
coherence dependency at a time. Reject mismatched evidence even with
byte-identical clauses. [Invalidate affected consumers][reuse33] on drift
in grammar, notation, imports, static derivations, interpretation, policy
or evidence. Regenerate and recheck before reuse. These are prospective
controls with no execution or proof credit.

### Algorithms and evidence

**N6.** Reuse the existing scalar semantics, proof sketches and conditional
derivation drafts. [`AlgNormalReturnContract`](../formal/source/algorithm_lemmas.miz#L55-L96)
depends on `AlgReferencePartialSound`. See [Algorithm proof status](../README.md#algorithm-obligations)
for partial and total soundness.
Preserve SRC-07/TR-06 old-state updates, occurrence and exit coverage, loop
cutpoints and historical `AlgPickPreCorrect`. Under §§20.1–8, 20.13 add
short circuit, calls, MayWrite, traversal, descent, erasure and mandatory
checks. Assertions are static checkpoints. Check failure reachability.
Retire executable Pick, void/bare returns, Snapshot and Claim.
Require `fail("message")` for failure. Keep mathematical and ghost choice
and the old fixtures.

Under §§16.5, 20.9, 20.13 and [19A Q2-6][decisions], **E2** constrains every
admitted normal return. **E4** requires initial and maximal execution existence
and normal return of every permitted maximal execution including mandatory
checks. **E5** binds one exact normalized return to inputs, occurrence,
context, transitions, children and checks. Retire general promotion/E1,
uniqueness/E3 and public `steps`/`replay`. Import whole guarded clauses
through T1–T8. Direct proof covers its precise claim. A data generator needs
return evidence only when that fact is used. A checker route needs actual
acceptance and the complete acceptance implication. Failed or incomplete
explicit computation rejects that justification.

Keep [FOL-04](../formal/fol/evidence.md) and [ASSURE-03](../checker/README.md)
as independent profiles. Preserve all nine plus six targets, helpers,
ordered-hint RUP and FullTruthTableTseitin/v1. Bind exact premises, polarity,
substitutions, instances, equality, original CNF and empty-clause derivation.
[Original clause IDs are consecutive](https://github.com/aabaa/mizar-evo-formal/issues/25#issuecomment-7285366091).
Addition IDs may skip but must exceed the high-water mark even after deletion.
Prove countermodel preservation, replay, refinement and correspondence for
any preprocessing or different encoding. SAT-EVAL succeeds PERF-D07 as
selection work. No solver or format is selected.

## Base and representation boundaries

[Base][base] alone owns shared TG definitions. Stdlib depends on Foundation.
Base stays independent of Formal and MML. Formal owns
the independent interpretations and correspondence proofs. For every
[handoff][pair], agree package/version/source lock, module, exact bytes and
digest, declaration identities, assumptions and dependencies. Compare inherited
definitions across pins and rerun affected consumers on drift.

In the §20.5.3 edition, [HIDDEN][hidden] declares the primitive operands,
[TARSKI:1][tarski] cites TARSKI_0:1 for sethood and [STRUCT_0:def 5][struct]
defines another predicate via the carrier. These motivate the distinction.
They confer no compiler or cross-edition proof credit. Coordinate the
correspondence with [MML #3][mml] while preserving its source lock and order.

* **X-BASE → M-SEQ and A-BOOL.** Identify the trusted TG basis, both static
  types, μ, the one subset definition and noncircular admission of Boolean,
  false = 0 = ∅ and true = 1 = {∅}. Justify distinctness, ordinary finite
  enumeration, extensionality, separation, replacement and the constructor
  laws actually used. Compare [`FolSubsetDef`][subset] against Base under
  the same guarded binders and μ. No duplicate shared declaration.
* **X-REL → M-DEF and X-NUM → A-NUM.** Prepare independently, sharing one
  pair definition. Relate exact-domain graphs, projections and lookup,
  [ordinary finite ordinals and pairs][ordinals], integer signs, literal
  and native representations, conversions, floor division and zero-divisor
  behavior. The withdrawn singleton-image guard, pack/unpack, recursive J
  embedding and special numeral bootstrap have no target role.
* **X-DATA → A-DATA** reconciles both on one lock for zero-origin
  sequences, finite sets/maps, tuples, arrays, tags, Option/Result and bytes.
  **X-STD** verifies downstream bindings, lemmas, operations and real runs.

**N1 · Keep three editions distinct.** [LIB-01](../formal/foundation/README.md#authority-and-reuse)
uses Mizar 7.13.01 / MML 4.181.1147 at `047822c4d814630b28eec8ca6b455e9eb912d5ff`.
[§20.5.3 certification][cert] uses 8.1.15 / 5.94.1493. Resolve actual
definitions and proofs there for Element (including its empty-set exception),
function domains/ranges including empty codomains, Binder pair/product
packing and decomposition, Boolean exhaustiveness and distinct false = 0,
true = 1. Prove the FINSEQ_1 shift i ↔ i+1 preserving order, length,
duplicates and emptiness. Missing certification blocks the affected lowering.
[G2][release] uses 8.1.15 / 5.106.1517. Do not assume cross-edition equivalence. See [migration status](../README.md#migration).

**N7 · String observations.** Keep [`lib_string(S,n)`](../formal/foundation/data.miz#L43-L48)
as a sequence of n Unicode scalars. For X-DATA/A-DATA prove UTF-8 round trip,
[`len(s)` in bytes][length] as the sum of encoded widths and valid offsets
as encoded prefix lengths. Future control `Aé` (U+0041, U+00E9) has two
scalars, bytes `41 C3 A9`, length three and boundaries 0, 1, 3. Require
half-open byte slice `[1,3)` to yield `é`. Reject `[1,2)`, malformed UTF-8
and a claimed byte length of two. Check the empty string at offset zero.

**B2 and N3 · Separate three obligations.**

1. [`trc_s0_stamp`](../tracer/translation.miz#L253-L260),
   [`tv_request_stamp` and `tv_association_stamp`](../formal/validation.miz#L65-L86)
   place records inside set-only [`fol_pair`][ordinals]. [`lib_ok(TrcReference(...))`](../tracer/translation.miz#L456-L458)
   likewise requires [a payload typed as `set`][ok]. These are static
   review sites requiring compiler checks. See [migration status](../README.md#migration). In proofs, justified same-value
   retyping may suffice.
   Prefer supported typed Structures, tuples and Option/Result. No encoding
   is needed solely to establish mathematical sethood. Where an actual
   [finite code boundary](../formal/proof-plan-representations.md) remains,
   require both round trips on formed values and canonical codes, fieldwise
   equality, disjoint tags, payload recovery and malformed refusal.
2. For [native mappings][native] require valid representations V within R
   and interpretation α from V to guarded T. Allow many representations per
   value and partial representability. Prove operation correspondence and
   storage conversion `α_T(c(r)) = S_T(α_src(r))`. Preserve immutable old
   observations, ownership, lifetimes, Eq/Hash/Ord/Clone, effects and safety
   with separate evidence per guarantee. Neither TG sethood nor mathematical
   retyping makes a Structure a Rust collection or supplies a conversion.
3. Replace MVM-first assumptions with S's Rust/Cargo path. Require
   [lossless typed transport](../host/boundary.md), versioned schemas and
   exact invocation association. Identify decoder trust or verification.
   The Host Wrapper handles bytes and processes only. All semantic decisions
   remain Mizar-evo Algorithms.

## Strict SubsetTrans pilot

Use D's [first source pair][pair] with the actual Foundation prelude and
strict **importing** M1b client. This extends both the [P0 certificate](../tracer/parsing.miz)
and [TR-04](../tracer/reference-translation.md). Import-free S0 and the
separate unary definition hook cannot express this path. The production
processor supplies comparison inputs and never serves as a semantic oracle.
Confirm D's importing `SubsetTrans` **by `SubsetDef`** with Base and VC.
The [additional three-link citation][base-client] in the Base draft
[also appears in its revision][base-client33] and exercises a different
import. Keep it separate from this acceptance case.

**Pilot boundary under #33.** For D's example reconstruct two positive
μ applications in the definition environment, on (x,X) in the restriction
and (x,Y) in the body. Each has the identity operand map and no Template
actuals. Caller imports cannot rebind either. Independently resolve the
three ordinary `c=` applications to Base's one subset root and the citation
to its defining label. The two Y operands in `X c= Y & Y c= Z` are separate
written occurrences of one binding. No chain expansion is involved.

Confirm these expectations against the actual pinned pair and full prelude
after M-EXPORT. If μ is the sole membership candidate and the closure uses
no chains, demonstrate complete lookup, typing and signed correspondence
for those sources without requiring general overload or chain support.
Require any additional features the real closure uses. Missing independent
checks, finite operations, executable runner or lossless codec block the run.
The full [chain](#ordered-predicate-chains) and [Reflection controls](#reflection-and-obligation-coverage)
remain in [X-FORMAL and G3](#continuation-and-release).

1. Pin source and dependency bytes, syntax environment, Base declarations,
   specification, parser/adapter, processor/exporter and Formal revisions,
   executable digests, runtime/toolchain, codec/schema, targets and effective
   policy. Retain each whole request, independently expected binding, actual
   returned bytes, invocation identity, refusals and assumptions. A stamp
   alone cannot authenticate a request.
2. Use a pinned external parser and a separate syntax-only adapter. Check
   original bytes → syntax export and export → independent unresolved AST.
   Extend [#15](../formal/source/parsing.md) to imported
   notation, the definition and label, binary `c=`, `in`, grouped set
   binders, restricted universal, conjunction and `by SubsetDef`. Check
   lexical boundaries, ordered yields, punctuation, grouping, spans, all
   child occurrences and alternatives. Preserve both predicate uses of
   `in` without preselecting μ. Refuse recovery or elaborated inputs.
3. Independently resolve, type and generate R for both units including
   guard, definition and introduction prerequisites. Under §§9.9 and 14.7.5,
   require static set bindings for X,Y and independently establish that
   both occurrences select the pinned μ. For guarded X,Y the definition
   equates Sub(X,Y) with ∀x ((G_object(x) ∧ μ(x,X)) ⇒ μ(x,Y)).
   Distinguish the predicate root from the definition label. Establish
   parameter inhabitation and admission before citation. For guarded sets
   X,Y,Z the claim needs Sub(X,Y) ∧ Sub(Y,Z) ⇒ Sub(X,Z). Retain guard
   origins even when their semantic truth is universal. Justify any
   simplification. These meanings predict no row partition.
4. Acquire untrusted complete verification-boundary P, including seeds,
   discharged and side rows, transformations, actual checked sequents,
   guards, contexts and prerequisite origins. For each stage i justify a
   common signature, declaration and free/bound variable maps, lexical
   context and background Bᵢ. Start with B₀ closed and well formed at the
   initial signature, adding only licensed earlier extensions. Check μ and
   its operand correspondence across signatures. With source text fixed,
   reject an otherwise well-formed export with a substituted root, reversed
   sign, swapped occurrence or permuted operand map at alignment. A later
   definition cannot justify its own introduction. Terminal validity alone
   lacks the required model/reduct coverage for earlier stages.
5. Close each **whole** premise-to-goal implication under one shared
   assignment. Check **Bᵢ ⊨ All(Pᵢ) ⇒ All(Rᵢ)**, where All conjoins the
   closed sequents. Retain [TR-05](../tracer/validation.md) local rules
   (identity/alpha, premise weakening with Aₚ ⊆ Aᵣ ∪ B₀ using only the
   [initial background][basis], immediate conjunction projection),
   independent admission of each bundle
   and the integrated basis covering every reference ID with exact row pairs.
   Account for every P row and all transitive supports. Refuse split/merge,
   auxiliary symbols or different contexts absent a reviewed mapping and
   checked implication.
6. **Separately establish validity of that P** by matching strict Kernel
   guarantees or independently checked actual evidence with justified
   correspondence. Ordinary translation validation requires neither production
   certificate replay nor a second proof of R. Under [§23.0][policy], OR
   applicable evidence minima over the relied-on closure, reject unfinished
   dependencies and preserve exact approved assumptions. Change only the
   dependency identity and reject reuse of the old receipt. BatSat re-search
   stays solver-trusted development evidence. Optional checks remain separate.

### Readiness and acceptance observations

**N2 · Existing direct inputs in D.** In the [ready order][plan], F lists
prerequisite contracts, I lists locally accepted implementation inputs with
focused tests and V adds **final verification only** inputs. Inherit interface
contracts and final checks along I edges. Freeze against the reviewed
Foundation pin at F and implement with matching bytes at I. A dash adds nothing.

| Item | F | I | V |
| --- | --- | --- | --- |
| S-PKG, SAT-EVAL | — | R0 | — |
| X-BASE, S-LOCAL, S-POL | S-PKG | R0 | — |
| M-SEQ, A-BOOL | X-BASE | S-LOCAL, X-BASE | — |
| S-CLAIM | — | S-POL | — |
| M1a | — | M-SEQ, S-PKG, S-CLAIM | — |
| S-IMPORT | — | S-LOCAL, S-PKG | — |
| SAT-CHECK | — | SAT-EVAL | — |
| M1b | — | M1a, S-IMPORT | SAT-CHECK |
| M-EXPORT | — | M1a | M1b |
| M1c | — | M-EXPORT | — |
| X-FORMAL | M-EXPORT | R0 | M1c, A-PACK |

**Proposed capability review.** At authorized M-EXPORT freeze, Formal and
VC should review the `FOL-OBLIGATION-EXPORT` and `FORMAL-QUANTIFIED-CONTRACT-SCOPE`
[redirects][redirects] together. Agree the exact prelude and typed subset
with [Base #1][base], and the smallest validated runner and codec with
A-PACK's driver owner. Reconcile the reviewed #32 and X-BASE pins first.
For a prelude with only μ applicable, show complete visible lookup and
static resolution for the actual pair. No carrier overload, general
Reflection engine or whole M-ROOT milestone is intrinsically required.
If the real dependency closure uses additional roots, views or registrations,
require their exact resolution and support. Review M-DEF, M-REG, M-VIEW and
M-ROOT inputs then. Block unsupported cases without trimming the prelude.
Full [membership controls](#membership-identity-and-checking-stages) remain
in X-FORMAL even where the pilot uses only μ.

**Smallest proposed implementation.** Use typed records over flat, finite
node and row tables, explicit occurrence IDs, zero-origin sequences and
checked lookups. Traverse earlier children and prerequisites by index, then
check the final domain against the entire inventory. This can avoid recursive
values, inherited field updates and general recursive calls if the reviewed
interfaces support it. Keep the original mathematical graphs as specifications.
Only the operations used need to work for M1c. D's candidate providers and
their inputs below imply no new edges. See [migration status](../README.md#migration) for these proposed observations.

| Required capability and Formal work | D stage or gap | Minimum future observation |
| --- | --- | --- |
| Real imports, syntax-only export and source certificate (#15, #18) | Use S-PKG, S-LOCAL and S-IMPORT outputs with M-EXPORT. Check S-FRONT (I R0) if lexical/wire support is missing | Accept the exact pair and check a valid alpha rename separately. Reject stale dependency or lexical environment, token-preserving regrouping, lost edge or foreign binding |
| Foundation and independent binary definition, R and P (#23, #38, #39, #56) | X-BASE F/I for M-SEQ. Check prelude admissions with Base. M-DEF needs X-REL at F and M-ACT, M1a, X-REL at I if broader definitions are used | Regenerate R without P. Check staged supports against complete export. Deleting `& Y c= Z` with binders and citation unchanged must reach a well-formed unproved obligation |
| Source, signature, environment, ledger, request, reference, row and result records (#38, #56) | M-ACT (I S-LOCAL), M-VIEW (I M-ACT), A-MAP (I A1a, M-ACT). Honor explicit or standard mappings first. Use automatic representation only for eligible unmapped Structures. Mapped operations may require A-VIEW (I M-PROP, A-MAP, A-STATE, V M-TREE) | Construct, read, encode and recover a nested request and Ok/Err without field or identity loss. Reject corrupt tags, malformed fields and failed normalized guards |
| [Finite operations](../tracer/values.miz) (#38, #39, #56) | X-REL and X-NUM (I X-BASE), A-NUM (F X-NUM, I A-MAP, X-NUM), X-DATA (I X-REL, X-NUM), A-DATA (F X-DATA, I A-NUM, A-STATE, X-DATA) | Run exact successor, size, ordered sequence, membership, equality, key enumeration, lookup and update against graph laws. Distinguish absent key from zero. Reject duplicate/conflicting map entries and lossy ordinals |
| State, calls and iteration in successors to `pc_check`, `trc_translate_s0` and `tv_check` (#15, #56) | A1a (I A-BOOL, S-PKG, S-POL) only starts Boolean execution. A-STATE (I A1a, S-FRONT), A-CALL (I A-STATE, S-IMPORT), A-LOOP (I A-STATE, A-NUM, V A-DATA for collection traversal) | Run nested helpers once per call with frozen guards, old values and bounded loops over real nodes and rows. Check invariant, decrease, coverage and failure paths. Reject lost writes or premature exit |
| **B2** · [`tv_reference`, `tv_rule`, `tv_check`](../tracer/validation.miz#L85-L225) (#23, #56) | Formal must supply admitted Boolean decisions over the preceding I capabilities. No processor row makes [`tv_bundle`, `tv_alignment`, `tv_basis`](../formal/validation.miz#L126-L186) executable | Check regenerated association, FOL formation, both ledgers, exact order, alignment, local rules and final basis. Refuse dropped, duplicate or silently merged rows, missing prerequisites/guards, unauthorized premises and future background |
| Compiled entry, validated sidecar and typed codec (#18, #19, #56) | A-PACK (I A1a, S-CLI, S-IMPORT, V A-EVID). Demonstrate the used runner and codec before execution. Check X-STD (I A-DATA, V A-EVID, M1b) only for relied-on library operations | Round-trip supported values through the actual executable. Refuse stale sidecar, changed request with reused binding, truncation or timeout without consuming a result |
| Same-case strict evidence (#25, #26) | M-EXPORT V M1b with inherited checks including SAT-CHECK. S-POL and S-CLAIM bind closure. M1a dev evidence alone is insufficient | Verify exact relied-on claims. Reject changed context, substitution, policy, polarity and applicable CNF/witness mutations at the intended layer |

For B2 bound traversal by actual finite domains or check explicit witnesses.
An executable lookup in a finite table must implement its declared relation.
Ordinary TG membership supplies no general decision procedure or traversal.
Prove sound success, completeness on supported inputs, termination and error
behavior against independent judgments. Neither predicate `impl` nor direct
native predicate binding supplies a decision (§§11.1.6, 20.2.1, 23.0).
Prefer finite tables and ordinary calls where supported. Check A-SCC for
recursion, A-NATIVE for bodyless bindings, M-IMPL for implementation selection
and A-CHECK/A-EVID for relied-on computation claims if the chosen path uses
them. The declarative client itself requests no computation.

M1c closes only with actual bound independent runs, the complete checked
relation, matching separate validity and recorded controls and assumptions.
Export, transport, wrong-phase refusals and conditional demonstrations give
no completion credit. General refinement and language proofs require separate evidence.

## M1c scheduling proposal

**For owner and Muse review only.** This compares scenarios at D. It
excludes later R-ATP work and any #32 integration or renewal delay.
D's [two-lane allocation][windows]
finishes M1b and M-EXPORT in window 10 (base day 8.4) and places all of
M1c in window 12 (11.6). Potential providers arrive later, including
X-DATA/A-STATE/A-CALL in 13 (15.5), M-VIEW/A-MAP/A-NUM in 14 (18.7),
A-DATA/A-LOOP in 15 (23.6), A-VIEW in 16 (25.8) and A-PACK in 17 (28.9).
Actual availability of the required subset is unknown.

**Proposed ready-order delta under B.** Retain M1c at F —, I M-EXPORT,
V —. Clarify its observation cell to require evidence for the used finite
operations, runtime and codec before the run, and the verified strict export
before final credit. Leave row order, all direct edges and the generated DAG
unchanged. An absent capability blocks the run. At joint review identify
its smallest reusable producer. Return any demonstrated hard dependency to
Muse for coordinated table, DAG and estimate review, distinguishing a needed
implementation input from final-only verification. Nothing is activated here.

**Capacity example.** Split the existing 6/8/12 large-work equivalents
evenly, solely to price a move. Keep 3/4/6 on window 12 lane 2 for
certificate and mapping design, representation work and supported checks.
Place 3/4/6 at the end of window 18 lane 1 after S-REFINE for real
generation, comparison, validity and mutations, assuming usable inputs by
then. Use the first available compatible slot if readiness differs. The
window is a reservation, with no requirement to await full A-PACK, X-STD,
S-REFINE or the whole language. If blocked, release the slot to ready work.

| End-of-window observation | D low / base / high days from AUTH | Proposed B days | Change |
| --- | --- | --- | --- |
| M1c | 4.6 / 11.6 / 69.6 | 12.4 / 32.8 / 200.9 | +7.8 / +21.2 / +131.3 elapsed |
| Processor features (19) | 13.0 / 34.6 / 212.0 | Same | 0 |
| G1 and G2 window (21) | 27.2 / 113.7 / 941.1 | Same | 0 |
| X-FORMAL remainder through 22 | 38.7 / 164.4 / 1,404.3 | Same | 0 |
| G3 and release decision (23) | 39.4 / 168.7 / 1,450.7 | Same | 0 |

Using [D's capacity model][capacity], the shifted active effort is about
2.40/4.73/13.70 hours including review. In base, window 12 lane hours
change from 11.5 + 9.5 to 11.5 + 4.7 and window 18 from 27.2 + 30.4 to
31.9 + 30.4. The pooled term dominates both windows in each scenario
(maximum of either lane and sum divided by 1.139/1/1). Rounding pieces up
in groups of 10/8/5 changes integration reserves in 12 from 2/3/5 to
2/2/4 and in 18 from 5/7/17 to 5/8/18. At 20/16/8 service hours per day,
intervening windows move earlier by about 0.11/0.34/1.84 days, offset in
18. No extra owner wait, work, build concurrency or third lane is assumed.
Retain serial writers, shared Cargo and exclusive sealed runs. Actual waits,
additional integrations and repair costs are unknown.

**Alternative A** merits review only if A-PACK can expose the same ordinary
versioned runner/codec after its I inputs, and the chosen representation,
operations and checks already work. For example, with all receipts by 15,
append the base four pieces to lane 2 in 16 (31 → 35 combined pieces,
4 → 5 integration reserves). This offsets the window 12 reduction and gives
a conditional day 25.8 (+14.2 versus D). Advancing that capability has
unpriced contention and rework. Decline A unless the owners demonstrate
reuse within capacity and preserve every producer's V checks. No fixture
runtime, duplicated implementation, host fallback or proof shortcut.

The processor path through A-PACK, S-CACHE, S-SCHED and S-TRACE and the
X-MML → S-SCALE input to G1 stay independent of Formal completion.
G2 verifies X-MML. X-FORMAL can progress on its own F/I inputs, with M1c
and A-PACK joining at V. G3 waits for both X-FORMAL and G2. Remaining
Formal proofs dominate this allocation. A late pilot delays that join only
if it exhausts available slack or blocks needed work. A slower corpus can
shift the critical path. Recompute for actual contention and evidence delays.

### Effort and recalibration

Keep [D's provisional scenarios][cost]. Active hours exclude shared
integration, sealed testing and waiting. No measured proof rate, guaranteed
speedup, upper bound or calendar commitment is available.

| Work | Low / base / high equivalents | Low / base / high active hours |
| --- | --- | --- |
| M-EXPORT (processor, excluded below) | 4 / 5 / 8 | 2.7 / 5.2 / 16.9 |
| M1c | 6 / 8 / 12 | 4.8 / 9.5 / 27.4 |
| Remaining X-FORMAL | 424 / 952 / 2,128 | 282.1 / 995.8 / 4,490.1 |
| G3 corpus validation and repair | 20 / 60 / 160 | 13.3 / 62.8 / 337.6 |
| Formal total | 450 / 1,020 / 2,300 | 300.2 / 1,068.1 / 4,855.1 |

Before G3, D prices 188 targets × 1/3/7, 70 Algorithms × 2/4/8 and
102/116/264 additional equivalents, counting M1c once. The base proxy of
3,766 seconds per large unit uses historical implementation, review and
repair data with only five large fixes. The allowance may underprice
authoring changes, required representations and finite decisions.

**#32 delta.** Budget zero work for the withdrawn encoding and for
conversions motivated solely by supposed mathematical non-sethood.
[D's scale proxy][cost] has no separable charge for them. Neither a savings
estimate nor [Draft #2's mixed allowances][base-cost] carries over.
Within the existing M1c allowance recheck static operand evidence, root
alignment and stale-proof controls. Price broader overload, Reflection and
cache coverage in X-FORMAL after measuring the affected slices. Retain
the provisional hours, windows and F/I/V edges pending those observations.
Additional Base proof work and waits for reviewed inputs remain unknown.

Measure an accepted imported theorem and foundation proof, one typed
record/result round trip and finite decision with malformed controls, then
the actual pair and a proved Tracer/Checker path. Separate source checks,
generation, replay, admission, alignment, basis, evidence and transport.
Sample articles across feature and closure sizes. Record rows, formula
sizes, failures, proof attempts,
repair, cold/warm/edit times, tokens where available, peak memory and evidence
bytes. Recalculate effort and critical path by observed family, leaving
unsampled proof rates unknown.

## Continuation and release

Use [existing Issues](roadmap.md) and their prerequisites. Keep #24 and #37
closed for their draft milestones. Retain every historical target, all
[55 TR-03–06 contracts](../tracer/refinement.md), subsequent P0 routines
and transferred proof criteria. Review successor statements for changed
judgments before claiming any transfer.

| Formal Issue | Continuation on supported slices |
| --- | --- |
| [#15](https://github.com/aabaa/mizar-evo-formal/issues/15) | Prove lexical, occurrence, grouping and environment-dependent syntax correspondence and certificate refinement |
| [#38](https://github.com/aabaa/mizar-evo-formal/issues/38), [#39](https://github.com/aabaa/mizar-evo-formal/issues/39) | Establish typed views, code and signature correspondence alongside pair, graph, finite induction and FOL proofs |
| [#40](https://github.com/aabaa/mizar-evo-formal/issues/40) | Rework signed closure growth, leastness, activation support and conditional soundness |
| [#23](https://github.com/aabaa/mizar-evo-formal/issues/23) | Establish guarded source meaning, staged sufficiency, licensed model expansion, STG1 and revised Algorithm correctness |
| [#56](https://github.com/aabaa/mizar-evo-formal/issues/56) | Prove generation and decision refinement, success/error contracts, occurrence coverage, rule soundness and stage transfer |
| [#25](https://github.com/aabaa/mizar-evo-formal/issues/25), [#26](https://github.com/aabaa/mizar-evo-formal/issues/26) | Prove evidence and encoding correspondence, compose strict guarantees and retain #22's real production VC comparison |

Future assignments need owner review for repinning, Base integration,
changed semantic families, executable decisions, Rust/codec and export
integration, the pilot and release coverage. Prioritize measured execution
and accepted proofs of small existing slices once authorized.

[G3][release] requires mechanically accepted independent correctness and
refinement proofs for **every adopted semantic feature**, including source
correspondence, typing/resolution, translation, Algorithms, Templates,
registrations and applicable evidence assurance. Map each to positive and
negative sources, independent judgments, obligations, runs and proofs. Use
focused verified fixtures for features absent from the mathematical corpus.
Validate **every G2 source** at compatible processor, Base, MML and Formal
pins, including the authentic first 100 in pinned `mml.lar` order, Base
content counted once, all supplements, imports, prerequisite closure and
every applicable production obligation. Resolve discrepancies and rerun
affected closures. Missing support or unverified obligations block release.
Report fidelity, soundness/refinement, P ⇒ R coverage, production validity
and residual trusted computing base separately. All three gates remain required.

[issue]: https://github.com/aabaa/mizar-evo-formal/issues/60
[research]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7648740507
[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7648891359
[amendment]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7649612913
[compat]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7651586042
[merged61]: https://github.com/aabaa/mizar-evo-formal/blob/e218408130ad12d399f98ac70485e5b982c96d7e/docs/migration-assurance.md
[design33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/design/spec_32_tg_membership.md
[source15]: ../formal/source/parsing.md#host-01-source-correspondence-b1n1
[grammar33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/appendix_a.grammar_summary.md#L319-L351
[dots33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/02.lexical_structure.md#L276-L289
[prelude33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/12.modules_and_namespaces.md#L70-L72
[identity33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/23.package_management_and_build_system.md#L506
[actuals33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/18.templates.md#L154-L160
[aliases33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/11.symbol_management.md#L15-L35
[selection33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/19.overload_resolution.md#L94-L136
[definitions33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/09.predicates.md#L101-L192
[refine33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/19.overload_resolution.md#L138-L150
[bound33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/13.term_expression.md#L126-L132
[chains33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/14.formulas.md#L53-L71
[report33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/21.source_code_annotation_and_atp.md#L244-L248
[occurrences33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/23.package_management_and_build_system.md#L668-L670
[execution33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/20.algorithm_and_verification.md#L371-L373
[raw33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/13.term_expression.md#L402-L414
[pattern33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/20.algorithm_and_verification.md#L619-L633
[semantic33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/13.term_expression.md#L360-L384
[evidence33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/21.source_code_annotation_and_atp.md#L423-L431
[reuse33]: https://github.com/aabaa/mizar-evo/blob/5e1d429ed1ef6654bcad767369b020c870c42dbe/doc/spec/en/23.package_management_and_build_system.md#L588-L590
[draft]: https://github.com/aabaa/mizar-evo-formal/pull/61
[correction]: https://github.com/aabaa/mizar-evo/issues/32
[old-tg]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/design/spec_phase3e_review_resolution.md#L46-L50
[heads]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/09.predicates.md#L121-L134
[recovery]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7649613722
[sat]: https://github.com/aabaa/mizar-evo/issues/29#issuecomment-7649613322
[base]: https://github.com/aabaa/mizar-evo-base/issues/1#issuecomment-7649612108
[base-draft]: https://github.com/aabaa/mizar-evo-base/blob/88822d861a07d76ce689100cb05bdb67c83c36ec/foundation/design.md
[base-client]: https://github.com/aabaa/mizar-evo-base/blob/88822d861a07d76ce689100cb05bdb67c83c36ec/foundation/design.md#L213-L254
[base-client33]: https://github.com/aabaa/mizar-evo-base/blob/beb8443269d604e570cb80045496716fe4cd0298/foundation/design.md#L253-L294
[base-cost]: https://github.com/aabaa/mizar-evo-base/blob/88822d861a07d76ce689100cb05bdb67c83c36ec/foundation/design.md#L387-L407
[mml]: https://github.com/aabaa/mizar-evo-mml/issues/3#issuecomment-7649612512
[hidden]: https://mizar.uwb.edu.pl/version/8.1.15_5.94.1493/html/hidden.html
[tarski]: https://mizar.uwb.edu.pl/version/8.1.15_5.94.1493/html/tarski.html
[struct]: https://mizar.uwb.edu.pl/version/8.1.15_5.94.1493/html/struct_0.html
[vocabulary]: ../formal/source/types.miz#L36-L69
[core]: ../formal/source/types.miz#L198-L213
[stages]: ../formal/soundness_lemmas.miz#L57-L72
[fixture]: ../formal/source/type_registration_examples.miz#L108-L119
[step]: ../formal/source/registrations.miz#L203-L215
[support]: ../formal/source/conditional_obligations.miz#L32-L48
[trc]: ../tracer/typing.miz#L119-L138
[specificity]: ../formal/source/specificity.miz#L30-L41
[closure]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/17.clusters_and_registrations.md#L239-L263
[guard-sound]: ../formal/source/elaboration_lemmas.miz#L22-L27
[subset]: ../formal/fol/syntax.miz#L179-L183
[ordinals]: ../formal/fol/syntax.miz#L8-L27
[ok]: ../formal/foundation/collections.miz#L15-L18
[basis]: ../formal/validation.miz#L172-L186
[pr]: https://github.com/aabaa/mizar-evo/pull/28
[spec]: https://github.com/aabaa/mizar-evo/tree/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en
[decisions]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/design/spec_phase4_19a_decisions.md
[plan]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/todo.md#ready-order
[pair]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/todo.md#first-source-pairs-to-freeze
[dag]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/phase4/dag.tsv
[routes]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/phase4/successor-index.tsv
[redirects]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/phase4/contract-index.tsv
[cost]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/report.md#estimation-method-and-limits
[windows]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/report.md#two-lane-schedule-and-critical-path
[capacity]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/report.md#resource-and-calendar-calculation
[custody]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/ci_receipt_model.md
[release]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/release_criteria.md#L21-L38
[storage]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/20.algorithm_and_verification.md#L236-L256
[grammar]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/appendix_a.grammar_summary.md#L811-L819
[status]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/16.theorems_and_proofs.md#L41-L70
[guards]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/03.type_system.md#L264-L277
[property]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/07.modes.md#L224-L226
[overload]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/19.overload_resolution.md#L94-L134
[sets]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/03.type_system.md#L205-L211
[cert]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/20.algorithm_and_verification.md#L699-L721
[length]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/03.type_system.md#L59
[native]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/23.package_management_and_build_system.md#L124
[policy]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/23.package_management_and_build_system.md#L308-L330
