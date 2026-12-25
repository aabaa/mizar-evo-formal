# Fresh enumeration extension for Formal #39

Unsigned ASSURE-06/v1 author evidence on LIB-01/v1 and FOL-01/v1.
The only repository candidate is `formal/foundation/enumeration_adjoin.miz`
against Formal `5e2f0c6353645a4f20504cfc69c5f256a5348996`.
The linked comparison accepted this one result group. Independent review is pending.

## Statement and reuse

For any sets E, n, A, a with lib_enumerates(E,n,A) and a ∉ A,
PlanEnumerationAdjoin constructs T and m with lib_append(E,n,a,T),
fol_successor(n,m), n ∈ m and lib_enumerates(T,m,prod_adjoin(A,a)).
The final two witnesses are pilot_push(E,n,a) and pilot_succ(n).
PlanEnumerationAdjoinStep also applies to any supplied such append with
fol_successor(n,m) and fol_sequence(T,m). The constructive theorem
discharges those premises.

The search at the fixed parent found no directly applicable theorem with
this joint conclusion. In checker/rup_transition.miz, #174's
EcEnumerationExists (10457) and EcEnumerationLengthUnique (10406)
provide existence for a finite set and equality of two lengths for one set.
They do not relate the old and extended graphs. EcListingStep (4443),
EcDistinctWrite (4777) and EcListingEnumeration (4654) provide the
corresponding ingredients for checker listings and writes. Reusing them
would require bridging ec_output, ec_filled, ec_put_result and ec_visit
to the Foundation hypotheses and witnesses. EcPackFresh (7854) also
requires a source cursor and packed prefix. No checker source was imported
or rerun. The accepted finite-adjoin proof allows repetitions.

## Proof and limits

The exact #215 source occupies bytes [0,37753), including #212 in
[0,27425). Each slices.tsv binds these and the additional slices.
The new fragment in 02 occupies [37753,47127), lines 1142–1444.
There are no added definitions or imports. Row numbers below are zero-based.

* Row 119 (line 1145) uses PlanFiniteAdjoinStep (116) for the exact
  image and set members of the enlarged set with the supplied T and m.
  Origin (1222) uses LibAppendDef to read an old row back into E.
  Its value belongs to A and hence differs from a. At n, functionality
  forces the value a. Thus two positions with a common value are both n
  or both old positions, where the original enumeration gives equality.
  Distinct (1276) and the image establish LibEnumeratesDef.
* Row 120 (line 1351) uses PilotMakeSuccessor (106) and PilotPush (111).
  The added pair cannot have an old key. OldRows proves both directions
  of preservation, Growth derives n ∈ m from the successor law, and
  row 119 applies to precisely that append. The final Take steps use
  functors 107 and 100. The retained PlanAppendExistsUnique (112) and
  PlanFiniteAdjoin (118) are part of the prefix, with no direct citation
  of their conclusions by the new theorems.

Mathematical controls only. The empty enumeration extends to a singleton.
Dropping freshness admits [a] extended to [a,a], which fails injectivity
despite exact image. With distinct b,c,a, replacing [b] with [c,a] violates
old-row preservation and loses b. Length one misses the final row of [b,a].
No mutation or prior standalone test was run.

## Linked comparison only

The official language pin in docs/upstream-spec.md is
`22d63fd0673b9b00e589ef4c363f67ca350277ec`, Chapters 10, 13, 14 and 16,
with the predicate notation caveat in formal/foundation/README.md.
No official run or pin change. The owner-specified comparison revision is
`6a41df21970ca98c7549e5c134069dd03f91e567`. The prebuilt imported binary
matched SHA-256 `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23`.
This assumes that comparator's foundation and implementation. The release
registration view check and kernel source check confer no reusable receipt.

Both attempts used the formal package template at
tests/parsing/subsettrans/proof-checks.sh lines 146–155, cargo generate-lockfile
--offline (lock v4), empty src/lib.rs and unchanged complete dependencies.
See each unit tree and input.before.sha256. The prebuilt probe corresponds to
tests/parsing/subsettrans/comparison/imports.sh lines 42–82. From unit, with
inherited HOME and PATH and only the settings in offline.env, GNU time
measured the following command with separate stdout, stderr and exit files.

```sh
/usr/bin/taskset -c 2 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.enumeration_adjoin indexed
```

| Attempt | Start UTC 2026-12-25 | Wall seconds | Exit | Observation |
| --- | --- | ---: | ---: | --- |
| 01 | 23:14:22.042292146 | 1.33 | 1 | 121 collected, kernel.theorem.unproved, release unreached |
| 02 | 23:14:53.527999057 | 1.53 | 0 | 121 collected, kernel schema 1, 0 registration views, empty stderr |

The only repair specialized the old injectivity clause directly at i,j,x
alongside i ∈ n, following RepeatedEnumerationInvalid. It removed a
separate universal restatement. The initial diagnostic identified no leaf,
so the precise failure mechanism is inferred. Both input manifests matched
after their run. Source manifests refer to repository-relative names.
For each attempt the original entry and #215 input are archived in original,
and the three other source files are under unit/src. The combined manifest
is checked from this directory with `sha256sum -c SHA256SUMS`.

This step supports selecting distinct facts during strict growth.
PlanFiniteInjectionBound, the registration trace and closure remain open.
No local-only check, pilot execution, R generation, P ⇒ R validation,
official acceptance, change to #188/HOLD, upstream, axioms, Kernel or TCB.
