# Finite map Put for [#39](https://github.com/aabaa/mizar-evo-formal/issues/39)

The linked comparison Kernel checked [PlanPutExistsUnique](map_put_full.miz#L1830-L1855)
at row **134 of 135** (zero-based). Every finite input map admits a Put
result for every set key and value. Both its graph and domain are unique.
This is unsigned ASSURE-06/v1 author evidence over LIB-01/v1 and FOL-01/v1.
The [original declaration](collection_lemmas.miz#L382-L386) remains open
in its own module. The independent entry removes `open ` and places the
terminating semicolon after the proof. The statement bytes otherwise agree.

## Argument

The linked imports supply [LibMapDef and LibPutDef](collections.miz#L87-L109)
at rows 84 and 86 and [FolGraphDef and FolFiniteDef](../fol/syntax.miz#L219-L244)
at rows 42 and 44. The only added definition beyond the two reused sources
is the private [put_domain](map_put_full.miz#L1391-L1395), the all-object
membership clause of LibPutDef.

* [Domain, rows 128–129](map_put_full.miz#L1397-L1451).
  A representative equal to B has the same members as prod_adjoin(A,k)
  at every object. Extensionality identifies the sets. For finite A,
  [PlanFiniteAdjoin](map_put_full.miz#L1032-L1141) gives a finite representative
  for B. Its listing may repeat values.
* [Existence, row 133](map_put_full.miz#L1617-L1828).
  Separate the old rows away from k and adjoin the code of (k,v).
  The two-coordinate law excludes stale values. Shape, totality and
  functionality establish the graph on lib_adjoin(A,k). At these terms
  the original Put predicate is equivalent to finiteness of that domain.
  LibMapDef gives finiteness of A, and row 129 applies to the exact
  domain law. The final proof takes **lib_write(R,A,k,v)** and
  **lib_adjoin(A,k)** together.
* [Row transfer, rows 130–131](map_put_full.miz#L1454-L1549).
  For two arbitrary outputs and a left row (i,x) on B, if i = k then
  functionality of T forces x = v and U stores v there. Otherwise
  membership in B implies i ∈ A. The two retained-row equivalences
  transfer x through R to U at this same i.
* [Uniqueness, row 132](map_put_full.miz#L1553-L1612).
  Both domains equal prod_adjoin(A,k). Transport U's graph to B, then
  apply [PlanGraphEquality](map_put_full.miz#L126-L157) at B using
  [lib_row_transfer](map_put_full.miz#L7-L11). The original proof uses
  graph shape, totality and functionality. No injectivity premise is needed.

[PlanPutGraph](map_put_full.miz#L1190-L1387) checks at row 126. Its
existential conclusion leaves k and v inside binders, outside the
[comparison matcher's inference positions](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-kernel/src/checker.rs#L6232-L6264).
Row 133 rechecks its concrete construction through the graph claim and
proves the final equivalence at the two displayed terms. It makes no
identification of arbitrary existential witnesses with those terms.
Row 134 directly cites rows 133 and 132. Rows 95, 112 and 118 retain
PlanGraphEquality, PlanAppendExistsUnique and PlanFiniteAdjoin.

Hand checks include the empty input, an overwrite with the same value,
k = v and a value shared by two keys. A missing new key or an extra
domain member violates the all-object law. A distinct stale value at k
violates functionality. Losing an old row away from k violates preservation.
A junk graph element violates shape. These are mathematical controls.
Three separate in-memory byte checks rejected a weakened conclusion,
a duplicated header and a corrupted proof copy. No negative processor
run or standalone replay was made.

## Source identity

Formal base `94a252c69d40df8a67623819ed0169b890e5fdd4`.
The three complete imports matched byte for byte between that Git tree,
the [#205](https://github.com/aabaa/mizar-evo-formal/pull/205) base
`bd4d4103d0c4f0f3ced82ec2760ca1592e350555`, both captured packages
and the new package. Both prior captures passed the same linked comparison
with 119 and 99 items respectively. All 135 indexed names are distinct.

| File under formal | Bytes | SHA-256 |
| --- | ---: | --- |
| fol/syntax.miz | 11087 | `1996bf06b367143de011eb81c755a9cf00e5f291ecf8d10bb52b6aeaf2884f2c` |
| foundation/integers.miz | 4613 | `1d94f66cc2ca6537604e9609abd48bbab7348120cee80d1f35380776863e5980` |
| foundation/collections.miz | 4390 | `c64d28cfa325fd9b3267a5f22f8e39cf5592892285841fcaef4f6cbc25e5a082` |

Byte intervals are zero-based and half-open. Lines are one-based.

| Input and source bytes | Entry bytes | Entry lines | SHA-256 of slice |
| --- | --- | --- | --- |
| finite_adjoin_full.miz [0,37753) | [0,37753) | 1–1141 | `7219ebbb0e8c2acdd2d138f8f6bdf00856da701d81dc35f310953eb935a7a6b5` |
| map_put_graph.miz [196,8206) | [37753,45763) | 1142–1387 | `28620bae66de3e02d544f05d2f7befb920a8bcf760a3800069cff67666629ee2` |
| 08-full.miz [0,14315) | [45763,60078) | 1388–1855 | `f4a0f7464c22ed40243a66974f22f7e2376548939c92c19354dbae2ec65c5996` |

The original map_put_graph.miz SHA-256 is
`9d763be94a4f2e2dd144060125a981fd75f773870b6416f76150ad1bbb600285`.
Only its two header comments and import line were dropped. Within the
suffix, [lines 1620–1804](map_put_full.miz#L1620-L1804), bytes [52537,58531),
repeat its lines 62–246, bytes [2076,8070), exactly. The slice SHA-256 is
`9b9c2d77090e3fb5fac02ac1966872ecb54fd18444e6a5019e2af62f14863102`.
The final [entry](map_put_full.miz) SHA-256 is
`69ee0ae09d97e8e598b1aa941e70c44e5d53fdb649e204a74c2e15832ed3776c`.

## Linked author checks

The [language pin](../../docs/upstream-spec.md) remains
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 9, 10, 13, 14 and 16,
with the [predicate notation caveat](README.md#authority-and-reuse).
Comparison revision `6a41df21970ca98c7549e5c134069dd03f91e567`,
prebuilt [probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
Each fresh [package](../../tests/parsing/subsettrans/proof-checks.sh#L146-L155)
contained seven regular files. The Mizar edition 2026 manifest, v4 lock,
empty src/lib.rs and the three imports under src were fixed. The seventh
file was src/foundation/map_put_full.miz. Each command ran at the package
root on one sampled idle core with HOME and PATH, offline Cargo, one
Cargo job, one Rayon and OpenMP thread, GPUs hidden and stdin from /dev/null.

```sh
/usr/bin/taskset -c "$cpu" /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.map_put_full indexed
```

All times are UTC on 2026-12-25. Each pass returned Kernel schema 1,
zero release registration views and empty stderr. Both failures stopped
before release. Before and after manifests matched for every invocation.

| Capture | Start | CPU | Wall seconds | Exit | Collected | Outcome |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| 01-domain | 22:59:46.248435 | 0 | 1.290 | 1 | — | loaded, `subset.source.unsupported_or_inconsistent` |
| 02-domain | 23:00:15.364286 | 0 | 1.573 | 0 | 130 | domain and finiteness pass |
| 03-transfer | 23:00:39.481238 | 0 | 1.390 | 1 | 131 | `kernel.theorem.unproved` |
| 04-retained | 23:01:10.670482 | 1 | 1.567 | 0 | 131 | retained row passes |
| 05-transfer | 23:01:23.726410 | 0 | 1.611 | 0 | 132 | transfer passes |
| 06-unique | 23:01:43.494337 | 0 | 1.694 | 0 | 133 | uniqueness passes |
| 07-write | 23:02:16.470964 | 0 | 1.833 | 0 | 134 | concrete Put passes |
| 08-full | 23:02:31.406236 | 0 | 1.852 | 0 | 135 | exact theorem passes |

The first finiteness block lacked the [explicit witness required by the collector](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3570-L3577).
02 takes the finite representative. 03 tried projecting two quantified
old-row laws. The diagnostic gave no failing leaf. 04 isolates the
fixed-coordinate law and 05 uses it twice. The #205 combined uniqueness
candidate was excluded.

The [#63](https://github.com/aabaa/mizar-evo-formal/issues/63) handoff
retains original failed inputs separately, the source slices, exact packages,
commands, environments, UTC intervals, exits and raw streams. Final stdout
SHA-256 is `1850b1cfab14a961d29abf629ad2484172049946d69c350b2670ddf90ab0999d`.
Independent parent audit remains pending. This proof assumes the comparison
Kernel and its foundation. No build, local-only or official-pin check,
reusable proof receipt, pilot execution, R generation or P ⇒ R validation.
Remove, general union and product, and registration closure remain separate.
Existing modules, public definitions, imports, pin, Kernel, TCB, axioms,
authority, #188 signature and HOLD are unchanged.
