# Selected registration rows form an injection

[Formal #39](https://github.com/aabaa/mizar-evo-formal/issues/39) · ASSURE-06/v1 · SRC-03/v1 · LIB-01/v1 · FOL-01/v1

**Run 05 checked three new proofs** in a 186-item linked comparison
entry. Given a chain and a selected list, its graph injects the transition
indices into any proposed upper set A containing the endpoint. Every
stored value lies outside the seed. **The length comparison remains open
in this assembly.** No original target closes.

## Statements and argument

Use the [run 33 definitions](registration_growth.md#statements-and-connection-to-the-originals).
Write D[i] = B for `fol_value(D,i,B)`. A chain of length k has a
sequence D of successor length s and an inclusion at each adjacent
pair of reads. A [selected list](registration_growth.miz#L1049-L1060)
is a sequence N of length k whose values at keys in k are new at their
respective transitions. All variables below range over sets.

| Row | Checked implication and dependencies |
| --- | --- |
| [182 · RegSelectedKey](registration_bound.miz#L5-L37) | From `reg_list(D,k,N)` and N[i] = a, derive i ∈ k and `reg_new(D,i,a)`. Apply RegReadKey (151) to the projected sequence before using the guarded selection rule (166). |
| [183 · RegSelectedInjection](registration_bound.miz#L40-L86) | From `reg_chain(D,k,s)` and `reg_list(D,k,N)`, derive `fol_natural(k)`, `fol_graph(N,k)` and `lib_injective(N)`. Apply 182 to both rows storing a. RegFreshUniqueIndex (162) identifies their keys. Neither row has an extra domain hypothesis. |
| [185 · RegSelectedRange](registration_bound.miz#L95-L164) | Under those same hypotheses, D[0] = F, D[k] = H and `fol_subset(H,A)`, derive `lib_values_in(N,A)` and, for every N[i] = a, a ∈ A and a ∉ F. Use 182 and RegFreshRange (173) for a ∈ H and a ∉ F, then apply the subset to a. |

The only new definition is the [private proof abbreviation](registration_bound.miz#L88-L93)
`reg_outside_seed(a,H,F)` for a ∈ H and a ∉ F. It groups the two
conclusions while applying the five guards of RegFreshRange. The witness
in Fold is a itself. No existing definition changed. Rows 180–181 are
the exact all-row predicates from [#220](https://github.com/aabaa/mizar-evo-formal/pull/220).

The range implication works even without finiteness of A. It gives
membership in A ∖ F pointwise. It constructs no finite difference set.
[RegFiniteSelection](registration_growth.miz#L1253-L1362) separately gives
a list for a strict chain with a seed read. These three proofs concern
any supplied selected N. They do not derive the chain or endpoint bound
from typed hypotheses.

### Boundary cases by hand

* For k = 0 an empty N has no stored rows. Use of a fictitious key at
  zero would violate the sequence graph domain.
* For D = [∅, {a}], take N = [a] and A = {a}. The row attains the
  endpoint and is absent from the seed. A = ∅ instead violates H ⊆ A
  and refutes the range claim with that premise removed.
* With D = [∅, {a}, ∅, {a}] the same a enters twice. The middle
  transition breaks inclusion. With D = [∅, {a}, {a,b}] and a ≠ b,
  N = [a,a] has the right domain and range but violates freshness at
  index 1 and fails injectivity. An extra pair at index 2 would violate
  the graph domain even if the guarded condition at 0 and 1 held.

These are mathematical checks. No comparator mutations ran after the stop.

## Length boundary

For a supplied `lib_enumerates(E,n,A)`, the informal application of
PlanInjectionComparison takes its naturalness, graph and injectivity
premises from row 183 and its range premise from row 185 for the **same**
N. Its conclusion is k ∈ n or k = n. This application has no successful
linked check here. A possibly repeating witness for `fol_finite(A)`
does not give that enumeration directly.

The archived #220 Forms entry I includes the accepted Inclusive entry
as an exact prefix. It checked PlanInjectionComparison at 163 and
PlanFiniteInjectionBoundForms at 164 of 165. The first conjunct matches
the [original formula](../foundation/collection_lemmas.miz#L406-L410).
The attempted comparison cited the named theorem directly. Neither a
standalone declaration nor a projection was used. The successful bridge
includes only the two predicate definitions from I.

Runs 06–07 used run 33 followed by I lines 17–1487, 1521–1732 and
1927–2904, then the bridge and a comparison proof. Shared declarations
are byte-identical in the two sources. I lines 6–16, 1488–1519,
1733–1912 and 1914–1926 match run 33 lines 862–872, 279–310, 312–491
and 499–511 respectively. Both attempts collected 244 items. Run 06
grouped naturalness and the graph via FolSequenceDef. Run 07 retained
the five guards and grouped the order alternatives via PilotSuccDef.
Both stopped at `kernel.theorem.unproved`. The probe reports no failing
leaf, so acceptance of even the combined dependency prefix is unknown.
The repeated failure ended comparison work.

The [#225](https://github.com/aabaa/mizar-evo-formal/pull/225) coordinates
package has the same six supporting files. Its prior EcEnumerationExists
and RegFiniteUniverse proofs were inspected only. No transfer from a
finite raw grid or identification with TypUniverse was checked here.
TypStep, typed endpoint containment, [TypStrictGrowthBound](type_registration_lemmas.miz#L68-L74),
closure and termination remain open. The old combined typ_growth,
conflict and standalone injection attempts were excluded.

## Reproducing the successful entry

Formal parent `d395b8d5e1dbd6d4f52b369e6f6a0ddc0920ec7d`, tree
`1c9d29e925b255d9bb202c5de8ed36401b7bd2ac`. The [language pin](../../docs/upstream-spec.md)
remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`. See Chapters 9, 10,
13, 14, 16 and [§17.7](types-registration.md#authority-and-selected-fragment).

Use the [run 33 assembly](registration_growth.md#portable-assembly) in
a fresh package P. From the repository root, move the entry to its new
module path and append these exact I lines 787–794 and 853–858, then the
whole fragment. The blank lines inside the here-document are significant.

```sh
entry="$P/src/foundation/registration_bound.miz"
mv "$P/src/foundation/registration_growth.miz" "$entry"
cat >> "$entry" <<'ROWS'

:: The range clause of collection_lemmas.miz:408 applies to every row.
definition
  let R, A be set;
  pred LibValuesInDef: lib_values_in(R, A) means
    for i, x being set st fol_value(R, i, x) holds x in A;
end;

definition
  let R be set;
  pred LibInjectiveDef: lib_injective(R) means
    for i, j, x being set st fol_value(R, i, x) & fol_value(R, j, x) holds i = j;
end;

ROWS
cat formal/source/registration_bound.miz >> "$entry"
```

The [imported probe](../../tests/parsing/subsettrans/comparison/imports.sh#L42-L82)
used [processor 6a41df21](https://github.com/aabaa/mizar-evo/commit/6a41df21970ca98c7549e5c134069dd03f91e567)
per its retained revision file. From P, only HOME and PATH were inherited.
The fixed prebuilt binary ran with separate stdout and stderr. No build ran.

```sh
imported=/data/project/worktrees/mizar/dot-f39-imported-6a41df21.FsNuKcm9/target/debug/imported
export CARGO_NET_OFFLINE=true CARGO_BUILD_JOBS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1
export CUDA_VISIBLE_DEVICES= HIP_VISIBLE_DEVICES= ROCR_VISIBLE_DEVICES= GPU_DEVICE_ORDINAL=
export NVIDIA_VISIBLE_DEVICES=none
/usr/bin/taskset -c 7 /usr/bin/prlimit --cpu=60:60 -- /usr/bin/timeout --signal=KILL 60s "$imported" foundation.registration_bound indexed </dev/null
```

| Identity | SHA-256 |
| --- | --- |
| Prebuilt imported | `f054d96a2774c9e383fa200b58af3df8cf1a72571dcb716026127a9d64c88d23` |
| Run 33 entry | `8e589bed9b9e1202984524a4f49b8bcb15db6098150b6be905f4d599282a695c` |
| I, archived injection_bound.miz | `5915e639c80657f293155c14da823c7833e89fad15c1302dae06f5f0274b04bd` |
| Fragment | `537fc12cecbacb6322a62464e561a948daa2d3e1b51231d4aafcda67110ed995` |
| Run 05 entry | `c416a6fa4949ffd0c94c2979d295b63a5d7c073e9d6aa898d9c7317a9b22d060` |
| Run 05 input and post-run manifests | `d46c06d25e052fb52037b9bbf6e4d42d18aab667f90efb911053281b2a3536bd` |
| Run 05 stdout | `1582a9b9b4a0b7a3e21fa6a7419d1d0bbdb6e4deaf9945683db5e07ef40007cc` |

## Author observations

UTC on 2026-12-26. Counts overlap. All inputs loaded. Successful runs
returned Kernel schema 1, all indexed rows, zero release registration
views and empty stderr. Failures returned no indexed rows or release verdict.

| Input | Start | Wall seconds | Collected | Exit |
| --- | --- | ---: | ---: | ---: |
| 01-key | 04:44:52.955 | 3.846 | — | 1 |
| 02-key | 04:45:27.971 | 3.919 | 229 | 1 |
| 03-stored | 04:46:35.248 | 2.532 | 183 | 0 |
| 04-injection | 04:47:06.584 | 2.682 | 184 | 0 |
| 05-range | 04:47:52.245 | 2.720 | 186 | 0 |
| 06-comparison | 04:48:36.159 | 4.507 | 244 | 1 |
| 07-order | 04:48:58.133 | 4.403 | 244 | 1 |

01–02 began with I and selected run 33 slices. 01 lacked the
[explicit witness required for a block](https://github.com/aabaa/mizar-evo/blob/6a41df21970ca98c7549e5c134069dd03f91e567/crates/mizar-checker/src/source_sequent.rs#L3569-L3578)
and stopped at `subset.source.unsupported_or_inconsistent`. 02 added
the key witness and reached `kernel.theorem.unproved`. 03 restored the
full run 33 prefix, limited I to its named predicates and instantiated
the selection rule together with its sequence clause. 04 and 05 extended
that input. The assembly and proof both changed, so 03 does not isolate
the failing leaf of 02.

The unsigned handoff includes the original packages, tool provenance,
all seven inputs, byte spans, manifests, argv, UTC, resource use, exits
and streams. The prior growth manifest passed all 663 checks.
`python3 -B verify.py` checks the saved evidence without replay.
The fixture identity is unauthenticated. Shared sources, comparator,
TG basis and capture tooling could mask common errors. Independent audit
and official acceptance remain pending. No local-only or official-pin
check, proof receipt, pilot execution, R generation or P ⇒ R validation.
No pin, Kernel, TCB, axiom, typed boundary or HOLD change.
