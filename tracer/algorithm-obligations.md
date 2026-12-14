# Algorithm obligation generation — TR-06/v1

Issue [#22](https://github.com/aabaa/mizar-evo-formal/issues/22) implements the
reviewed [SRC-07/v1 calculus](../formal/source/algorithms.md) as draft pure
Mizar-evo Algorithms. See the [TR-06 progress record](../README.md#algorithm-obligations)
for implementation, syntax, execution and proof status. The
[#22 review](algorithm-obligations-review.md) records the original checks.
The [regressions](../tests/tracer/algorithm-obligations.md) specify the
expected results.

The language/parser pin is **22d63fd0673b9b00e589ef4c363f67ca350277ec**.
Pinned [Chapter 20][s20] §§20.1.2–4, 20.2.1–2/6, 20.3–5, 20.7.2 and
20.13.1–3 govern state, exits, contracts and termination. The implementation
refines the independent schemas, not production VCs or verdicts. Its own
Algorithm authoring uses §20.2.1's single-end `else if` grammar. Predicate-call
parentheses follow the owner-approved proposal. The grammar and tool pin
stay unchanged.

## Input and trust boundary

[algorithm_data.miz](algorithm_data.miz) defines `TrcAlgInput`:

- The exact fixed signature, `AlgContract`, partial/total flag and resolved
  initialized scalar command tree from #21. Every source location is initialized;
  only writable scalar IDs can change. Parameters/consts and synthetic loop
  snapshots are immutable. The result ID occurs only in the contract output.
- The **complete** earlier `TvBundle`, Algorithm site, source occurrence table,
  direct-requirement table, source/block binding, symbol/free identity maps and
  shared assignment identity. Maps must be injective and agree on shared earlier
  identities. The free map includes the source variables, result and every Pick
  candidate; generated fresh IDs are recorded separately in the node graph.
- Every tree path maps to a distinct `TrcAlgSource` with exact occurrence/span,
  independent expression/static binding and full lexical context. Equal
  commands/formulas never identify source occurrences. `(parent,0/1)` are
  **internal tree edge IDs**, not source syntax or a wire format; root is 0.
- `direct[(path,rule)]` is the exact independently authenticated source/static
  requirement set for that VC, including expression typing/definedness,
  guards, continuation translations and contract requirements at their sites.
  This attribution is an external source bridge premise, not inferred from
  FOL well-formedness, goal equality or production metadata. Its domain must
  equal the complete generated VC occurrence domain, even for empty support.

`trc_alg_stamp(I)` binds the **whole immutable input**, including earlier
ledger, all requirements, scopes and maps. Membership in an external
`authenticated` set is a mathematical trust premise, **not an implemented
receipt, authenticator or source translator**. It must justify exact source
bytes/independent unresolved AST-to-block correspondence, initialization and
contract visibility, every expression's pure total mathematical meaning,
static/typing/inhabitation obligations, selected guard meanings, and exact
row-wise direct requirements. A caller cannot justify an arbitrary smaller
requirement table by declaring its stamp authenticated. See [producer availability](../README.md#algorithm-obligations). Synthetic tests explicitly stipulate this premise at their layer.

S0 and the syntax-only adapter gain no Algorithm nodes. Source declarations,
uninitialized/dependent state, fields/aliases, calls (including promoted
calls), recursion, void return, for/match, tuple measures, type-based/unchecked
Pick, message fail, ghost/snapshots/claims, reflection and promotion remain
outside the supported fragment. A source adapter must report these unsupported;
it cannot lower them to skip, pure FOL functions, true obligations or returns.
Malformed resolved block data is Invalid; missing justification is Blocked.
No full-source CFG translator or source-fidelity claim is supplied.

## Construction and complete output

[algorithm_vcs.miz](algorithm_vcs.miz) implements backward continuations with
`trc_alg_build` and independent whole-sequent closure with `trc_alg_emit`.
[algorithms.miz](algorithms.miz) supplies `trc_algorithm` admission/package
construction. Reference generation takes no production input and invokes no
ATP, proof replay or execution of the represented command.

`trc_alg_inventory` traverses **all** command children first and reserves all
Pick candidate IDs. The builder threads one monotonically growing fresh-ID
pool through siblings. Each assignment successor and measured loop head gets
the least unused natural ID, disjoint from live source/snapshot/result/Pick
IDs and all earlier allocations. Capture-avoiding #17/FOL-02 substitution
changes only the continuation. Assignment RHS and Pick relation remain in
the old state. Quantifier closure uses one assignment for the whole sequent.
No textual rewriting of accumulated mutable facts occurs.

The backward node graph is a continuation/control representation, separate
from #21's independently defined small-step machine and finite flow judgment.
`alg_command`, `alg_body` and `alg_mode` check the entire command before
construction: out-of-loop jumps, fallthrough, total-mode fail and unmeasured
total loops refuse even in dead syntax. Every occurrence has a node recording
command, allocation, normal/break/continue continuations, generated
precondition, auxiliary formula set, incoming tree route, enclosing loop
stack, fresh IDs, exact children and postorder derivation index. Tree routes
are structural provenance, **not stale assumed mutable branch facts**. Branch
conditions occur in the generated implications; sequence composes old/new
state via continuations. The node and source tables together retain each
selected state/path context, stage and assignment; nested loop stacks identify
innermost exits. The stack pops for outer continuations while the allocation
pool never reuses an ID.

The schemas are exactly #21's: skip uses N; assert is `p and N`; return
substitutes the result in Q including return typing; partial fail uses true
and no return fact; break/continue use the innermost continuations. Assignment
uses a universally quantified successor; Pick requires both nonemptiness and
universal candidate correctness. Sequence generates the suffix then prefix;
if generates both children and guarded implications. No branch pruning,
formula simplification, deduplication of occurrences or acceptance optimization
is performed.

A loop returns `J = state_guard and invariant`. Its body uses N/Ct=J for an
unmeasured partial loop, or `K=J and Nat(t) and t<z` for a measured loop.
Break uses `J and outer_N`, gaining neither not-guard nor decrease. Every loop
emits its universal exit and body obligations; measured loops additionally
emit head-Nat and freeze `z=t` only in the body sequent. Loop-head premises
contain **no entry-only mutable facts**. Inner snapshots extend, then leave,
the live context correctly. All child side obligations survive an earlier
return/fail and all nested/unreachable annotations are checked conservatively.

| VC rule ID | Exact occurrence and selected premise origins |
| --- | --- |
| 0 | Root: state guard, entry precondition; goal is root WP. |
| 1 | Each loop exit: J, negated guard; goal is outer N. |
| 2 | Each loop body: J, guard, plus head equality for a measured loop; goal is body WP. |
| 3 | Each measured loop head: J, guard; goal is Nat(measure). |

Each VC retains G, exact premise set **and ordered premise occurrences**, goal,
closed formula, origin record per selected slot, authenticated direct IDs and
computed transitive support. Equal guard/precondition formulas retain both
origin slots. `(path,rule,slot)` identifies a calculus origin and resolves to
that node's independently bound source occurrence/annotation; it is not a
license to insert a new premise. The mathematical formula set may collapse
equal closed formulas; the VC graph and all source/edge records remain distinct.
Atomic assert/return/decrease effects can live inside WP formulas rather than
separate production-shaped rows. Their source occurrences and continuation
contexts remain in the node graph.

Every node passes `alg_vc_step` with actual earlier child witnesses, and the
completed derivation/formula set passes `alg_reference_vcs`. Required direct
and source domains must match exactly. These mathematical gates require
executable predicate and library bindings. Writing the calls establishes
neither execution nor refinement.

`TrcAlgReference` retains the entire input, derivation, node/VC graphs, fresh
pool, mathematical Q, **original earlier closed-row graph**, and exact union
of Q with the range of every earlier row, including unused introduction goals.
Each direct dependency is checked by #17's `trc_support`; all prior extension
edge supports are also included. Missing/failed/current/future/cyclic or
incomplete transitive support blocks. `tv_bundle` retains the earlier staged
origin/extension judgment; arbitrary premise `false` cannot enter through a
shape-only `alg_package`. The site equals the earlier schedule's terminal
boundary, so no later introduction can repair missing earlier support.
No pending row enters unconditional B or receives proof status.

## Conservative comparison with #19

[algorithm_validation.miz](algorithm_validation.miz) provides a separate
`tv_algorithm` entry, retaining #19's existing S0/resolved profiles. Its
whole-request external binding covers actual export completeness, revisions,
lossless adaptation, symbol/free/shared-assignment identities, source/annotation
origins, state/path/old-new correspondence, partial/total mode and exact VC
partition. The reference input/output is replayed independently before P is
examined; replay generates R, **never proves R**.

Only genuinely corresponding exact-ID partitions can proceed. The actual P
adapter must independently supply the complete node correspondence, including
snapshots, branch/continuation/exit contexts and all occurrence coverage. That
record is checked against R; it is neither a requirement that production use
this WP implementation nor permission to reconstruct P metadata from R.
Different partition/mapping returns Unsupported with missing/extra ID domains
or the two correspondence records. Missing authentic export/binding is Blocked.
A malformed P graph refuses; no grouping by equal formulas or row order occurs.
No split/merge or group-implication extension is justified by an actual export
at this pin, so none is introduced.

Earlier bundles use #19 `tv_bundle`, `tv_alignment`, `tv_rule` and `tv_basis`.
Algorithm rows require exact contexts, selected premise/origin occurrences and
direct/transitive requirements; extra production assumptions, including false,
refuse. This initial Algorithm profile is stricter than #19's optional premise
weakening. Each P row is correctly closed again, then `tv_rule` admits goal
identity or immediate conjunction projection in the **P implies R** direction.
Every required occurrence has an exact P/R basis entry, even if formula bytes
repeat. P may have a stronger goal without its validity being established.
No reference re-proving or production certificate replay is required.

Consumption additionally requires `trc_alg_association` of the complete
comparison request, frozen expected binding, actual returned bytes and actual
invoking runtime/codec, as in #19 N2. Neither the returned basis nor an echoed
binding authenticates this association. Unknown/timeout/error/incomplete
transport yields no normal successful semantic result. No ATP route is added.
`Validated` would be conditional translation sufficiency only; P validity,
reference sufficiency, source fidelity, Kernel acceptance and original theorem
proof remain separate.

<a name="open-refinement-and-assurance-obligations"></a>

## Refinement and assurance obligations

The [roadmap](../docs/roadmap.md#assurance-and-composition) assigns the
refinement and Checker proofs to #56. They depend on #21/#23 and the
existing FOL and foundation bindings.

1. **Generation refinement/coverage:** every normal successful return refines
   `alg_reference_vcs` and the authenticated occurrence-indexed source bridge;
   root, every child, every loop side, earlier ledger and direct/transitive
   requirements occur exactly, independently of formula-set collapse.
2. **State/path simulation:** generated backward continuations implement #21's
   small steps and flow, with old-state substitution, every-choice Pick,
   fresh immutable snapshots, nested lifetimes and innermost exits. Assertion
   checkpoint erasure/safety is separate from actual runtime assertions.
3. **Generation existence/determinism/termination:** finite formed supported
   trees, exact source/static/direct inputs and executable helper bindings
   suffice for a complete normal return; enumeration/closure and fresh IDs are
   deterministic. No `terminating` promotion is asserted for these Algorithms.
4. **Comparison sufficiency/coverage:** for an authentic complete admitted
   request and successful basis, under the justified common B/interpretation,
   `B |= All(P) -> All(R)` at the Algorithm stage and the earlier rows' own
   stages. Stage-local validity transfer cannot be replaced by validity only
   under a later enlarged background; retain #19's staged embedding and
   validity-transfer targets. See [proof status](../README.md#proofs-and-evidence).
5. **Conditional composition:** independent validity of all actual P at their
   proper stages, checked comparison soundness, #21/#23 source/reference
   sufficiency (including `fol_interpretation` and intended well-founded Nat),
   authentic direct/static/source inputs and #15 source fidelity when claiming
   source text assurance are necessary. No result here discharges them.

Preserve the [#21 case groups A01–A37](../formal/source/algorithm-fixtures.md),
expectations and theorem targets, including A37's malformed-model assignment
counterexample. Syntactic generation is model independent.
Semantic assignment theorems require a **valid**
interpretation. Neither apparent VC truth in a malformed model nor execution
or an ATP verdict gives correctness credit.

The conservative unfolded calculus is the baseline. Measuring semantic cost
requires a real Algorithm runtime. Cold, warm and edit runs should measure
unfolded/unique formula nodes, branch depth, substitution work,
lookup, dependency fan-out, affected rows, wall time, allocations and memory.
Shared immutable continuations, FOL DAGs/interning, context-sensitive caching
and dependency-scoped updates require exact refinement, provenance preservation
and invalidation first (#56 and upstream EXEC/VC contracts). No optimization,
arbitrary simplification, polynomial bound or new dispatch dependency is added.

[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
