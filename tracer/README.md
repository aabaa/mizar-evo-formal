# Tracer and Translation Checker

Independent reference source-to-FOL translation and a separate Translation Checker in Mizar-evo Algorithm. The Tracer owns AST validation, resolution, typing, reference obligation generation and provenance (#14/#16/#17). The Checker (#19) consumes complete reference R and actual production P as untrusted comparison input, with justified signature/background/context alignment, and checks `B |= All(P) -> All(R)` over correctly closed sequents and complete prerequisites/coverage.

[TR-01/v1 architecture](architecture.md) (#10, PR #35 round 1) drafts both pure contracts, outcomes, trust boundaries and the execution plan. Ordinary translation validation does not re-prove R or replay production certificates. Optional checked ATP bridge search is a fallback; full reference ATP is research/debug only. Production Kernel/evidence assurance (#7/#25) remains separate. Validation alone implies no production validity, Kernel acceptance, source validity or original theorem proof.

Initially consume hand-authored ASTs or pre-elaboration output via a separate syntax-only adapter from the pinned external parser. Source-to-AST fidelity remains trusted until #15. #18 owns adapter/export/transport integration only; #19 owns semantic production adaptation/comparison. Issue #16 supplies [TR-03 draft routines](resolution-typing.md) and SRC-02/v2 E1 alignment under the explicit owner overlay. Slice bounds use SRC-01/v1.1. [Boundary examples](../tests/tracer-boundary.md) include parser-free paired mathematical designs; [self-review](review.md) records checks and blockers. The draft bodies are not runnable: predicate/helper bindings and runtime remain blocked. No executable Tracer/Checker or selected codec exists. No validation, translation execution, acceptance or proof is claimed; independent audit of the revised head is pending.

Issue #17 adds [TR-04/v1 reference translation and obligation bodies](reference-translation.md), [concrete AST fixtures and draft regression calls](../tests/tracer/translation.md), and a [self-review](reference-translation-review.md). S0 and the separate resolved-record hook construct all reference rows independently, retaining exact origin/context/stage/support metadata for #19. No production FOL selects goals, no earlier pending goal needs routine re-proving, and no helper assigns proof status. Public request/authentication/diagnostic integration, executable bindings and runtime remain blocked/deferred.

Issue #19 adds [TR-05/v1](validation.md), [mathematical comparison records/rules](../formal/validation.miz), and [pure Checker Algorithms](validation.miz). Complete reference association and bundle admission stay separate from logical sufficiency. Identity alignment, premise weakening and one conjunction projection are drafted; other transformations/groupings refuse. [Three-layer calls](../tests/tracer/validation.md) are unexecuted and [four soundness targets](../formal/validation_lemmas.miz) remain open. No executable runtime, actual production export or authenticated semantic invocation is available; see the [self-review](validation-review.md).

Issue #22 adds [TR-06/v1 Algorithm obligation generation](algorithm-obligations.md)
for the reviewed initialized scalar-block calculus, preserving occurrence-indexed
state/path/loop/child coverage separately from closed-formula sets and retaining
the complete earlier staged ledger. A separate identity-partition Algorithm
comparison entry reuses #19 rules; unsupported partitions refuse with concrete
gaps. [Five test Algorithms / 34 draft groups](../tests/tracer/algorithm-obligations.md)
remain unexecuted. Source/static authentication, executable bindings/runtime,
genuine production export and proofs remain blocked/deferred; see the
[self-review](algorithm-obligations-review.md).

[ASSURE-02/v1](refinement.md) (#24) now exposes exact normal-success
payload/refinement contracts across TR-03–06 and develops staged Checker
transfer with open helpers and two draft derivations. Independent judgments,
implementation refinement, runtime/codec and faithful source-to-AST (#15)
remain separate. All contracts/proofs remain unaccepted; quantified-header
and predicate syntax, library/proof and runtime/export blockers are recorded
in the [self-review](refinement-review.md). This draft handoff
completes no proof milestone and introduces no new dispatch dependency.

[TR-02/P0](../formal/source/parsing.md) (#15) adds three draft pure [parsing certificate check routines](parsing.miz), with normal-return contracts for caller-bound original bytes, exact lexical/yield checks and local grammar/grouping rules. Runtime/bindings/refinement and source fidelity remain open; the initial parser stays trusted. This adds no dependency to AST-first semantic generation. [Fixtures](../tests/parsing/README.md) and [self-review](../formal/source/parsing-review.md) distinguish actual observations from unexecuted Algorithm tests.
