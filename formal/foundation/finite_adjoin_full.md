# Finite adjoin for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

[PlanFiniteAdjoin](finite_adjoin_full.miz#L1032-L1141) proves
`for A, a being set st fol_finite(A) holds fol_finite(prod_adjoin(A, a))`.
The linked comparison Kernel checked this proof at index 118 of 119.
This is unsigned ASSURE-06/v1 author evidence over FOL-01/v1 and LIB-01/v1.
Independent root audit is pending.

## Argument and theorem use

[Finite sets](../fol/syntax.miz#L237-L244) have set members and a listing
R of length n with exact image A. The length and graph come from the
same existential. The guards R ∈ {R} and n ∈ {n} use distinct existing
constructors. Both hold by reflexivity, even when R = n. The one new
private predicate [inc_source](finite_adjoin_full.miz#L1025-L1030)
groups set membership coverage, the sequence and its exact image.

The proof uses the direct construction in the fixed Append prefix.
[PilotMakeSuccessor](finite_adjoin_full.miz#L312) gives m = pilot_succ(n).
[PilotPush](finite_adjoin_full.miz#L515) gives T = pilot_push(R,n,a) as a
sequence of length m with value a at n. If i ∈ n, then i ∉ i, so i ≠ n.
The added ordered pair cannot account for any row at i. This yields both
directions of the old-row equivalence in [LibAppendDef](collections.miz#L47-L55).
[PlanFiniteAdjoinStep](finite_adjoin_full.miz#L835-L1023) applies to
these exact T,m and supplies finiteness. Its image argument covers old
positions and the new key n. Functionality fixes the value at n. Every
object member belongs to A or equals the set a.

The empty listing becomes a singleton. Appending a to [a,a] still lists
exactly {a}. Injectivity is unnecessary. For distinct a,b,c, replacing
[b] by [c,a] loses b. Adding a second terminal payload breaks functionality.
Using length one for [b,a] misses a. These are mathematical controls only.

The same entry preserves [PlanAppendExistsUnique](finite_adjoin_full.miz#L700-L812)
at row 112. The final proof directly cites rows 106, 111 and 116.
The payload in row 112 appears only under nested binders, outside the
[comparison matcher’s inference positions](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6232-L6264).
No direct application of row 112 was tested. No separate successor
module, open theorem or imported proof rule is used.

## Exact assembly

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`.
Offsets are zero-based, half-open byte ranges. Lines are one-based.
The [combined source](finite_adjoin_full.miz) is 37,753 bytes.

| Input | Combined lines | Combined bytes | SHA-256 of included bytes |
| --- | --- | --- | --- |
| sequence_append.miz, all 812 lines including imports | 1–812 | [0,27425) | `b492cc3c7af87791b6c63d9cc4ef27b03bd330d9d40e8ab9b3cf556263cb0078` |
| finite_adjoin.miz, lines 4–214, bytes [183,6205) | 813–1023 | [27425,33447) | `8247e1ac52a85ac9dfa0ece6619282a5129bef6ec871c93d8e0f3755145efe8e` |
| New fragment including leading LF | 1024–1141 | [33447,37753) | `30f74d09204f4fd206d6f44c276a43b48b460ff64830150be772e3d1efb7552e` |

The original step SHA-256 is
`e831c3f7d33c4f06bfb480e4d2f071cde3710b90b0447d5aa0414192e1ddffe9`.
Only two header comments and the import line were removed. The final
entry SHA-256 is `7219ebbb0e8c2acdd2d138f8f6bdf00856da701d81dc35f310953eb935a7a6b5`.
Prior raw logs, manifests and exits confirm 112/113 and 94/95 respectively
(zero-based indices, both exit 0, schema 1, zero registration views).
The combined step is at 116. Neither standalone entry was rerun.

## Linked comparison

[Language pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`,
Chapters 10, 13 and 16, with the [predicate notation caveat](README.md#authority-and-reuse).
The [import probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567`,
prebuilt binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each fresh [formal package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
had Mizar edition 2026, a v4 lock, empty src/lib.rs, complete base
fol/syntax.miz, foundation/integers.miz and foundation/collections.miz
under src, plus src/foundation/finite_adjoin_full.miz. From the package
root with inherited HOME and PATH, offline Cargo, GPUs hidden and one
Cargo job, Rayon thread and OpenMP thread, the command was

```sh
/usr/bin/taskset -c "$cpu" /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.finite_adjoin_full indexed
```

| Attempt | UTC start on 2026-12-25 | CPU | Wall seconds | Exit | Result |
| --- | --- | ---: | ---: | ---: | --- |
| 01 | 22:48:13.422503 | 1 | 1.145 | 1 | 119 collected, `kernel.theorem.unproved`, release unreached |
| 02 | 22:50:53.101563 | 0 | 1.351 | 0 | 119 collected, Kernel schema 1, zero release registration views, empty stderr |

The only repair changed the length guard from lib_row_singleton(n) to
pilot_members(n,n), its justification and comment. Identical guards
can match both witnesses in both roles in the [membership join](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6670-L6714),
potentially exceeding the [six-atom bound](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L4993-L5000).
This explanation is inferred. The diagnostic identified no leaf.
Both before/after manifests match. The root handoff retains both packages,
commands, processor and source hashes, streams and timings under
`evidence/author/{01,02}/`. Final stdout SHA-256 is
`392399007f4d1baece6f3335bce4d1131b3ec36c3bae1fbf6e0965d546a0f5b4`.

This check assumes the comparator's foundation and implementation.
No local-only check, official-pin run, reusable receipt, pilot execution,
R generation or P ⇒ R validation. General finite union, arbitrary product,
Put and registration closure remain separate obligations. No change to
existing sources, public definitions, imports, pin, Kernel, TCB, axioms,
authority, #188 signature or HOLD.
