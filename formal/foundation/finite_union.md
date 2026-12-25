# Finite union at a supplied concatenation stage

For [#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39), the
linked comparison Kernel checked [the exact image and conditional union
proofs](finite_union.miz). **General finite union remains open.** Given only
`fol_finite(A) & fol_finite(B)`, the missing step is to obtain readiness
and right offsets for the two actual listings in the same checked entry.

## What the 108-item entry proves

The indices are zero-based. All twelve new definitions are private.

- **105, [PlanUnionInputs](finite_union.miz#L290-L295).** Each original
  [FolFiniteDef](../fol/syntax.miz#L237-L244) gives a sequence and its
  exact image on sets. Write these as E,n for A and F,m for B. There is
  no distinctness condition on either sequence and A and B may overlap.
- **98, [PlanUnionCoverage](finite_union.miz#L53-L117).** Fix a stage
  E,n,F,m,U,c. If U stores x at k ∈ c, coverage gives k ∈ n or a j ∈ m
  with `lib_nat_add(n,j,k)`. The corresponding row equivalence recovers
  x at k in E or at that j in F. This direction needs no offset existence
  premise. [LibConcatDef](collections.miz#L57-L66) alone does not state
  the coverage or position bounds used here.
- **101, [PlanUnionImage](finite_union.miz#L119-L209).** In addition,
  `union_shifts(n,m)` requires an offset k for each j ∈ m at this n.
  The left copy retains its original index. The right copy takes the
  offset of the actual F index. Each copy proves k ∈ c and transfers
  the same x. Together with 98 this gives the exact two-way image for
  every set x. No uniqueness of offsets is used.
- **104, [PlanUnionAtStage](finite_union.miz#L211-L288).** For the two
  finite sets with those listings, U lists the union at length c.
  The [carrier law](finite_union.miz#L5-L10) holds for **every object** x,
  including objects outside both sets. Each member is a set by the
  corresponding input's set-member clause. The proof takes U,c from
  the stage in FolFiniteDef and proves the unchanged
  [LibUnionDef](collections.miz#L120-L125).
- **107, [PlanUnionFromReady](finite_union.miz#L297-L342).** With those
  listings, `concat_ready(E,n,F,m)` and `union_shifts(n,m)`, open the
  supplied stage witnesses together and take `union_carrier(A,B)` for C
  in `ex C being set st lib_union(A,B,C)`. Readiness and shifts remain
  explicit hypotheses for these inputs. The local predicates supply
  neither existence proof.

[Lines 13–45](finite_union.miz#L13-L45) match [#117's predicates](../../tests/parsing/subsettrans/comparison/pc_concat.miz#L150-L230)
at lines 150–161 and 210–230 byte for byte. Lines 298–303 match its
231–236 with `union_pair` for `pilot_members`. This pair set operates on
sets here. The guards U ∈ {E,U}, c ∈ {U,c} and k ∈ {j,k} hold by
reflexivity. The carrier body matches [AlgUnionDef](../source/algorithms.miz#L9-L13).
The comparison [construction rule](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6039-L6047)
requires bounds on both arms of a disjunction. Membership in A and
membership in B each bound x independently. No general product,
induction premise, map operation or duplicate-free enumeration enters.

## Historical source check

The [#117 author capture](https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7830306709)
reports processor `555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4`, local
132 and linked 308 items, Kernel 1, exit 0, with ConcatExistsUnique at
114 and 290 respectively. The [independent PASS](https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7830634978)
and [signed integration receipt](https://github.com/aabaa/mizar-evo-formal/pull/117#issuecomment-7835405190)
are historical evidence. The latter covers `a2469f92478a9dddf74ea8cc6a06ea9398f3b28b`.
See the [earlier receipt checks](../../docs/subsettrans-preservation.md#signed-formal-receipts).
Historical raw stdout was unavailable here. No signatures were revalidated.

I reconstructed only the positive input bytes with `git show` at
`75eabb3e82071ea7dc03bd5de10cc0480f4df762`, tree
`92d51f38171ec50f2cc36f996dbb29c8fc63a7b0`. The [historical script](https://github.com/aabaa/mizar-evo-formal/blob/75eabb3e82071ea7dc03bd5de10cc0480f4df762/tests/parsing/subsettrans/comparison/pc-concat.sh)
and old inputs were never executed. All ranges below are inclusive with
original line endings and no added separators. Use formal/ for library
paths, tests/parsing/subsettrans/ for append and singleton, and its
comparison/ for the other proof fragments. All sources have suffix .miz.

1. For local, concatenate fol/syntax 8–14,24–27,172–235,
   foundation/integers 6–15, foundation/collections 57–66 and
   source/syntax 263–267. For linked, start with source/parsing 1–5.
2. Append source/parsing 177–180, append 315–336,338–373,414–453,551–565,
   singleton 11–189,198–715,1258–1284, then all of nat_add, pc_length
   and pc_concat to each.
3. Both SHA-256 values match the published witnesses. Local
   `b1d294d8b937d6a55c0214e88a6f7663995b8b732802014d0ac47f3d04dbd7ca`,
   linked `0e2c1b565c1af93965026bb6cb7586cc1fe9a727c8a7496aad389c09da1a2c68`.
   The pc_concat file also matches the parent at
   `bf40ea021582f24c7b539600e48ed2e5eab9006efb309c5646db6f50d6459c26`.

After dropping the final semicolon, [original lines 334–336 and 340–342](collection_lemmas.miz#L333-L342)
match pc_concat 925–927 and nat_add 1214–1216 respectively. The latter
is [#111's AddNaturalAddition](../../tests/parsing/subsettrans/addition.md).
The desired connection uses ConcatConstruct at 500–636 while the stage
still carries coverage. AddMember gives natural j from j ∈ m, and
AddNaturalAddition at n,j would supply a shift. This is a source-level
argument only on the current comparison.

## New linked observations

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1. Parent
`33903ba4d8d6bad8ea13ecf586cf420ce8e8602e`, tree
`4f805c6abb27e6918a6a686ea4cad3ae3650470f`. The [specification pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13,
14 and 16, with the [predicate notation limitation](README.md#authority-and-reuse).
The prebuilt [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
records processor `6a41df21970ca98c7549e5c134069dd03f91e567` and binary
SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

Each fresh [formal 0.1.0 package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
used Cargo edition 2021, Mizar edition 2026, empty src/lib.rs and
`cargo generate-lockfile --offline` (formal-only v4). Copy the complete
parent fol/syntax, foundation/integers and foundation/collections from
formal/ under src/ at the same paths. For the accepted entry copy
[finite_union.miz](finite_union.miz) unchanged to src/foundation/finite_union.miz.
Run from the package root with inherited CPU 2 affinity, offline, GPUs
hidden, one Rayon and OpenMP thread and 60 s CPU and wall limits.

```sh
ulimit -t 60
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.finite_union indexed
```

Only the first two attempts used `source.parsing indexed` with complete
foundation/data and source/syntax added. Their common prefix uses the
historical source/parsing 1–5, append 315–336,551–565, singleton
11–189,198–715, nat_add 7–690,708–1189,1212–1236 and pc_concat 5–637,
SHA-256 `36497df8bf81b9d521af7dd38906c0c32820d702c0e530de906f75092fe6346a`.
Each appended a new PlanUnionSupport proof seeking readiness and shifts.
The correction isolated the arithmetic existential via AddExistsDef.
The same refusal recurred, ending this route. No diagnostic identifies
a failing theorem or leaf. No prior proof was changed, credited or
tested alone. No open plan or parsing functor was included.

UTC on 2026-12-25. All inputs loaded and collected. Every exit 0
reported Kernel schema 1, zero release registration views and empty
stderr. Every exit 1 reported `kernel.theorem.unproved` before any
Kernel success, indexed rows or release result.

| Entry | Start → end | Items | Exit | Observation |
| --- | --- | ---: | ---: | --- |
| support | 22:45:55.315 → 22:45:58.353 | 262 | 1 | New support with historical prefix |
| offsets | 22:46:22.323 → 22:46:25.173 | 262 | 1 | Isolated existential |
| coverage | 22:47:14.884 → 22:47:15.488 | 99 | 1 | Direct implication specialization |
| guarded | 22:47:28.802 → 22:47:29.542 | 99 | 0 | Retain membership alongside each copy implication, row 98 |
| image | 22:47:53.762 → 22:47:54.563 | 102 | 0 | Image at 101 |
| stage | 22:48:16.307 → 22:48:17.154 | 104 | 0 | Stage at 103 before grouping source hypotheses |
| ready | 22:49:27.046 → 22:49:27.921 | 108 | 0 | Complete delivered entry |
| nocover | 22:49:37.259 → 22:49:37.990 | 108 | 1 | Omit ConcatCoverDef at line 76 |
| wrongkey | 22:49:38.081 → 22:49:38.808 | 108 | 1 | Take j instead of k at line 190 |
| leftonly | 22:49:38.908 → 22:49:39.670 | 108 | 1 | Replace B by A on the right at line 9 |

The last three controls each change one site in the delivered entry.
For example, [a,a] followed by [a,b] with a ≠ b requires b at key 3,
while key 1 stores a. The left carrier alone loses b. Empty inputs
require no copies from the empty side. These examples are hand checks.

Final entry SHA-256 `083ffbc656c2ff78f7b193251cb13b8b13877e4efd35600aefbbc65a7906dfaf`,
stdout `bd6b6f12b1db2ae0e8d4e5d7d46c02ed98e4a5f838d6ed6afa65e864e9eb0b46`.
The unsigned author capture for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
retains the inputs, streams, commands, times, exits and matching before
and after hashes. Shared probe and capture errors remain possible.

[PlanFiniteSetOperations](collection_lemmas.miz#L394-L396) remains open.
The parent's [intersection and difference](finite_subset.md) await
independent audit and are outside this entry. No local-only or official
pin run, reusable receipt, independent audit, pilot execution, R generation
or P ⇒ R validation. Kernel, TCB, axioms, qualification, #188 signature
and HOLD are unchanged.
