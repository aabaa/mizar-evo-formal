# Successor monotonicity for #39

The [original implication](successor_monotone.miz#L176-L242) passed the
comparison Kernel in an 80-item entry at row 79 (zero based). For successors
p of a and q of b, the sole order hypothesis is `a in b or a = b`.
The proof derives `p in q` in the strict case and `p = q` in the equal case.
This is unsigned ASSURE-06/v1 author evidence against FOL-01/v1 at Formal
`eb8f502223f71ef7d01394ebb65c7705458f2efd`. See the [issue argument][plan],
[review direction][review] and [earlier unproved input][old].

## Proof dependencies

1. [PlanNaturalSubsetMinimum](successor_monotone.miz#L5-L41) works for any
   nonempty A ⊆ q with q natural. Specialize [#193][extrema] at q and A,
   apply the two guards and project the minimum from both extrema of the
   same A. The representative B = A fixes the carrier. No naturalness of A
   or cut definition occurs in this comparison.
2. [PlanStrictCutMinimaInhabited](successor_monotone.miz#L43-L104) uses two
   new private definitions. `plan_minima(A)` separates the objects z of A
   with z = x or z ∈ x for every set x ∈ A. `plan_inhabited(S)` requires
   a **set** member of S. Together they express the exact minimum existential.
   [FolSuccessorDef](../fol/syntax.miz#L206-L211) gives naturalness of q.
   [#196](successor_cut.miz#L35-L83) supplies both guards for
   A = `plan_successor_cut(a, q)` because b belongs to the cut.
3. [PlanCutMinimumLeast](successor_monotone.miz#L106-L110) unfolds
   `PlanMinimaDef` and `PlanSuccessorLeastDef` at the same m. The [named existence proof](successor_monotone.miz#L112-L141)
   takes precisely that m. This separately checks the statement of
   [the old minimum attempt](../../tests/capabilities/successor-cut-minimum/minimum.miz)
   with a new derivation.
4. [PlanSuccessorInFromMinima](successor_monotone.miz#L143-L174) uses
   the same conversion while m is still in scope. It applies
   [PlanLeastCutSuccessorIn](successor_cut.miz#L366-L401) at m. The two
   inclusions and extensional equality m = p are its #198 dependencies.
   In the final entry, row 78 cites conversion 77 and membership 67.
   [The strict branch](successor_monotone.miz#L190-L212) cites 76 and 78,
   discharging inhabitedness from the original hypotheses. It does not
   require the separate named existential corollary. [The equal branch](successor_monotone.miz#L213-L236)
   compares all objects using the two successor laws and takes p as the
   representative with the members of q.

Hand checks only. With a = 0 and b = 2 the cut in 3 contains 1 and 2,
so selecting b would give the wrong minimum. With a = b = 0 the cut is
empty and strict membership fails. With a = 1 and b = 0 the conclusion
fails without the order hypothesis. Removing nonemptiness from step 1
would require a member of the empty set.

## Measured scope

The [new source](successor_monotone.miz) is a same-entry fragment. The
[comparison collector][collector] limits imported theorem citations and
the cut symbols are private. Each entry linked the complete parent
`fol.syntax` and placed all theorem dependencies in one module.
No standalone check of the fragment, imported theorem reuse, reusable
receipt or flattened local check is claimed. The six successful entries
establish six distinct new theorems. Repeated dependencies count once. No historical comparison was repeated.

The supplied [comparison processor][processor] was
`6a41df21970ca98c7549e5c134069dd03f91e567`, executable SHA-256
`f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
All eight distinct inputs ran once on 2026-12-25 UTC, offline on CPU with
a 60 s CPU limit and the following command in each package.

```sh
timeout --signal=KILL 60s "$imported" foundation.successor_monotone indexed
```

Pass means loaded, collected, Kernel schema 1, release registration views
0, exit 0 and empty stderr. Both refusals loaded and collected, then
returned `kernel.theorem.unproved`, exit 1. Neither reported a failing
row or step. The direct existential elimination and the stronger
leastness-and-membership attempt are preserved only in the separate
author evidence. Neither failed body occurs in the retained source.
The prior 71-item input and its evidence remain unchanged.

| Entry | Start → end UTC | Collected | Result | Entry SHA-256 |
| --- | --- | ---: | --- | --- |
| general | 21:38:03.209306 → 21:38:03.745519 | 66 | Pass | `bfa3a47d26729240591f3d05c60ca4e9da831ca8c09b30ba94d4bbf4570b8336` |
| cut | 21:39:10.751237 → 21:39:11.339850 | 72 | Pass | `92b5b2eda8e445528c9b4ffca8e90b96fab7ad2020a554eb381401da1c90b814` |
| conversion | 21:40:02.732843 → 21:40:03.248762 | 64 | Pass | `8561adf1c6d1b79c16a21e247857de33360698c9fd7d6dec37a770f1757e1b1a` |
| named | 21:40:26.854616 → 21:40:27.480217 | 75 | Pass | `d9c4770626a21f2847bb74af01f5705f9d224830bb61faa30772a90f1ea22849` |
| strict | 21:41:10.317192 → 21:41:10.999137 | 81 | Unproved | `76347fdbdfa802487db685e170029b4309ccbb5ddbf615dbe6384151b463dfef` |
| identified | 21:41:45.638483 → 21:41:46.279924 | 79 | Unproved | `c827b6dc253b913dbea801c97cf31ea98d97dc99ba8af281dd4aad532baff190` |
| elimination | 21:42:46.925617 → 21:42:47.588722 | 70 | Pass | `248d06c029083eeefaf6f80e8524f689a6b04b85aec847e77f9f5eb642fcc138` |
| monotone | 21:43:14.480084 → 21:43:15.290980 | 80 | Pass | `1e57a810b01ba98ae3d6cb6ee25038838c50478edc2e6970abb923dcd08371f1` |

## Exact accepted inputs

Use the [#196 package](successor_cut_evidence.md#reproduction-and-raw-identity)
with the entry at `src/foundation/successor_monotone.miz`. Only this entry
changes between comparisons. The unchanged `src/fol/syntax.miz` has SHA-256
`1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c`.
The expressions below concatenate bytes with zero-based, end-exclusive
slices. LF is one newline byte. Alongside the two Mizar files use empty
`src/lib.rs` and these two UTF-8 files with LF endings including the last line.

`Cargo.toml`

```toml
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
```

`Cargo.lock`

```toml
# This file is automatically @generated by Cargo.
# It is not intended for manual editing.
version = 4

[[package]]
name = "formal"
version = "0.1.0"
```

- C is the entire [#198 source](successor_cut.miz), 11,207 bytes.
  Its first 2,426 bytes are #196 and C[4181:4410] includes the private
  leastness predicate and trailing blank line.
- E is the 1,518-byte [#193 source][extrema] at
  `002eee9c3eb36565c5fd97983bd76acdce6e29cb`, SHA-256
  `abd236806961c4c5ce8249c3e8f022d8f16c29c1c01c8ac7f7deb2c833c22d6c`.
  E[183:1335] omits the import and stops before the maximum projection.
  No #194 extension is used.
- S is [the new fragment](successor_monotone.miz), 7,773 bytes, SHA-256
  `0efaf9c28c5ad4b7f5a196c3905acc97f7b36f369771125710bfe9cc9548efa2`.

```text
general     E[:1335] + S[:1333]
cut         C[:2426] + LF + E[183:1335] + S[:3475]
conversion  C[:370] + C[4181:4410] + S[1533:1733] + S[3476:3734]
named       C[:2426] + LF + C[4181:4410] + E[183:1335] + S[:4725]
elimination C[:370] + C[2427:] + S[1333:1733] + S[3475:3735] + S[4726:5865]
monotone    C + LF + E[183:1335] + S[:3735] + S[4726:]
```

The final 19,142-byte entry preserves the entire #198 prefix. The separate
named entry and final entry together cover the retained declarations.
The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10, 14 and 16),
untested here. The [notation limitation](README.md#authority-and-reuse)
stands. No change to axioms, Kernel, TCB, qualification, #188 signature
status or HOLD/NO-RETEST. No pilot execution, R generation or P ⇒ R
validation. Independent audit is pending and #39 remains open.

[plan]: https://github.com/aabaa/mizar-evo-formal/issues/39#issuecomment-8031532509
[review]: https://github.com/aabaa/mizar-evo-formal/pull/198#issuecomment-8076954949
[old]: successor_cut_identification_evidence.md#independent-proof-of-strict-cut-minimum-remains-unproved
[extrema]: https://github.com/aabaa/mizar-evo-formal/blob/002eee9c3eb36565c5fd97983bd76acdce6e29cb/formal/foundation/natural_extrema.miz
[collector]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3081-L3164
[processor]: https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567
