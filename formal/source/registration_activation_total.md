# Existence and uniqueness of the activation set

The linked comparison Kernel checked [TypActivationExistsUnique](registration_activation_total.miz#L418-L550)
at row 77 of 78. This is one set-only SRC-03/v1 proof over FOL-01/v1 for
[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39).
It uses exactly the positive form of the [input check in trc_active](../../tracer/typing.miz#L189-L205).

```text
typ_order(R, imported, P) & fol_finite(J) & fol_subset(J, R) & fol_natural(site)
```

Under these four conditions there exists A satisfying
`typ_activation(R, J, imported, P, site, A)`, and any A and B satisfying
that same relation are equal. [TypActivationDef](registrations.miz#L112-L119)
itself requires finiteness of the output. No hypothesis about an output
or the authenticity of J enters the input check.

## Proof

1. [Separate inside J](registration_activation_total.miz#L403-L416).
   Retain an object p in J when some set r equals p and either r belongs
   to imported or there exists a set i with `fol_value(P, r, i)` and
   i ∈ site. The equality lets the position test use a set key.
2. [Construct the witness](registration_activation_total.miz#L428-L469).
   Object membership gives the subset of J required by PlanFiniteSubset.
   For a set z, substitute z for its equal representative in the forward
   direction and take z itself in the reverse direction. The resulting
   equivalence and finiteness hold for the same separated set.
3. [Compare arbitrary outputs](registration_activation_total.miz#L470-L550).
   Both activation laws give the same test at every set z. By
   [FolFiniteDef](../fol/syntax.miz#L237-L244) each output has
   [set representatives for all object members](../fol/syntax.miz#L172-L177).
   For p ∈ A take z = p in A, transfer z to B and substitute back.
   Starting in B gives the reverse inclusion. Extensionality now applies
   to the equivalence for every object.

For example, empty J forces the empty output. At site zero no local
position qualifies, but a visible import in J does. A key absent from J
cannot qualify even when imported. Duplicate local positions for
distinct keys violate TypOrderDef and fall outside the theorem.
These are hand checks against the [fragment](types-registration.md#obligations-activation-and-inhabitation).

## Exact comparison input

Formal parent `33903ba4d8d6bad8ea13ecf586cf420ce8e8602e`, tree
`4f805c6abb27e6918a6a686ea4cad3ae3650470f`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec` (Chapters 9, 10,
13, 14, 16 and [17 §17.1](https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md#171-overview)).
The fixed source and 1,832 saved source and stream files searched
contained no accepted equivalent. [#226](https://github.com/aabaa/mizar-evo-formal/pull/226)
proves exclusion of future local positions. Its proof is absent here.

| Zero-based rows | Checked source |
| --- | --- |
| 0–59 | Complete [fol.syntax](../fol/syntax.miz), the only import |
| 60–72 | [#210](https://github.com/aabaa/mizar-evo-formal/pull/210) [finite subset lines 5–378](../foundation/finite_subset.miz#L5-L378), 12,468 bytes at entry lines 6–379 through PlanFiniteSubset |
| 73–74 | [Original definitions](registrations.miz#L100-L120), 935 bytes at lines 382–402 |
| 75 | Private RegEarlierDef from [#226 lines 111–115](https://github.com/aabaa/mizar-evo-formal/blob/09197ae40faee621f5a3953ec7c95cf39c291cf3/formal/source/registration_activation.miz#L111-L115) |
| 76–77 | Private RegSelectionDef and the combined theorem |

The #210 closure input matches the parent through line 378. Its import
prelude and later corollary are unnecessary here. The saved proof steps
for row 77 cite row 72 once and take the set defined at row 76.

## Single linked check

The unchanged edition 2026 fixture uses the #226 Cargo.toml, v4 Cargo.lock
and empty src/lib.rs. Place the two sources at src/fol/syntax.miz and
src/comparison/registration_activation_total.miz. The prebuilt
[comparison #158](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
probe had SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
From the fixture root with Cargo offline, GPUs hidden and Rayon and OpenMP
limited to one thread each, the invocation was

```sh
/usr/bin/taskset --cpu-list 2 /usr/bin/prlimit --cpu=60:60 -- \
  /usr/bin/timeout --signal=KILL 60s "$imported" comparison.registration_activation_total indexed
```

On 2026-12-26 from 02:59:53.506526 to 02:59:54.283461 UTC the probe
exited 0 in 0.777 s with empty stderr, 78 collected items, Kernel schema 1
and zero release registration views. Before and after snapshots match.
Eight in-memory alterations to the dependency, definitions, separation,
gate and conclusion failed static byte checks. No negative processor
run or standalone replay was made.

The 18,747-byte entry has SHA-256
`531ffce929c8bbf6c07ec9faaa70ce341d48fb6bbe60d21f9514e876382c56d7`.
Unsigned [#63](https://github.com/aabaa/mizar-evo-formal/issues/63)
author evidence under `author/01-original/` preserves the package,
assembly, invocation and streams. The SHA-256 of `author/RAW_SHA256SUMS`
is `0aa4a18476e7d48ef0146d2f55c44f81157d16bb4d06299e91b47973fbc88e65`.

This comparison uses the fixture snapshot and the comparison Kernel's
built-in basis. Independent audit, official-pin checking and verification
of the original typed module remain open. There was no separate local
check or reusable proof receipt. The result leaves J external and proves
no Algorithm execution, refinement of trc_active, registration admission
or closure. No pilot execution, R generation or P ⇒ R validation occurred.
