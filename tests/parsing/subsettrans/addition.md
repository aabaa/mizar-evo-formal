# Existence and uniqueness before PcAddDef

[Formal #60, D4][decision] targets the first implicit definition in
[parsing.miz](../../../formal/source/parsing.miz#L7-L12). The comparison uses
processor [555ad256][processor] and Formal base
`5b2ba70cf2be3e0581b0028a6dbd44f4356edee2`. The [Formal pin][pin] remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (O). The source uses the ordinary
predicate calls of the [migration comparison](../../../docs/migration-assurance.md).
There is no claim of parsing or checking at O.

## What the proof uses

[O §§10.3.2–3][means] and [§16.6.1][correctness] require existence and
uniqueness on the full domain, in the signature before introducing the
functor. The last two theorems of [nat_add.miz](comparison/nat_add.miz)
expand both branches literally with set variables for the results.
The statements contain no reference to the pending functor. The preceding
`AddNaturalAddition` has the joint arithmetic statement from
[collection_lemmas.miz](../../../formal/foundation/collection_lemmas.miz#L338-L342).
That file and its open plans supply no premises. Its in-place declaration
remains open.

The [constructor](comparison/nat-add.sh) builds a pre-declaration module from
original sources. It retains the public signatures and the private definitions
used by the extracted proofs, in one scope. No whole test module is imported.

* [FOL syntax](../../../formal/fol/syntax.miz#L172-L235) gives finite ordinals,
  successors, pair-coded values, graphs and sequences. The small input uses
  the eleven declarations from [stops.sh](comparison/stops.sh), plus
  `FolOneDef` and [SrcSeq1Def](../../../formal/source/syntax.miz#L263-L267).
  The linked input uses all 190 predecessors through source.syntax.
* [append.miz](append.miz#L315-L336) supplies successor uniqueness and
  [the recurrence and trace predicates](append.miz#L551-L565).
  [singleton.miz](singleton.miz#L11-L189) supplies pair coding, a one-row
  sequence and naturalness of zero. [Its next blocks](singleton.miz#L198-L715)
  supply the outcome, addition at zero, successor construction and graph
  extension. The graph proof excludes the old length from its own domain,
  inverts ordered pairs, and checks shape, totality and functionality.
  All 20 extracted declarations are checked again before the 44 new ones.

## Two bounded inductions

Write S(i) for i ∪ {i}. [LibNatAddDef](../../../formal/foundation/integers.miz#L6-L15)
requires a sequence on S(b), a starting value at zero, an endpoint at b and
a witnessed transition at every i in b. The two graphs may be supplied
independently.

1. `AddMember` inherits transitivity, strictness, comparability and both
   extrema of every nonempty subset. `AddPredecessor` identifies a natural i
   with S(h) when h is its largest member. Maximality gives one inclusion,
   transitivity the other. `AddInduction` rules out a nonempty subset M
   missing zero if every failure passes to its greatest member. The least
   failure would contain a smaller failure, contradicting strictness.
2. `AddStart` uses the singleton at a. `AddKeepStep` retains all three
   witnesses of each old transition. `AddExtend` adds (S(k), S(c)) to a
   trace ending at (k,c), using `PilotPush` at the old length. This covers
   exactly S(S(k)). The new step at k uses the old endpoint and the new
   pair. `AddConstruct` separates missing traces in S(b) and rules them out
   by the first induction. `AddResult` packages the trace into the original
   predicate. `AddExistence` quantifies the result.
3. `AddNextValue` fixes the input of any transition by graph functionality
   and its next key and value by successor uniqueness. `AddAgreeLast`
   separates keys lacking a common value in S(b). Both starts equal a.
   If i in S(b) is nonzero with greatest member h, then h is in b even
   when i = b. Both recurrences apply there. Agreement at h implies
   agreement at i, so the second failure set is empty. `AddEndpoints` uses
   functionality at b in each graph. `AddTwoTraces` aligns only their
   lengths. `AddCompare` and `AddUniqueness` open each independent witness.
   `AddAtZero` identifies the endpoint with a, including a = 0.
4. `AddBranches` checks coverage and exclusion of the two input guards.
   `AddFallback` gives zero and uniqueness whenever either input is
   nonnatural, including when both are. `AddNaturalOutcome` transports
   the constructed endpoint. `PcAddExistence` and `PcAddUniqueness` discharge
   the two full formulas without requiring disjoint output values.

The steps use [O §§16.2–5][proof] with scoped `let`, `assume`, `take` and
citations. In particular, membership of y in {x,y} is proved by
`PilotMembersDef`. Such redundant membership facts let the comparison
[Kernel](https://github.com/aabaa/mizar-evo/blob/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4/crates/mizar-kernel/src/checker.rs#L6823-L6871)
specialize a guarded universal at an opened existential witness. They
impose no restriction on y and supply no missing arithmetic premise.

## Reproduction

From a fresh checkout with the historical objects present and an offline
Cargo cache, set `UPSTREAM` to a Git repository containing the comparison
processor. Run from the Formal root.

```sh
export LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-nat-add
```

The first line names the new work directory W. The launcher archives
the processor, builds the probes offline, prints lock hashes and saves
`d4/commands`, stdout, stderr, exit codes, inputs and `d4/SHA256SUMS`.
The unit uses edition 2026 and the fixture snapshot of
[imports.rs](imports.rs). The direct probe checks a flattened input.
The linked probe collects imported definitions, runs the Kernel on that
sequence and invokes the release registration-view check. Neither issues
a reusable theorem certificate. The assertion probe separately requires
exit 0 and `release accepted` at the selected byte.

The proof controls change one witness or inference each. A singleton
starting at zero cannot handle arbitrary a. Repeating c breaks the new
successor step. Keeping D omits the new key. Agreement at v does not
give agreement at v one step later. The remaining controls remove the
comparison of independent traces, choose one for the fallback, omit the
natural branch or try to get uniqueness from the definition alone. A
missing citation measures proof sufficiency even when the statement is true.

## Connecting the two obligations

The candidate preserves the complete `means` body and adds
`existence by PcAddExistence;` and `uniqueness by PcAddUniqueness;` before
its `end;`. [The comparison collector][collector] handles the order of bare
conditions. [The Kernel][kernel] recognizes specific constructions. These
are the processor boundaries for [D3][d3]. A minimal independent control
uses the following input as `src/sample.miz` in an otherwise empty copy of
W/unit. Run W/target/debug/direct and W/target/debug/imported sample indexed
from the package root. Compare deleting just the two citation lines.

```mizar
theorem IdentityExistence:
  for a being set holds ex c being set st c = a
proof
  let a be set;
  take a;
  thus thesis;
end;
theorem IdentityUniqueness:
  for a, x, y being set st x = a & y = a holds x = y;
definition
  let a be set;
  func IdentityDef: identity(a) -> set means it = a;
  existence by IdentityExistence;
  uniqueness by IdentityUniqueness;
end;
```

On the comparison processor, both probes pass the three declarations
without the citations. With them the direct probe stops at
`subset.source.unsupported_or_inconsistent` and the linked probe at
`load: declaration.unsupported-notation`. Both exit 1. This isolates a
failure even with a direct result equality. No result on the explicit
evidence implies admission of the addition functor.

## What the processor reached

Both obligations check in the 77-item local input and at indices 252 and
253 of the 254-item linked sequence. All eight altered local inputs
collect 77 and stop at `kernel.theorem.unproved`. The original eleven
declarations pass, adding only PcAddDef collects twelve and stops at
`kernel.definition.existence`. The call at byte 112 reaches the same
refusal. The linked 190/191 contrast and the 254/255 contrast with the
new proofs preceding the unchanged declaration give the same boundary.
The cited version stops earlier, at the same two diagnostics as the
identity control.

For each subsequent implicit declaration the preceding prefix passes
only after replacing **earlier** implicit bodies by zero in a scratch copy.
Appending the indicated original declaration gives
`kernel.definition.existence` every time. These cuts locate other stops
and give no credit to the original graph.

| Original in [source.parsing](../../../formal/source/parsing.miz) | Before | With original |
| --- | ---: | ---: |
| PcLeftDef, lines 155–161 | 210 | 211 |
| PcRightDef, lines 162–168 | 211 | 212 |
| PcGetDef, lines 169–176 | 212 | 213 |
| PcLengthDef, lines 181–185 | 214 | 215 |
| PcGetLastIndexDef, lines 186–191 | 215 | 216 |
| PcConcatDef, lines 193–198 | 216 | 217 |

The unchanged #106 assertions at 26909, 27324, 27706 and 28795, #107 at
31430, and #108 nested and original at 32207 all reach candidates and stop
at definition existence. The #108 flat control reaches theorem unproved.
With the cited declaration in their import graph all eight stop at load,
including flat. These changes occur before the selected goal. The
[earlier 38/66/72 measurements][baseline] stand separately. The complete
integration comparison awaits D3. Preserve the shared child, both site
alternatives, tag equality and one serial across selection and write.
Only release acceptance of the unchanged original PilotMatchedBinding
can move the original count from 1/4 to 2/4.

[decision]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7827567518
[processor]: https://github.com/aabaa/mizar-evo/commit/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4
[pin]: ../../../docs/upstream-spec.md
[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#1032-implicit-definition-means
[proof]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#163-proof-skeleton-and-natural-deduction
[correctness]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#1661-existence-and-uniqueness
[d3]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7827560770
[collector]: https://github.com/aabaa/mizar-evo/blob/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4/crates/mizar-checker/src/source_sequent.rs#L4891-L4925
[kernel]: https://github.com/aabaa/mizar-evo/blob/555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4/crates/mizar-kernel/src/checker.rs#L6299-L6315
[baseline]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7827386104
