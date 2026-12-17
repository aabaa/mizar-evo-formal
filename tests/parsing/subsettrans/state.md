# Following a row through a write

[Formal #60][request] · [processor #30][handoff] · [unchanged strict input][terms] · [#104 baseline](transfer.md)

## What must cross the assignment

Write E for `pilot_open_row(g, a, t, p)`, evaluated before line 452.
Under [O §20.1.4][assignment] and [§20.13.3][vc], the proof of E ≠ 0 at
451 survives because E reads no row. Keep the four bindings, give row
a fresh value r and add r = E. Equality elimination proves r ≠ 0 at
455. A fact about the old row applies only to the old value. The
duplicate guard at 442 leaves old row = 0 on the normal path even
without using the preceding assertion. This guard is unnecessary for
the nonzero conclusion.

The [independent scalar rule](../../../formal/source/algorithms.md#reference-vc-judgment)
requires every fresh successor satisfying the write equation to meet
the continuation. An [assertion][assert] must be established before
it can support a later proof. Neither rule permits inventing an
execution provider, inferring a write from an equality of candidate
sets or assuming a tag from a later result.

## Extracted Algorithms on comparison #161

[Processor #161][processor] accepts the proof across a **copy of an
explicit input**. It stops at `algorithms.unsupported_source_types`
before lowering the literal constructor assignment in the [small example][handoff].
The [staged checker][typing] permits mathematical functors inside
assertions. The [assignment rule in this revision][facts] requires a
variable as the value to copy. The unchanged strict entry reports 1,076
references and stops before lowering. Ordinary strict
`cargo mizar verify --locked --offline` stops earlier in the package at
`source.parsing: kernel.definition.existence`. No strict application or
original closure is credited to #161.

The [recipe](comparison/state.sh) keeps the complete mathematical
producers. After lowering one extracted Algorithm it prints the processor's
candidate rows, then calls the [release facade][policy] on the locked
graph. That call rechecks freshness, the definitions, cited proofs and
[all assertions in order][kernel]. A candidate can include an unproved
earlier assertion as an implication antecedent. The whole sequence fails
unless that earlier row also passes. No result grants executable or
reusable proof evidence. The snapshot is a fixture.

### Direct proof and membership

In [copy.miz](comparison/copy.miz), GivenDef specifies the zero old row
and the constructor value supplied by the caller. It supplies no nonzero
fact. In the [first fifteen records](comparison/state-161.txt#L1-L15),
rows 223 and 224 project the two equalities. Row 225 cites
PilotOpenRowNonzero at 201. At 226 the goal is uncited. The old zero
fact still mentions input 4, while the current row denotes input 5.
The proof passes. The CLI then refuses `unsupported linked verification`
in [transfer emission][emit], which excludes requires clauses.

* Copying the previous zero makes nonzero fail and zero pass. After the
  correct write, zero fails for the current row and passes for a saved
  copy of the previous value.
* Removing the nonzero checkpoint, its citation, the input condition or
  the explicit RHS projection fails in the Kernel. Even when the later
  conclusion follows from a false earlier equality, the sequence fails.
  These refusals test evidence availability. A failed proof alone gives
  no counterexample.
* The [membership route](comparison/state-161.txt#L16-L21) omits 225's
  direct nonzero proof. It uses the actual text of lines 453–454. From
  the copied value, PilotWritesDef proves membership. PilotWriteTransfer
  proves equality, then an uncited step transports membership to pilot_hits.
  PilotHitsDef yields nonzero. Removing either input to transport fails.
  On reset the two projections pass and adding just the first membership
  fails. The equality alone still holds as [#104 showed](transfer.md#refusals-and-limits).
* [nested.miz](comparison/nested.miz) writes out E in the continuation.
  There is no caller premise or executable write. All four assertions
  pass the release check and ordinary CLI verification. Substitution
  of zero fails both at `kernel.assertion.unproved`. This checks the
  nested mathematical terms after hand substitution only.

### Which serial was written

[arms.miz](comparison/arms.miz) fixes one tag and two evaluated values
u = E(o) and v = E(s) with distinct tags. The notation path initializes p
to s and keeps it. The object path overwrites p with o. Each copies
the corresponding value. In the [two path checks](comparison/state-161.txt#L26-L40),
both nonzero and binding pass without assuming u ≠ v. The direct binding
proof uses ArmsDef and PilotBindingDef. A separate route proves membership
in pilot_chosen, uses PilotBindingTransfer, transports membership and
opens PilotBoundRowsDef.

On each path with u ≠ v, swap **both** the selected serial and its supplied
value. All three assertions through nonzero still pass. Adding just the
binding fails at `kernel.assertion.unproved`, and asserting its negation
passes. With u = v the swapped binding passes. For a hand example take
o = 0 and s = 1. In the intended set interpretation the
[third field](rows.miz#L6-L18) at key 2 contains different
[predicate symbols](../../../formal/fol/syntax.miz#L97-L99) by pair
injectivity. The test uses explicit row disequality and claims no
mechanical proof of injectivity here. These are specialized paths.
Even guarding the object overwrite by o ≠ s, which selects the same
value when the two are equal, passes lowering but stops at assertion
collection. The real tag derivation and join remain open.

### One step of the inner scan

[Both hits](comparison/hit-step.miz) and [a miss](comparison/miss.miz)
preserve the cursor for a fixed target at the next even anchor.
Assume the incoming cursor, stride and equivalence between spelling
and coordinates. On a hit require a binding for w at the same candidate.
PilotScanStep gives the [two transition cases](scan.miz#L39-L58).
On a hit the old row must be zero. The selected expression agrees
with w by the tag and binding definitions. On a miss the old value
survives. All three paths prove the nonzero equivalence from line 463,
the visit predicate and the outgoing cursor. For example take i = j = 0,
k = 1, l = 2, previous = 0. The target (0,0) with equal spellings
is a hit. The target (1,0) with unequal spellings is a miss.

[Controls](comparison/state-161.txt#L41-L48) drop the target binding
or stride, restore the old row in the outgoing hit cursor or copy w
on a miss. All fail in the Kernel. The miss uses a comparison-only
projection KeepCursor. Citing PilotCrossDef directly at the last step
is unproved. No existence of the target, uniqueness of its source
position, actual arithmetic, loop induction or contract follows.

## Reproduction

Use Formal history through [#104][terms], Rust and Cargo 1.99.1,
the processor Git objects and cached dependencies. O stays
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, the pair stays E
`9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. #161 is
`3af16bcb1a99a5fed3f28bb3d42f574998504b82`, tree
`200687f38b1d5b61a58c8781bdd4ff2e7443dc4f`. All 40 external probe
dependencies matched the processor lock by name, version, source and
checksum. The CLI uses the archived lock directly.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-state-161
```

The original 29-source package has the [same listing digest](transfer.md#reproduction-and-progress)
as #104. The [48 records](comparison/state-161.txt) give case name,
entry and stdout SHA-256, exit status and expected assertion count,
CLI success or diagnostic. The printed directory holds each input,
stdout, stderr and status. Of 43 release probes and five CLI calls,
22 exited 0 and 26 exited 1. Shared imports, resolution, lowering,
proof collection and Kernel code can mask common errors. The launcher
checks observations only. The extracted examples do not implement Tracer
semantics or change any strict definition, contract or pin.

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7810329803
[handoff]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7810558593
[terms]: https://github.com/aabaa/mizar-evo-formal/blob/10ee5ad5cd90cc5734509acbdf14948bb9a69c34/tests/parsing/subsettrans/terms.miz#L438-L466
[assignment]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L248-L273
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1668-L1722
[assert]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L643-L649
[processor]: https://github.com/aabaa/mizar-evo/commit/3af16bcb1a99a5fed3f28bb3d42f574998504b82
[typing]: https://github.com/aabaa/mizar-evo/blob/3af16bcb1a99a5fed3f28bb3d42f574998504b82/crates/mizar-checker/src/source_sequent.rs#L1281-L1299
[facts]: https://github.com/aabaa/mizar-evo/blob/3af16bcb1a99a5fed3f28bb3d42f574998504b82/crates/mizar-checker/src/source_sequent.rs#L4042-L4104
[policy]: https://github.com/aabaa/mizar-evo/blob/3af16bcb1a99a5fed3f28bb3d42f574998504b82/crates/mizar-proof/src/status.rs#L77-L105
[kernel]: https://github.com/aabaa/mizar-evo/blob/3af16bcb1a99a5fed3f28bb3d42f574998504b82/crates/mizar-kernel/src/checker.rs#L5900-L5912
[emit]: https://github.com/aabaa/mizar-evo/blob/3af16bcb1a99a5fed3f28bb3d42f574998504b82/crates/mizar-codegen/src/lib.rs#L131-L143
