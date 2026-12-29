# Comparing two resolution domains

[ResolutionDomains](resolution_domains.miz#L49-L183) passed an isolated
linked development check for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39).
For two finite graphs whose domains are exactly the references of the
same input, **each reference has a unique read in each graph**. The
graphs are equal **iff their values agree at every reference**. The proof
derives a common domain internally. The caller supplies only the two
projected table predicates. Agreement is part of the conclusion.

[PlanResolutionUnique](proof_plan_lemmas.miz#L9-L11) remains open.
The comparison discharges the graph part of the argument. Two graphs
can cover precisely the same references and still store different values.

## Source and witness scope

At Formal [#363](https://github.com/aabaa/mizar-evo-formal/pull/363)
`d56e7f65b4fb620445a32f06c7645ea6570e76cf`, the original is

```mizar
open theorem PlanResolutionUnique:
  for I being SrcInput, E being SrcEnvironment, R, T being set st
    env_resolution(I, E, R) & env_resolution(I, E, T) holds R = T;
```

The calls occupy UTF-8 bytes [514,537) and [540,563) of
`proof_plan_lemmas.miz`. [EnvResolutionDef](environments.miz#L335-L346)
occupies [12134,12636) of `environments.miz`. It binds I as
[SrcInput](syntax.miz#L547-L559), E as [SrcEnvironment](environments.miz#L176-L190)
and R as set. Substitute (I,E,R) and (I,E,T) in order. Both require
`src_s0_input(I)`, `env_environment(E)`, `I.environment = E.syntax_environment`
and `env_declarations(I)`. The **whole** first existential is

```mizar
(ex U being set st (fol_finite(U)) &
  (for u being set holds (u in U iff ex role being set st (env_reference(I.nodes, u, role)))) &
  (fol_graph(R, U)) &
  (for u, d being set st (fol_value(R, u, d)) holds (env_selected(I, E, u, d))))
```

For T rename U to V throughout. The two choices are independent.
Each role is local to the membership equivalence at u. The last universal
binds a new u and d, and selection uses the very same table's read.

The [three private predicates](resolution_domains.miz#L4-L23) expand
at N = I.nodes to lines 342–344, [12378,12545), closing the existential
after the graph. A source comparison substituted the three bodies and
matched that span up to whitespace, the opening parenthesis and the
trailing conjunction. The raw record also retains both full
instantiations. **Projecting from either typed call to this existential
remains a hand step.** E does not occur in these three clauses.
The final theorem specializes its local set argument N to the field
of the guarded I.

To finish the original by hand, keep both selection universals from
line 345. At a reference k, take arbitrary reads a of R and b of T there.
The universals give selections at (I,E,k,a) and (I,E,k,b).
[EnvSelectedDef](environments.miz#L307-L314) for b gives its candidacy.
The universal for a at that same b gives b = a. This proves precisely
[the agreement obligation](resolution_domains.miz#L42-L47), so the
backward implication gives R = T. Neither selection nor this composition
was mechanically checked here.

## Checked argument and exclusions

* [Left and Right](resolution_domains.miz#L61-L82) insert the tautologies
  U ∈ {U} and V ∈ {V}. The [singleton definition][singleton] is copied
  verbatim. [Normalization][norm] recovers each projected existential.
  [Fresh elimination][elim] and the [membership rule][join] apply Other
  inside Each. V leaves scope first, then U. Neither appears in the result.
* [Keys and Common](resolution_domains.miz#L87-L109) specialize both
  equivalences at k with the same opaque role test. For any object
  belonging to either domain, [graph shape](../fol/syntax.miz#L219-L229)
  gives [an equal set](../fol/syntax.miz#L172-L177), so the set-key
  argument covers both inclusions. Take U as the common set.
* [Reads](resolution_domains.miz#L110-L127) uses exact coverage, totality
  and functionality at that key. Each existential retains its own read
  and uniqueness clause. [Forward](resolution_domains.miz#L128-L147)
  uses functionality after identification of the graphs.
* [Backward](resolution_domains.miz#L148-L175) restricts the agreement
  obligation to domain keys. Given an object in R, shape gives a pair
  (k,a) with k in U. Totality in T supplies b there. Agreement gives
  a = b, so the same object belongs to T. Reverse the argument and use
  extensionality, as in [ConcatCoveredUnique](parsing.miz#L4445-L4457).
  Empty domains need no distinguished key.

This reconstructs the rules from the source. The CLI emits no proof
trace. See pinned [typed predicates][pred], [quantifiers][quant] and
[proof scope][scope]. The existing predicate parentheses caveat applies.

[Earlier constructor guards][guards] stop before the domain.
[#356](resolution_witness.md) obtains selection implications and a read
inside a named domain. [Earlier graph extensionality][graph] takes a
common domain and row transfer. None supplies this two-domain result.
The generic typed forward law still has [eight atoms](support_domain.md#where-this-applies)
against [six allowed][limit]. Even at constructors, a freshly written
existential can have distinct [binder IDs][ids] from the instantiated
clause. [Boolean comparison][boolean] uses the opaque expression as
the key. No constructor extraction or original unfolding was attempted.
The selection-error STOP, #357–362 support cases, #363 row argument and
seven-atom ledger STOP were left alone. TrLedgerNoSelfDependency stays open.

## Fixed inputs and raw results

SRC-02/v2 with SRC-01/v1.1, FOL-01/v1 and LIB-01/v1.
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. Comparison processor
`b909a5faba5cb31877c17e0d6f6359db3972eb55`, existing Rust 1.99.1
build, [binary and lock digests](support_direct.md#sha-256).
Use [#356's package, rebuild recipe and bounded invocation](resolution_witness.md#fixed-comparison-evidence)
with its six dependencies at the Formal revision above. Replace the
seventh file by `src/source/resolution_domains.miz` from this change.
The imports include 208 definition blocks and zero theorems. The entry
adds five private predicates, one private singleton and one theorem.
No open item or earlier proof enters the package.

Ran `cargo-mizar mizar verify --offline --locked` once per fresh package
on CPU 6, 55 s CPU, 59 s wall, 2 GiB address space. Independent edits
below are sed expressions against the unchanged entry. UTC on 2026-12-29.

| Package | Edit | Start–end | Exit |
| --- | --- | --- | ---: |
| pair | None | 00:00:02.375629847–08.419548426 | 0 |
| missing | `15s/ iff / implies /` | 00:00:15.622634866–21.625859711 | 1 |
| value | `38,39s/(T, k,/(T, c,/;113,114s/(T, k,/(T, c,/` | 00:00:21.657248817–27.688687238 | 1 |
| diagonal | `46s/(T, k, b)/(R, k, b)/;132,135s/(T, k, b)/(R, k, b)/` | 00:00:27.720579170–33.750714176 | 1 |

All stdout streams and pair stderr were empty. Each control's first
and only diagnostic was this stderr line with LF.

```text
cargo mizar: formal: source.resolution_domains: kernel.theorem.unproved
```

Entry SHA-256 in table order

```text
d5572acc4cf3bcb62b11e66dba2273467bf83dd37929994f65264afee1d9dacc
ad824d9025db0f7336f12f7b566022117b76917b81763fbb9dc7f13135d98c18
95d07f683a818d803f88c92b4d0da1d62e06d611f02938f8a60d3ccf257ba014
f932c634af7107b93e0ddbb9a2edff5d84b0cbcf1a2f89c220e221a66af6a2a4
```

For hand controls, take N with just the pair at 0 storing
`src_node(0,0,src_var,0,0,0)`. [Reference](environments.miz#L274-L281)
and [kind](environments.miz#L39-L44) give the sole key 0.
**Missing** permits empty graphs despite this reference.
**Value** requires a self-loop, which T = {(0,1)} lacks.
**Diagonal** compares R with itself, so R = {(0,1)} and T = {(0,2)}
satisfy the altered agreement while differing. These examples concern
the projected clauses only. A refusal alone gives no countermodel.

## Independent review

A separate reviewer recorded predictions before inspecting the new
inputs and results, reconstructed all 40 inputs and checked the four
manifests, 20 capture files, bounded command and binary digest. No
discrepancies. The first audit-only substring search matched the functor
`src_theorem`. Checking declaration lines resolved that false positive.
The audit shared the binary and captures, leaving build and capture
errors possible. No rerun, rebuild, signed receipt, standalone local
check, ordinary admission, pilot execution, R generation or P ⇒ R
validation. No changes to the original definitions, pin or trusted rules.

Local handoffs with SHA-256

```text
23eedf4cda9bd2175a2d6aa7b3568e6ab14ac100e65b595665162a3f4d80c71c  /tmp/resolution-domains.VI0OwOlj.tar.gz
2a6b85e55a49c0e4eabd484ef5ab4bc5c328d2a5f501234d3a6ca08133358510  /tmp/env-resolution-audit.ykUHiqzi.tar.gz
```

[singleton]: https://github.com/aabaa/mizar-evo-formal/blob/c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69/formal/foundation/graph_extensional.miz#L14-L18
[norm]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6728-L6798
[elim]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6948-L6972
[join]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L7112-L7156
[pred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md#L418-L442
[quant]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md#L574-L592
[scope]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321
[guards]: https://github.com/aabaa/mizar-evo-formal/blob/7e9324e3329192a063445b6df5c9c4b0bcdfd020/formal/source/resolution_selection.md
[graph]: https://github.com/aabaa/mizar-evo-formal/blob/c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69/formal/foundation/graph_extensional.md
[limit]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4990-L5006
[ids]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3194-L3210
[boolean]: https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5460-L5497
