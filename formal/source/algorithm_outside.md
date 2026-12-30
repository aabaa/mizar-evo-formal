# SRC-07/v1 outside-loop control

**Both [A14 originals](algorithm_outside.miz#L1050-L1072) passed the
bounded linked development comparison after one correction.** The source
examples and specification pin are unchanged. See the [saved audit](#corrected-result-and-saved-audit).

## Frozen comparison plan

[Formal #39 F14](https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8213587840)
uses [#383](https://github.com/aabaa/mizar-evo-formal/pull/383) at
`1fa9b9a3fc7c1d8de362843dc55d40f3d5454783`, tree
`cf690ee035f76953b08954fb1ea8043dbaa59a16`. Both
[originals](algorithm_examples.miz#L19-L23) remain open there. In the
[first entry](https://github.com/aabaa/mizar-evo-formal/blob/1529d8f1152876a42fda3a9e0050c4423652870f/formal/source/algorithm_outside.miz#L1039-L1061) remove only the leading
`open ` and replace the final semicolon with the proof. Keep both together,
in order. First entry SHA-256 before verification is
`e1f66306a7e07725dbf9529aac1f10712db21df2f1ab84c886e3628296b3bf73`.

### Hand argument and boundary cases

[Pinned §20.2.6](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L506-L528)
describes jumps to the enclosing loop. [A14](algorithm-fixtures.md#state-exits-and-safety)
and the [independent scope rule](algorithms.md#L110-L117) concern syntax.
Use the [exact definitions](algorithm_flow.miz#L14-L50) as follows.

1. For a equal to break or continue take its actual tag. Both codes have
   empty payload. Commands with arguments have a nonempty ordered pair
   there. The skip and failure tags differ from both jump tags. The
   sequence tag differs from the other six argument-bearing tags.
   [Singleton lifting](algorithm_outside.miz#L337-L530) proves the required
   distances from the [constructor definitions](algorithms.miz#L21-L75).
   Decoding the outer pair, the payload and the tail of a sequence recovers
   **both** children in order.
2. Assume a body for c = alg_seq(a, alg_fail). Retain D, k, n, F,
   including the universal for this D and n. The [successor law](../fol/syntax.miz#L206-L211)
   gives k ∈ n. Use the exact read at k to instantiate the universal at
   k, c, fol_zero, F.
3. At zero neither jump alternative can hold. Exclude all other
   non-sequence constructors by the distinctions above. Keep the complete
   sequence clause with u, v, A, B, both priors and the outcome equivalence.
   Decode u = a and v = alg_fail. The left prior supplies its own A and
   j ∈ k with the read of alg_flow_row(a, fol_zero, A) in D.
4. The same successor law gives j ∈ n. Reapply the same universal at
   j, a, fol_zero, A. The command cannot be a sequence, nor any other
   non-jump constructor. Both jump clauses demand fol_one, contrary to
   fol_zero ≠ fol_one. This proves each rejection by hand.

The right outcome plays no role. Replacing the right command with skip
would leave the left contradiction intact. With flag one the jump step
itself is possible with its matching singleton outcome. Taking j = k
does not establish the required earlier index. A read in another table
cannot instantiate this universal. These are hand controls only.

### Screening and proof profile

Searched Git history across the available refs (639 commits), local comparison sources
and saved evidence, GitHub issue searches, #39 and #383 comments, and
[#380](https://github.com/aabaa/mizar-evo-formal/pull/380) at
`6a833a8c2cc4463614612830d66e21df31a2afa6`. Searches covered the
original names, body, step, prior, jumps and constructor tags. No
equivalent prior attempt was found in those records. The earlier
AlgLoopExits STOP expands the while outcome set. This proof keeps that
formula intact. Configuration decoding, VC construction, runtime unwind,
the child trace restriction and the typed fixture STOPs supply no facts.

Only the [#380 producer](https://github.com/aabaa/mizar-evo-formal/blob/6a833a8c2cc4463614612830d66e21df31a2afa6/formal/source/algorithm_terminal.miz)
blocks at 4–14, 131–303, 574–621, 305–335 and 493–508 are reused intact.
AlgOutcomeTags supplies the two fail-tag distinctions. Its local Gap9
is unavailable as a theorem. AlgSkipFail supplies zero ≠ one.
AlgBodyLast drops n and the universal, so use AlgBodyDef directly.
No terminal example, failed input or open theorem is cited or replayed.
Project the laws separately before specialization as in #380's corrected
proof. The private predicates abbreviate formulas. As in #380, membership
of x in alg_slot(x,parent) unfolds to x = x. It keeps the witnesses
associated during elimination and adds no guard to the original.

[Base #100](https://github.com/aabaa/mizar-evo-base/pull/100) and
[Base #102](https://github.com/aabaa/mizar-evo-base/pull/102) concern
unrelated table transport and restriction. Their intake risk applies.
At [b909a5f](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3996-L4007)
each explicit theorem requires a take, including inside a local claim.
[Replay](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3543-L3651)
consumes a leading existential of matching type per witness. Use exact
set lets, matching assumptions, nested proof blocks and final thus
thesis. The seven blocks have 2, 2, 3, 1, 1, 1, 1 take statements.
The new proofs use actual singleton members, the pair containing {x},
the left outcome A and the two command tags. No filler witness.
See [pinned proof scope](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md#L244-L321)
and the [notation caveat](syntax.miz#L1-L4).

Use [whole universal matching](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L5899-L5968)
for the full step expansion. The final case split uses four alternatives
and one conclusion atom. The history has six conjuncts. Each wrap
application separates the prior differences before using the next ones.
Keep the [six-atom limit](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L4993-L5006).
Stop before invocation for an unsupported inference. Allow at most one
bounded correction of a new, identified failure. Stop on recurrence or
a second failure. No diagnostic repeat, relabeling or partial submission.

### Fixed input and invocation

Use the [#380 skip dependency package](https://github.com/aabaa/mizar-evo-formal/blob/6a833a8c2cc4463614612830d66e21df31a2afa6/formal/source/algorithm_terminal.md#input-custody)
with the entire new entry in place of the old terminal entry.
Use the [formal manifest, lock and empty library](support_direct.md#inputs-and-prior-evidence).
Map formal/ to src/ and preserve LF. Use fol/syntax.miz lines 8–18,
24–27, 172–235 and source/algorithms.miz with `import ..fol.syntax;`
then lines 9–104 and 121–181. Include source/algorithm_flow.miz whole.
In the first package there are 68 definitions and seven theorems by source count.

Development comparator `b909a5faba5cb31877c17e0d6f6359db3972eb55`,
binary SHA-256 `d4f752059d3ae98b2dff32e336921e0898db7e2ed8a49cb0fcd8860c8b4df03d`,
build ID `70ab2d00e6d30c48ab3fd6327c20e947309faa63`.
Use the [isolated invocation](coe_identity.md#reproduction-and-audit)
on CPU 6 with the 1.99.1-x86_64-unknown-linux-gnu toolchain directory
and cached compiler metadata of SHA-256
`38d1dce898371ab5e2e1a88d8499532a2f6f3668debcf44708ebcb06d33ef148`.
Run `cargo-mizar mizar verify --locked --offline --message-format json`
once on both originals, 55 s CPU, 59 s wall and 2 GiB address space.

## First observation and sole correction

At `1529d8f1152876a42fda3a9e0050c4423652870f` the full comparison
started 2026-12-30 07:43:29.657228967 UTC and ended 07:43:30.790425977.
Exit 1, empty stderr, one LF-terminated stdout record.

```json
{"command":"verify","error":"formal: source.algorithm_outside: kernel.theorem.unproved","kind":"command_finished","schema_version":1,"success":false}
```

The post-check matched the binary and all seven package files. Cargo
changed the cache fingerprint and keys. The two output records match in
full. The resulting metadata SHA-256 was
`b808f60334b3309a6e227ecfce035b7575d2961acd7c8d2d00e2ac5f0c2823df`.
Both cache versions are preserved. No claim that rustc stayed unopened.

The CLI gives no failing leaf. Static inspection identified a new risk at
[projection of Children](https://github.com/aabaa/mizar-evo-formal/blob/1529d8f1152876a42fda3a9e0050c4423652870f/formal/source/algorithm_outside.miz#L881-L882).
The definition's u precedes the client's a, whereas the local u follows
that a. The [quantifier IDs](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-checker/src/source_sequent.rs#L3195-L3206)
can reverse the [normalized operands](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6801-L6805)
of u = a and the two sequence codes. [Alpha comparison](https://github.com/aabaa/mizar-evo/blob/b909a5faba5cb31877c17e0d6f6359db3972eb55/crates/mizar-kernel/src/checker.rs#L6557-L6575)
renames bound variables without swapping operands.

The only correction carries the same implication as
[AlgSeqChildrenDef](algorithm_outside.miz#L532-L537) in the third conjunct.
Fold and unfold it locally in the same parameter order, away from the
projection. No new inference or hypothesis. No change to the last row,
the left prior or the originals. Corrected entry SHA-256
`9fc5741b294007affb55999902044d1a60d9d7e418530b74c4bf1cbceaf3246e`.
Keep both targets, all dependencies, command and limits unchanged in a
fresh directory with the original starting metadata. Any failure ends F14.

## Corrected result and saved audit

At `b5068a87953f35d04baa6e9a7fa2395c94e8d092`, tree
`fc50afcd26c8c9daa369cdca939cf568f510d8d0`, the complete corrected
comparison started 2026-12-30 07:45:47.084661323 UTC and ended
07:45:48.225545779. Comparator exit **0**, empty stderr and this single
LF-terminated stdout record.

```json
{"command":"verify","error":null,"kind":"command_finished","schema_version":1,"success":true}
```

The corrected package contains 69 definitions and seven proofs by
source count. Two proofs are #380 dependencies. Three new helpers
establish the tag distinctions, constructor alternatives and
[shared history argument](algorithm_outside.miz#L876-L1048).
The final two specialize it to the original closed statements.
The CLI reports only the package verdict. Neither run identifies
the precise failing inference in the first input.

Both capture scripts exited **1** at their final metadata digest check.
The recorded comparator exits above precede that check. Only
`target/.rustc_info.json` changed among the frozen hashes, identically
on both runs. There was no third invocation.

A separate read-only author audit reconstructed both packages by
declaration name from Git, checked all 14 files, the 12 shared #380
blocks, original statement bytes, plans, commit order, single diff,
binary and raw time, status and stream records. Both compiler output
records matched before and after each invocation. The audit detected
nine in-memory text mutations covering negation, order, flag, index,
history, outcome witness, decoded children, tag and the zero/one citation.
These were never comparator inputs. Audit drafts needed a filter for
unrelated definitions, corrected blank-line boundaries and a match
specific to the new child predicate. The comparator inputs were unchanged.

Local archive `f14-saved.tar.gz` has 53 checked manifest entries, SHA-256
`521f57898f7e44990047072e201e9ff5f2cd59db90e6d8b740daee8a52654a49`.
The Git history retains both proof versions, frozen plans and the raw
verdict text above. The audit shares the binary and captures. An
independent specialist review and signed receipt remain pending.
No standalone local or full-file check, ordinary admission, pilot
execution, R generation or P ⇒ R validation. No changes to G/F,
Kernel, TCB, TG, signatures, pins or holds.
