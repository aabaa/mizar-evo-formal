# Finite map lookup for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked **[PlanLookupExistsUnique](map_lookup.miz#L72-L168)**
at row 95 of 96 (zero based). The declaration matches
[the original](collection_lemmas.miz#L344-L347) byte for byte after removing
`open `. For every set key k, the only premise is `lib_map(R, A)`.
The proof supplies an output and proves equality of any two outputs.
The [present-key helper](map_lookup.miz#L15-L56) at row 92 is part of this
one target. The original file and its open proof body remain unchanged.

## Both branches

The [earlier check](../../README.md#L336-L340) covered absence and left
presence open. The new fragment uses the original
[map and lookup definitions](collections.miz#L87-L99).

- **Present key.** [Graph totality](../fol/syntax.miz#L219-L229) at k ∈ A
  supplies a set x with `fol_value(R, k, x)`. For a result r equal to
  `lib_some(x)`, take x for the existential in the lookup definition.
  [Specialize at that tag and take it as the output](map_lookup.miz#L96-L131).
  The [proof pattern](../../checker/rup_transition.miz#L12281-L12314)
  needs no checker import or premise about a separate read.
- **Present-key uniqueness.** Unpack the two lookups separately. Apply
  functionality at k to the two stored values x and y. With x = y, take
  x as the representative of y in [the tag equality](map_lookup.miz#L44-L53).
  This uses congruence of [lib_some](collections.miz#L6-L13). Neither
  injectivity of the pair code nor separation of the tags is needed.
- **Absent key.** [Take lib_none](map_lookup.miz#L133-L142). For any two
  results the present branch is excluded and [both equal lib_none](map_lookup.miz#L156-L164).
  This includes the empty map. No earlier absent-only proof was rerun.

Three private abbreviations introduce no new premises. The [singleton](map_lookup.miz#L5-L11)
is the definition from `graph_extensional.miz` at `c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69`.
Its membership guard reduces to self-equality for every payload and result.
The [two predicates](map_lookup.miz#L58-L70) expand to the payload existential
of LibLookupDef and the existence conjunct of the target. No original
definition, import or axiom changed. No dependence on #188, enumeration,
finite injection, map updates or an open theorem.

Hand checks include A = {k} with a single row storing x outside A, where
restricting x to A would lose the witness. An empty R on {k} violates
totality. Two distinct values at k violate functionality. Neither malformed
graph satisfies the premise. Static declaration comparisons rejected an
added key guard and a vacuous uniqueness equality. These were source checks
only. No negative comparator case was run.

## Linked comparison and limits

Unsigned ASSURE-06/v1 author evidence for [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
over LIB-01/v1 and FOL-01/v1 at Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The [language pin and notation limits](README.md#authority-and-reuse) remain
`22d63fd0673b9b00e589ef4c363f67ca350277ec`. The prebuilt
[import probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used [comparison revision 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567),
binary SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.

Each fresh [formal package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
contained the Mizar 2026 manifest, v4 lock, empty src/lib.rs, complete base
files fol/syntax.miz, foundation/integers.miz and foundation/collections.miz
under src, and only the new src/foundation/map_lookup.miz entry. The six
shared files match the supplied remove-graph package. Each invocation ran
from its package root on one idle sampled CPU with GPU visibility disabled,
Cargo offline, Rayon and OpenMP set to one thread and hard limits of 60 s
each for CPU and wall time.

```sh
/usr/bin/taskset --cpu-list "$core" /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$imported" foundation.map_lookup indexed
```

| Attempt | UTC on 2026-12-25 | CPU | Items | Exit | Observation |
| --- | --- | ---: | ---: | ---: | --- |
| 01 · lines 1–56 | 22:27:25.154159–22:27:25.158537 | 22 | — | 1 | Cargo absent from PATH, OS error 2 before load |
| 02 · same prefix | 22:27:42.348021–22:27:43.085141 | 23 | 93 | 0 | Kernel schema 1, zero release registration views |
| 03 · direct tag | 22:28:17.188472–22:28:17.842330 | 23 | 96 | 1 | `kernel.theorem.unproved`, no step identified or release result |
| 04 · named output | 22:28:40.299769–22:28:41.113003 | 23 | 96 | 0 | Kernel schema 1, zero release registration views |

Attempt 02 restored the installed Cargo path and HOME. The only proof
repair replaced direct use of the compound tag in the payload argument
with the named result and specialization above. The diagnostic in 03
does not establish which step failed. The final sequence has 91 definitions
and five theorems, including three from fol.syntax. The two new proof blocks
are recorded in `steps 92` and `steps 95`. All input and tool hashes agreed
before and after each invocation.

| Final evidence | SHA-256 |
| --- | --- |
| map_lookup.miz (5,787 bytes) | `0f6ec6ed9dd4f7b69a17627606f60b8e114e1e0a73f4efaaeede96ad0c98362d` |
| 04 input manifest | `4fa6f71cb8a9f07f90666816542fb70445cc74ae1705837954677b13a6be8ebc` |
| 04 raw stdout | `c3dad9d8c9a513b8263773db5d3bdc53b1485f9ce1717b87af583d3422ba98fb` |
| 04 raw stderr (empty) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| RAW_SHA256SUMS (all attempts and provenance) | `80a0973d89d7194aa92c36910963b4cedaea144c5578c1a43cc4994b68fce109` |

The original draft uses `consider` and separate conclusions outside this
[collector's proof profile](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3166-L3279).
This is a static observation. The complete original module was not checked.
Official-pin checking and independent audit remain outstanding. No separate
local check, reusable receipt, pilot execution, R generation or P ⇒ R
validation. The Kernel, TCB, release policy and project status are unchanged.
