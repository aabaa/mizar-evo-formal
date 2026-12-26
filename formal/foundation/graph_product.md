# Paired graph relation for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

**Partial result.** Trial 16 checked eight laws of the actual product
relation. The nested value theorem stopped at source intake. The
comparison did not establish the full graph, totality, functionality,
image equality or a new finite-domain theorem. The original statements
and all prior HOLD decisions remain unchanged.

## Construction and checked laws

Write P for [fol_pair](../fol/syntax.miz#L25-L28), R(x,v) for
[fol_value](../fol/syntax.miz#L213-L217), and im for the
[second projection](../../checker/rup_transition.miz#L4999-L5003).
For arbitrary sets A, B, R, S construct

    D = lib_grid(A,B)
    C = lib_grid(im(R),im(S))
    T = paired_cut(D,C,R,S).

The [three new private declarations](graph_product.miz#L4-L22)
decode a candidate value, decode its key, and separate rows inside
the actual outer grid. The construction takes no candidate result,
finite bound, listing, product existence hypothesis or open theorem.

| Index | Linked proof in the [suffix](graph_product.miz) |
| --- | --- |
| 95 | [PlanPairedCell](graph_product.miz#L24-L28) tests a row at any set key and value against both bounds and paired_row. |
| 96 | [PlanPairedKey](graph_product.miz#L30-L33) decodes a key into its two coordinates at arbitrary t. |
| 97 | [PlanPairedImageGrid](graph_product.miz#L37-L42) characterizes P(v,w) ∈ C by two independent FOL preimages. |
| 98 | [PlanPairedImageObjects](graph_product.miz#L45-L50) tests every object of C using the original object preimages and [ec_literal](../../checker/rup_transition.miz#L3645-L3655). |
| 99 | [PlanPairedOutput](graph_product.miz#L54-L59) decodes a value at fixed x,y. R(x,v) and S(y,w) supply their own image bounds. |
| 100 | [PlanPairedObjects](graph_product.miz#L63-L69) tests **every object** p of T by outer grid membership and an encoded paired row. |
| 101 | [PlanPairedCode](graph_product.miz#L72-L76) identifies lib_code with P, including coincident coordinates, and tests pair membership in any grid. |
| 102 | [PlanPairedGridObjects](graph_product.miz#L79-L83) characterizes every object of any grid by two set coordinates and P. |

## Assembly of the map argument by hand

Combining 95, 96, 99 and 101 gives the following equivalence. The
right-hand rows witness membership of P(v,w) in C by 97.

    T(P(x,y),P(v,w))  ⇔  x ∈ A ∧ y ∈ B ∧ R(x,v) ∧ S(y,w).

For [graphs](../fol/syntax.miz#L219-L229) R on A and S on B,
100 and 102 force every object of T to be a pair with key in D
and value in C. Every element of D is itself a set pair. For each
such P(x,y), choose an R output v and an S output w. The equivalence
gives a row at this key. Any other output lies in C, hence is
P(v′,w′). Using the equivalence again, functionality of R gives
v′ = v and functionality of S gives w′ = w. Thus T is functional.

Every value in im(T) belongs to C by the outer grid and pair
injectivity. Conversely take P(v,w) in C. By 97 choose x and y.
[Graph lookup](collection_lemmas.miz#L157-L188) puts them in A and B.
The displayed row puts P(v,w) in im(T). This proves the reverse
inclusion by hand even with repeated outputs. If either domain is
empty both T and C are empty. These deductions do not add checked rows.

**Finite domain.** The sole provider is the full
[#221 proof](https://github.com/aabaa/mizar-evo-formal/blob/032d62a25820e4e13e494016b5a127885cb5b904/formal/foundation/finite_product_full.miz#L453-L504).
Its accepted comparison entry, lines 7460–7511, takes precisely D.
From fol_finite(A) it obtains an actual enumeration by
EcEnumerationExists (314). Applying PlanProductAtEnumeration (324)
with fol_finite(B) establishes fol_finite(D) in the Finite subproof
at 7499–7502 before the existential introduction in 325. This is
prior evidence on processor 6a41df21970ca98c7549e5c134069dd03f91e567.
The new checks 07–08 did not reach collection. No finiteness of an
arbitrary product is assumed. The [finite map](collections.miz#L87-L91)
consequence still needs the graph proof here.

## Exact source map

ASSURE-06/v1 K/Q X-DATA, FOL-01/v1 and LIB-01/v1 after
[#37](../proof-plan.md). Formal parent
`9c95c5a53ea150f8a91d13b19b028ab1c6904887` (#321).
[Specification pin](../../docs/upstream-spec.md)
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, §§10.3 and 13.4,
Chapters 14 and 16, with the [A.9 caveat](README.md#authority-and-reuse).

Keep fixed/vocab07/package intact including [syntax](../fol/syntax.miz)
1–351. Add the complete parent [integers](integers.miz) and
[collections](collections.miz) under src/foundation. For trial 16
concatenate these slices without separators into graph_product.miz
there. Lines are inclusive and byte spans are zero-based, end exclusive.

| Source | Lines | Source bytes | Entry bytes |
| --- | --- | --- | --- |
| [#305 trial 08](finite_image.md#trial-08-source-map) import, code and grid | 1–22 | 0–593 | 0–593 |
| Same, ec_bits, ec_literal and ec_image | 177–194 | 5554–6017 | 593–1056 |
| [graph_product.miz](graph_product.miz) | 1–83 | 0–3597 | 1056–4653 |

Entry SHA-256 `001e6119b4bb3774b63871488c88b658b2e238274f6ef41ba502af4045a8f3f5`.
Only definitions from the #305 assembly enter this final prefix.
The archived [#305](https://github.com/aabaa/mizar-evo-formal/pull/305)
entry matches `eae02684fcc2e6ca6f23c6aefe6d7aa09465227a129611bde241e343cac643ad`.
The first 232,965 bytes of the saved #225 entry match the
[#221 assembly](https://github.com/aabaa/mizar-evo-formal/blob/032d62a25820e4e13e494016b5a127885cb5b904/formal/foundation/finite_product_full.md)
SHA-256 `471a8730e8146439c9d5291bf9f10fbea0bb9495a9144fede7c553f739afb88f`.
No old input was run.

## Unsigned author observations

Fixture processor `8e2656332727cea9d1db689732bab06e8b6cd202`.
Prebuilt fixed/imported SHA-256
`6a240136db489523c06e72bc2c57aca3d4c146cf0ddf7c6c68e6edb5217f63bd`.
Each fresh package used dev-linux3, the fixture environment with
$HOME/.cargo/bin prepended to PATH, offline Cargo 1.100.1, one job,
one thread and GPUs hidden. With FIXED absolute, from each package

```sh
/usr/bin/taskset --cpu-list 6 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$FIXED/imported" foundation.graph_product indexed </dev/null
```

| Trial | Observation |
| --- | --- |
| 01 | Cut and key laws checked (102). |
| 02 | Nested PlanPairedValue stopped at intake. Branch stopped. No graph functionality attempt. |
| 03–04 | Independent shape and range bound with three witnesses, then just T, unproved (103 each). Stopped. |
| 05–06 | Coordinate output existence directly, then via a private predicate, unproved (103, 104). Stopped. |
| 07–08 | Complete #221 plus helpers and finite-domain proof, then #221 plus only the finite-grid proof, both stopped at intake. Stopped. |
| 09–12 | Independent image-grid test checked (103). All-object law with set preimages unproved (104). Object preimages checked (104), then output decoding checked (105). |
| 13–16 | Object test via a private alias unproved (102). Direct separation checked (101), then code equality (102) and object grid test (103). |
| 17–27 | Eleven invalid variants of 16 collected 103 each and were unproved. |

Checks exited 0 with Kernel schema 1, zero registration views and
empty stderr. Intake means exit 1 with
`subset.source.unsupported_or_inconsistent` before a collection count.
Unproved means exit 1 with `kernel.theorem.unproved`. Neither diagnostic
identifies a step. In particular 08 does not localize a provider failure.
Only 16 counts for the delivered proofs.

For hand counterexamples use A = {0}, B = {1}, R = {0 ↦ 2},
S = {1 ↦ 3}, key P(0,1) and value P(2,3). In 17 empty the generic
key bound and in 18 empty the generic output bound. The paired row
survives but the cut excludes it. In 19 the reversed key has no rows,
20 seeks 2 in the wrong image, 21 reverses the second edge and 22
reverses the output pair. In 23–24 the altered outer grids lose the
actual row. Codes P(0,1) and P(1,0) differ in 25 and 27. In 26 use
P(0,0), whose second coordinate misses B. Rejection alone supplies no
counterexample proof.

The unsigned evidence/author manifest indexes all distinct packages,
maps, edits, commands and streams. Shared fixture or tool errors remain
possible. No standalone local check, official-pin or normal acceptance,
independent audit, reusable receipt, original closure, Algorithm or pilot
execution, R generation or P ⇒ R validation. No original definition,
representation, axiom, Kernel, TCB, pin, public signature or qualification
change. Foundation consistency, MML correspondence, review and #39 remain open.
