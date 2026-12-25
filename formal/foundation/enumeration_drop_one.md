# Removing one value from an enumeration ([#39 P0](https://github.com/aabaa/mizar-evo-formal/issues/39))

The linked comparison Kernel proved [PlanEnumerationDropOne](enumeration_drop_one.miz#L638-L812)
under the [original hypotheses][original]. If E enumerates n onto A, n is
the successor of m and y ∈ A, there are sets B and F such that **for every
object** x, x ∈ B iff x ∈ A and x ≠ y, and F enumerates m onto B.
The statement matches the draft after removing `open` and its terminator.

## How the witnesses work

Use the [position argument](enumeration_position.miz#L26-L33) to find i in n
storing y. Separate B inside A and take F to be [the relocation](enumeration_relocation.md)
on m × B. Key i reads from m and every other key reads from itself. The proof
establishes the full lookup equivalence from the private definitions.

| Combined proof row | Argument |
| --- | --- |
| 98 | [Image](enumeration_drop_one.miz#L56-L165) is the unchanged #201 proof. Every surviving value has an old position. If that position is m, the value moves to i. |
| 99, 102 | [Survival and totality](enumeration_drop_one.miz#L167-L377) use the actual graph value at a key t distinct from i. Taking t as its position proves range membership. Guarded injectivity excludes y. At the hole, m differs from i because i ∈ m and m ∉ m. |
| 103 | [Functionality](enumeration_drop_one.miz#L379-L465) follows because both values come from the same old key in either branch. |
| 104, 105 | [Freshness and injectivity](enumeration_drop_one.miz#L467-L622) use both original key guards. A collision with the last value would give a member of m equal to m. Thus two outputs storing that value must both be at i. Otherwise both are old rows and source injectivity applies. |
| 108 | The product supplies the pair coordinates. Naturalness, set membership of the domain, totality and functionality give the sequence. Combine its image and injectivity with the carrier guard, take B and F, then eliminate the position witness. |

[PlanGraphLastValue](enumeration_last_value.miz) independently proves existence
at m from graph and successor alone. The combined proof already gets that
value from survival when needed. It uses neither an all-row injection
assumption nor an imported theorem citation. The first 5,999 bytes are the
complete #201 image entry. Four private predicates name survival at a key,
occupancy, the image clause and the two source conditions. No shared
definition changed. Earlier results receive no additional proof credit.

Hand checks give empty witnesses for a singleton. Deleting a from [a,b]
moves b to zero, while deleting b keeps a there. Without injection, deleting
a from [a,a] would leave key zero without a surviving value.

## Linked comparisons

ASSURE-06/v1 over LIB-01/v1 and FOL-01/v1, Formal parent
`4fe143850c3306aee9eb4369488fcd1f9574c4d8`. Each fresh edition 2026
package contained the full parent files for `fol.syntax`, `foundation.integers`
and `foundation.collections`. Last-value imports only the first. The other
entries import syntax and collections. The [probe](../../tests/parsing/subsettrans/offsets.md#reproduction-and-scope)
used recorded processor `6a41df21970ca98c7549e5c134069dd03f91e567`,
binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each invocation ran offline on CPU with 60 s limits for wall and CPU time.
The command from each package root used the entry suffix in the table.

```sh
/usr/bin/timeout --signal=KILL 60s "$COMPARISON_PROBE" "foundation.$ENTRY" indexed
```

| Start UTC, 2026-12-25 | ENTRY | Bytes | Items | Exit | New proof row |
| --- | --- | ---: | ---: | ---: | ---: |
| 21:50:58.000553 | enumeration_last_value | 927 | 61 | 0 | 60 |
| 21:51:15.788501 | enumeration_freshness | 1,502 | 92 | 1 | — |
| 21:51:29.514184 | enumeration_freshness | 1,508 | 92 | 0 | 91 |
| 21:51:59.213700 | enumeration_functionality | 3,776 | 96 | 0 | 95 |
| 21:52:40.595068 | enumeration_survivor | 2,811 | 95 | 0 | 94 |
| 21:53:26.662029 | enumeration_totality | 8,711 | 102 | 0 | 101 |
| 21:54:10.651536 | enumeration_injectivity | 6,001 | 97 | 0 | 96 |
| 21:55:57.274252 | enumeration_drop_one | 27,844 | 109 | 0 | 108 |

Every exit 0 recorded Kernel schema 1, zero release registration views and
empty stderr. The combined entry SHA-256 is
`f332803328d00f035344ac35191ff91e6cf628781137c8e1075847dbaeab493f`.
It contains all five accepted intermediate proofs verbatim. The independent
last-value entry SHA-256 is
`9c0fd37eb15b3841da3fc88dc797b9b9881a34bb5af3a458e36b56bf45a273c2`.

The first freshness input reached `kernel.theorem.unproved` with no leaf
identified. The correction specialized the complete guarded law in binder
order m,k and cited both memberships explicitly. This avoids an equality
ordering mismatch in [instance matching][instance]. The failed input
receives no credit. Neither earlier #201 failure was rerun.

These are unsigned [#63 author observations](https://github.com/aabaa/mizar-evo-formal/issues/63).
Independent audit and the broader #39 obligations remain open. The
[official pin](../../docs/upstream-spec.md) `22d63fd0673b9b00e589ef4c363f67ca350277ec`
(Chapters 9, 10, 13, 14 and 16) was unchanged and unrun. Its
[notation limitation](README.md#authority-and-reuse) remains. No local-only
check, reusable receipt, pilot execution, R generation or P ⇒ R validation.
Kernel, TCB, axioms, qualification, #188 signature and HOLD are unchanged.

[original]: https://github.com/aabaa/mizar-evo-formal/blob/716ada15531e53087dec2e5a79ed1c0a2407c659/formal/foundation/enumeration_drop_one.miz
[instance]: https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6234-L6265
