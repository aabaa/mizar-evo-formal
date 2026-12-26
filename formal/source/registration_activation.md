# Registration activation and source order

The linked comparison Kernel checked the [exact candidate](registration_activation.miz#L117-L215)
for [TypActivationNoRetroactivity](type_registration_lemmas.miz#L108-L111)
at zero-based row 69 of 70. This is unsigned author evidence for
[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) and
[#63](https://github.com/aabaa/mizar-evo-formal/issues/63), covering the
set-only SRC-03/v1 statement over FOL-01/v1. **The original typed module
remains unverified.** Its open declaration is unchanged.

## Argument

For a stored row `fol_value(P, r, i)`, the proof shows that membership of
r in A would force i into site. This contradicts the original last premise.

1. [Order and activation](registration_activation.miz#L125-L142) give the
   exact domain L of P and the activation equivalence at r. Keep L fixed.
2. [PlanGraphLookup at the stored row](registration_activation.miz#L146-L173)
   puts r in L. The defining equivalence for L excludes r from imported.
3. [Activation at r](registration_activation.miz#L174-L207) must therefore
   supply j in site with `fol_value(P, r, j)`. Apply the same lookup theorem
   to both rows in the same graph over L. Functionality gives i = j.
   Take j itself as the representative of i in site.
4. [Discharge j and then L](registration_activation.miz#L210-L215).
   Each singleton guard follows from `lib_members(x, x)` by reflexivity.
   The two new private predicates name the domain equivalence and the
   earlier-position existential. Neither introduces an assumption.

At i = site the strict test fails for a natural site. At an earlier i,
a justified local key can be active. A visible import can be active even at
site zero, but it cannot have a stored local position. These are hand
checks against [the selected fragment](types-registration.md#obligations-activation-and-inhabitation)
and [§17.1 at the language pin](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md#171-overview).
The proof retains finiteness, naturalness and order clauses unchanged.
It does not establish correctness evidence for J.

## Source and prior evidence

The four source files at Formal `94a252c69d40df8a67623819ed0169b890e5fdd4`
match the supplied parent `45f2474b99a9a1d241c8aca143507176841d5270` byte
for byte. The additions for finite union are unnecessary here.

| Rows | Source in the scratch package |
| --- | --- |
| 0–59 | Complete [fol.syntax](../fol/syntax.miz), the sole import |
| 60–61 | [TypOrderDef and TypActivationDef](registrations.miz#L100-L120), all 935 bytes including comments and separator |
| 62–66 | [Original graph proof block](../foundation/collection_lemmas.miz#L115-L188), 2,454 bytes including PlanPairInjective and PlanGraphLookup |
| 67–68 | [Private abbreviations](registration_activation.miz#L103-L115) RegLocalKeysDef and RegEarlierDef |
| 69 | Original 194-byte theorem header after removing only `open ` and the final semicolon and LF for the proof block |

The saved [#40 intake](https://github.com/aabaa/mizar-evo-formal/blob/897e7a02cd390e53282e9ae739264c10c497a9f1/tests/capabilities/assure07/results.json)
contains both definition bodies and the identical open statement.
Syntax failed before proof checking. [#174](https://github.com/aabaa/mizar-evo-formal/pull/174)
covers enumeration. The searched #39 inputs and transcripts contained
no accepted copy of this target. The [historical graph check](../../tests/parsing/subsettrans/offsets.md#what-moved)
places lookup at row 104. Its source matches the [introducing revision](https://github.com/aabaa/mizar-evo-formal/blob/0692b339f022f57bdd5b709d117277029a1a296c/formal/foundation/collection_lemmas.miz#L115-L188)
and the saved #39 collection source at `c772eda64cf76ccc9a9c72d4f1f8fb08d4777d69`.
The new entry checks that proof in place and cites row 66 twice.
No standalone replay or typed import attempt was made.

## One comparison run

The prebuilt [processor #158](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
import probe had SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
The fixture used the prior registration comparison's unchanged Cargo
manifest (Mizar edition 2026), v4 lock and empty src/lib.rs. The two Mizar
files were src/fol/syntax.miz and src/comparison/registration_activation.miz.
From that package root, with Cargo offline, GPUs hidden and one thread
each for Rayon and OpenMP, the command was

```sh
/usr/bin/taskset --cpu-list 2 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$imported" comparison.registration_activation indexed
```

On 2026-12-26 from 02:52:57.979764 to 02:52:58.561263 UTC the probe exited
0 in 0.581 s wall time with empty stderr. It reported 70 collected items,
Kernel schema 1 and zero release registration views. The candidate SHA-256
is `6d4072dd88b61153aecf55bc9f4d3b3abdc2743369d3477fe0f2e622a7a2a485`.
Before and after snapshots match. The author evidence under
`author/01-original/` retains the exact package, invocation, streams and
hashes. The raw manifest SHA-256 is
`4437c863ff04b87337e80ea1912e5682113070f94cd2578ae3f16cc2670973a1`.
Six static byte comparisons detected changed premises, conclusion, order,
activation and lookup. No negative processor run was made.

Independent audit and official-pin checking remain open. The probe uses a
fixture snapshot and the comparison Kernel's built-in basis. It issues no
reusable receipt. No registration admission, closure result, separate local
check, pilot execution, R generation or P ⇒ R validation follows.
