# A nonzero row after assignment

[Request in #60][request] · [mainline comparison][processor] · [release transcript](comparison/assignment.txt) · [extracted comparisons](state.md)

**The original uncited assertion closes on the unchanged [#104 input][base].**
The comparison processor checks the pre-write theorem application and
the local update together. It needs neither of the intervening assertions.
Of the four original goals tracked in [#104](transfer.md), this closes
one. Projection, limits and binding still stop at collection.

| Check in the [revised Algorithm](terms.miz#L444-L464) | Evidence | Result |
| --- | --- | --- |
| [450](comparison/assignment.txt#L51-L56) | Both normal exits of the serial choice, PilotSelectionDef at slot 222 | p belongs to the selection |
| [453](comparison/assignment.txt#L57-L62) | PilotOpenRowNonzero 201, using PilotOpenRowDef 190 and FolZeroDef 0 | Constructor value differs from zero |
| [455](comparison/assignment.txt#L63-L68) | Actual write and PilotWritesDef 214 | The new row belongs to pilot_writes |
| [457](comparison/assignment.txt#L75-L80) | The pre-write theorem instance and the same goal after the write | Current row differs from zero |
| [444, 458, 461](comparison/assignment.txt#L99-L116) | Tag classification, chosen membership and final binding | Unsupported at collection |

## What the processor proves

Let E denote the constructor at the current g, a, t and p.
[O §§20.1.4][assign] and [20.13.3][vc] require evaluating E before
the write, preserving the other bindings and giving row the new value.
The [independent assignment rule](../../../formal/source/algorithms.md#reference-vc-judgment)
applies the substitution to the continuation. Here E reads no row.
For any old row and any successor r = E, E ≠ 0 implies r ≠ 0.

The collector in `crates/mizar-checker/src/source_sequent.rs`
(lines 3828–4054) walks back in the same statement list to the
write. It checks the mutable destination by binding identity, evaluates
the RHS with the old bindings and substitutes that value in the selected
goal. For this bare inequality it also reads the cited assertion
immediately before the write. The Kernel in `crates/mizar-kernel/src/checker.rs`
(lines 5704–5726) checks the producer
and requires the first conjunct to instantiate that theorem and both
conjuncts to coincide. The release call in
`crates/mizar-proof/src/status.rs` (lines 89–138) checks graph
freshness and policy. At [#104 bytes 26570–26593](comparison/assignment.txt#L7-L12)
both conjuncts say E ≠ 0. The intervening membership and transfer
assertions supply no premise. This is a local check. The enclosing
path, prior assertion sequence in general and loop reachability have
no certificate here.

The [separate membership check](comparison/assignment.txt#L1-L6)
substitutes E for **both** row occurrences. Expanding
[PilotWritesDef](tables.miz#L272-L278) reduces the requirement to E = E
twice. There is no transfer equality in this argument.

## Branch exit and binding

The [only executable edit](terms.miz#L447-L450) names the original tag
read at the same point before the test, with no intervening write to I
or t. The test uses an ordinary immutable binding. The later ghost
recomputation is removed. All earlier assertions, the constructor write
and the contracts are preserved. The checkpoint after the conditional
cites [PilotSelectionDef](tables.miz#L373-L380). Its set is bounded by
{o, s} under [O §10.3.2][means]. On the taken branch the processor checks
o belongs when tag is src_object. On fallthrough it checks s belongs
otherwise. Neither case assumes a recognized tag.

[PilotSelectionBinding](tables.miz#L382-L408), slot 223, checks locally
and through imports. Given either permitted tag, selection membership
and write membership, it projects the two facts using slots 222 and 214,
takes p as the witness to the recognized choice and applies
[PilotBindingDef](rows.miz#L13-L18) at 191. Tag separation is unnecessary
for this direction. The Algorithm still owes tag classification and
the link to the nested tag expression in the original binding assertion.
The two memberships have **separate** checks. The processor never uses
one site's success as an assumed premise of another.

The direct proof of nonzero no longer needs pilot_writes, pilot_hits,
PilotWriteTransfer or an intermediate membership. The conditional
binding proof uses pilot_writes but bypasses pilot_serial, pilot_chosen,
pilot_bound_rows and PilotBindingTransfer. Keep the earlier assertions
as controls. A valid equality between two empty sets still establishes
no membership.

## Controls

* [Reset](comparison/assignment.txt#L13-L37) changes only the write to
  zero. On both versions membership and nonzero fail in the Kernel.
  The post-write conjunct becomes 0 ≠ 0. The isolated equality still
  passes, as does the binding equality after the serial exchange.
* [Selection](comparison/assignment.txt#L135-L171) fails for a wrong
  initializer, wrong taken assignment or both. With tag = src_object
  and o ≠ s the swap chooses s. With a notation tag it chooses o.
  Nonzero and the candidate equality survive. The original binding
  predicate stops at intake on both programs. The separate
  [#161 path tests](state.md#which-serial-was-written) reach Kernel
  rejection at binding with distinct candidate rows and prove its
  negation. Only those extracted cases earn that result.
* [Prior evidence](comparison/assignment.txt#L172-L205) fails in the
  Kernel for two identical false goals, a different cited theorem,
  a broken producer proof or a different serial in the RHS. In the
  last case the new row is still nonzero but this evidence no longer
  matches. Omitting the citation or write stops at collection.
* [Old values and skipped assertions](comparison/assignment.txt#L206-L229)
  distinguish the old row in both the pre-write proof and RHS from
  copying the old row itself. The first passes. The copy fails.
  Substituting tag for the last row argument of the intervening
  membership fails that check. The later direct proof still passes.
* [Three weaker mathematical inputs](comparison/assignment.txt#L230-L247)
  omit classification, selection or the write respectively. Each
  corrupts the final theorem and fails producer replay. A third tag,
  a swapped serial or an arbitrary zero row defeats the corresponding
  implication under the intended interpretation.

## Reproduction and scope

O remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`, the strict pair
remains E `9a1ca42bbf29c1658fd166f067527a658d2b3b9e`. Comparison
uses the exact Git tree `3d4e7fbf96e37901f706a7129a08789c91f7b883` atop
[#160](https://github.com/aabaa/mizar-evo/commit/5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97).
The launcher archives this tree directly. Fetch the comparison commit
identified in the PR so that Git has its tree. Use Formal history
through [10ee5ad5][base], the processor Git objects, cached dependencies
and Rust and Cargo 1.99.1. All 40 external probe dependencies matched
the processor lock by name, version, source and checksum. The CLI uses
the archived lock directly.

```bash
export UPSTREAM=/path/to/mizar-evo LC_ALL=C CARGO_PROFILE_DEV_OPT_LEVEL=1
bash tests/parsing/subsettrans/proof-checks.sh --pilot-assignment
```

The [recipe](comparison/assignment.sh) checks both sorted package
listings, then compares every revised source with the checkout.
Only terms and tables differ among 29 sources. The revised listing
SHA-256 is `3b8ae8e9fa8c2f81bf4b64b51697d9b5d5fe25184aa52a693d5b191ed913374e`.
The [launcher](comparison/application.sh) selects complete assertions by
starting byte. The printed scratch directory retains raw streams and
statuses. [Mutations](comparison/site-check.sh) are reconstructed from
the recipe. Of 41 site calls, 17 succeed, 16 fail in the Kernel and
eight stop at collection. Only the eight successes on the unmodified
revised graph count here. Shared loader, fixture snapshot, checker and
Kernel defects could affect multiple observations. No proof artifact
was issued.

| Stage | Strict result |
| --- | --- |
| Mathematical proofs | 224 items in each of the local and linked checks, one new helper. 124 cumulative helpers and 18 originals in place. |
| References | 504, 1077, 377, 118 across whole, terms, reference and check. The Algorithms cite 66 helpers in 119 occurrences. |
| Comparison API | **5/66** theorem applications, two definition memberships, one uncited closure. No second credit for the same theorem or for the standalone binding proof. |
| Ordinary CLI and whole entry | Strict verify stops at `source.parsing: kernel.definition.existence`. Selected typing stops at `algorithms.unsupported_source_types`. |
| Loops and normal returns | **0/3** and **0/2**. |
| Strict execution, independent R, integrated P ⇒ R | **0**, **0**, **0**. M1c and G3 remain unmet. |

[request]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7810329803
[base]: https://github.com/aabaa/mizar-evo-formal/blob/10ee5ad5cd90cc5734509acbdf14948bb9a69c34/tests/parsing/subsettrans/terms.miz#L441-L463
[processor]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7810321417
[means]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L159-L180
[assign]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L248-L273
[vc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#L1668-L1722
