# Relocating the last row for [#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39)

Two new linked comparison proofs give a concrete relation and its exact
image. **[PlanEnumerationDropOne][target] remains open.** The image can
be correct even if a key has no value or two keys have the same value.

## Construction and proof

[PlanRelocationRows](enumeration_relocation.miz#L35-L74) works for arbitrary
sets E, m, i and B. The private `lib_grid` bounds pairs by m × B, using the
[existing Kuratowski code](collection_lemmas.miz#L118-L128).
The private `lib_relocate` separates the desired pairs inside this product.
Every object in the result equals a [Formal pair](../fol/syntax.miz#L23-L26)
of sets with key in m. For **all** set keys k and values x, lookup holds
exactly when k ∈ m, x ∈ B and one of these clauses holds.

- At k = i, E stores x at m.
- At k ≠ i, E stores x at k.

The product bound applies to both clauses. A last value is read directly
from E, so the construction needs no chosen replacement value or assumed
replacement graph. No row can appear at a key outside m.

[PlanRelocationImage](enumeration_relocation_image.miz#L55-L165) sets
B = A ∖ {y} by the [original object separation][target]. It assumes
[enumeration](collections.miz#L68-L76), [successor](../fol/syntax.miz#L206-L211)
and an actual i ∈ n storing y, the witness supplied by the
[position result](enumeration_position.md). For every **set** x, x ∈ B
iff some k ∈ m stores x in the constructed relation.

Forward membership follows from the product bound. In reverse, an old
position j of x exists by the range of E. Functionality excludes j = i
because x ≠ y. If j ∈ m, take j. If j = m then i ≠ m, so the successor
law puts i in m and the proof takes i. This covers i = m too, since in
that case every surviving position is earlier. For example, deleting a
from [a,b] moves b to key zero. Deleting b keeps a there. For a singleton
there are no surviving rows. These examples are hand checks.

## Comparison scope

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1, Formal parent
`bd4d4103d0c4f0f3ced82ec2760ca1592e350555`. The two complete entries
share 1,178 initial bytes including the private definitions. Each was
checked separately with the three complete parent dependencies
`fol.syntax`, `foundation.integers` and `foundation.collections`. Neither
cites an imported theorem or an open result. The image proof uses the
same definitions directly. No combined import check was made.

The [comparison probe](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
at recorded processor `6a41df21970ca98c7549e5c134069dd03f91e567` had
SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each edition 2026 scratch package ran once offline with GPUs disabled and
60 s each for CPU and wall time. Start times are UTC on 2026-12-25.

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.enumeration_relocation indexed
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" foundation.enumeration_relocation_image indexed
```

| Start | Entry after `foundation.` | Bytes | Collected | Exit and observation |
| --- | --- | ---: | ---: | --- |
| 21:37:49.945390 | enumeration_last | 1,545 | — | 1, `subset.source.unsupported_or_inconsistent` |
| 21:38:37.741008 | enumeration_relocation | 2,585 | 96 | 0, Kernel schema 1, zero release registration views |
| 21:39:45.169207 | enumeration_relocation_image | 5,999 | 99 | 0, Kernel schema 1, zero release registration views |
| 21:42:38.067307 | enumeration_drop_one | 17,862 | 102 | 1, `kernel.theorem.unproved` |

Accepted entry SHA-256 values in table order are
`4e792103240c3a55510ab7bfc0922716fbb20b42fbf0f8e4796120dc2914f615` and
`c15239cdff86dafb9923d9f31039f95a48a804c0de8ea9955a88fe845a685463`.

## Remaining obligations

The two failed inputs are retained only in unsigned [#63 author evidence][audit].
The separate last-value exclusion proof stopped before Kernel checking.
The full assembly extended the exact image entry and used its theorem
in the same module. The diagnostic identifies no failing step. No part
of the added 11,863 bytes receives proof credit.

It remains to check that every selected old key supplies a surviving
value, prove functionality and thus a sequence of length m, exclude
the last value at every earlier key and prove injectivity. The final
proof must combine these facts with the image and set-member guard,
eliminate the position witness and produce both required sets under
the original guards. Without injectivity of E, deleting a from [a,a]
would leave the only new key empty. No additional comparator controls ran.

The [official pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 10, 13, 14 and 16).
Its [notation boundary](README.md#authority-and-reuse) remains open.
No pin run, local-only check, independent audit, reusable receipt,
pilot execution, R generation or P ⇒ R validation. No Kernel, TCB,
axiom, qualification, registration, #188 signature or HOLD change.

[target]: https://github.com/aabaa/mizar-evo-formal/blob/716ada15531e53087dec2e5a79ed1c0a2407c659/formal/foundation/enumeration_drop_one.miz
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/63
